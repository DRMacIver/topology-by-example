/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.CompactHausdorff.WitnessCore
import TopologyByExample.Slices.CompactHausdorff.WitnessShared00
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
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
import TopologyByExample.Spaces.Circle
import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.CompactHausdorffCorsonNonEberlein
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.FixedPointPseudocircle
import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.Presentation.Cells
public import TopologyByExample.Spaces.Presentation.ConeHomology
public import TopologyByExample.Spaces.Torus
import TopologyByExample.Spaces.WheelAdditionalProperties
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
Generated witness proof shard 04 for explicit study spaces.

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
private noncomputable abbrev spR4565ZZFIGIA := ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)
private noncomputable abbrev spXSOBQ4SDPP23 := TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))
private noncomputable abbrev spU7KR3F34NJ2S := TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))
private noncomputable abbrev spQCU2ZH6DNYFP := (TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)
private noncomputable abbrev sp5Z26Z4GFORNR := (TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)
private noncomputable abbrev spBSVRVBHFM2VX := (TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)
private noncomputable abbrev sp6EQTLQMBEFRY := (TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)
private noncomputable abbrev spMORFKA4LFMCL := (TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)
private noncomputable abbrev spPQWU354DJAE7 := (TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)
private noncomputable abbrev spBYJHRGPSKQ6B := (TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)
private noncomputable abbrev spRVCOFZDRT7CH := (TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)
private theorem factLYBZWEJXU57T : ¬(Finite (sp6EQTLQMBEFRY)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factKPQNMXQPI4ON («conditional_rule.sum-finite» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factBVIIEPKYMC6Z : ¬(Countable (sp6EQTLQMBEFRY)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact7TPOASQWI2FK («conditional_rule.sum-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factKS33HHBINY3H : ¬(Cardinal.mk (sp6EQTLQMBEFRY) ≤ Cardinal.continuum) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factJAUUCSAAW7HR («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factBP66IKWAOGKK : ¬(TopologyByExample.WeightAtMostContinuum (sp6EQTLQMBEFRY)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factXWYCVWYRWMX5 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factGHZVMELTSD3I : ¬(TopologicalSpace.MetrizableSpace (sp6EQTLQMBEFRY)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factJ7HHOPYS5DLJ («conditional_rule.sum-metrizable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact7TBP5UQBMPLX : ¬(TopologicalSpace.SeparableSpace (sp6EQTLQMBEFRY)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factQG6BMXCF7JUF («conditional_rule.sum-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factGNFJ7WG6LRO5 : ¬(∀ S : Set (Set (sp6EQTLQMBEFRY)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factPTGROHKRHX5E («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact7P4S5QO5UNMG : ¬(FirstCountableTopology (sp6EQTLQMBEFRY)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factOKC7UMYRLBZA («conditional_rule.sum-first-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factAE53RUEWAYRH : ¬(FrechetUrysohnSpace (sp6EQTLQMBEFRY)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factNYM7LZU4CV6S («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factWJ3D66LIZVXC : SequentialSpace (sp6EQTLQMBEFRY) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factQKGXO2KY2NZV Shared00.factVLPGSHHQMWD3 («conditional_rule.sum-sequential» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact7SXCDLHKK4J4 : TopologyByExample.CountablyTightSpace (sp6EQTLQMBEFRY) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact6ZMCNJTUCLQF Shared00.factTEJQOTZ3D6ZQ («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factDH2HJSRFRYI3 : ¬(TopologyByExample.RadialSpace (sp6EQTLQMBEFRY)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factO7UQWY7RDTW3 («conditional_rule.sum-radial» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factR4EFEWMA4DC4 : SeqCompactSpace (sp6EQTLQMBEFRY) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factNMGHZNL5JFJB Shared00.factRA7XJQW73JG6 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factTB44MFJWRBAK : TopologyByExample.HasNontrivialConvergentSequence (sp6EQTLQMBEFRY) :=
  propLogicVQRFM6QVM4GF _ _ _ Shared00.fact7OQG47BTPYZH («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factN6VFVHKHXYK2 : ¬(TopologyByExample.ContainsBetaNat (sp6EQTLQMBEFRY)) :=
  propLogicJZ4QQWTL2QRT _ _ _ Shared00.factNIPWRXSF7Q33 Shared00.fact5VU652EE3NVX («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factR2APGSFXJLSV : ¬(PerfectlyNormalSpace (sp6EQTLQMBEFRY)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact2FEILW4WWLTP («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact5Y76YYZ3VL5M : ¬(TopologyByExample.HereditarilyParacompactSpace (sp6EQTLQMBEFRY)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factSPKR4ATCU4V4 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factTHYI3Y3Q3K6I : ¬(CompletelyNormalSpace (sp6EQTLQMBEFRY)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factFAQIG5DQJV4H («conditional_rule.sum-completely-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact3N2QQSI7QDDS : ¬(TopologyByExample.HereditarilySeparableSpace (sp6EQTLQMBEFRY)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factBKC3FESAINLV («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factQOMQ5UXGEA4Y : ¬(TopologyByExample.ScatteredSpace (sp6EQTLQMBEFRY)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factRXP7OFOLLJO6 («conditional_rule.sum-scattered» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factEQEJRFRTVROZ : ¬(ZeroDimensionalSpace (sp6EQTLQMBEFRY)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factAW6NKRMRU25I («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factDT45GXPFPVBS : ¬(ExtremallyDisconnected (sp6EQTLQMBEFRY)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factMTNAZHGDXLEA («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact6V2LMQMD3KWJ : ¬(TopologyByExample.FSpace (sp6EQTLQMBEFRY)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factDHNFSXN7MKMX («conditional_rule.sum-f-space» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factAF5JEN32ELFQ : ¬(∃ o : LinearOrder (sp6EQTLQMBEFRY), @OrderTopology (sp6EQTLQMBEFRY) _ o.toPreorder) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ Shared00.factBZONAKATQRLH Shared00.factRC3FUE2NFOHG Shared00.fact6DA6N4C2DQ5K («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factM2XYVCIOYUQN : ¬(TopologyByExample.DyadicSpace (sp6EQTLQMBEFRY)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factQUNFW24RO4ZI («conditional_rule.sum-dyadic» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact4NTKXJJLU6FS : ¬(TopologyByExample.EberleinCompactSpace (sp6EQTLQMBEFRY)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factEZ3MOJN4UPKM («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact32P63AYGDQST : ¬(TopologyByExample.CorsonCompactSpace (sp6EQTLQMBEFRY)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.fact2C3Y6Q7X4HUX («conditional_rule.sum-corson-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionQTKPFTTYH322 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := by
  have h56 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.nonempty
  exact h56
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionUI37MSZ2UWZE : Nonempty TopologyByExample.FranklinCompact.Space := by
  have h58 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  exact h58
private theorem factF64GLRGAQ26Z : ¬(PreconnectedSpace (sp6EQTLQMBEFRY)) :=
  have _h57 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := conditionQTKPFTTYH322
  have _h59 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factVU4MYCMQDAKT : CompactSpace (sp6EQTLQMBEFRY) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factBZONAKATQRLH Shared00.factRC3FUE2NFOHG («conditional_rule.sum-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factKZZP4XBB4EDG : T2Space (sp6EQTLQMBEFRY) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factG5LSWRJ6WG7V Shared00.factBXZE7NGBNAYX («conditional_rule.sum-t2» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factA65C3S5FPIVK : ¬(Finite (spR4565ZZFIGIA)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factFQKAQDVCYZC7 («conditional_rule.sum-finite» (X := (spBSVRVBHFM2VX)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factEMKUPPQKEJXO : ¬(Countable (spR4565ZZFIGIA)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factWH6HOEJ2V4Q6 («conditional_rule.sum-countable» (X := (spBSVRVBHFM2VX)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact6N3KMGH7XNX5 : ¬(Cardinal.mk (spR4565ZZFIGIA) ≤ Cardinal.continuum) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factDEBE6IUXNGFQ («conditional_rule.sum-cardinality-at-most-c» (X := (spBSVRVBHFM2VX)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factIVKSQBO2IMFW : ¬(TopologyByExample.WeightAtMostContinuum (spR4565ZZFIGIA)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.fact6DWMH6SKLV7F («conditional_rule.sum-weight-at-most-c» (X := (spBSVRVBHFM2VX)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factD7URFMXMHX4B : ¬(TopologicalSpace.MetrizableSpace (spR4565ZZFIGIA)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factPR5S4H7ZNX2D («conditional_rule.sum-metrizable» (X := (spBSVRVBHFM2VX)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factNGU3UNKQJTU3 : ¬(TopologicalSpace.SeparableSpace (spR4565ZZFIGIA)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factER7QJZGDO7KY («conditional_rule.sum-separable» (X := (spBSVRVBHFM2VX)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factJWUKTRPCGBRM : ¬(∀ S : Set (Set (spR4565ZZFIGIA)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factZVCKO4AFFPXF («conditional_rule.sum-countable-chain-condition» (X := (spBSVRVBHFM2VX)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factJYMB525RAJZ5 : ¬(FirstCountableTopology (spR4565ZZFIGIA)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factDTVAOUG7MAUL («conditional_rule.sum-first-countable» (X := (spBSVRVBHFM2VX)) (Y := (TopologyByExample.FortTwoToC.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionKP4MDLPLBWKL : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := by
  have h84 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  exact h84
private theorem factUM5RUTUOOFE4 : ¬(TopologyByExample.RadialSpace (spBSVRVBHFM2VX)) :=
  have _h85 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := conditionKP4MDLPLBWKL
  have _h86 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogicJTINVRQPEKBV _ _ _ Shared00.factO7UQWY7RDTW3 («conditional_rule.product-radial-factors» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factAWNRNZLLKKAF : ¬(FrechetUrysohnSpace (spBSVRVBHFM2VX)) :=
  propLogicHSOW4744KAQM _ _ factUM5RUTUOOFE4 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (spBSVRVBHFM2VX)))
private theorem fact72OHZSJP3WFD : ¬(FrechetUrysohnSpace (spR4565ZZFIGIA)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factAWNRNZLLKKAF («conditional_rule.sum-frechet-urysohn» (X := (spBSVRVBHFM2VX)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact3VL2PLXSLWZI : SequentialSpace (spBSVRVBHFM2VX) :=
  propLogic5NZIUHTSNP7B _ _ _ _ _ _ _ _ _ Shared00.fact6EQQNG2OQ3DL Shared00.factMTUEYHXTSV3W Shared00.factGGJ36F4VEAKO Shared00.factVLPGSHHQMWD3 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factGFMHI7L7N35J : SequentialSpace (spR4565ZZFIGIA) :=
  propLogicEZ2KJRZJYXM4 _ _ _ fact3VL2PLXSLWZI Shared00.factDCC4QNC222MC («conditional_rule.sum-sequential» (X := (spBSVRVBHFM2VX)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factZQTPX7HJPBR4 : TopologyByExample.CountablyTightSpace (spBSVRVBHFM2VX) :=
  propLogicQQKEV3KZTFF6 _ _ _ _ _ _ _ Shared00.fact6EQQNG2OQ3DL Shared00.factMTUEYHXTSV3W Shared00.factIJJXE2CG42CZ Shared00.factTEJQOTZ3D6ZQ («conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factK64FPLG7GQ74 : TopologyByExample.CountablyTightSpace (spR4565ZZFIGIA) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factZQTPX7HJPBR4 Shared00.factB5EROFDRKRVN («conditional_rule.sum-countable-tightness» (X := (spBSVRVBHFM2VX)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact5YAMAKLRE5M7 : ¬(TopologyByExample.RadialSpace (spR4565ZZFIGIA)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factUM5RUTUOOFE4 («conditional_rule.sum-radial» (X := (spBSVRVBHFM2VX)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factWEXCYJMWUH5B : SeqCompactSpace (spBSVRVBHFM2VX) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factH2AHY6CG4IWW Shared00.factRA7XJQW73JG6 (fun _ _ ↦ «conditional_rule.product-sequentially-compact.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact6AWUANNNCUHD : SeqCompactSpace (spR4565ZZFIGIA) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factWEXCYJMWUH5B Shared00.factYGZG7QJKMZ7F («conditional_rule.sum-sequentially-compact» (X := (spBSVRVBHFM2VX)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factBCDTRMUXUXF4 : TopologyByExample.HasNontrivialConvergentSequence (spR4565ZZFIGIA) :=
  propLogicJLNDTZPK3LVZ _ _ _ Shared00.factSRRF2PPWFUPQ («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (spBSVRVBHFM2VX)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factY6BXGOR4Q6XR : ¬(TopologyByExample.ContainsBetaNat (spBSVRVBHFM2VX)) :=
  propLogic2LID34P6SCUI _ _ factZQTPX7HJPBR4 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (spBSVRVBHFM2VX)))
private theorem factWFGQTXJ3PVUW : ¬(TopologyByExample.ContainsBetaNat (spR4565ZZFIGIA)) :=
  propLogicJZ4QQWTL2QRT _ _ _ factY6BXGOR4Q6XR Shared00.fact6OWNHUPOCXLM («conditional_rule.sum-contains-beta-nat» (X := (spBSVRVBHFM2VX)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factNXCAK7LIAW4Q : ¬(PerfectlyNormalSpace (spR4565ZZFIGIA)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factEQKV4KHPLLF3 («conditional_rule.sum-perfectly-normal» (X := (spBSVRVBHFM2VX)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factSPOZZSJMTOQT : ¬(TopologyByExample.HereditarilyParacompactSpace (spBSVRVBHFM2VX)) :=
  have _h114 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := conditionKP4MDLPLBWKL
  have _h115 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogicJTINVRQPEKBV _ _ _ Shared00.factSPKR4ATCU4V4 («conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factTPFKQKKO5OUL : ¬(TopologyByExample.HereditarilyParacompactSpace (spR4565ZZFIGIA)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factSPOZZSJMTOQT («conditional_rule.sum-hereditarily-paracompact» (X := (spBSVRVBHFM2VX)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factZQTGWZLJ27A2 : ¬(CompletelyNormalSpace (spBSVRVBHFM2VX)) :=
  have _h120 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := conditionKP4MDLPLBWKL
  propLogicFMFBO3QBI4TO _ _ Shared00.factFAQIG5DQJV4H («conditional_rule.product-completely-normal-second-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factDGU2I5NITHZV : ¬(CompletelyNormalSpace (spR4565ZZFIGIA)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factZQTGWZLJ27A2 («conditional_rule.sum-completely-normal» (X := (spBSVRVBHFM2VX)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factKD3DPOAO4L6W : ¬(TopologyByExample.HereditarilySeparableSpace (spR4565ZZFIGIA)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factZHB4VHYFTL2F («conditional_rule.sum-hereditarily-separable» (X := (spBSVRVBHFM2VX)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factWCUO7QPCAILD : ¬(TopologyByExample.ScatteredSpace (spBSVRVBHFM2VX)) :=
  have _h127 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := conditionKP4MDLPLBWKL
  have _h128 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact4ZP32X2YN4CC («conditional_rule.product-scattered» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factYGHLUTSZFYMT : ¬(TopologyByExample.ScatteredSpace (spR4565ZZFIGIA)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factWCUO7QPCAILD («conditional_rule.sum-scattered» (X := (spBSVRVBHFM2VX)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factQHWWTG6B4JMR : ZeroDimensionalSpace (spBSVRVBHFM2VX) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factC64RAF3DNLIU Shared00.factWKO3QUECFLR2 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factLLS2W5HCVFEP : ZeroDimensionalSpace (spR4565ZZFIGIA) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factQHWWTG6B4JMR Shared00.factVNEYAVCNQRSQ («conditional_rule.sum-zero-dimensional» (X := (spBSVRVBHFM2VX)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factFHFCDEAOW77V : ¬(ExtremallyDisconnected (spR4565ZZFIGIA)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.fact4TQE5EMTVIBU («conditional_rule.sum-extremally-disconnected» (X := (spBSVRVBHFM2VX)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact5N7CL7FA3OVN : ¬(TopologyByExample.FSpace (spR4565ZZFIGIA)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factQJ3OAQK5RQHC («conditional_rule.sum-f-space» (X := (spBSVRVBHFM2VX)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factAU22DML5OUJT : CompactSpace (spBSVRVBHFM2VX) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.fact6EQQNG2OQ3DL Shared00.factRC3FUE2NFOHG (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factMJYCNQCZ3N2X : ¬(∃ o : LinearOrder (spR4565ZZFIGIA), @OrderTopology (spR4565ZZFIGIA) _ o.toPreorder) :=
  propLogicMCLWPFQYMM7N _ _ _ _ _ factAU22DML5OUJT Shared00.fact4WJLSJXGPYTC Shared00.factZWXI3AVTVBPE («conditional_rule.sum-linearly-orderable-compact» (X := (spBSVRVBHFM2VX)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factJBZSVF4COCC4 : ¬(TopologyByExample.DyadicSpace (spR4565ZZFIGIA)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factXL5FRITCNBE5 («conditional_rule.sum-dyadic» (X := (spBSVRVBHFM2VX)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factMHLUUXSRM6WW : ¬(TopologyByExample.EberleinCompactSpace (spBSVRVBHFM2VX)) :=
  have _h147 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := conditionKP4MDLPLBWKL
  have _h148 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factEZ3MOJN4UPKM («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factKNFDPJEC3PKR : ¬(TopologyByExample.EberleinCompactSpace (spR4565ZZFIGIA)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factMHLUUXSRM6WW («conditional_rule.sum-eberlein-compact» (X := (spBSVRVBHFM2VX)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factGJ6VMNG4374X : ¬(TopologyByExample.CorsonCompactSpace (spBSVRVBHFM2VX)) :=
  have _h153 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := conditionKP4MDLPLBWKL
  have _h154 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogicFV2LFWBCLOWO _ _ _ Shared00.fact2C3Y6Q7X4HUX («conditional_rule.product-corson-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact46PSEOZ2YQF2 : ¬(TopologyByExample.CorsonCompactSpace (spR4565ZZFIGIA)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factGJ6VMNG4374X («conditional_rule.sum-corson-compact» (X := (spBSVRVBHFM2VX)) (Y := (TopologyByExample.FortTwoToC.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionYGE5KPHVLQ5H : Nonempty (spBSVRVBHFM2VX) := by
  have h159 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := conditionKP4MDLPLBWKL
  let : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := h159
  have h160 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  let : Nonempty TopologyByExample.FranklinCompact.Space := h160
  have h158 : Nonempty (spBSVRVBHFM2VX) := inferInstance
  exact h158
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition5OA4TI4T5EJ5 : Nonempty TopologyByExample.FortTwoToC.Space := by
  have h162 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  exact h162
private theorem factSLEAIVWWIQGT : ¬(PreconnectedSpace (spR4565ZZFIGIA)) :=
  have _h161 : Nonempty (spBSVRVBHFM2VX) := conditionYGE5KPHVLQ5H
  have _h163 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (spBSVRVBHFM2VX)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factGCAJCXXKHRWT : CompactSpace (spR4565ZZFIGIA) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factAU22DML5OUJT Shared00.fact4WJLSJXGPYTC («conditional_rule.sum-compact» (X := (spBSVRVBHFM2VX)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact5N4W4VL4QFPX : T2Space (spBSVRVBHFM2VX) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factMTUEYHXTSV3W Shared00.factBXZE7NGBNAYX (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factLKYSYWRKO7N6 : T2Space (spR4565ZZFIGIA) :=
  propLogicEZ2KJRZJYXM4 _ _ _ fact5N4W4VL4QFPX Shared00.factCYRCHJDVSCFT («conditional_rule.sum-t2» (X := (spBSVRVBHFM2VX)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact2GDCGCG26DEM : ¬(Finite (spBSVRVBHFM2VX)) :=
  have _h172 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := conditionKP4MDLPLBWKL
  have _h173 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factUWVUJGGAAPKC («conditional_rule.product-finite» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factPEWSMKNYA4AT : ¬(Countable (spBSVRVBHFM2VX)) :=
  have _h176 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := conditionKP4MDLPLBWKL
  have _h177 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factEYBB2HVQASXX («conditional_rule.product-countable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factSFHST5TAJFAR : Cardinal.mk (spBSVRVBHFM2VX) ≤ Cardinal.continuum :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factQAHRRFPIUSEZ Shared00.factJIIPJCNEI63Y (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) (h1 := h1) (h2 := h2))
private theorem factZRTMRTZ7TPTD : TopologyByExample.WeightAtMostContinuum (spBSVRVBHFM2VX) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factYLSRZDC6GL7L Shared00.fact2A2KWPDAAIQD (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factVG7F6UTIFDUZ : ¬(TopologicalSpace.MetrizableSpace (spBSVRVBHFM2VX)) :=
  have _h184 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := conditionKP4MDLPLBWKL
  have _h185 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factQSNBNAICVQZC («conditional_rule.product-metrizable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factD7XMEIIR35RP : ¬(TopologicalSpace.SeparableSpace (spBSVRVBHFM2VX)) :=
  have _h188 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogicFMFBO3QBI4TO _ _ Shared00.factCXZM6464L3HT («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factP5NQWGIBWZWI : ¬(∀ S : Set (Set (spBSVRVBHFM2VX)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h191 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogicFMFBO3QBI4TO _ _ Shared00.fact3J6L3TXIJNFU («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factSU2FTICMNQNQ : ¬(FirstCountableTopology (spBSVRVBHFM2VX)) :=
  have _h194 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := conditionKP4MDLPLBWKL
  propLogicFMFBO3QBI4TO _ _ Shared00.factEIF6WO4HPCG6 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact7YJXIN376YUN : TopologyByExample.HasNontrivialConvergentSequence (spBSVRVBHFM2VX) :=
  have _h197 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := conditionKP4MDLPLBWKL
  have _h198 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogicVQRFM6QVM4GF _ _ _ Shared00.fact6LADFWVW5UCH («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factACVQW7VVQO5L : ¬(PerfectlyNormalSpace (spBSVRVBHFM2VX)) :=
  have _h201 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogicFMFBO3QBI4TO _ _ Shared00.factM4TM5SNPEIIX («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factTV7DE5UTS6Q7 : ¬(TopologyByExample.HereditarilySeparableSpace (spBSVRVBHFM2VX)) :=
  have _h204 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := conditionKP4MDLPLBWKL
  have _h205 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogicNACS6WE5I6RT _ _ _ Shared00.factNWYNY2YDFVHN («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factXNJEK5JYZG4H : ¬(ExtremallyDisconnected (spBSVRVBHFM2VX)) :=
  have _h208 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogicFMFBO3QBI4TO _ _ Shared00.factSX74XAKANO5S («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factQMBYMZHPZX5N : ¬(TopologyByExample.FSpace (spBSVRVBHFM2VX)) :=
  have _h211 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := conditionKP4MDLPLBWKL
  have _h212 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogicNACS6WE5I6RT _ _ _ Shared00.factMPTOXAF56HZH («conditional_rule.product-f-space-factors» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factWSMK6JSS3FRZ : ¬(∃ o : LinearOrder (spBSVRVBHFM2VX), @OrderTopology (spBSVRVBHFM2VX) _ o.toPreorder) :=
  have _h215 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := conditionKP4MDLPLBWKL
  have _h216 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogicUDR2UYFCEUGC _ _ _ _ _ Shared00.fact6EQQNG2OQ3DL Shared00.factPAPHR2ZFGNVD («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factHR25KEZKY7JV : ¬(TopologyByExample.DyadicSpace (spBSVRVBHFM2VX)) :=
  have _h219 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := conditionKP4MDLPLBWKL
  have _h220 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factMRAG3HFSXI6Z («conditional_rule.product-dyadic» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factQ54MI7DHLUKO : ¬(PreconnectedSpace (spBSVRVBHFM2VX)) :=
  have _h223 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := conditionKP4MDLPLBWKL
  have _h224 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factDJKLEBKN56KU («conditional_rule.product-connected» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factMQGBR5SU4AYO : ¬(Finite (spBYJHRGPSKQ6B)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factFQKAQDVCYZC7 («conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factVIDAEK4GTBA6 : ¬(Countable (spBYJHRGPSKQ6B)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factWH6HOEJ2V4Q6 («conditional_rule.sum-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factRNLPKWWVWKQI : ¬(Cardinal.mk (spBYJHRGPSKQ6B) ≤ Cardinal.continuum) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factDEBE6IUXNGFQ («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factZGGAVYIEHCMJ : ¬(TopologyByExample.WeightAtMostContinuum (spBYJHRGPSKQ6B)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact6DWMH6SKLV7F («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factK2HDYRXQMEZG : ¬(TopologicalSpace.MetrizableSpace (spBYJHRGPSKQ6B)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factPR5S4H7ZNX2D («conditional_rule.sum-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factXNNUFH3JXVU3 : ¬(TopologicalSpace.SeparableSpace (spBYJHRGPSKQ6B)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factER7QJZGDO7KY («conditional_rule.sum-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factEEJHZH7YSQEF : ¬(∀ S : Set (Set (spBYJHRGPSKQ6B)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factZVCKO4AFFPXF («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact7HSG7W7CYFYT : ¬(FirstCountableTopology (spBYJHRGPSKQ6B)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factDTVAOUG7MAUL («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factHPIP6R7QA2KE : ¬(FrechetUrysohnSpace (spBYJHRGPSKQ6B)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factNYM7LZU4CV6S («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factYISWXOJJBAVU : SequentialSpace (spBYJHRGPSKQ6B) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factDCC4QNC222MC Shared00.factVLPGSHHQMWD3 («conditional_rule.sum-sequential» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factA4DX3DXKJAEC : TopologyByExample.CountablyTightSpace (spBYJHRGPSKQ6B) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factB5EROFDRKRVN Shared00.factTEJQOTZ3D6ZQ («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factLNOADLYYQZ5G : ¬(TopologyByExample.RadialSpace (spBYJHRGPSKQ6B)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factO7UQWY7RDTW3 («conditional_rule.sum-radial» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact25RDT6UIKV4P : SeqCompactSpace (spBYJHRGPSKQ6B) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factYGZG7QJKMZ7F Shared00.factRA7XJQW73JG6 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact6IPVQOVJVBI5 : TopologyByExample.HasNontrivialConvergentSequence (spBYJHRGPSKQ6B) :=
  propLogicVQRFM6QVM4GF _ _ _ Shared00.factSRRF2PPWFUPQ («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factPFQVFMDKO7XM : ¬(TopologyByExample.ContainsBetaNat (spBYJHRGPSKQ6B)) :=
  propLogicJZ4QQWTL2QRT _ _ _ Shared00.fact6OWNHUPOCXLM Shared00.fact5VU652EE3NVX («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factQZZXCZGIDU73 : ¬(PerfectlyNormalSpace (spBYJHRGPSKQ6B)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factEQKV4KHPLLF3 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factDG77ZRU54SMQ : ¬(TopologyByExample.HereditarilyParacompactSpace (spBYJHRGPSKQ6B)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factSPKR4ATCU4V4 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factYHJFZAIFQVO2 : ¬(CompletelyNormalSpace (spBYJHRGPSKQ6B)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factFAQIG5DQJV4H («conditional_rule.sum-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factBIYNRRMQUJML : ¬(TopologyByExample.HereditarilySeparableSpace (spBYJHRGPSKQ6B)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factZHB4VHYFTL2F («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factSFU2HWEGCZ2D : TopologyByExample.ScatteredSpace (spBYJHRGPSKQ6B) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factJNCWB67SN4MT Shared00.factUWOM2CZDALP3 («conditional_rule.sum-scattered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factDFMR4IJWZTQC : ZeroDimensionalSpace (spBYJHRGPSKQ6B) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factVNEYAVCNQRSQ Shared00.factWKO3QUECFLR2 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factWDOB5SPSFSR7 : ¬(ExtremallyDisconnected (spBYJHRGPSKQ6B)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact4TQE5EMTVIBU («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact6LGNJGZZWDVP : ¬(TopologyByExample.FSpace (spBYJHRGPSKQ6B)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factQJ3OAQK5RQHC («conditional_rule.sum-f-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factHNWNZFGS26ND : ¬(∃ o : LinearOrder (spBYJHRGPSKQ6B), @OrderTopology (spBYJHRGPSKQ6B) _ o.toPreorder) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ Shared00.fact4WJLSJXGPYTC Shared00.factRC3FUE2NFOHG Shared00.factZWXI3AVTVBPE («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factMUKT3F7EH6Y7 : ¬(TopologyByExample.DyadicSpace (spBYJHRGPSKQ6B)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factXL5FRITCNBE5 («conditional_rule.sum-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factRVJOCXLEOHKO : ¬(TopologyByExample.EberleinCompactSpace (spBYJHRGPSKQ6B)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factEZ3MOJN4UPKM («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factZM43M4UHR37V : ¬(TopologyByExample.CorsonCompactSpace (spBYJHRGPSKQ6B)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.fact2C3Y6Q7X4HUX («conditional_rule.sum-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factOOUD5RQVAVYF : ¬(PreconnectedSpace (spBYJHRGPSKQ6B)) :=
  have _h281 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h282 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factS3NEOVJWZ2ZU : CompactSpace (spBYJHRGPSKQ6B) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact4WJLSJXGPYTC Shared00.factRC3FUE2NFOHG («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factXANWDLJL4GF2 : T2Space (spBYJHRGPSKQ6B) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factCYRCHJDVSCFT Shared00.factBXZE7NGBNAYX («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition5KWHXTKJR46D : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := by
  have h290 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  exact h290
private theorem factSK7MD4PMPR5N : ¬(Finite (spQCU2ZH6DNYFP)) :=
  have _h289 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := conditionQTKPFTTYH322
  have _h291 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition5KWHXTKJR46D
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factKPQNMXQPI4ON («conditional_rule.product-finite» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factRB3IG3WLLIG6 : ¬(Countable (spQCU2ZH6DNYFP)) :=
  have _h294 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := conditionQTKPFTTYH322
  have _h295 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition5KWHXTKJR46D
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact7TPOASQWI2FK («conditional_rule.product-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factHUOMWT5RWCBL : ¬(Cardinal.mk (spQCU2ZH6DNYFP) ≤ Cardinal.continuum) :=
  have _h298 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := conditionQTKPFTTYH322
  have _h299 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition5KWHXTKJR46D
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factJAUUCSAAW7HR («conditional_rule.product-cardinality-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factQB254QWNZUVP : ¬(TopologyByExample.WeightAtMostContinuum (spQCU2ZH6DNYFP)) :=
  have _h302 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := conditionQTKPFTTYH322
  have _h303 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition5KWHXTKJR46D
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factXWYCVWYRWMX5 («conditional_rule.product-weight-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factWG5K3DDPKERO : ¬(TopologicalSpace.MetrizableSpace (spQCU2ZH6DNYFP)) :=
  have _h306 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := conditionQTKPFTTYH322
  have _h307 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition5KWHXTKJR46D
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factJ7HHOPYS5DLJ («conditional_rule.product-metrizable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factAZMPLFPJF4CU : ¬(TopologicalSpace.SeparableSpace (spQCU2ZH6DNYFP)) :=
  have _h310 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition5KWHXTKJR46D
  propLogicFMFBO3QBI4TO _ _ Shared00.factQG6BMXCF7JUF («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factN2NRRS23XHY6 : ¬(∀ S : Set (Set (spQCU2ZH6DNYFP)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h313 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition5KWHXTKJR46D
  propLogicFMFBO3QBI4TO _ _ Shared00.factPTGROHKRHX5E («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factQBEY4ZLBNWKQ : ¬(FirstCountableTopology (spQCU2ZH6DNYFP)) :=
  have _h316 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition5KWHXTKJR46D
  propLogicFMFBO3QBI4TO _ _ Shared00.factOKC7UMYRLBZA («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factN5D6XZF66DGC : TopologyByExample.CorsonCompactSpace (spQCU2ZH6DNYFP) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.fact2K5BQJCQYRUR Shared00.factM33S2KCVV6J3 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factUY2DSQGJBY5G : FrechetUrysohnSpace (spQCU2ZH6DNYFP) :=
  propLogic2ONNXVYZFURY _ _ factN5D6XZF66DGC (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (spQCU2ZH6DNYFP)))
private theorem factSRE3IGQQ5ZPF : SequentialSpace (spQCU2ZH6DNYFP) :=
  propLogic2ONNXVYZFURY _ _ factUY2DSQGJBY5G (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (spQCU2ZH6DNYFP)))
private theorem factD6534UQ3EM22 : TopologyByExample.CountablyTightSpace (spQCU2ZH6DNYFP) :=
  propLogicQQKEV3KZTFF6 _ _ _ _ _ _ _ Shared00.factBZONAKATQRLH Shared00.factG5LSWRJ6WG7V Shared00.fact6ZMCNJTUCLQF Shared00.fact5WT5PUKGMA66 («conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factV45G65MZMKEW : TopologyByExample.RadialSpace (spQCU2ZH6DNYFP) :=
  propLogic2ONNXVYZFURY _ _ factUY2DSQGJBY5G (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (spQCU2ZH6DNYFP)))
private theorem factL3OXKDYUPZOT : SeqCompactSpace (spQCU2ZH6DNYFP) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factNMGHZNL5JFJB Shared00.fact5IGXPOMJMYQC (fun _ _ ↦ «conditional_rule.product-sequentially-compact.forward» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factN5UF4MWXOMT4 : TopologyByExample.HasNontrivialConvergentSequence (spQCU2ZH6DNYFP) :=
  have _h331 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := conditionQTKPFTTYH322
  have _h332 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition5KWHXTKJR46D
  propLogicVQRFM6QVM4GF _ _ _ Shared00.fact7OQG47BTPYZH («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factPGJZNWNWZJJO : ¬(TopologyByExample.ContainsBetaNat (spQCU2ZH6DNYFP)) :=
  propLogic2LID34P6SCUI _ _ factD6534UQ3EM22 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (spQCU2ZH6DNYFP)))
private theorem factJUTTUDMTGAXH : ¬(PerfectlyNormalSpace (spQCU2ZH6DNYFP)) :=
  have _h337 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition5KWHXTKJR46D
  propLogicFMFBO3QBI4TO _ _ Shared00.fact2FEILW4WWLTP («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factZEMP7NEEJ2NQ : T2Space (spQCU2ZH6DNYFP) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factG5LSWRJ6WG7V Shared00.fact35TTTOQQ5CBK (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factB2ZXAVE3I2JD : ¬(CompletelyNormalSpace (spQCU2ZH6DNYFP)) :=
  propLogicILIYUMPCGUUS _ _ _ _ _ _ _ _ _ Shared00.fact2FEILW4WWLTP Shared00.factZGBE2VVJVIKB Shared00.factHSIALLMPTG4P Shared00.factW7TYKALBJRUQ («conditional_rule.product-frechet-urysohn-not-completely-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact7CDSHIO3TRVX : ¬(TopologyByExample.HereditarilyParacompactSpace (spQCU2ZH6DNYFP)) :=
  propLogic4UB2S7LKD7V7 _ _ _ factZEMP7NEEJ2NQ factB2ZXAVE3I2JD (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (spQCU2ZH6DNYFP)))
private theorem factMEGGOMJUDAB2 : ¬(TopologyByExample.HereditarilySeparableSpace (spQCU2ZH6DNYFP)) :=
  have _h346 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := conditionQTKPFTTYH322
  have _h347 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition5KWHXTKJR46D
  propLogicNACS6WE5I6RT _ _ _ Shared00.factBKC3FESAINLV («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact6SOJNJOXTTVP : ¬(TopologyByExample.ScatteredSpace (spQCU2ZH6DNYFP)) :=
  have _h350 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := conditionQTKPFTTYH322
  have _h351 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition5KWHXTKJR46D
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factRXP7OFOLLJO6 («conditional_rule.product-scattered» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factUJIOVCBU745F : ¬(ZeroDimensionalSpace (spQCU2ZH6DNYFP)) :=
  have _h354 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := conditionQTKPFTTYH322
  have _h355 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition5KWHXTKJR46D
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factAW6NKRMRU25I («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact47KNMPMPETJA : ¬(ExtremallyDisconnected (spQCU2ZH6DNYFP)) :=
  have _h358 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition5KWHXTKJR46D
  propLogicFMFBO3QBI4TO _ _ Shared00.factMTNAZHGDXLEA («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factTFHH565BLAXF : ¬(TopologyByExample.FSpace (spQCU2ZH6DNYFP)) :=
  have _h361 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := conditionQTKPFTTYH322
  have _h362 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition5KWHXTKJR46D
  propLogicNACS6WE5I6RT _ _ _ Shared00.factDHNFSXN7MKMX («conditional_rule.product-f-space-factors» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factKS24QJ5IUUKB : ¬(∃ o : LinearOrder (spQCU2ZH6DNYFP), @OrderTopology (spQCU2ZH6DNYFP) _ o.toPreorder) :=
  have _h365 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := conditionQTKPFTTYH322
  have _h366 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition5KWHXTKJR46D
  propLogicUDR2UYFCEUGC _ _ _ _ _ Shared00.factBZONAKATQRLH Shared00.fact6DA6N4C2DQ5K («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factM7JMVYYRRCAH : ¬(TopologyByExample.DyadicSpace (spQCU2ZH6DNYFP)) :=
  have _h369 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := conditionQTKPFTTYH322
  have _h370 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition5KWHXTKJR46D
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factQUNFW24RO4ZI («conditional_rule.product-dyadic» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factCA7OB5KFJQY4 : ¬(TopologyByExample.EberleinCompactSpace (spQCU2ZH6DNYFP)) :=
  have _h373 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := conditionQTKPFTTYH322
  have _h374 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition5KWHXTKJR46D
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factK7PRFQM6XFGO («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factNKNNWC2TOFSM : ¬(PreconnectedSpace (spQCU2ZH6DNYFP)) :=
  have _h377 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := conditionQTKPFTTYH322
  have _h378 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition5KWHXTKJR46D
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factCNDEEBMXWIKN («conditional_rule.product-connected» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact6SRLAL3Z7UZ7 : CompactSpace (spQCU2ZH6DNYFP) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factBZONAKATQRLH Shared00.factUHX3CKDXZGQT (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionTDZT5IY3ECRS : Nonempty Circle := by
  have h385 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h385
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionWDZH25TRUVHH : Nonempty (Circle × Circle) := by
  have h386 : Nonempty Circle := conditionTDZT5IY3ECRS
  let : Nonempty Circle := h386
  have h387 : Nonempty Circle := conditionTDZT5IY3ECRS
  let : Nonempty Circle := h387
  have h384 : Nonempty (Circle × Circle) := inferInstance
  exact h384
private theorem factCS2YJX5AWXHD : ¬(Finite (spRVCOFZDRT7CH)) :=
  have _h383 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition5KWHXTKJR46D
  have _h388 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factWEE2DUH4ITTT («conditional_rule.product-finite» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem factIG6BVHZBYT77 : ¬(Countable (spRVCOFZDRT7CH)) :=
  have _h391 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition5KWHXTKJR46D
  have _h392 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factJFYLOFJCH2RW («conditional_rule.product-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem factXY7FK7Y2XW5D : Cardinal.mk (spRVCOFZDRT7CH) ≤ Cardinal.continuum :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factXQT64KS3H5WM Shared00.factKOVPRFOR4KDD (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)) (h1 := h1) (h2 := h2))
private theorem factC7O4ZTGEKUFA : TopologyByExample.WeightAtMostContinuum (spRVCOFZDRT7CH) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.fact26UEWSXVTFQF Shared00.factHHU6G7QOPSUU (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact7JZMCDWRLL37 : ¬(TopologicalSpace.MetrizableSpace (spRVCOFZDRT7CH)) :=
  have _h399 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition5KWHXTKJR46D
  have _h400 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factDFAVH6T74FZ5 («conditional_rule.product-metrizable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem factQJGE4QNNF5TG : ¬(TopologicalSpace.SeparableSpace (spRVCOFZDRT7CH)) :=
  have _h403 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogicFMFBO3QBI4TO _ _ Shared00.factBO75LXCZDR3H («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem factBBA3N7T6ODFC : ¬(∀ S : Set (Set (spRVCOFZDRT7CH)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h406 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogicFMFBO3QBI4TO _ _ Shared00.factPNXELAO5WYXN («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem factVL4Q2AUJPVEL : ¬(FirstCountableTopology (spRVCOFZDRT7CH)) :=
  have _h409 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogicFMFBO3QBI4TO _ _ Shared00.factIFPJB2Z3LQLX («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem factXZFIF77JFIE6 : TopologyByExample.CorsonCompactSpace (spRVCOFZDRT7CH) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factM33S2KCVV6J3 Shared00.fact7FJLRXFWQ66R (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem factDIGAZIQDOMKA : FrechetUrysohnSpace (spRVCOFZDRT7CH) :=
  propLogic2ONNXVYZFURY _ _ factXZFIF77JFIE6 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (spRVCOFZDRT7CH)))
private theorem fact6LRMXUY55EJM : SequentialSpace (spRVCOFZDRT7CH) :=
  propLogicDLH7NPVEMXAW _ _ _ _ _ _ _ _ _ Shared00.fact3AT6M5Q4NR7G Shared00.factV64C2AT5MJKR Shared00.factDOUG2WRTL3ZT Shared00.factA6JNWXPNA5SC («conditional_rule.product-sequential-compact-t2-first-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem factKUYOL6P6EIN6 : TopologyByExample.CountablyTightSpace (spRVCOFZDRT7CH) :=
  propLogicRRGHMM7ITHWL _ _ _ _ _ _ _ Shared00.factUHX3CKDXZGQT Shared00.fact35TTTOQQ5CBK Shared00.fact5WT5PUKGMA66 Shared00.fact5QYCSIQXLGQL («conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact2OWATOB6WMNW : TopologyByExample.RadialSpace (spRVCOFZDRT7CH) :=
  propLogic2ONNXVYZFURY _ _ factDIGAZIQDOMKA (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (spRVCOFZDRT7CH)))
private theorem fact3XDQ5SNDIIOW : SeqCompactSpace (spRVCOFZDRT7CH) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.fact5IGXPOMJMYQC Shared00.fact5BGILKK75WWC (fun _ _ ↦ «conditional_rule.product-sequentially-compact.forward» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact2MLLBSOTAG3I : TopologyByExample.HasNontrivialConvergentSequence (spRVCOFZDRT7CH) :=
  have _h424 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition5KWHXTKJR46D
  have _h425 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogic6MSAPPXFRMD7 _ _ _ Shared00.factTOZJBMCKTLDH («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem factSJCFUVSVNM6F : ¬(TopologyByExample.ContainsBetaNat (spRVCOFZDRT7CH)) :=
  propLogic2LID34P6SCUI _ _ factKUYOL6P6EIN6 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (spRVCOFZDRT7CH)))
private theorem factMA5ZNPF2NGJQ : ¬(PerfectlyNormalSpace (spRVCOFZDRT7CH)) :=
  have _h430 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogicFMFBO3QBI4TO _ _ Shared00.factYZ4FTDVUEHOR («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem factGPPDXQ646Q6S : T2Space (spRVCOFZDRT7CH) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.fact35TTTOQQ5CBK Shared00.factDOUG2WRTL3ZT (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact5FL2F2L4MADX : ¬(CompletelyNormalSpace (spRVCOFZDRT7CH)) :=
  propLogicMDA6VEVDFBBE _ _ _ _ _ _ _ _ _ Shared00.factYZ4FTDVUEHOR Shared00.factW4GWKEEKABAF Shared00.factA6JNWXPNA5SC Shared00.factTKO6SGY7NYV3 («conditional_rule.product-first-countable-not-completely-normal» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem factUGIDG4T7ZD3V : ¬(TopologyByExample.HereditarilyParacompactSpace (spRVCOFZDRT7CH)) :=
  propLogic4UB2S7LKD7V7 _ _ _ factGPPDXQ646Q6S fact5FL2F2L4MADX (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (spRVCOFZDRT7CH)))
private theorem factO3IUGRXEPWXS : ¬(TopologyByExample.HereditarilySeparableSpace (spRVCOFZDRT7CH)) :=
  have _h439 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition5KWHXTKJR46D
  have _h440 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogicAQEP42RROULG _ _ _ Shared00.factYV3JXZBOPG4Z («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem factA5UYBMBEAVCK : ¬(TopologyByExample.ScatteredSpace (spRVCOFZDRT7CH)) :=
  have _h443 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition5KWHXTKJR46D
  have _h444 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factG42R7KV5B3VX («conditional_rule.product-scattered» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem factZ7DDN56JKJKE : ¬(ZeroDimensionalSpace (spRVCOFZDRT7CH)) :=
  have _h447 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition5KWHXTKJR46D
  have _h448 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogicEORSNBC7IGRK _ _ _ Shared00.factS6JBHC3XODHW («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem factAQLYQIRZREBN : ¬(ExtremallyDisconnected (spRVCOFZDRT7CH)) :=
  have _h451 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogicFMFBO3QBI4TO _ _ Shared00.factL2FLUMEBM2TB («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem factBBM7HDMYE6QL : ¬(TopologyByExample.FSpace (spRVCOFZDRT7CH)) :=
  have _h454 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition5KWHXTKJR46D
  have _h455 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogicAQEP42RROULG _ _ _ Shared00.factJGNAH6463LB3 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem factJ37Z76E44DYK : ¬(∃ o : LinearOrder (spRVCOFZDRT7CH), @OrderTopology (spRVCOFZDRT7CH) _ o.toPreorder) :=
  have _h458 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition5KWHXTKJR46D
  have _h459 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogic2MUNLGQSMBXY _ _ _ _ _ Shared00.factUHX3CKDXZGQT Shared00.factULD36UL2A3DN («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem factKOFCGQYZETQV : ¬(TopologyByExample.DyadicSpace (spRVCOFZDRT7CH)) :=
  have _h462 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition5KWHXTKJR46D
  have _h463 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factO7MMJ35N4TRV («conditional_rule.product-dyadic» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact7LTE2RBPVLGH : ¬(TopologyByExample.EberleinCompactSpace (spRVCOFZDRT7CH)) :=
  have _h466 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition5KWHXTKJR46D
  have _h467 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factK7PRFQM6XFGO («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem factVOIUZAWSJ4ES : ¬(PreconnectedSpace (spRVCOFZDRT7CH)) :=
  have _h470 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition5KWHXTKJR46D
  have _h471 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factCNDEEBMXWIKN («conditional_rule.product-connected» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem factDZVX6KQMWFZL : CompactSpace (spRVCOFZDRT7CH) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factUHX3CKDXZGQT Shared00.factV64C2AT5MJKR (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem factGH4YN3272KLB : ¬(Finite (sp5Z26Z4GFORNR)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factKPQNMXQPI4ON («conditional_rule.sum-finite» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factPRUJTSLWG3AB : ¬(Countable (sp5Z26Z4GFORNR)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact7TPOASQWI2FK («conditional_rule.sum-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factG6CZXMONRYED : ¬(Cardinal.mk (sp5Z26Z4GFORNR) ≤ Cardinal.continuum) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factJAUUCSAAW7HR («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact6X4IQWOFBAFO : ¬(TopologyByExample.WeightAtMostContinuum (sp5Z26Z4GFORNR)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factXWYCVWYRWMX5 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factFUAW7TUVE2QR : ¬(TopologicalSpace.MetrizableSpace (sp5Z26Z4GFORNR)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factJ7HHOPYS5DLJ («conditional_rule.sum-metrizable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factQ2OYRSZD7S7D : ¬(TopologicalSpace.SeparableSpace (sp5Z26Z4GFORNR)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factQG6BMXCF7JUF («conditional_rule.sum-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factPDDYXKGXRTQR : ¬(∀ S : Set (Set (sp5Z26Z4GFORNR)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factPTGROHKRHX5E («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factAJJVRZZJC5UV : ¬(FirstCountableTopology (sp5Z26Z4GFORNR)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factOKC7UMYRLBZA («conditional_rule.sum-first-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factYIZYEB7JHZJQ : FrechetUrysohnSpace (sp5Z26Z4GFORNR) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factYDULGU4GFM3X Shared00.factHSIALLMPTG4P («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact6GAU7SN2ZPJX : SequentialSpace (sp5Z26Z4GFORNR) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factQKGXO2KY2NZV Shared00.fact3AT6M5Q4NR7G («conditional_rule.sum-sequential» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factTFRMGYDGLHLH : TopologyByExample.CountablyTightSpace (sp5Z26Z4GFORNR) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact6ZMCNJTUCLQF Shared00.fact5WT5PUKGMA66 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factJIP7ZVOTDQTG : TopologyByExample.RadialSpace (sp5Z26Z4GFORNR) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact3HX56MQAQOA2 Shared00.factYTY6OKMB6ZAX («conditional_rule.sum-radial» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factY42QE4HCMSD5 : SeqCompactSpace (sp5Z26Z4GFORNR) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factNMGHZNL5JFJB Shared00.fact5IGXPOMJMYQC («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factIAFF7VTPJHKY : TopologyByExample.HasNontrivialConvergentSequence (sp5Z26Z4GFORNR) :=
  propLogicVQRFM6QVM4GF _ _ _ Shared00.fact7OQG47BTPYZH («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact656G5FM6T2JI : ¬(TopologyByExample.ContainsBetaNat (sp5Z26Z4GFORNR)) :=
  propLogicJZ4QQWTL2QRT _ _ _ Shared00.factNIPWRXSF7Q33 Shared00.factWQB4N7NTSDOJ («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact6E2OYFHVGXJU : ¬(PerfectlyNormalSpace (sp5Z26Z4GFORNR)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact2FEILW4WWLTP («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factEQB7TTFAZVPJ : TopologyByExample.HereditarilyParacompactSpace (sp5Z26Z4GFORNR) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factGN75ZKUNOEBO Shared00.factEOFKXCTBDSBC («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factDLMV4WNMEDWA : CompletelyNormalSpace (sp5Z26Z4GFORNR) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factXEGG5ADLQP7O Shared00.fact3XEHBRR3G7V6 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact6ZPFBLNR2V4K : ¬(TopologyByExample.HereditarilySeparableSpace (sp5Z26Z4GFORNR)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factBKC3FESAINLV («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact7ZEXXRLMBNOL : ¬(TopologyByExample.ScatteredSpace (sp5Z26Z4GFORNR)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factRXP7OFOLLJO6 («conditional_rule.sum-scattered» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factSKWKNLUZWKSH : ¬(ZeroDimensionalSpace (sp5Z26Z4GFORNR)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factAW6NKRMRU25I («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factQZ4HVOL43LLF : ¬(ExtremallyDisconnected (sp5Z26Z4GFORNR)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factMTNAZHGDXLEA («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact4YG25K2LXXPZ : ¬(TopologyByExample.FSpace (sp5Z26Z4GFORNR)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factDHNFSXN7MKMX («conditional_rule.sum-f-space» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factZ6JG5QA4UFNB : ¬(∃ o : LinearOrder (sp5Z26Z4GFORNR), @OrderTopology (sp5Z26Z4GFORNR) _ o.toPreorder) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ Shared00.factBZONAKATQRLH Shared00.factUHX3CKDXZGQT Shared00.fact6DA6N4C2DQ5K («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factRSUUFUQ5QUU3 : ¬(TopologyByExample.DyadicSpace (sp5Z26Z4GFORNR)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factQUNFW24RO4ZI («conditional_rule.sum-dyadic» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factXBOQ2W5FR35X : ¬(TopologyByExample.EberleinCompactSpace (sp5Z26Z4GFORNR)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factK7PRFQM6XFGO («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factBFATJMPTPFYR : TopologyByExample.CorsonCompactSpace (sp5Z26Z4GFORNR) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact2K5BQJCQYRUR Shared00.factM33S2KCVV6J3 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factF2FSIHHZXDA7 : ¬(PreconnectedSpace (sp5Z26Z4GFORNR)) :=
  have _h530 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := conditionQTKPFTTYH322
  have _h531 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition5KWHXTKJR46D
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factWPDF73MGM2A4 : CompactSpace (sp5Z26Z4GFORNR) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factBZONAKATQRLH Shared00.factUHX3CKDXZGQT («conditional_rule.sum-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factXGF4LGWYXFKY : T2Space (sp5Z26Z4GFORNR) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factG5LSWRJ6WG7V Shared00.fact35TTTOQQ5CBK («conditional_rule.sum-t2» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factBT7Q72SY5QIP : ¬(Finite (spMORFKA4LFMCL)) :=
  have _h538 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h539 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition5KWHXTKJR46D
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factFQKAQDVCYZC7 («conditional_rule.product-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factQJS7L37EZUCW : ¬(Countable (spMORFKA4LFMCL)) :=
  have _h542 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h543 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition5KWHXTKJR46D
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factWH6HOEJ2V4Q6 («conditional_rule.product-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factR4RK6W6ZXXRG : ¬(Cardinal.mk (spMORFKA4LFMCL) ≤ Cardinal.continuum) :=
  have _h546 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h547 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition5KWHXTKJR46D
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factDEBE6IUXNGFQ («conditional_rule.product-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact2SQSB6KMWMER : ¬(TopologyByExample.WeightAtMostContinuum (spMORFKA4LFMCL)) :=
  have _h550 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h551 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition5KWHXTKJR46D
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact6DWMH6SKLV7F («conditional_rule.product-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factC6TJIJTSBVMT : ¬(TopologicalSpace.MetrizableSpace (spMORFKA4LFMCL)) :=
  have _h554 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h555 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition5KWHXTKJR46D
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factPR5S4H7ZNX2D («conditional_rule.product-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factCF6JH7MYUDFA : ¬(TopologicalSpace.SeparableSpace (spMORFKA4LFMCL)) :=
  have _h558 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition5KWHXTKJR46D
  propLogicFMFBO3QBI4TO _ _ Shared00.factER7QJZGDO7KY («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factRWYFICDAEQ3Z : ¬(∀ S : Set (Set (spMORFKA4LFMCL)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h561 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition5KWHXTKJR46D
  propLogicFMFBO3QBI4TO _ _ Shared00.factZVCKO4AFFPXF («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact6YWHSSYGKVM5 : ¬(FirstCountableTopology (spMORFKA4LFMCL)) :=
  have _h564 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition5KWHXTKJR46D
  propLogicFMFBO3QBI4TO _ _ Shared00.factDTVAOUG7MAUL («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factFTICTK6NMPJ7 : TopologyByExample.CorsonCompactSpace (spMORFKA4LFMCL) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factC2LD6EID6CN2 Shared00.factM33S2KCVV6J3 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factUENYNEF32VLT : FrechetUrysohnSpace (spMORFKA4LFMCL) :=
  propLogic2ONNXVYZFURY _ _ factFTICTK6NMPJ7 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (spMORFKA4LFMCL)))
private theorem factBO2Z4BFQCFWE : SequentialSpace (spMORFKA4LFMCL) :=
  propLogic2ONNXVYZFURY _ _ factUENYNEF32VLT (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (spMORFKA4LFMCL)))
private theorem factWHF3CZUOPFXU : TopologyByExample.CountablyTightSpace (spMORFKA4LFMCL) :=
  propLogicQQKEV3KZTFF6 _ _ _ _ _ _ _ Shared00.fact4WJLSJXGPYTC Shared00.factCYRCHJDVSCFT Shared00.factB5EROFDRKRVN Shared00.fact5WT5PUKGMA66 («conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factFOQ4DMNE6IIN : TopologyByExample.RadialSpace (spMORFKA4LFMCL) :=
  propLogic2ONNXVYZFURY _ _ factUENYNEF32VLT (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (spMORFKA4LFMCL)))
private theorem factL7F5YDMO2AQG : SeqCompactSpace (spMORFKA4LFMCL) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factYGZG7QJKMZ7F Shared00.fact5IGXPOMJMYQC (fun _ _ ↦ «conditional_rule.product-sequentially-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factE7GW4CKQJZU6 : TopologyByExample.HasNontrivialConvergentSequence (spMORFKA4LFMCL) :=
  have _h579 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h580 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition5KWHXTKJR46D
  propLogicVQRFM6QVM4GF _ _ _ Shared00.factSRRF2PPWFUPQ («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factBNYPSR4THJ56 : ¬(TopologyByExample.ContainsBetaNat (spMORFKA4LFMCL)) :=
  propLogic2LID34P6SCUI _ _ factWHF3CZUOPFXU (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (spMORFKA4LFMCL)))
private theorem factIVWA6N2ISD7F : ¬(PerfectlyNormalSpace (spMORFKA4LFMCL)) :=
  have _h585 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition5KWHXTKJR46D
  propLogicFMFBO3QBI4TO _ _ Shared00.factEQKV4KHPLLF3 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factTLNUA5Z4CO3X : T2Space (spMORFKA4LFMCL) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factCYRCHJDVSCFT Shared00.fact35TTTOQQ5CBK (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact27NHWIU3TLRC : ¬(CompletelyNormalSpace (spMORFKA4LFMCL)) :=
  propLogicILIYUMPCGUUS _ _ _ _ _ _ _ _ _ Shared00.factEQKV4KHPLLF3 Shared00.factZGBE2VVJVIKB Shared00.factHSIALLMPTG4P Shared00.factW7TYKALBJRUQ («conditional_rule.product-frechet-urysohn-not-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factXWGFINVLKPL7 : ¬(TopologyByExample.HereditarilyParacompactSpace (spMORFKA4LFMCL)) :=
  propLogic4UB2S7LKD7V7 _ _ _ factTLNUA5Z4CO3X fact27NHWIU3TLRC (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (spMORFKA4LFMCL)))
private theorem factHHINH45IZ3M4 : ¬(TopologyByExample.HereditarilySeparableSpace (spMORFKA4LFMCL)) :=
  have _h594 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h595 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition5KWHXTKJR46D
  propLogicNACS6WE5I6RT _ _ _ Shared00.factZHB4VHYFTL2F («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factB66DSTPCJLMI : ¬(TopologyByExample.ScatteredSpace (spMORFKA4LFMCL)) :=
  have _h598 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h599 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition5KWHXTKJR46D
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factG42R7KV5B3VX («conditional_rule.product-scattered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factYJMDH6MQP7U2 : ZeroDimensionalSpace (spMORFKA4LFMCL) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factVNEYAVCNQRSQ Shared00.factXUEG7OMK5XSB (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factERMTL4TR4G4I : ¬(ExtremallyDisconnected (spMORFKA4LFMCL)) :=
  have _h604 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition5KWHXTKJR46D
  propLogicFMFBO3QBI4TO _ _ Shared00.fact4TQE5EMTVIBU («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factODTBDUPSFC3L : ¬(TopologyByExample.FSpace (spMORFKA4LFMCL)) :=
  have _h607 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h608 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition5KWHXTKJR46D
  propLogicNACS6WE5I6RT _ _ _ Shared00.factQJ3OAQK5RQHC («conditional_rule.product-f-space-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factEOAYYW6SA3IV : ¬(∃ o : LinearOrder (spMORFKA4LFMCL), @OrderTopology (spMORFKA4LFMCL) _ o.toPreorder) :=
  have _h611 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h612 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition5KWHXTKJR46D
  propLogicUDR2UYFCEUGC _ _ _ _ _ Shared00.fact4WJLSJXGPYTC Shared00.factZWXI3AVTVBPE («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factXAAG2R6HX6HV : ¬(TopologyByExample.DyadicSpace (spMORFKA4LFMCL)) :=
  have _h615 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h616 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition5KWHXTKJR46D
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factXL5FRITCNBE5 («conditional_rule.product-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factNRGUZJ3LPPVL : ¬(TopologyByExample.EberleinCompactSpace (spMORFKA4LFMCL)) :=
  have _h619 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h620 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition5KWHXTKJR46D
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factK7PRFQM6XFGO («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact5EZM3APTSMRJ : ¬(PreconnectedSpace (spMORFKA4LFMCL)) :=
  have _h623 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h624 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition5KWHXTKJR46D
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factYNUVKO4TE2EY («conditional_rule.product-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factKG4IJAO4MSR3 : CompactSpace (spMORFKA4LFMCL) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.fact4WJLSJXGPYTC Shared00.factUHX3CKDXZGQT (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factHS4WOF6QWLOU : ¬(Finite (spPQWU354DJAE7)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factFQKAQDVCYZC7 («conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factIZHZAEVFKZRV : ¬(Countable (spPQWU354DJAE7)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factWH6HOEJ2V4Q6 («conditional_rule.sum-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factS6SXUYU5M5RZ : ¬(Cardinal.mk (spPQWU354DJAE7) ≤ Cardinal.continuum) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factDEBE6IUXNGFQ («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factDAFBSJDCP3FK : ¬(TopologyByExample.WeightAtMostContinuum (spPQWU354DJAE7)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact6DWMH6SKLV7F («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factCNFYGU7Z6FZL : ¬(TopologicalSpace.MetrizableSpace (spPQWU354DJAE7)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factPR5S4H7ZNX2D («conditional_rule.sum-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factQXDZLU6NMMF5 : ¬(TopologicalSpace.SeparableSpace (spPQWU354DJAE7)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factER7QJZGDO7KY («conditional_rule.sum-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factVWYO2TSHXTA2 : ¬(∀ S : Set (Set (spPQWU354DJAE7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factZVCKO4AFFPXF («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact7BZ4PW2K2MKW : ¬(FirstCountableTopology (spPQWU354DJAE7)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factDTVAOUG7MAUL («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factP6LJEOLRBLMS : FrechetUrysohnSpace (spPQWU354DJAE7) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact2F43EBUMJVVB Shared00.factHSIALLMPTG4P («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factQD5NF2MFXPME : SequentialSpace (spPQWU354DJAE7) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factDCC4QNC222MC Shared00.fact3AT6M5Q4NR7G («conditional_rule.sum-sequential» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factAVXOVCKKFDLJ : TopologyByExample.CountablyTightSpace (spPQWU354DJAE7) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factB5EROFDRKRVN Shared00.fact5WT5PUKGMA66 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factEZFP5R67W3FU : TopologyByExample.RadialSpace (spPQWU354DJAE7) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factDW5VBLM4TWIX Shared00.factYTY6OKMB6ZAX («conditional_rule.sum-radial» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact56RT63FLD25J : SeqCompactSpace (spPQWU354DJAE7) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factYGZG7QJKMZ7F Shared00.fact5IGXPOMJMYQC («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factKP3QICHGI7D2 : TopologyByExample.HasNontrivialConvergentSequence (spPQWU354DJAE7) :=
  propLogicVQRFM6QVM4GF _ _ _ Shared00.factSRRF2PPWFUPQ («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact6WCBLYGNYGC7 : ¬(TopologyByExample.ContainsBetaNat (spPQWU354DJAE7)) :=
  propLogicJZ4QQWTL2QRT _ _ _ Shared00.fact6OWNHUPOCXLM Shared00.factWQB4N7NTSDOJ («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factIBI7YIROOTJV : ¬(PerfectlyNormalSpace (spPQWU354DJAE7)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factEQKV4KHPLLF3 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factGPOCA3WECJ7V : TopologyByExample.HereditarilyParacompactSpace (spPQWU354DJAE7) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factGHTAYTMPYPSB Shared00.factEOFKXCTBDSBC («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact2S3GNL4BGA3U : CompletelyNormalSpace (spPQWU354DJAE7) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factPQHVF2AGLFBD Shared00.fact3XEHBRR3G7V6 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factW5DNDK2EWDPQ : ¬(TopologyByExample.HereditarilySeparableSpace (spPQWU354DJAE7)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factZHB4VHYFTL2F («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact64P2YGWGINJ7 : ¬(TopologyByExample.ScatteredSpace (spPQWU354DJAE7)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factG42R7KV5B3VX («conditional_rule.sum-scattered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factPRJBJDYO44SS : ZeroDimensionalSpace (spPQWU354DJAE7) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factVNEYAVCNQRSQ Shared00.factXUEG7OMK5XSB («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factDZO2AUODA37E : ¬(ExtremallyDisconnected (spPQWU354DJAE7)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact4TQE5EMTVIBU («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factZIICGDN23UR7 : ¬(TopologyByExample.FSpace (spPQWU354DJAE7)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factQJ3OAQK5RQHC («conditional_rule.sum-f-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factSYMSBJ7KXMQ7 : ¬(∃ o : LinearOrder (spPQWU354DJAE7), @OrderTopology (spPQWU354DJAE7) _ o.toPreorder) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ Shared00.fact4WJLSJXGPYTC Shared00.factUHX3CKDXZGQT Shared00.factZWXI3AVTVBPE («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact5377RHAY7CCS : ¬(TopologyByExample.DyadicSpace (spPQWU354DJAE7)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factXL5FRITCNBE5 («conditional_rule.sum-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factQLYX3RPWZQEJ : ¬(TopologyByExample.EberleinCompactSpace (spPQWU354DJAE7)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factK7PRFQM6XFGO («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factLUD2YBCG5DR3 : TopologyByExample.CorsonCompactSpace (spPQWU354DJAE7) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factC2LD6EID6CN2 Shared00.factM33S2KCVV6J3 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factDCWSPWADTZWY : ¬(PreconnectedSpace (spPQWU354DJAE7)) :=
  have _h683 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h684 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition5KWHXTKJR46D
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factXYSSEPGOIDXE : CompactSpace (spPQWU354DJAE7) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact4WJLSJXGPYTC Shared00.factUHX3CKDXZGQT («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factZBCNOVLGVF7M : T2Space (spPQWU354DJAE7) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factCYRCHJDVSCFT Shared00.fact35TTTOQQ5CBK («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factH55364U3WOLH : ¬(SecondCountableTopology (sp6EQTLQMBEFRY)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factVRVS3VZZGT5D («conditional_rule.sum-second-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factVUF3UGVOHKKD : ¬(SecondCountableTopology (spXSOBQ4SDPP23)) :=
  propLogicAHLBXSEGHYIE _ _ factH55364U3WOLH («conditional_rule.uniform-cone-second-countable-reflection» (X := (sp6EQTLQMBEFRY)))
private theorem factWIG6D32YEGJU : ¬(Finite (spXSOBQ4SDPP23)) :=
  propLogicHSOW4744KAQM _ _ factVUF3UGVOHKKD (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (spXSOBQ4SDPP23)))
private theorem factZTVWZJX6JB4C : ¬(TopologicalSpace.SeparableSpace (spXSOBQ4SDPP23)) :=
  propLogicNKU4AAMQSKQG _ _ fact7TBP5UQBMPLX («conditional_rule.uniform-cone-separable» (X := (sp6EQTLQMBEFRY)))
private theorem factOOMCSNT7ZQOW : ¬(Countable (spXSOBQ4SDPP23)) :=
  propLogicHSOW4744KAQM _ _ factZTVWZJX6JB4C (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (spXSOBQ4SDPP23)))
private theorem factO3WJGT67GGNU : ¬(Cardinal.mk (spXSOBQ4SDPP23) ≤ Cardinal.continuum) :=
  propLogicNKU4AAMQSKQG _ _ factKS33HHBINY3H («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (sp6EQTLQMBEFRY)))
private theorem factGTBAAJG4BZR3 : ¬(TopologyByExample.WeightAtMostContinuum (spXSOBQ4SDPP23)) :=
  propLogicNKU4AAMQSKQG _ _ factBP66IKWAOGKK («conditional_rule.uniform-cone-weight-at-most-c» (X := (sp6EQTLQMBEFRY)))
private theorem factR32INHNZKA4B : ¬(TopologicalSpace.MetrizableSpace (spXSOBQ4SDPP23)) :=
  propLogicAHLBXSEGHYIE _ _ factGHZVMELTSD3I («conditional_rule.uniform-cone-metrizable-reflection» (X := (sp6EQTLQMBEFRY)))
private theorem fact4DNEMUVWLQW2 : ¬(∀ S : Set (Set (spXSOBQ4SDPP23)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogicNKU4AAMQSKQG _ _ factGNFJ7WG6LRO5 («conditional_rule.uniform-cone-countable-chain-condition» (X := (sp6EQTLQMBEFRY)))
private theorem factXJJBFE3FY5RW : ¬(FirstCountableTopology (spXSOBQ4SDPP23)) :=
  propLogicNKU4AAMQSKQG _ _ fact7P4S5QO5UNMG («conditional_rule.uniform-cone-first-countable» (X := (sp6EQTLQMBEFRY)))
private theorem factY4BJNMWK3NIR : ¬(FrechetUrysohnSpace (spXSOBQ4SDPP23)) :=
  propLogicAHLBXSEGHYIE _ _ factAE53RUEWAYRH («conditional_rule.uniform-cone-frechet-urysohn-reflection» (X := (sp6EQTLQMBEFRY)))
private theorem fact5YRGZXQ3WFPR : SequentialSpace (spXSOBQ4SDPP23) :=
  propLogic4PMWLDHUWOJX _ _ factWJ3D66LIZVXC («conditional_rule.uniform-cone-sequential» (X := (sp6EQTLQMBEFRY)))
private theorem factJYYIL53TEVLM : TopologyByExample.CountablyTightSpace (spXSOBQ4SDPP23) :=
  propLogicKLL6N4T3N4IC _ _ _ _ factVU4MYCMQDAKT factKZZP4XBB4EDG fact7SXCDLHKK4J4 («conditional_rule.uniform-cone-countable-tightness» (X := (sp6EQTLQMBEFRY)))
private theorem factDV2WGY7R665X : ¬(TopologyByExample.RadialSpace (spXSOBQ4SDPP23)) :=
  propLogicAHLBXSEGHYIE _ _ factDH2HJSRFRYI3 («conditional_rule.uniform-cone-radial-reflection» (X := (sp6EQTLQMBEFRY)))
private theorem factANSZ5KOB37OT : SeqCompactSpace (spXSOBQ4SDPP23) :=
  propLogic4PMWLDHUWOJX _ _ factR4EFEWMA4DC4 («conditional_rule.uniform-cone-sequentially-compact» (X := (sp6EQTLQMBEFRY)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionYJPSUUYXSGEM : Nonempty (sp6EQTLQMBEFRY) := by
  have h722 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := conditionQTKPFTTYH322
  let : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := h722
  have h721 : Nonempty (sp6EQTLQMBEFRY) := inferInstance
  exact h721
private theorem factMGD2XJWQJHER : TopologyByExample.HasNontrivialConvergentSequence (spXSOBQ4SDPP23) :=
  have _h723 : Nonempty (sp6EQTLQMBEFRY) := conditionYJPSUUYXSGEM
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X := (sp6EQTLQMBEFRY)))
private theorem factGE75ITPTDZ4F : ¬(TopologyByExample.ContainsBetaNat (spXSOBQ4SDPP23)) :=
  propLogicNKU4AAMQSKQG _ _ factN6VFVHKHXYK2 («conditional_rule.uniform-cone-contains-beta-nat» (X := (sp6EQTLQMBEFRY)))
private theorem fact6NDPOBVKASO7 : ¬(PerfectlyNormalSpace (spXSOBQ4SDPP23)) :=
  propLogicNKU4AAMQSKQG _ _ factR2APGSFXJLSV («conditional_rule.uniform-cone-perfectly-normal» (X := (sp6EQTLQMBEFRY)))
private theorem factV2B5K6W3GTZR : T2Space (spXSOBQ4SDPP23) :=
  propLogic2ONNXVYZFURY _ _ factKZZP4XBB4EDG (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (sp6EQTLQMBEFRY)))
private theorem factFJB2A42VLNNO : ¬(CompletelyNormalSpace (spXSOBQ4SDPP23)) :=
  propLogicAHLBXSEGHYIE _ _ factTHYI3Y3Q3K6I («conditional_rule.uniform-cone-completely-normal-reflection» (X := (sp6EQTLQMBEFRY)))
private theorem fact6EZ4OGROBBHT : ¬(TopologyByExample.HereditarilyParacompactSpace (spXSOBQ4SDPP23)) :=
  propLogic4UB2S7LKD7V7 _ _ _ factV2B5K6W3GTZR factFJB2A42VLNNO (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (spXSOBQ4SDPP23)))
private theorem fact3KA6DQK4BT4D : ¬(TopologyByExample.HereditarilySeparableSpace (spXSOBQ4SDPP23)) :=
  propLogicNKU4AAMQSKQG _ _ fact3N2QQSI7QDDS («conditional_rule.uniform-cone-hereditarily-separable» (X := (sp6EQTLQMBEFRY)))
private theorem factXDETHHXSZLX7 : ¬(TopologyByExample.ScatteredSpace (spXSOBQ4SDPP23)) :=
  have _h738 : Nonempty (sp6EQTLQMBEFRY) := conditionYJPSUUYXSGEM
  propLogicR6E4PL2BOPDS _ («conditional_rule.uniform-cone-not-scattered» (X := (sp6EQTLQMBEFRY)))
private theorem factU3BRTCNINCT7 : ¬(ZeroDimensionalSpace (spXSOBQ4SDPP23)) :=
  have _h741 : Nonempty (sp6EQTLQMBEFRY) := conditionYJPSUUYXSGEM
  propLogicR6E4PL2BOPDS _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (sp6EQTLQMBEFRY)))
private theorem factPYKCJEY4GLMP : ¬(LocallyConnectedSpace (sp6EQTLQMBEFRY)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factLHRD6ZF7XDX7 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact7Z3ACT24HEHL : ¬(LocallyConnectedSpace (spXSOBQ4SDPP23)) :=
  propLogicAHLBXSEGHYIE _ _ factPYKCJEY4GLMP («conditional_rule.uniform-cone-locally-connected-reflection» (X := (sp6EQTLQMBEFRY)))
private theorem factF55FSUAGQX3W : ¬(ExtremallyDisconnected (spXSOBQ4SDPP23)) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factANSZ5KOB37OT fact7Z3ACT24HEHL (fun _ _ ↦ «conditional_rule.extremally-disconnected-sequentially-compact-implies-locally-connected» (X := (spXSOBQ4SDPP23)))
private theorem factQINRYX5ERIZO : ¬(TopologyByExample.FSpace (spXSOBQ4SDPP23)) :=
  have _h750 : Nonempty (sp6EQTLQMBEFRY) := conditionYJPSUUYXSGEM
  propLogicR6E4PL2BOPDS _ («conditional_rule.uniform-cone-not-f-space» (X := (sp6EQTLQMBEFRY)))
private theorem factQ47PL3Z7R2ZX : ¬(∃ o : LinearOrder (spXSOBQ4SDPP23), @OrderTopology (spXSOBQ4SDPP23) _ o.toPreorder) :=
  propLogicAHLBXSEGHYIE _ _ factLYBZWEJXU57T («conditional_rule.uniform-cone-not-linearly-orderable» (X := (sp6EQTLQMBEFRY)))
private theorem factKHXQWZAUK4BE : ¬(TopologyByExample.DyadicSpace (spXSOBQ4SDPP23)) :=
  propLogicAHLBXSEGHYIE _ _ factM2XYVCIOYUQN («conditional_rule.uniform-cone-dyadic-reflection» (X := (sp6EQTLQMBEFRY)))
private theorem factQIG7667S5U4P : ¬(TopologyByExample.EberleinCompactSpace (spXSOBQ4SDPP23)) :=
  propLogicNKU4AAMQSKQG _ _ fact4NTKXJJLU6FS («conditional_rule.uniform-cone-eberlein-compact» (X := (sp6EQTLQMBEFRY)))
private theorem fact5U54TIQAS3KJ : ¬(TopologyByExample.CorsonCompactSpace (spXSOBQ4SDPP23)) :=
  propLogicNKU4AAMQSKQG _ _ fact32P63AYGDQST («conditional_rule.uniform-cone-corson-compact» (X := (sp6EQTLQMBEFRY)))
private theorem factQOKT452UOJLH : TopologyByExample.PathPreconnectedSpace (spXSOBQ4SDPP23) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.uniform-cone-path-connected» (X := (sp6EQTLQMBEFRY)))
private theorem factQQ6L3MXDMCBV : PreconnectedSpace (spXSOBQ4SDPP23) :=
  propLogicOVQ5B3QYRHE2 _ _ factQOKT452UOJLH (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (spXSOBQ4SDPP23)))
private theorem factCBOJB5QIYHUN : CompactSpace (spXSOBQ4SDPP23) :=
  have _h765 : Nonempty (sp6EQTLQMBEFRY) := conditionYJPSUUYXSGEM
  propLogic2ONNXVYZFURY _ _ factVU4MYCMQDAKT (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (sp6EQTLQMBEFRY)))
private theorem factAJ4HXRRDGXPH : ¬(SecondCountableTopology (spPQWU354DJAE7)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factCE5UAIGJQ7HE («conditional_rule.sum-second-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factT3NRD3JCLPPA : ¬(SecondCountableTopology (spU7KR3F34NJ2S)) :=
  propLogicAHLBXSEGHYIE _ _ factAJ4HXRRDGXPH («conditional_rule.uniform-cone-second-countable-reflection» (X := (spPQWU354DJAE7)))
private theorem factTDN6HTTMOG2R : ¬(Finite (spU7KR3F34NJ2S)) :=
  propLogicHSOW4744KAQM _ _ factT3NRD3JCLPPA (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (spU7KR3F34NJ2S)))
private theorem factWWNB7UYPXZZU : ¬(TopologicalSpace.SeparableSpace (spU7KR3F34NJ2S)) :=
  propLogicNKU4AAMQSKQG _ _ factQXDZLU6NMMF5 («conditional_rule.uniform-cone-separable» (X := (spPQWU354DJAE7)))
private theorem fact7GYBL35ZSD2V : ¬(Countable (spU7KR3F34NJ2S)) :=
  propLogicHSOW4744KAQM _ _ factWWNB7UYPXZZU (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (spU7KR3F34NJ2S)))
private theorem fact3GEZ3MOQ33ZB : ¬(Cardinal.mk (spU7KR3F34NJ2S) ≤ Cardinal.continuum) :=
  propLogicNKU4AAMQSKQG _ _ factS6SXUYU5M5RZ («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (spPQWU354DJAE7)))
private theorem factCWJ6ADQ4LUC3 : ¬(TopologyByExample.WeightAtMostContinuum (spU7KR3F34NJ2S)) :=
  propLogicNKU4AAMQSKQG _ _ factDAFBSJDCP3FK («conditional_rule.uniform-cone-weight-at-most-c» (X := (spPQWU354DJAE7)))
private theorem factJQEHZX63PQYD : ¬(TopologicalSpace.MetrizableSpace (spU7KR3F34NJ2S)) :=
  propLogicAHLBXSEGHYIE _ _ factCNFYGU7Z6FZL («conditional_rule.uniform-cone-metrizable-reflection» (X := (spPQWU354DJAE7)))
private theorem factPMLKHVB45XWF : ¬(∀ S : Set (Set (spU7KR3F34NJ2S)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogicNKU4AAMQSKQG _ _ factVWYO2TSHXTA2 («conditional_rule.uniform-cone-countable-chain-condition» (X := (spPQWU354DJAE7)))
private theorem factVUWWL57ZXDGC : ¬(FirstCountableTopology (spU7KR3F34NJ2S)) :=
  propLogicNKU4AAMQSKQG _ _ fact7BZ4PW2K2MKW («conditional_rule.uniform-cone-first-countable» (X := (spPQWU354DJAE7)))
private theorem factHLFIZUGUTPZW : TopologyByExample.CorsonCompactSpace (spU7KR3F34NJ2S) :=
  propLogic4PMWLDHUWOJX _ _ factLUD2YBCG5DR3 («conditional_rule.uniform-cone-corson-compact» (X := (spPQWU354DJAE7)))
private theorem factPQBEMQLBFRPV : FrechetUrysohnSpace (spU7KR3F34NJ2S) :=
  propLogic2ONNXVYZFURY _ _ factHLFIZUGUTPZW (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (spU7KR3F34NJ2S)))
private theorem factWVQHEEMNKMKB : SequentialSpace (spU7KR3F34NJ2S) :=
  propLogic4PMWLDHUWOJX _ _ factQD5NF2MFXPME («conditional_rule.uniform-cone-sequential» (X := (spPQWU354DJAE7)))
private theorem factV7NILPERNOW6 : TopologyByExample.CountablyTightSpace (spU7KR3F34NJ2S) :=
  propLogicKLL6N4T3N4IC _ _ _ _ factXYSSEPGOIDXE factZBCNOVLGVF7M factAVXOVCKKFDLJ («conditional_rule.uniform-cone-countable-tightness» (X := (spPQWU354DJAE7)))
private theorem factTLUCEGCL3BGQ : TopologyByExample.RadialSpace (spU7KR3F34NJ2S) :=
  propLogic2ONNXVYZFURY _ _ factPQBEMQLBFRPV (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (spU7KR3F34NJ2S)))
private theorem factUVOHSEIK7EYX : SeqCompactSpace (spU7KR3F34NJ2S) :=
  propLogic4PMWLDHUWOJX _ _ fact56RT63FLD25J («conditional_rule.uniform-cone-sequentially-compact» (X := (spPQWU354DJAE7)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition6KAXXJ47DQU6 : Nonempty (spPQWU354DJAE7) := by
  have h801 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  let : Nonempty TopologyByExample.FortTwoToC.Space := h801
  have h800 : Nonempty (spPQWU354DJAE7) := inferInstance
  exact h800
private theorem factYDF5SJEPEAFG : TopologyByExample.HasNontrivialConvergentSequence (spU7KR3F34NJ2S) :=
  have _h802 : Nonempty (spPQWU354DJAE7) := condition6KAXXJ47DQU6
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X := (spPQWU354DJAE7)))
private theorem factTLIVGIUALIW4 : ¬(TopologyByExample.ContainsBetaNat (spU7KR3F34NJ2S)) :=
  propLogicNKU4AAMQSKQG _ _ fact6WCBLYGNYGC7 («conditional_rule.uniform-cone-contains-beta-nat» (X := (spPQWU354DJAE7)))
private theorem factORF3P3JL7PQS : ¬(PerfectlyNormalSpace (spU7KR3F34NJ2S)) :=
  propLogicNKU4AAMQSKQG _ _ factIBI7YIROOTJV («conditional_rule.uniform-cone-perfectly-normal» (X := (spPQWU354DJAE7)))
private theorem factFFNLGAHBLW5G : T2Space (spU7KR3F34NJ2S) :=
  propLogic2ONNXVYZFURY _ _ factZBCNOVLGVF7M (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (spPQWU354DJAE7)))
private theorem factUIDANDD6RB2A : ¬(CompletelyNormalSpace (spU7KR3F34NJ2S)) :=
  propLogicFMFBO3QBI4TO _ _ factIBI7YIROOTJV («conditional_rule.uniform-cone-not-completely-normal» (X := (spPQWU354DJAE7)))
private theorem factPYJBWB7OG3X4 : ¬(TopologyByExample.HereditarilyParacompactSpace (spU7KR3F34NJ2S)) :=
  propLogic4UB2S7LKD7V7 _ _ _ factFFNLGAHBLW5G factUIDANDD6RB2A (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (spU7KR3F34NJ2S)))
private theorem factNMAD4NPTUSC3 : ¬(TopologyByExample.HereditarilySeparableSpace (spU7KR3F34NJ2S)) :=
  propLogicNKU4AAMQSKQG _ _ factW5DNDK2EWDPQ («conditional_rule.uniform-cone-hereditarily-separable» (X := (spPQWU354DJAE7)))
private theorem factTFQJ3V3GBPLX : ¬(TopologyByExample.ScatteredSpace (spU7KR3F34NJ2S)) :=
  have _h817 : Nonempty (spPQWU354DJAE7) := condition6KAXXJ47DQU6
  propLogicR6E4PL2BOPDS _ («conditional_rule.uniform-cone-not-scattered» (X := (spPQWU354DJAE7)))
private theorem fact7N3S5LJEGRCC : ¬(ZeroDimensionalSpace (spU7KR3F34NJ2S)) :=
  have _h820 : Nonempty (spPQWU354DJAE7) := condition6KAXXJ47DQU6
  propLogicR6E4PL2BOPDS _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (spPQWU354DJAE7)))
private theorem factNG7YYXC4SZFN : ¬(TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic4UB2S7LKD7V7 _ _ _ Shared00.factJNCWB67SN4MT Shared00.factY44TPLLBPOZS (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem factT6F2HBYZKRMP : ¬(LocallyPathConnectedSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic7P4VMALEVM6E _ _ _ Shared00.factCYRCHJDVSCFT factNG7YYXC4SZFN (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem factFYQWJJ6FSABE : ¬(LocallyConnectedSpace TopologyByExample.FortTwoToC.Space) :=
  propLogicT6Q6UI2ZKA6R _ _ _ Shared00.factVNEYAVCNQRSQ factT6F2HBYZKRMP (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem factCLDLMBWNVLMJ : ¬(LocallyConnectedSpace (spPQWU354DJAE7)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factFYQWJJ6FSABE («conditional_rule.sum-locally-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem factDVYOIZI36TGF : ¬(LocallyConnectedSpace (spU7KR3F34NJ2S)) :=
  propLogicAHLBXSEGHYIE _ _ factCLDLMBWNVLMJ («conditional_rule.uniform-cone-locally-connected-reflection» (X := (spPQWU354DJAE7)))
private theorem factHMV63QHH57WU : ¬(ExtremallyDisconnected (spU7KR3F34NJ2S)) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factUVOHSEIK7EYX factDVYOIZI36TGF (fun _ _ ↦ «conditional_rule.extremally-disconnected-sequentially-compact-implies-locally-connected» (X := (spU7KR3F34NJ2S)))
private theorem factNQ4RZX3AXZTN : ¬(TopologyByExample.FSpace (spU7KR3F34NJ2S)) :=
  have _h835 : Nonempty (spPQWU354DJAE7) := condition6KAXXJ47DQU6
  propLogicR6E4PL2BOPDS _ («conditional_rule.uniform-cone-not-f-space» (X := (spPQWU354DJAE7)))
private theorem factIB72S3ZJAPNN : ¬(∃ o : LinearOrder (spU7KR3F34NJ2S), @OrderTopology (spU7KR3F34NJ2S) _ o.toPreorder) :=
  propLogicAHLBXSEGHYIE _ _ factHS4WOF6QWLOU («conditional_rule.uniform-cone-not-linearly-orderable» (X := (spPQWU354DJAE7)))
private theorem factWSF27SIC4TYD : ¬(TopologyByExample.DyadicSpace (spU7KR3F34NJ2S)) :=
  propLogicAHLBXSEGHYIE _ _ fact5377RHAY7CCS («conditional_rule.uniform-cone-dyadic-reflection» (X := (spPQWU354DJAE7)))
private theorem factJKSJMGOCVOV5 : ¬(TopologyByExample.EberleinCompactSpace (spU7KR3F34NJ2S)) :=
  propLogicNKU4AAMQSKQG _ _ factQLYX3RPWZQEJ («conditional_rule.uniform-cone-eberlein-compact» (X := (spPQWU354DJAE7)))
private theorem factLQFEYJZTIMDX : TopologyByExample.PathPreconnectedSpace (spU7KR3F34NJ2S) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.uniform-cone-path-connected» (X := (spPQWU354DJAE7)))
private theorem factEMGUMZZXPQWN : PreconnectedSpace (spU7KR3F34NJ2S) :=
  propLogicOVQ5B3QYRHE2 _ _ factLQFEYJZTIMDX (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (spU7KR3F34NJ2S)))
private theorem factN57RBO5LSD2B : CompactSpace (spU7KR3F34NJ2S) :=
  have _h848 : Nonempty (spPQWU354DJAE7) := condition6KAXXJ47DQU6
  propLogic2ONNXVYZFURY _ _ factXYSSEPGOIDXE (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (spPQWU354DJAE7)))
-- 0000000001101100000000000000: sum(compact-supercontinuum-star, franklin-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness4 : (¬(Finite ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(Countable ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (SequentialSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (SeqCompactSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)), @OrderTopology ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) := ⟨factLYBZWEJXU57T, factBVIIEPKYMC6Z, factKS33HHBINY3H, factBP66IKWAOGKK, factGHZVMELTSD3I, fact7TBP5UQBMPLX, factGNFJ7WG6LRO5, fact7P4S5QO5UNMG, factAE53RUEWAYRH, factWJ3D66LIZVXC, fact7SXCDLHKK4J4, factDH2HJSRFRYI3, factR4EFEWMA4DC4, factTB44MFJWRBAK, factN6VFVHKHXYK2, factR2APGSFXJLSV, fact5Y76YYZ3VL5M, factTHYI3Y3Q3K6I, fact3N2QQSI7QDDS, factQOMQ5UXGEA4Y, factEQEJRFRTVROZ, factDT45GXPFPVBS, fact6V2LMQMD3KWJ, factAF5JEN32ELFQ, factM2XYVCIOYUQN, fact4NTKXJJLU6FS, fact32P63AYGDQST, factF64GLRGAQ26Z⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises4 : Core.studyRow ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)) = (fun i ↦ (13824 : Nat).testBit i.val) :=
  Core.mk_realises 13824 (dec_false factLYBZWEJXU57T) (dec_false factBVIIEPKYMC6Z) (dec_false factKS33HHBINY3H) (dec_false factBP66IKWAOGKK) (dec_false factGHZVMELTSD3I) (dec_false fact7TBP5UQBMPLX) (dec_false factGNFJ7WG6LRO5) (dec_false fact7P4S5QO5UNMG) (dec_false factAE53RUEWAYRH) (dec_true factWJ3D66LIZVXC) (dec_true fact7SXCDLHKK4J4) (dec_false factDH2HJSRFRYI3) (dec_true factR4EFEWMA4DC4) (dec_true factTB44MFJWRBAK) (dec_false factN6VFVHKHXYK2) (dec_false factR2APGSFXJLSV) (dec_false fact5Y76YYZ3VL5M) (dec_false factTHYI3Y3Q3K6I) (dec_false fact3N2QQSI7QDDS) (dec_false factQOMQ5UXGEA4Y) (dec_false factEQEJRFRTVROZ) (dec_false factDT45GXPFPVBS) (dec_false fact6V2LMQMD3KWJ) (dec_false factAF5JEN32ELFQ) (dec_false factM2XYVCIOYUQN) (dec_false fact4NTKXJJLU6FS) (dec_false fact32P63AYGDQST) (dec_false factF64GLRGAQ26Z)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow4 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (13824 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, ⟨factVU4MYCMQDAKT, factKZZP4XBB4EDG⟩, realises4⟩
-- 0000000001101100000010000000: sum(product(alexandroff-duplicate-cantor, franklin-compact), fort-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness33 : (¬(Finite (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Countable (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Cardinal.mk (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∀ S : Set (Set (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(FrechetUrysohnSpace (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (SequentialSpace (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.CountablyTightSpace (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.RadialSpace (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (SeqCompactSpace (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(PerfectlyNormalSpace (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(CompletelyNormalSpace (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (ZeroDimensionalSpace (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(ExtremallyDisconnected (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.FSpace (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∃ o : LinearOrder (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)), @OrderTopology (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(PreconnectedSpace (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) := ⟨factA65C3S5FPIVK, factEMKUPPQKEJXO, fact6N3KMGH7XNX5, factIVKSQBO2IMFW, factD7URFMXMHX4B, factNGU3UNKQJTU3, factJWUKTRPCGBRM, factJYMB525RAJZ5, fact72OHZSJP3WFD, factGFMHI7L7N35J, factK64FPLG7GQ74, fact5YAMAKLRE5M7, fact6AWUANNNCUHD, factBCDTRMUXUXF4, factWFGQTXJ3PVUW, factNXCAK7LIAW4Q, factTPFKQKKO5OUL, factDGU2I5NITHZV, factKD3DPOAO4L6W, factYGHLUTSZFYMT, factLLS2W5HCVFEP, factFHFCDEAOW77V, fact5N7CL7FA3OVN, factMJYCNQCZ3N2X, factJBZSVF4COCC4, factKNFDPJEC3PKR, fact46PSEOZ2YQF2, factSLEAIVWWIQGT⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises33 : Core.studyRow (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)) = (fun i ↦ (1062400 : Nat).testBit i.val) :=
  Core.mk_realises 1062400 (dec_false factA65C3S5FPIVK) (dec_false factEMKUPPQKEJXO) (dec_false fact6N3KMGH7XNX5) (dec_false factIVKSQBO2IMFW) (dec_false factD7URFMXMHX4B) (dec_false factNGU3UNKQJTU3) (dec_false factJWUKTRPCGBRM) (dec_false factJYMB525RAJZ5) (dec_false fact72OHZSJP3WFD) (dec_true factGFMHI7L7N35J) (dec_true factK64FPLG7GQ74) (dec_false fact5YAMAKLRE5M7) (dec_true fact6AWUANNNCUHD) (dec_true factBCDTRMUXUXF4) (dec_false factWFGQTXJ3PVUW) (dec_false factNXCAK7LIAW4Q) (dec_false factTPFKQKKO5OUL) (dec_false factDGU2I5NITHZV) (dec_false factKD3DPOAO4L6W) (dec_false factYGHLUTSZFYMT) (dec_true factLLS2W5HCVFEP) (dec_false factFHFCDEAOW77V) (dec_false fact5N7CL7FA3OVN) (dec_false factMJYCNQCZ3N2X) (dec_false factJBZSVF4COCC4) (dec_false factKNFDPJEC3PKR) (dec_false fact46PSEOZ2YQF2) (dec_false factSLEAIVWWIQGT)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow33 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062400 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)), inferInstance, ⟨factGCAJCXXKHRWT, factLKYSYWRKO7N6⟩, realises33⟩
-- 0011000001101100000010000000: product(alexandroff-duplicate-cantor, franklin-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness34 : (¬(Finite ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(Countable ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (Cardinal.mk ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (SequentialSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (SeqCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)), @OrderTopology ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) := ⟨fact2GDCGCG26DEM, factPEWSMKNYA4AT, factSFHST5TAJFAR, factZRTMRTZ7TPTD, factVG7F6UTIFDUZ, factD7XMEIIR35RP, factP5NQWGIBWZWI, factSU2FTICMNQNQ, factAWNRNZLLKKAF, fact3VL2PLXSLWZI, factZQTPX7HJPBR4, factUM5RUTUOOFE4, factWEXCYJMWUH5B, fact7YJXIN376YUN, factY6BXGOR4Q6XR, factACVQW7VVQO5L, factSPOZZSJMTOQT, factZQTGWZLJ27A2, factTV7DE5UTS6Q7, factWCUO7QPCAILD, factQHWWTG6B4JMR, factXNJEK5JYZG4H, factQMBYMZHPZX5N, factWSMK6JSS3FRZ, factHR25KEZKY7JV, factMHLUUXSRM6WW, factGJ6VMNG4374X, factQ54MI7DHLUKO⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises34 : Core.studyRow ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) = (fun i ↦ (1062412 : Nat).testBit i.val) :=
  Core.mk_realises 1062412 (dec_false fact2GDCGCG26DEM) (dec_false factPEWSMKNYA4AT) (dec_true factSFHST5TAJFAR) (dec_true factZRTMRTZ7TPTD) (dec_false factVG7F6UTIFDUZ) (dec_false factD7XMEIIR35RP) (dec_false factP5NQWGIBWZWI) (dec_false factSU2FTICMNQNQ) (dec_false factAWNRNZLLKKAF) (dec_true fact3VL2PLXSLWZI) (dec_true factZQTPX7HJPBR4) (dec_false factUM5RUTUOOFE4) (dec_true factWEXCYJMWUH5B) (dec_true fact7YJXIN376YUN) (dec_false factY6BXGOR4Q6XR) (dec_false factACVQW7VVQO5L) (dec_false factSPOZZSJMTOQT) (dec_false factZQTGWZLJ27A2) (dec_false factTV7DE5UTS6Q7) (dec_false factWCUO7QPCAILD) (dec_true factQHWWTG6B4JMR) (dec_false factXNJEK5JYZG4H) (dec_false factQMBYMZHPZX5N) (dec_false factWSMK6JSS3FRZ) (dec_false factHR25KEZKY7JV) (dec_false factMHLUUXSRM6WW) (dec_false factGJ6VMNG4374X) (dec_false factQ54MI7DHLUKO)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow34 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062412 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)), inferInstance, ⟨factAU22DML5OUJT, fact5N4W4VL4QFPX⟩, realises34⟩
-- 0000000001101100000110000000: sum(fort-two-to-c, franklin-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness63 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (SequentialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) := ⟨factMQGBR5SU4AYO, factVIDAEK4GTBA6, factRNLPKWWVWKQI, factZGGAVYIEHCMJ, factK2HDYRXQMEZG, factXNNUFH3JXVU3, factEEJHZH7YSQEF, fact7HSG7W7CYFYT, factHPIP6R7QA2KE, factYISWXOJJBAVU, factA4DX3DXKJAEC, factLNOADLYYQZ5G, fact25RDT6UIKV4P, fact6IPVQOVJVBI5, factPFQVFMDKO7XM, factQZZXCZGIDU73, factDG77ZRU54SMQ, factYHJFZAIFQVO2, factBIYNRRMQUJML, factSFU2HWEGCZ2D, factDFMR4IJWZTQC, factWDOB5SPSFSR7, fact6LGNJGZZWDVP, factHNWNZFGS26ND, factMUKT3F7EH6Y7, factRVJOCXLEOHKO, factZM43M4UHR37V, factOOUD5RQVAVYF⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises63 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)) = (fun i ↦ (1586688 : Nat).testBit i.val) :=
  Core.mk_realises 1586688 (dec_false factMQGBR5SU4AYO) (dec_false factVIDAEK4GTBA6) (dec_false factRNLPKWWVWKQI) (dec_false factZGGAVYIEHCMJ) (dec_false factK2HDYRXQMEZG) (dec_false factXNNUFH3JXVU3) (dec_false factEEJHZH7YSQEF) (dec_false fact7HSG7W7CYFYT) (dec_false factHPIP6R7QA2KE) (dec_true factYISWXOJJBAVU) (dec_true factA4DX3DXKJAEC) (dec_false factLNOADLYYQZ5G) (dec_true fact25RDT6UIKV4P) (dec_true fact6IPVQOVJVBI5) (dec_false factPFQVFMDKO7XM) (dec_false factQZZXCZGIDU73) (dec_false factDG77ZRU54SMQ) (dec_false factYHJFZAIFQVO2) (dec_false factBIYNRRMQUJML) (dec_true factSFU2HWEGCZ2D) (dec_true factDFMR4IJWZTQC) (dec_false factWDOB5SPSFSR7) (dec_false fact6LGNJGZZWDVP) (dec_false factHNWNZFGS26ND) (dec_false factMUKT3F7EH6Y7) (dec_false factRVJOCXLEOHKO) (dec_false factZM43M4UHR37V) (dec_false factOOUD5RQVAVYF)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow63 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1586688 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, ⟨factS3NEOVJWZ2ZU, factXANWDLJL4GF2⟩, realises63⟩
-- 0000000011111100000000000010: product(compact-supercontinuum-star, todorcevic-corson-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness97 : (¬(Finite ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(Countable ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SequentialSpace ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SeqCompactSpace ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)), @OrderTopology ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) := ⟨factSK7MD4PMPR5N, factRB3IG3WLLIG6, factHUOMWT5RWCBL, factQB254QWNZUVP, factWG5K3DDPKERO, factAZMPLFPJF4CU, factN2NRRS23XHY6, factQBEY4ZLBNWKQ, factUY2DSQGJBY5G, factSRE3IGQQ5ZPF, factD6534UQ3EM22, factV45G65MZMKEW, factL3OXKDYUPZOT, factN5UF4MWXOMT4, factPGJZNWNWZJJO, factJUTTUDMTGAXH, fact7CDSHIO3TRVX, factB2ZXAVE3I2JD, factMEGGOMJUDAB2, fact6SOJNJOXTTVP, factUJIOVCBU745F, fact47KNMPMPETJA, factTFHH565BLAXF, factKS24QJ5IUUKB, factM7JMVYYRRCAH, factCA7OB5KFJQY4, factN5D6XZF66DGC, factNKNNWC2TOFSM⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises97 : Core.studyRow ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)) = (fun i ↦ (67124992 : Nat).testBit i.val) :=
  Core.mk_realises 67124992 (dec_false factSK7MD4PMPR5N) (dec_false factRB3IG3WLLIG6) (dec_false factHUOMWT5RWCBL) (dec_false factQB254QWNZUVP) (dec_false factWG5K3DDPKERO) (dec_false factAZMPLFPJF4CU) (dec_false factN2NRRS23XHY6) (dec_false factQBEY4ZLBNWKQ) (dec_true factUY2DSQGJBY5G) (dec_true factSRE3IGQQ5ZPF) (dec_true factD6534UQ3EM22) (dec_true factV45G65MZMKEW) (dec_true factL3OXKDYUPZOT) (dec_true factN5UF4MWXOMT4) (dec_false factPGJZNWNWZJJO) (dec_false factJUTTUDMTGAXH) (dec_false fact7CDSHIO3TRVX) (dec_false factB2ZXAVE3I2JD) (dec_false factMEGGOMJUDAB2) (dec_false fact6SOJNJOXTTVP) (dec_false factUJIOVCBU745F) (dec_false fact47KNMPMPETJA) (dec_false factTFHH565BLAXF) (dec_false factKS24QJ5IUUKB) (dec_false factM7JMVYYRRCAH) (dec_false factCA7OB5KFJQY4) (dec_true factN5D6XZF66DGC) (dec_false factNKNNWC2TOFSM)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow97 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (67124992 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)), inferInstance, ⟨fact6SRLAL3Z7UZ7, factZEMP7NEEJ2NQ⟩, realises97⟩
-- 0011000011111100000000000010: product(todorcevic-corson-compact, torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness98 : (¬(Finite ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(Countable ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (Cardinal.mk ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle))) ∧ (SequentialSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle))) ∧ (SeqCompactSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)), @OrderTopology ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle))) ∧ (¬(PreconnectedSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) := ⟨factCS2YJX5AWXHD, factIG6BVHZBYT77, factXY7FK7Y2XW5D, factC7O4ZTGEKUFA, fact7JZMCDWRLL37, factQJGE4QNNF5TG, factBBA3N7T6ODFC, factVL4Q2AUJPVEL, factDIGAZIQDOMKA, fact6LRMXUY55EJM, factKUYOL6P6EIN6, fact2OWATOB6WMNW, fact3XDQ5SNDIIOW, fact2MLLBSOTAG3I, factSJCFUVSVNM6F, factMA5ZNPF2NGJQ, factUGIDG4T7ZD3V, fact5FL2F2L4MADX, factO3IUGRXEPWXS, factA5UYBMBEAVCK, factZ7DDN56JKJKE, factAQLYQIRZREBN, factBBM7HDMYE6QL, factJ37Z76E44DYK, factKOFCGQYZETQV, fact7LTE2RBPVLGH, factXZFIF77JFIE6, factVOIUZAWSJ4ES⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises98 : Core.studyRow ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)) = (fun i ↦ (67125004 : Nat).testBit i.val) :=
  Core.mk_realises 67125004 (dec_false factCS2YJX5AWXHD) (dec_false factIG6BVHZBYT77) (dec_true factXY7FK7Y2XW5D) (dec_true factC7O4ZTGEKUFA) (dec_false fact7JZMCDWRLL37) (dec_false factQJGE4QNNF5TG) (dec_false factBBA3N7T6ODFC) (dec_false factVL4Q2AUJPVEL) (dec_true factDIGAZIQDOMKA) (dec_true fact6LRMXUY55EJM) (dec_true factKUYOL6P6EIN6) (dec_true fact2OWATOB6WMNW) (dec_true fact3XDQ5SNDIIOW) (dec_true fact2MLLBSOTAG3I) (dec_false factSJCFUVSVNM6F) (dec_false factMA5ZNPF2NGJQ) (dec_false factUGIDG4T7ZD3V) (dec_false fact5FL2F2L4MADX) (dec_false factO3IUGRXEPWXS) (dec_false factA5UYBMBEAVCK) (dec_false factZ7DDN56JKJKE) (dec_false factAQLYQIRZREBN) (dec_false factBBM7HDMYE6QL) (dec_false factJ37Z76E44DYK) (dec_false factKOFCGQYZETQV) (dec_false fact7LTE2RBPVLGH) (dec_true factXZFIF77JFIE6) (dec_false factVOIUZAWSJ4ES)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow98 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (67125004 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)), inferInstance, ⟨factDZVX6KQMWFZL, factGPPDXQ646Q6S⟩, realises98⟩
-- 0000000011111100110000000010: sum(compact-supercontinuum-star, todorcevic-corson-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness100 : (¬(Finite ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(Countable ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SequentialSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SeqCompactSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (CompletelyNormalSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)), @OrderTopology ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) := ⟨factGH4YN3272KLB, factPRUJTSLWG3AB, factG6CZXMONRYED, fact6X4IQWOFBAFO, factFUAW7TUVE2QR, factQ2OYRSZD7S7D, factPDDYXKGXRTQR, factAJJVRZZJC5UV, factYIZYEB7JHZJQ, fact6GAU7SN2ZPJX, factTFRMGYDGLHLH, factJIP7ZVOTDQTG, factY42QE4HCMSD5, factIAFF7VTPJHKY, fact656G5FM6T2JI, fact6E2OYFHVGXJU, factEQB7TTFAZVPJ, factDLMV4WNMEDWA, fact6ZPFBLNR2V4K, fact7ZEXXRLMBNOL, factSKWKNLUZWKSH, factQZ4HVOL43LLF, fact4YG25K2LXXPZ, factZ6JG5QA4UFNB, factRSUUFUQ5QUU3, factXBOQ2W5FR35X, factBFATJMPTPFYR, factF2FSIHHZXDA7⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises100 : Core.studyRow ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) = (fun i ↦ (67321600 : Nat).testBit i.val) :=
  Core.mk_realises 67321600 (dec_false factGH4YN3272KLB) (dec_false factPRUJTSLWG3AB) (dec_false factG6CZXMONRYED) (dec_false fact6X4IQWOFBAFO) (dec_false factFUAW7TUVE2QR) (dec_false factQ2OYRSZD7S7D) (dec_false factPDDYXKGXRTQR) (dec_false factAJJVRZZJC5UV) (dec_true factYIZYEB7JHZJQ) (dec_true fact6GAU7SN2ZPJX) (dec_true factTFRMGYDGLHLH) (dec_true factJIP7ZVOTDQTG) (dec_true factY42QE4HCMSD5) (dec_true factIAFF7VTPJHKY) (dec_false fact656G5FM6T2JI) (dec_false fact6E2OYFHVGXJU) (dec_true factEQB7TTFAZVPJ) (dec_true factDLMV4WNMEDWA) (dec_false fact6ZPFBLNR2V4K) (dec_false fact7ZEXXRLMBNOL) (dec_false factSKWKNLUZWKSH) (dec_false factQZ4HVOL43LLF) (dec_false fact4YG25K2LXXPZ) (dec_false factZ6JG5QA4UFNB) (dec_false factRSUUFUQ5QUU3) (dec_false factXBOQ2W5FR35X) (dec_true factBFATJMPTPFYR) (dec_false factF2FSIHHZXDA7)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow100 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (67321600 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)), inferInstance, ⟨factWPDF73MGM2A4, factXGF4LGWYXFKY⟩, realises100⟩
-- 0000000011111100000010000010: product(fort-two-to-c, todorcevic-corson-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness103 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SequentialSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) := ⟨factBT7Q72SY5QIP, factQJS7L37EZUCW, factR4RK6W6ZXXRG, fact2SQSB6KMWMER, factC6TJIJTSBVMT, factCF6JH7MYUDFA, factRWYFICDAEQ3Z, fact6YWHSSYGKVM5, factUENYNEF32VLT, factBO2Z4BFQCFWE, factWHF3CZUOPFXU, factFOQ4DMNE6IIN, factL7F5YDMO2AQG, factE7GW4CKQJZU6, factBNYPSR4THJ56, factIVWA6N2ISD7F, factXWGFINVLKPL7, fact27NHWIU3TLRC, factHHINH45IZ3M4, factB66DSTPCJLMI, factYJMDH6MQP7U2, factERMTL4TR4G4I, factODTBDUPSFC3L, factEOAYYW6SA3IV, factXAAG2R6HX6HV, factNRGUZJ3LPPVL, factFTICTK6NMPJ7, fact5EZM3APTSMRJ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises103 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)) = (fun i ↦ (68173568 : Nat).testBit i.val) :=
  Core.mk_realises 68173568 (dec_false factBT7Q72SY5QIP) (dec_false factQJS7L37EZUCW) (dec_false factR4RK6W6ZXXRG) (dec_false fact2SQSB6KMWMER) (dec_false factC6TJIJTSBVMT) (dec_false factCF6JH7MYUDFA) (dec_false factRWYFICDAEQ3Z) (dec_false fact6YWHSSYGKVM5) (dec_true factUENYNEF32VLT) (dec_true factBO2Z4BFQCFWE) (dec_true factWHF3CZUOPFXU) (dec_true factFOQ4DMNE6IIN) (dec_true factL7F5YDMO2AQG) (dec_true factE7GW4CKQJZU6) (dec_false factBNYPSR4THJ56) (dec_false factIVWA6N2ISD7F) (dec_false factXWGFINVLKPL7) (dec_false fact27NHWIU3TLRC) (dec_false factHHINH45IZ3M4) (dec_false factB66DSTPCJLMI) (dec_true factYJMDH6MQP7U2) (dec_false factERMTL4TR4G4I) (dec_false factODTBDUPSFC3L) (dec_false factEOAYYW6SA3IV) (dec_false factXAAG2R6HX6HV) (dec_false factNRGUZJ3LPPVL) (dec_true factFTICTK6NMPJ7) (dec_false fact5EZM3APTSMRJ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow103 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (68173568 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)), inferInstance, ⟨factKG4IJAO4MSR3, factTLNUA5Z4CO3X⟩, realises103⟩
-- 0000000011111100110010000010: sum(fort-two-to-c, todorcevic-corson-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness106 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SequentialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) := ⟨factHS4WOF6QWLOU, factIZHZAEVFKZRV, factS6SXUYU5M5RZ, factDAFBSJDCP3FK, factCNFYGU7Z6FZL, factQXDZLU6NMMF5, factVWYO2TSHXTA2, fact7BZ4PW2K2MKW, factP6LJEOLRBLMS, factQD5NF2MFXPME, factAVXOVCKKFDLJ, factEZFP5R67W3FU, fact56RT63FLD25J, factKP3QICHGI7D2, fact6WCBLYGNYGC7, factIBI7YIROOTJV, factGPOCA3WECJ7V, fact2S3GNL4BGA3U, factW5DNDK2EWDPQ, fact64P2YGWGINJ7, factPRJBJDYO44SS, factDZO2AUODA37E, factZIICGDN23UR7, factSYMSBJ7KXMQ7, fact5377RHAY7CCS, factQLYX3RPWZQEJ, factLUD2YBCG5DR3, factDCWSPWADTZWY⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises106 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) = (fun i ↦ (68370176 : Nat).testBit i.val) :=
  Core.mk_realises 68370176 (dec_false factHS4WOF6QWLOU) (dec_false factIZHZAEVFKZRV) (dec_false factS6SXUYU5M5RZ) (dec_false factDAFBSJDCP3FK) (dec_false factCNFYGU7Z6FZL) (dec_false factQXDZLU6NMMF5) (dec_false factVWYO2TSHXTA2) (dec_false fact7BZ4PW2K2MKW) (dec_true factP6LJEOLRBLMS) (dec_true factQD5NF2MFXPME) (dec_true factAVXOVCKKFDLJ) (dec_true factEZFP5R67W3FU) (dec_true fact56RT63FLD25J) (dec_true factKP3QICHGI7D2) (dec_false fact6WCBLYGNYGC7) (dec_false factIBI7YIROOTJV) (dec_true factGPOCA3WECJ7V) (dec_true fact2S3GNL4BGA3U) (dec_false factW5DNDK2EWDPQ) (dec_false fact64P2YGWGINJ7) (dec_true factPRJBJDYO44SS) (dec_false factDZO2AUODA37E) (dec_false factZIICGDN23UR7) (dec_false factSYMSBJ7KXMQ7) (dec_false fact5377RHAY7CCS) (dec_false factQLYX3RPWZQEJ) (dec_true factLUD2YBCG5DR3) (dec_false factDCWSPWADTZWY)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow106 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (68370176 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)), inferInstance, ⟨factXYSSEPGOIDXE, factZBCNOVLGVF7M⟩, realises106⟩
-- 0000000001101100000000000001: uniform-cone(sum(compact-supercontinuum-star, franklin-compact))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness134 : (¬(Finite (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(Countable (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(Cardinal.mk (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(∀ S : Set (Set (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (SequentialSpace (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.RadialSpace (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))), @OrderTopology (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) := ⟨factWIG6D32YEGJU, factOOMCSNT7ZQOW, factO3WJGT67GGNU, factGTBAAJG4BZR3, factR32INHNZKA4B, factZTVWZJX6JB4C, fact4DNEMUVWLQW2, factXJJBFE3FY5RW, factY4BJNMWK3NIR, fact5YRGZXQ3WFPR, factJYYIL53TEVLM, factDV2WGY7R665X, factANSZ5KOB37OT, factMGD2XJWQJHER, factGE75ITPTDZ4F, fact6NDPOBVKASO7, fact6EZ4OGROBBHT, factFJB2A42VLNNO, fact3KA6DQK4BT4D, factXDETHHXSZLX7, factU3BRTCNINCT7, factF55FSUAGQX3W, factQINRYX5ERIZO, factQ47PL3Z7R2ZX, factKHXQWZAUK4BE, factQIG7667S5U4P, fact5U54TIQAS3KJ, factQQ6L3MXDMCBV⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises134 : Core.studyRow (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))) = (fun i ↦ (134231552 : Nat).testBit i.val) :=
  Core.mk_realises 134231552 (dec_false factWIG6D32YEGJU) (dec_false factOOMCSNT7ZQOW) (dec_false factO3WJGT67GGNU) (dec_false factGTBAAJG4BZR3) (dec_false factR32INHNZKA4B) (dec_false factZTVWZJX6JB4C) (dec_false fact4DNEMUVWLQW2) (dec_false factXJJBFE3FY5RW) (dec_false factY4BJNMWK3NIR) (dec_true fact5YRGZXQ3WFPR) (dec_true factJYYIL53TEVLM) (dec_false factDV2WGY7R665X) (dec_true factANSZ5KOB37OT) (dec_true factMGD2XJWQJHER) (dec_false factGE75ITPTDZ4F) (dec_false fact6NDPOBVKASO7) (dec_false fact6EZ4OGROBBHT) (dec_false factFJB2A42VLNNO) (dec_false fact3KA6DQK4BT4D) (dec_false factXDETHHXSZLX7) (dec_false factU3BRTCNINCT7) (dec_false factF55FSUAGQX3W) (dec_false factQINRYX5ERIZO) (dec_false factQ47PL3Z7R2ZX) (dec_false factKHXQWZAUK4BE) (dec_false factQIG7667S5U4P) (dec_false fact5U54TIQAS3KJ) (dec_true factQQ6L3MXDMCBV)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow134 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134231552 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))), inferInstance, ⟨factCBOJB5QIYHUN, factV2B5K6W3GTZR⟩, realises134⟩
-- 0000000011111100000000000011: uniform-cone(sum(fort-two-to-c, todorcevic-corson-compact))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness167 : (¬(Finite (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(Countable (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(Cardinal.mk (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(∀ S : Set (Set (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (FrechetUrysohnSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (SequentialSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))), @OrderTopology (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) := ⟨factTDN6HTTMOG2R, fact7GYBL35ZSD2V, fact3GEZ3MOQ33ZB, factCWJ6ADQ4LUC3, factJQEHZX63PQYD, factWWNB7UYPXZZU, factPMLKHVB45XWF, factVUWWL57ZXDGC, factPQBEMQLBFRPV, factWVQHEEMNKMKB, factV7NILPERNOW6, factTLUCEGCL3BGQ, factUVOHSEIK7EYX, factYDF5SJEPEAFG, factTLIVGIUALIW4, factORF3P3JL7PQS, factPYJBWB7OG3X4, factUIDANDD6RB2A, factNMAD4NPTUSC3, factTFQJ3V3GBPLX, fact7N3S5LJEGRCC, factHMV63QHH57WU, factNQ4RZX3AXZTN, factIB72S3ZJAPNN, factWSF27SIC4TYD, factJKSJMGOCVOV5, factHLFIZUGUTPZW, factEMGUMZZXPQWN⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises167 : Core.studyRow (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) = (fun i ↦ (201342720 : Nat).testBit i.val) :=
  Core.mk_realises 201342720 (dec_false factTDN6HTTMOG2R) (dec_false fact7GYBL35ZSD2V) (dec_false fact3GEZ3MOQ33ZB) (dec_false factCWJ6ADQ4LUC3) (dec_false factJQEHZX63PQYD) (dec_false factWWNB7UYPXZZU) (dec_false factPMLKHVB45XWF) (dec_false factVUWWL57ZXDGC) (dec_true factPQBEMQLBFRPV) (dec_true factWVQHEEMNKMKB) (dec_true factV7NILPERNOW6) (dec_true factTLUCEGCL3BGQ) (dec_true factUVOHSEIK7EYX) (dec_true factYDF5SJEPEAFG) (dec_false factTLIVGIUALIW4) (dec_false factORF3P3JL7PQS) (dec_false factPYJBWB7OG3X4) (dec_false factUIDANDD6RB2A) (dec_false factNMAD4NPTUSC3) (dec_false factTFQJ3V3GBPLX) (dec_false fact7N3S5LJEGRCC) (dec_false factHMV63QHH57WU) (dec_false factNQ4RZX3AXZTN) (dec_false factIB72S3ZJAPNN) (dec_false factWSF27SIC4TYD) (dec_false factJKSJMGOCVOV5) (dec_true factHLFIZUGUTPZW) (dec_true factEMGUMZZXPQWN)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow167 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (201342720 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))), inferInstance, ⟨factN57RBO5LSD2B, factFFNLGAHBLW5G⟩, realises167⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
