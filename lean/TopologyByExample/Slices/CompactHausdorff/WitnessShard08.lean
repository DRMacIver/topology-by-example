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
public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Spaces.AlexandroffSquare
public import TopologyByExample.Spaces.ArclessDecomposableContinuum
public import TopologyByExample.Spaces.ArclessDecomposableProperties
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.LexicographicSquare
public import TopologyByExample.Spaces.RationalSequence
public import TopologyByExample.Spaces.RationalSequenceCompactification
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.SuslinCantorCone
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
import TopologyByExample.Theorems.PolishSpacesClassic3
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
namespace TopologyByExample.Slices.CompactHausdorff.Witnesses
open TopologyByExample.Slices.CompactHausdorff.Witnesses.Core
private noncomputable abbrev spZMJ3NQ6BH3GF := TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare)
private noncomputable abbrev spT5DG3W2YHLVZ := (TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)
private noncomputable abbrev spCBYCQSSUQQLD := (TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)
private noncomputable abbrev spDX4RMOM5OM4D := (TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)
private noncomputable abbrev sp7G6PHUURU4CR := (TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)
private noncomputable abbrev sp4VEXWMZOM2JE := TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)
private noncomputable abbrev spIRIDP725WLYV := (TopologyByExample.AlexandroffSquare) × (ℕ → Bool)
private noncomputable abbrev spEJW7ZHM42V5I := (ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)
private noncomputable abbrev spCARSDI6QW6AU := (ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)
private theorem factLOUD6GNI4362 : ¬(Finite (spDX4RMOM5OM4D)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factTK4SHPQ3ON7N («conditional_rule.sum-finite» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem factJ4MRWOTHJQ4F : ¬(Countable (spDX4RMOM5OM4D)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact3J3WBB5FV576 («conditional_rule.sum-countable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact72OWAGDHCNUN : ¬(Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum) := TopologyByExample.LexicographicCubeKappa.not_cardinalityAtMostContinuum
private theorem factNXD7HFOZBVIT : ¬(Cardinal.mk (spDX4RMOM5OM4D) ≤ Cardinal.continuum) :=
  propLogic6LDRQV7FJAA5 _ _ _ fact72OWAGDHCNUN («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem factTJEISAD7KLWM : TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.weightAtMostContinuum
private theorem factY62WRXWHB6OW : TopologyByExample.WeightAtMostContinuum (spDX4RMOM5OM4D) :=
  propLogicWZFWVUAVDWQS _ _ _ factTJEISAD7KLWM Shared01.factMNOKCKFFB3NS («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem factUYL7M75Y7UJI : ¬(TopologicalSpace.MetrizableSpace (spDX4RMOM5OM4D)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factIVQHR6TJ2TEY («conditional_rule.sum-metrizable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem factEFJKJFTWWJW2 : ¬(TopologicalSpace.SeparableSpace (spDX4RMOM5OM4D)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factPPHTEE5VIXSR («conditional_rule.sum-separable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem factH7QA3AX74DEF : ¬(∀ S : Set (Set (spDX4RMOM5OM4D)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factUX2ETHJ7NYSX («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact44SF2ZHCRSDB : ¬(FirstCountableTopology (spDX4RMOM5OM4D)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factALWHARIXWMZN («conditional_rule.sum-first-countable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem factFLQQTHVD6JIT : T2Space TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.t2Space
private theorem factKMM5BN7UMB7T : ¬(SequentialSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic2I2ZZXXGPT5M _ _ _ _ factFLQQTHVD6JIT factTJEISAD7KLWM fact72OWAGDHCNUN (fun _ _ _ ↦ «conditional_rule.t2-sequential-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem factYNFHVNZUAIVT : ¬(FrechetUrysohnSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogicHSOW4744KAQM _ _ factKMM5BN7UMB7T (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem factS23WVUODMIW4 : ¬(FrechetUrysohnSpace (spDX4RMOM5OM4D)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factYNFHVNZUAIVT («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact2S6T7X4JUDJQ : ¬(SequentialSpace (spDX4RMOM5OM4D)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factKMM5BN7UMB7T («conditional_rule.sum-sequential» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact7PMJJVNDESPB : ∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder := TopologyByExample.LexicographicCubeKappa.linearlyOrderable
private theorem factKEZVPMA2G6P3 : CompactSpace TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.compactSpace
private theorem factFDE6NL325QIF : ¬(FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogicKLNOMKWJHMBL _ _ _ _ factKEZVPMA2G6P3 factFLQQTHVD6JIT fact72OWAGDHCNUN (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factL5TXBEHCZQMA : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space) := by
  have h29 : (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space) → (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
  have h26 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space) := propLogicNDFIW4KYMVYV (TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space) (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) fact7PMJJVNDESPB factFDE6NL325QIF h29
  exact h26
private theorem factLF2UDGKZMV6U : ¬(TopologyByExample.CountablyTightSpace (spDX4RMOM5OM4D)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factL5TXBEHCZQMA («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factXXFCLHUB67UB : TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space := by
  first
  | infer_instance
  |
    have h33 : (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space)
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space)
    have h32 : TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space := propLogic2ONNXVYZFURY (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) (TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space) fact7PMJJVNDESPB h33
    exact h32
private theorem factMBOF3U6WY42B : TopologyByExample.RadialSpace (spDX4RMOM5OM4D) :=
  propLogicWZFWVUAVDWQS _ _ _ factXXFCLHUB67UB Shared01.factUV4ANKHM5FVD («conditional_rule.sum-radial» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact5EUGQIFWUZRC : SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space :=
  propLogicVXPYTCAQVOBL _ _ _ factKEZVPMA2G6P3 factXXFCLHUB67UB (fun _ _ ↦ «conditional_rule.compact-radial-implies-sequentially-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem factWY6ETCPLRYIK : SeqCompactSpace (spDX4RMOM5OM4D) :=
  propLogicWZFWVUAVDWQS _ _ _ fact5EUGQIFWUZRC Shared01.fact4QIM27B2EO2E («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact6TDDCVSTPUBH : TopologyByExample.HasNontrivialConvergentSequence (spDX4RMOM5OM4D) :=
  propLogic6HVVHUFGWDES _ _ _ Shared01.factYMZMCC7GCRIO («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factUN4LFD4IJ5BR : CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space := by
  first
  | infer_instance
  |
    have h44 : (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space)
    have h43 : CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space := propLogicOVQ5B3QYRHE2 (CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) fact7PMJJVNDESPB h44
    exact h43
private theorem fact534F4K33FASK : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogicMWKKQGY7A2YT _ _ factUN4LFD4IJ5BR (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem factQK6SMLIC5VSD : ¬(TopologyByExample.ContainsBetaNat (spDX4RMOM5OM4D)) :=
  propLogicSDYYPOFVIXUN _ _ _ fact534F4K33FASK Shared01.fact6MBT7K2KFH3G («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact4QLM4US2WNSV : ¬(PerfectlyNormalSpace (spDX4RMOM5OM4D)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factA2QEQBUWDNCX («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem factAPEJNSAPBWOB : ¬(TopologyByExample.HereditarilyParacompactSpace (spDX4RMOM5OM4D)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factLUJRQX5JUUFF («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem factHNV52677E462 : ¬(CompletelyNormalSpace (spDX4RMOM5OM4D)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factXF4ZGH2DA7LT («conditional_rule.sum-completely-normal» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem factAHNCGZBIER5A : ¬(TopologyByExample.HereditarilySeparableSpace (spDX4RMOM5OM4D)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact4K6OHSZU25KL («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem factFYZ5RLMNO2O2 : ¬(TopologyByExample.ScatteredSpace (spDX4RMOM5OM4D)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factFSHEHO4ZJESH («conditional_rule.sum-scattered» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact56CMOM6MFTI3 : ¬(ZeroDimensionalSpace (spDX4RMOM5OM4D)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact36D2E5ILO3RR («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem factBALTLGXFICRT : ¬(LocallyConnectedSpace TopologyByExample.AlexandroffSquare) := TopologyByExample.AlexandroffSquare.not_locallyConnectedSpace
private theorem factA5TM5E43L3OR : ¬(ExtremallyDisconnected TopologyByExample.AlexandroffSquare) :=
  propLogicT6Q6UI2ZKA6R _ _ _ Shared01.fact4QIM27B2EO2E factBALTLGXFICRT (fun _ _ ↦ «conditional_rule.extremally-disconnected-sequentially-compact-implies-locally-connected» (X := (TopologyByExample.AlexandroffSquare)))
private theorem fact3B3TPRTZRVTA : ¬(ExtremallyDisconnected (spDX4RMOM5OM4D)) :=
  propLogicEORSNBC7IGRK _ _ _ factA5TM5E43L3OR («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem factVXYD4GIPAPSQ : ¬(TopologyByExample.FSpace (spDX4RMOM5OM4D)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factMWAYUFYM7ND5 («conditional_rule.sum-f-space» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factJCCPUHGAPBJP : ¬(∃ o : LinearOrder TopologyByExample.AlexandroffSquare, @OrderTopology TopologyByExample.AlexandroffSquare _ o.toPreorder) := by
  have h67 : (∃ o : LinearOrder TopologyByExample.AlexandroffSquare, @OrderTopology TopologyByExample.AlexandroffSquare _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.AlexandroffSquare) := by
    clear * -
    let X : Type _ := TopologyByExample.AlexandroffSquare
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.AlexandroffSquare)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.AlexandroffSquare)
  have h66 : ¬(∃ o : LinearOrder TopologyByExample.AlexandroffSquare, @OrderTopology TopologyByExample.AlexandroffSquare _ o.toPreorder) := propLogicBTI3WTX5LYSO (CompletelyNormalSpace TopologyByExample.AlexandroffSquare) (∃ o : LinearOrder TopologyByExample.AlexandroffSquare, @OrderTopology TopologyByExample.AlexandroffSquare _ o.toPreorder) Shared01.factXF4ZGH2DA7LT h67
  exact h66
private theorem factNYZ3MUNZB446 : ¬(∃ o : LinearOrder (spDX4RMOM5OM4D), @OrderTopology (spDX4RMOM5OM4D) _ o.toPreorder) :=
  propLogicWLSQJ2RNPE6Z _ _ _ _ _ factKEZVPMA2G6P3 Shared01.factZZVARKLDOYBJ factJCCPUHGAPBJP («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem factGUI4OQRTLLCX : ¬(TopologyByExample.DyadicSpace TopologyByExample.AlexandroffSquare) :=
  propLogicBTI3WTX5LYSO _ _ Shared01.factUX2ETHJ7NYSX (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.AlexandroffSquare)))
private theorem fact73ORFZTKK4IE : ¬(TopologyByExample.DyadicSpace (spDX4RMOM5OM4D)) :=
  propLogicEORSNBC7IGRK _ _ _ factGUI4OQRTLLCX («conditional_rule.sum-dyadic» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact7JWF7K6R72YJ : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic4UB2S7LKD7V7 _ _ _ factTJEISAD7KLWM fact72OWAGDHCNUN (fun _ _ ↦ «conditional_rule.corson-compact-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem factWMSFE4E5DJNU : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogicBTI3WTX5LYSO _ _ fact7JWF7K6R72YJ (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact47UU7BDPFXYH : ¬(TopologyByExample.EberleinCompactSpace (spDX4RMOM5OM4D)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factWMSFE4E5DJNU («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem factJSFI2MG4YW2Z : ¬(TopologyByExample.CorsonCompactSpace (spDX4RMOM5OM4D)) :=
  propLogic6LDRQV7FJAA5 _ _ _ fact7JWF7K6R72YJ («conditional_rule.sum-corson-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition3TLNJXAAONPH : Nonempty TopologyByExample.LexicographicCubeKappa.Space := by
  have h82 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  exact h82
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionUWRW5NWSTCKU : Nonempty TopologyByExample.AlexandroffSquare := by
  have h84 : Nonempty TopologyByExample.AlexandroffSquare := inferInstance
  exact h84
private theorem factVYNS5PFHBDCN : ¬(PreconnectedSpace (spDX4RMOM5OM4D)) :=
  have _h83 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition3TLNJXAAONPH
  have _h85 : Nonempty TopologyByExample.AlexandroffSquare := conditionUWRW5NWSTCKU
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem factYJ6CFPJTV7XT : CompactSpace (spDX4RMOM5OM4D) :=
  propLogicWZFWVUAVDWQS _ _ _ factKEZVPMA2G6P3 Shared01.factZZVARKLDOYBJ («conditional_rule.sum-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem factNJOIDZGCWOOM : T2Space (spDX4RMOM5OM4D) :=
  propLogicWZFWVUAVDWQS _ _ _ factFLQQTHVD6JIT Shared01.factSVU3IUWO4PRK («conditional_rule.sum-t2» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem factKKRTZSTH62TP : ¬(LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.SineInsertionConstruction.not_locallyConnectedSpace
private theorem factM5MPRHCKCQ6J : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogicBTI3WTX5LYSO _ _ factKKRTZSTH62TP (fun _ ↦ «conditional_rule.noetherian-implies-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factCP6WAQLTYK6T : ¬(Finite TopologyByExample.SineInsertionConstruction.Space) :=
  propLogicHSOW4744KAQM _ _ factM5MPRHCKCQ6J (fun _ ↦ «conditional_rule.finite-implies-noetherian» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact7NOXP3K6CQBJ : ¬(Finite (spT5DG3W2YHLVZ)) :=
  propLogicFV2LFWBCLOWO _ _ _ factCP6WAQLTYK6T («conditional_rule.sum-finite» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factU7327HKGUHSV : CompactSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
private theorem factYCSOWUEIGPXK : TopologicalSpace.MetrizableSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
private theorem factQM3XS4CFQSZK : T2Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic2ONNXVYZFURY _ _ factYCSOWUEIGPXK (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factUV4KA7RV6MZG : PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factMVCELT3VKN66 : ¬(∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) := by
  have h102 : (∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) → (PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space) → (LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.SineInsertionConstruction.Space
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space)
  have h101 : ¬(∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) := propLogicYBXLQPAK6EFF (PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space) (∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) factUV4KA7RV6MZG factKKRTZSTH62TP h102
  exact h101
private theorem factCILXCDWPQ42C : ¬(Countable TopologyByExample.SineInsertionConstruction.Space) :=
  propLogicFWRLLQ4LAOT4 _ _ _ _ factU7327HKGUHSV factQM3XS4CFQSZK factMVCELT3VKN66 (fun _ _ _ ↦ «conditional_rule.mazurkiewicz-sierpinski-countable-compact-t2-linearly-orderable» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factPETYIMZTS32F : ¬(Countable (spT5DG3W2YHLVZ)) :=
  propLogicFV2LFWBCLOWO _ _ _ factCILXCDWPQ42C («conditional_rule.sum-countable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factDYFOBULAAM34 : ¬(Cardinal.mk (spT5DG3W2YHLVZ) ≤ Cardinal.continuum) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact72OWAGDHCNUN («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factAUU37Q44PXNP : SecondCountableTopology TopologyByExample.SineInsertionConstruction.Space := TopologyByExample.SineInsertionConstruction.secondCountableTopology
private theorem factDQJI6F5T3IRJ : TopologyByExample.WeightAtMostContinuum TopologyByExample.SineInsertionConstruction.Space :=
  propLogic2ONNXVYZFURY _ _ factAUU37Q44PXNP (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factAESAUGD4GFYV : TopologyByExample.WeightAtMostContinuum (spT5DG3W2YHLVZ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factTJEISAD7KLWM factDQJI6F5T3IRJ («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factMWINHAKY6XSE : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogicBTI3WTX5LYSO _ _ factFDE6NL325QIF (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact6SDSHNACGVHC : ¬(TopologicalSpace.MetrizableSpace (spT5DG3W2YHLVZ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factMWINHAKY6XSE («conditional_rule.sum-metrizable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factMV5BU4LAHOYY : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogicACVFWZZZLADW _ _ _ _ factFLQQTHVD6JIT factXXFCLHUB67UB fact72OWAGDHCNUN (fun _ _ _ ↦ «conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem factHLVJL3HIJ6DN : ¬(TopologicalSpace.SeparableSpace (spT5DG3W2YHLVZ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factMV5BU4LAHOYY («conditional_rule.sum-separable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factSU3ZBGRD4X7L : ¬(∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  have h121 : (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
    intro h1 h2
    first
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
  have h120 : ¬(∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := propLogicNDFIW4KYMVYV (∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) fact7PMJJVNDESPB factFDE6NL325QIF h121
  exact h120
private theorem factYZJCRQTK3CAQ : ¬(∀ S : Set (Set (spT5DG3W2YHLVZ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic6X4LPGK4BAIJ _ _ _ factSU3ZBGRD4X7L («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factI2HIXQHUTU5E : ¬(FirstCountableTopology (spT5DG3W2YHLVZ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factFDE6NL325QIF («conditional_rule.sum-first-countable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact4SKTXS7FXHIQ : ¬(FrechetUrysohnSpace (spT5DG3W2YHLVZ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factYNFHVNZUAIVT («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factAP2QFGKPBXXM : ¬(SequentialSpace (spT5DG3W2YHLVZ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factKMM5BN7UMB7T («conditional_rule.sum-sequential» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factIIZYIUMFRV7D : ¬(TopologyByExample.CountablyTightSpace (spT5DG3W2YHLVZ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factL5TXBEHCZQMA («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factOEBXAOVA6WNF : FirstCountableTopology TopologyByExample.SineInsertionConstruction.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factAUU37Q44PXNP (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact2JFR54UJWDLG : FrechetUrysohnSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic2ONNXVYZFURY _ _ factOEBXAOVA6WNF (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factMIGPFN257GJM : TopologyByExample.RadialSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic2ONNXVYZFURY _ _ fact2JFR54UJWDLG (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factIHSJNQ4JDQKV : TopologyByExample.RadialSpace (spT5DG3W2YHLVZ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factXXFCLHUB67UB factMIGPFN257GJM («conditional_rule.sum-radial» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact75Q3IU3F5CIC : SequentialSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic2ONNXVYZFURY _ _ fact2JFR54UJWDLG (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factB4MCLA7ETKUI : CountablyCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic2ONNXVYZFURY _ _ factU7327HKGUHSV (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact7BGJC4P2JQRJ : SeqCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogicIRMZMUXRMMDI _ _ _ fact75Q3IU3F5CIC factB4MCLA7ETKUI (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factBEAJQTYANMNT : SeqCompactSpace (spT5DG3W2YHLVZ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ fact5EUGQIFWUZRC fact7BGJC4P2JQRJ («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factR4DOXS2NIMO6 : PerfectlyNormalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic2ONNXVYZFURY _ _ factYCSOWUEIGPXK (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factCW2LSKM4JQHR : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
private theorem factEQH5WUTUZNOH : T1Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factCW2LSKM4JQHR (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factQ5NARYJ4MMAP : WeaklyLocallyCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic2ONNXVYZFURY _ _ factU7327HKGUHSV (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact622PVBA4SBBF : ¬(DiscreteTopology TopologyByExample.SineInsertionConstruction.Space) :=
  propLogicHSOW4744KAQM _ _ factKKRTZSTH62TP (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factM77YA4CW3QPO : ¬(TopologyByExample.AnticompactSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic7L4ZFDP6ZX4U _ _ _ _ factEQH5WUTUZNOH factQ5NARYJ4MMAP fact622PVBA4SBBF (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact564KUAYGATCE : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.SineInsertionConstruction.Space :=
  propLogicFEAQZA76HAL6 _ _ _ factR4DOXS2NIMO6 factM77YA4CW3QPO (fun _ h2 ↦ «conditional_rule.perfectly-normal-not-anticompact-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.SineInsertionConstruction.Space)) (h2 := h2))
private theorem factFNJCOJYM6NVK : TopologyByExample.HasNontrivialConvergentSequence (spT5DG3W2YHLVZ) :=
  propLogicJLNDTZPK3LVZ _ _ _ fact564KUAYGATCE («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factTZRBOBIJUKCR : HereditarilyLindelofSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factAUU37Q44PXNP (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-lindelof» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factVYR42JETGJLU : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic2LID34P6SCUI _ _ factTZRBOBIJUKCR (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-hereditarily-lindelof» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factCRF2WZ5AXUZ7 : ¬(TopologyByExample.ContainsBetaNat (spT5DG3W2YHLVZ)) :=
  propLogicJZ4QQWTL2QRT _ _ _ fact534F4K33FASK factVYR42JETGJLU («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factWY77CMYXZOH6 : CountablyCompactSpace TopologyByExample.LexicographicCubeKappa.Space :=
  propLogic2ONNXVYZFURY _ _ factKEZVPMA2G6P3 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem factNXIJHCLGFKMV : ¬(PerfectlyNormalSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic35ABAMOZBBM3 _ _ _ factWY77CMYXZOH6 factFDE6NL325QIF (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem factOZQMTPQHSAAF : ¬(PerfectlyNormalSpace (spT5DG3W2YHLVZ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factNXIJHCLGFKMV («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact33MYMUEDRXB4 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicCubeKappa.Space) := by
  have h175 : (CompactSpace TopologyByExample.LexicographicCubeKappa.Space) → (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicCubeKappa.Space) → (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
    intro h1 h2 h3
    let : CompactSpace TopologyByExample.LexicographicCubeKappa.Space := h1
    let : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicCubeKappa.Space := h3
    first
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := h2) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
  have h174 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicCubeKappa.Space) := propLogicJ54KLJ3CLPXU (CompactSpace TopologyByExample.LexicographicCubeKappa.Space) (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) factKEZVPMA2G6P3 fact7PMJJVNDESPB factFDE6NL325QIF h175
  exact h174
private theorem factUX76DQG2FN23 : ¬(TopologyByExample.HereditarilyParacompactSpace (spT5DG3W2YHLVZ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact33MYMUEDRXB4 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factFY3A2XKDUN2A : CompletelyNormalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factR4DOXS2NIMO6 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact6VFRBGHTK23A : CompletelyNormalSpace (spT5DG3W2YHLVZ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factUN4LFD4IJ5BR factFY3A2XKDUN2A («conditional_rule.sum-completely-normal» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact7QEUEBVNEKSC : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogicHSOW4744KAQM _ _ factMV5BU4LAHOYY (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem factW7VW3BIM4RR4 : ¬(TopologyByExample.HereditarilySeparableSpace (spT5DG3W2YHLVZ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact7QEUEBVNEKSC («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factJIUE7I6OIGDZ : ¬(TotallyDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic35ABAMOZBBM3 _ _ _ factUV4KA7RV6MZG fact622PVBA4SBBF (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factEUAVOGUMJNTK : ¬(TopologyByExample.ScatteredSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogicPO62FX7M2V75 _ _ _ factEQH5WUTUZNOH factJIUE7I6OIGDZ (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factS4T3D5U5CQVD : ¬(TopologyByExample.ScatteredSpace (spT5DG3W2YHLVZ)) :=
  propLogicFV2LFWBCLOWO _ _ _ factEUAVOGUMJNTK («conditional_rule.sum-scattered» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factTPWDQDKYGIOL : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.PolishSpaces.sineInsertion_not_embeddableInRealLine
private theorem factSFOY7CFT7Z7L : ¬(ZeroDimensionalSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogicUUQU4HMOJRAE _ _ _ _ factAUU37Q44PXNP factEQH5WUTUZNOH factTPWDQDKYGIOL (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factZGFRQF3T4I4V : ¬(ZeroDimensionalSpace (spT5DG3W2YHLVZ)) :=
  propLogicFV2LFWBCLOWO _ _ _ factSFOY7CFT7Z7L («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact66JHX22PKZGQ : ¬(PreirreducibleSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogicHSOW4744KAQM _ _ factKKRTZSTH62TP (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factY7MUKWWJAOC2 : ¬(ExtremallyDisconnected TopologyByExample.SineInsertionConstruction.Space) :=
  propLogicYBXLQPAK6EFF _ _ _ factUV4KA7RV6MZG fact66JHX22PKZGQ (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact5R2UUYWIRLRC : ¬(ExtremallyDisconnected (spT5DG3W2YHLVZ)) :=
  propLogicFV2LFWBCLOWO _ _ _ factY7MUKWWJAOC2 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factHE6LE45Y37F6 : RegularSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic2ONNXVYZFURY _ _ factYCSOWUEIGPXK (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact3L4STHWN7LEC : CompletelyRegularSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogicNA4FZDH3CX7X _ _ _ factHE6LE45Y37F6 factQ5NARYJ4MMAP (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factZUY77FSDSHP3 : TopologicalSpace.SeparableSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic2ONNXVYZFURY _ _ factAUU37Q44PXNP (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factOIQMZOSHLQFZ : ∀ S : Set (Set TopologyByExample.SineInsertionConstruction.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogicOVQ5B3QYRHE2 _ _ factZUY77FSDSHP3 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factFQIKYRLOKIAU : ¬(TopologyByExample.FSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogicHCJW77YT22FH _ _ _ _ fact3L4STHWN7LEC factOIQMZOSHLQFZ factY7MUKWWJAOC2 (fun _ _ h3 ↦ «conditional_rule.completely-regular-f-space-ccc-implies-extremally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (h3 := h3))
private theorem factOYY3VUXXO2J2 : ¬(TopologyByExample.FSpace (spT5DG3W2YHLVZ)) :=
  propLogicFV2LFWBCLOWO _ _ _ factFQIKYRLOKIAU («conditional_rule.sum-f-space» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factD2DZGHSE344B : ¬(∃ o : LinearOrder (spT5DG3W2YHLVZ), @OrderTopology (spT5DG3W2YHLVZ) _ o.toPreorder) :=
  propLogicMCLWPFQYMM7N _ _ _ _ _ factKEZVPMA2G6P3 factU7327HKGUHSV factMVCELT3VKN66 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factBSZAU47NBC2W : ¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogicBTI3WTX5LYSO _ _ factSU3ZBGRD4X7L (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem factAGX3ZD4FS4L4 : ¬(TopologyByExample.DyadicSpace (spT5DG3W2YHLVZ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factBSZAU47NBC2W («conditional_rule.sum-dyadic» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factA5NNV5N2BMP5 : ¬(TopologyByExample.EberleinCompactSpace (spT5DG3W2YHLVZ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factWMSFE4E5DJNU («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factCNEXFQYLTLGZ : ¬(TopologyByExample.CorsonCompactSpace (spT5DG3W2YHLVZ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact7JWF7K6R72YJ («conditional_rule.sum-corson-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionMCTCSG7SBOVM : Nonempty TopologyByExample.SineInsertionConstruction.Space := by
  have h225 : Nonempty TopologyByExample.SineInsertionConstruction.Space := inferInstance
  exact h225
private theorem factG27NODZ7PM3D : ¬(PreconnectedSpace (spT5DG3W2YHLVZ)) :=
  have _h224 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition3TLNJXAAONPH
  have _h226 : Nonempty TopologyByExample.SineInsertionConstruction.Space := conditionMCTCSG7SBOVM
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact7CCMVCRTBRZM : CompactSpace (spT5DG3W2YHLVZ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factKEZVPMA2G6P3 factU7327HKGUHSV («conditional_rule.sum-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factIMEARVXWBXWK : T2Space (spT5DG3W2YHLVZ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factFLQQTHVD6JIT factQM3XS4CFQSZK («conditional_rule.sum-t2» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factBFL7UAOUEMUZ : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.hasNontrivialConvergentSequence
private theorem factTCX445UVOYB6 : ¬(Finite TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic2LID34P6SCUI _ _ factBFL7UAOUEMUZ (fun _ ↦ «conditional_rule.finite-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem factWKA2MGAL6Z6U : ¬(Finite (spCBYCQSSUQQLD)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factTCX445UVOYB6 («conditional_rule.sum-finite» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factVJ36BAJAKKA2 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LexicographicCubeKappa.Space) := TopologyByExample.LexicographicCubeKappa.not_scatteredSpace
private theorem fact2FNPTDH6JSBW : ¬(Countable TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogicFWRLLQ4LAOT4 _ _ _ _ factKEZVPMA2G6P3 factFLQQTHVD6JIT factVJ36BAJAKKA2 (fun _ _ _ ↦ «conditional_rule.compact-t2-countable-implies-scattered» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem factMNPNDUZH4LR5 : ¬(Countable (spCBYCQSSUQQLD)) :=
  propLogic6LDRQV7FJAA5 _ _ _ fact2FNPTDH6JSBW («conditional_rule.sum-countable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factUQN6EBCJTCL7 : ¬(Cardinal.mk (spCBYCQSSUQQLD) ≤ Cardinal.continuum) :=
  propLogic6LDRQV7FJAA5 _ _ _ fact72OWAGDHCNUN («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact2V5LJ6JM6NSX : TopologyByExample.WeightAtMostContinuum (spCBYCQSSUQQLD) :=
  propLogicWZFWVUAVDWQS _ _ _ factTJEISAD7KLWM Shared01.fact4XXBESVIXLEP («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factXVG6W3F2K2M5 : ¬(TopologicalSpace.MetrizableSpace (spCBYCQSSUQQLD)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factMWINHAKY6XSE («conditional_rule.sum-metrizable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factPFJ52A2S4KYS : ¬(TopologicalSpace.SeparableSpace (spCBYCQSSUQQLD)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factMV5BU4LAHOYY («conditional_rule.sum-separable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factRX4IYA5SU5SH : ¬(∀ S : Set (Set (spCBYCQSSUQQLD)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic6LDRQV7FJAA5 _ _ _ factSU3ZBGRD4X7L («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factBR7TJKOG4N46 : ¬(FirstCountableTopology (spCBYCQSSUQQLD)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factFDE6NL325QIF («conditional_rule.sum-first-countable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact2KHOZLMDTECV : ¬(FrechetUrysohnSpace (spCBYCQSSUQQLD)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factYNFHVNZUAIVT («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factFBJFXSIZNYLU : ¬(SequentialSpace (spCBYCQSSUQQLD)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factKMM5BN7UMB7T («conditional_rule.sum-sequential» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact6U5ZGDKN66DC : ¬(TopologyByExample.CountablyTightSpace (spCBYCQSSUQQLD)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factL5TXBEHCZQMA («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factAPF4PDMHUNL6 : TopologyByExample.RadialSpace (spCBYCQSSUQQLD) :=
  propLogicWZFWVUAVDWQS _ _ _ factXXFCLHUB67UB Shared01.factOLRQNDBD7INU («conditional_rule.sum-radial» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factG7H3HZDHULVW : SeqCompactSpace (spCBYCQSSUQQLD) :=
  propLogicWZFWVUAVDWQS _ _ _ fact5EUGQIFWUZRC Shared01.factGSQCQCQ2XSOH («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factTYG266PMT4GW : TopologyByExample.HasNontrivialConvergentSequence (spCBYCQSSUQQLD) :=
  propLogic6MSAPPXFRMD7 _ _ _ factBFL7UAOUEMUZ («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact4NWPYNFZD4Z6 : ¬(TopologyByExample.ContainsBetaNat (spCBYCQSSUQQLD)) :=
  propLogicSDYYPOFVIXUN _ _ _ fact534F4K33FASK Shared01.factQONBBEDA3U7E («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factKXP2LVNFENRE : ¬(PerfectlyNormalSpace (spCBYCQSSUQQLD)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factNXIJHCLGFKMV («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factMN476XHD6KT5 : ¬(TopologyByExample.HereditarilyParacompactSpace (spCBYCQSSUQQLD)) :=
  propLogic6LDRQV7FJAA5 _ _ _ fact33MYMUEDRXB4 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact7OE72R3FFBIE : ¬(CompletelyNormalSpace (spCBYCQSSUQQLD)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factREVVUPPF2BUM («conditional_rule.sum-completely-normal» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factQ6E3HRDOTOLD : ¬(TopologyByExample.HereditarilySeparableSpace (spCBYCQSSUQQLD)) :=
  propLogic6LDRQV7FJAA5 _ _ _ fact7QEUEBVNEKSC («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factASZ7M4H6FGPN : ¬(TopologyByExample.ScatteredSpace (spCBYCQSSUQQLD)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factVJ36BAJAKKA2 («conditional_rule.sum-scattered» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factPG66DQHBCEMY : ZeroDimensionalSpace TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.zeroDimensionalSpace
private theorem fact3I7FHTVIT7FS : ZeroDimensionalSpace (spCBYCQSSUQQLD) :=
  propLogicWZFWVUAVDWQS _ _ _ factPG66DQHBCEMY Shared01.fact24P3CFB27KDY («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factXVFPGSJPHZAQ : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogicMWKKQGY7A2YT _ _ factBFL7UAOUEMUZ (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem factUDBY5H6VA3LT : ¬(ExtremallyDisconnected TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factFLQQTHVD6JIT factXVFPGSJPHZAQ (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem factBRY4KLFXIUFI : ¬(ExtremallyDisconnected (spCBYCQSSUQQLD)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factUDBY5H6VA3LT («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factAYUW2NYWAYSM : CompletelyRegularSpace TopologyByExample.LexicographicCubeKappa.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factPG66DQHBCEMY (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact3JOFTSOMLKHZ : ¬(TopologyByExample.FSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogicXQ3FXTAH5SJH _ _ _ _ factAYUW2NYWAYSM factFLQQTHVD6JIT factBFL7UAOUEMUZ (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem factCQHGDGCNHU34 : ¬(TopologyByExample.FSpace (spCBYCQSSUQQLD)) :=
  propLogic6LDRQV7FJAA5 _ _ _ fact3JOFTSOMLKHZ («conditional_rule.sum-f-space» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factGOVGCVSXQUWG : ¬(∃ o : LinearOrder (spCBYCQSSUQQLD), @OrderTopology (spCBYCQSSUQQLD) _ o.toPreorder) :=
  propLogicWLSQJ2RNPE6Z _ _ _ _ _ factKEZVPMA2G6P3 Shared01.factSSERX6OJ3MDK Shared01.factBO27ON2A4VRX («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factU5T5IXKPOXPT : ¬(TopologyByExample.DyadicSpace (spCBYCQSSUQQLD)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factBSZAU47NBC2W («conditional_rule.sum-dyadic» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factLLJ6XB32VSQI : ¬(TopologyByExample.EberleinCompactSpace (spCBYCQSSUQQLD)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factWMSFE4E5DJNU («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factAYGARQ4LXONI : ¬(TopologyByExample.CorsonCompactSpace (spCBYCQSSUQQLD)) :=
  propLogic6LDRQV7FJAA5 _ _ _ fact7JWF7K6R72YJ («conditional_rule.sum-corson-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionMHQDCFJ3W3J4 : Nonempty (OnePoint TopologyByExample.RationalSequence) := by
  have h300 : Nonempty (OnePoint TopologyByExample.RationalSequence) := inferInstance
  exact h300
private theorem fact6W2MZU25NCU4 : ¬(PreconnectedSpace (spCBYCQSSUQQLD)) :=
  have _h299 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition3TLNJXAAONPH
  have _h301 : Nonempty (OnePoint TopologyByExample.RationalSequence) := conditionMHQDCFJ3W3J4
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factCXDGFNJL3RGD : CompactSpace (spCBYCQSSUQQLD) :=
  propLogicWZFWVUAVDWQS _ _ _ factKEZVPMA2G6P3 Shared01.factSSERX6OJ3MDK («conditional_rule.sum-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factX3ACYZA6AUSB : T2Space (spCBYCQSSUQQLD) :=
  propLogicWZFWVUAVDWQS _ _ _ factFLQQTHVD6JIT Shared01.factJFY2NLAP5A33 («conditional_rule.sum-t2» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factW6UDFUP4IXBY : ¬(Finite (sp7G6PHUURU4CR)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factFQKAQDVCYZC7 («conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factODN3ZA2Z2ZAS : ¬(Countable (sp7G6PHUURU4CR)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factWH6HOEJ2V4Q6 («conditional_rule.sum-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factBQB7YGHVRIGD : ¬(Cardinal.mk (sp7G6PHUURU4CR) ≤ Cardinal.continuum) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factDEBE6IUXNGFQ («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factF4YF5P62BO5T : ¬(TopologyByExample.WeightAtMostContinuum (sp7G6PHUURU4CR)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact6DWMH6SKLV7F («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factFIFZXJUKRCPN : ¬(TopologicalSpace.MetrizableSpace (sp7G6PHUURU4CR)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factPR5S4H7ZNX2D («conditional_rule.sum-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factAKQKUREDOKHL : ¬(TopologicalSpace.SeparableSpace (sp7G6PHUURU4CR)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factER7QJZGDO7KY («conditional_rule.sum-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factXJ3TPRD7SOQB : ¬(∀ S : Set (Set (sp7G6PHUURU4CR)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factZVCKO4AFFPXF («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factQERI5SQEAO6E : ¬(FirstCountableTopology (sp7G6PHUURU4CR)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factDTVAOUG7MAUL («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factO425CLQ3QF3R : FrechetUrysohnSpace (sp7G6PHUURU4CR) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact2F43EBUMJVVB Shared01.factXZIP5LACEELL («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact42NJ236BWHB5 : SequentialSpace (sp7G6PHUURU4CR) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factDCC4QNC222MC Shared01.fact47BWTCDC3JVG («conditional_rule.sum-sequential» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact75EGZHHW7KHF : TopologyByExample.CountablyTightSpace (sp7G6PHUURU4CR) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factB5EROFDRKRVN Shared01.factBSOQ5PSKCMYZ («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factP6W2T7EZBLXH : TopologyByExample.RadialSpace (sp7G6PHUURU4CR) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factDW5VBLM4TWIX Shared01.factOLRQNDBD7INU («conditional_rule.sum-radial» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact77BTNEETRUUB : SeqCompactSpace (sp7G6PHUURU4CR) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factYGZG7QJKMZ7F Shared01.factGSQCQCQ2XSOH («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factCRLR4YAT55HJ : TopologyByExample.HasNontrivialConvergentSequence (sp7G6PHUURU4CR) :=
  propLogic6MSAPPXFRMD7 _ _ _ Shared01.factSRRF2PPWFUPQ («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factWDN33XYLX6CF : ¬(TopologyByExample.ContainsBetaNat (sp7G6PHUURU4CR)) :=
  propLogicSDYYPOFVIXUN _ _ _ Shared01.fact6OWNHUPOCXLM Shared01.factQONBBEDA3U7E («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factWGTPVI5W4K7G : ¬(PerfectlyNormalSpace (sp7G6PHUURU4CR)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factEQKV4KHPLLF3 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factORERVEAIUSHT : ¬(TopologyByExample.HereditarilyParacompactSpace (sp7G6PHUURU4CR)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factDPQTADKK3JXN («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact337WOZ27JWX4 : ¬(CompletelyNormalSpace (sp7G6PHUURU4CR)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factREVVUPPF2BUM («conditional_rule.sum-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factSK7L7QVAK4X3 : ¬(TopologyByExample.HereditarilySeparableSpace (sp7G6PHUURU4CR)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factZHB4VHYFTL2F («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factQOA2VXMVJ7EU : TopologyByExample.ScatteredSpace (sp7G6PHUURU4CR) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factJNCWB67SN4MT Shared01.factFL7ND5NHGCOP («conditional_rule.sum-scattered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factMID44O5P5ULT : ZeroDimensionalSpace (sp7G6PHUURU4CR) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factVNEYAVCNQRSQ Shared01.fact24P3CFB27KDY («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factWL4JR6DIANPC : ¬(ExtremallyDisconnected (sp7G6PHUURU4CR)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact4TQE5EMTVIBU («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact42R4C4IOLYLB : ¬(TopologyByExample.FSpace (sp7G6PHUURU4CR)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factQJ3OAQK5RQHC («conditional_rule.sum-f-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factBW7S5EH74S67 : ¬(∃ o : LinearOrder (sp7G6PHUURU4CR), @OrderTopology (sp7G6PHUURU4CR) _ o.toPreorder) :=
  propLogic2ZOTYS5NKFXK _ _ _ _ _ Shared01.fact4WJLSJXGPYTC Shared01.factSSERX6OJ3MDK Shared01.factZWXI3AVTVBPE («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factQLDSYTJTOG75 : ¬(TopologyByExample.DyadicSpace (sp7G6PHUURU4CR)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factXL5FRITCNBE5 («conditional_rule.sum-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factEBETJTBTTDKQ : ¬(TopologyByExample.EberleinCompactSpace (sp7G6PHUURU4CR)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factVTY3UFGESGTH («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factL4RTRE2KNERT : ¬(TopologyByExample.CorsonCompactSpace (sp7G6PHUURU4CR)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factU4NFOSJJWL64 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition5OA4TI4T5EJ5 : Nonempty TopologyByExample.FortTwoToC.Space := by
  have h362 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  exact h362
private theorem factUUQH64CTLIHC : ¬(PreconnectedSpace (sp7G6PHUURU4CR)) :=
  have _h363 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h364 : Nonempty (OnePoint TopologyByExample.RationalSequence) := conditionMHQDCFJ3W3J4
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factKC6JNZA3GI57 : CompactSpace (sp7G6PHUURU4CR) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact4WJLSJXGPYTC Shared01.factSSERX6OJ3MDK («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factSKISXKLEHJID : T2Space (sp7G6PHUURU4CR) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factCYRCHJDVSCFT Shared01.factJFY2NLAP5A33 («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factV2FQ7REHM3GW : ¬(PreconnectedSpace TopologyByExample.LexicographicCubeKappa.Space) := TopologyByExample.LexicographicCubeKappa.not_preconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2KHXQHFEUXUJ : Nonempty (ℕ → Bool) := by
  have h372 : Nonempty (ℕ → Bool) := inferInstance
  exact h372
private theorem factSLBK4N6KJ2O4 : ¬(Finite (spIRIDP725WLYV)) :=
  have _h371 : Nonempty TopologyByExample.AlexandroffSquare := conditionUWRW5NWSTCKU
  have _h373 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factTK4SHPQ3ON7N («conditional_rule.product-finite» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem factG46JAPWUNQ2E : ¬(Countable (spIRIDP725WLYV)) :=
  have _h376 : Nonempty TopologyByExample.AlexandroffSquare := conditionUWRW5NWSTCKU
  have _h377 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact3J3WBB5FV576 («conditional_rule.product-countable» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem factPCG6WIYLC2BP : Cardinal.mk (spIRIDP725WLYV) ≤ Cardinal.continuum :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factEWCMZ7W3NYDV Shared01.factZAWA42PZE7XQ (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)) (h1 := h1) (h2 := h2))
private theorem factNPX7MYGEJ6SV : TopologyByExample.WeightAtMostContinuum (spIRIDP725WLYV) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factMNOKCKFFB3NS Shared01.fact4QQPIY6UIRTA (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact7QS2BEHFLQMO : ¬(TopologicalSpace.MetrizableSpace (spIRIDP725WLYV)) :=
  have _h384 : Nonempty TopologyByExample.AlexandroffSquare := conditionUWRW5NWSTCKU
  have _h385 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factIVQHR6TJ2TEY («conditional_rule.product-metrizable» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem factL766464FEHV4 : ¬(TopologicalSpace.SeparableSpace (spIRIDP725WLYV)) :=
  have _h388 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicFMFBO3QBI4TO _ _ Shared01.factPPHTEE5VIXSR («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem factXRR56FAYKEH4 : ¬(∀ S : Set (Set (spIRIDP725WLYV)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h391 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicFMFBO3QBI4TO _ _ Shared01.factUX2ETHJ7NYSX («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem factEDPS7B5DXC23 : ¬(FirstCountableTopology (spIRIDP725WLYV)) :=
  have _h394 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicFMFBO3QBI4TO _ _ Shared01.factALWHARIXWMZN («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact54UWEWRFHBZE : TopologyByExample.CorsonCompactSpace (spIRIDP725WLYV) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factLJAHRVGJU5AL Shared01.fact4JYKWYJPG7LA (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem factWEA3ZEGSVZUZ : FrechetUrysohnSpace (spIRIDP725WLYV) :=
  propLogic2ONNXVYZFURY _ _ fact54UWEWRFHBZE (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (spIRIDP725WLYV)))
private theorem factPQ3BKT7COQLK : SequentialSpace (spIRIDP725WLYV) :=
  propLogicMBCCZUN64ZGA _ _ _ _ _ _ _ _ _ Shared01.factJJNK7CLPF6B3 Shared01.factD66FVHDWD7OV Shared01.factE6LKLEVN3DST Shared01.factRNSTAMWE3J3H («conditional_rule.product-sequential-compact-t2-first-countable» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact23H4IMW5ZHH4 : TopologyByExample.CountablyTightSpace (spIRIDP725WLYV) :=
  propLogicQQKEV3KZTFF6 _ _ _ _ _ _ _ Shared01.factZZVARKLDOYBJ Shared01.factSVU3IUWO4PRK Shared01.factGEFAVG6FBZHR Shared01.factUUCO5DOJGJFC («conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact2U4JEUMPWJ5T : TopologyByExample.RadialSpace (spIRIDP725WLYV) :=
  propLogic2ONNXVYZFURY _ _ factWEA3ZEGSVZUZ (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (spIRIDP725WLYV)))
private theorem factU6TDHNOF2Q6M : SeqCompactSpace (spIRIDP725WLYV) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.fact4QIM27B2EO2E Shared01.factFMHGCWFU3HG5 (fun _ _ ↦ «conditional_rule.product-sequentially-compact.forward» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem factQGTNKBV7SE4G : TopologyByExample.HasNontrivialConvergentSequence (spIRIDP725WLYV) :=
  have _h409 : Nonempty TopologyByExample.AlexandroffSquare := conditionUWRW5NWSTCKU
  have _h410 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicVQRFM6QVM4GF _ _ _ Shared01.factYMZMCC7GCRIO («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact7RF6SDYT4YRQ : ¬(TopologyByExample.ContainsBetaNat (spIRIDP725WLYV)) :=
  propLogic2LID34P6SCUI _ _ fact23H4IMW5ZHH4 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (spIRIDP725WLYV)))
private theorem fact4UVOFFIZH443 : ¬(PerfectlyNormalSpace (spIRIDP725WLYV)) :=
  have _h415 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicFMFBO3QBI4TO _ _ Shared01.factA2QEQBUWDNCX («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem factGPZIPQ7DOCGJ : ¬(TopologyByExample.HereditarilyParacompactSpace (spIRIDP725WLYV)) :=
  have _h418 : Nonempty TopologyByExample.AlexandroffSquare := conditionUWRW5NWSTCKU
  have _h419 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicNACS6WE5I6RT _ _ _ Shared01.factLUJRQX5JUUFF («conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem factQ2OSG6SIMHCY : ¬(CompletelyNormalSpace (spIRIDP725WLYV)) :=
  have _h422 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicFMFBO3QBI4TO _ _ Shared01.factXF4ZGH2DA7LT («conditional_rule.product-completely-normal-first-factor» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem factQUZVRGRP5ADG : ¬(TopologyByExample.HereditarilySeparableSpace (spIRIDP725WLYV)) :=
  have _h425 : Nonempty TopologyByExample.AlexandroffSquare := conditionUWRW5NWSTCKU
  have _h426 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicNACS6WE5I6RT _ _ _ Shared01.fact4K6OHSZU25KL («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem factFTUX6M55IKVT : ¬(TopologyByExample.ScatteredSpace (spIRIDP725WLYV)) :=
  have _h429 : Nonempty TopologyByExample.AlexandroffSquare := conditionUWRW5NWSTCKU
  have _h430 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factFSHEHO4ZJESH («conditional_rule.product-scattered» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem factWSDGKC47SHJ7 : ¬(ZeroDimensionalSpace (spIRIDP725WLYV)) :=
  have _h433 : Nonempty TopologyByExample.AlexandroffSquare := conditionUWRW5NWSTCKU
  have _h434 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact36D2E5ILO3RR («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact3P5DOXJ2E3VG : ¬(ExtremallyDisconnected (spIRIDP725WLYV)) :=
  have _h437 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicFMFBO3QBI4TO _ _ factA5TM5E43L3OR («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem factWJBP5EZUAFXY : ¬(TopologyByExample.FSpace (spIRIDP725WLYV)) :=
  have _h440 : Nonempty TopologyByExample.AlexandroffSquare := conditionUWRW5NWSTCKU
  have _h441 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicNACS6WE5I6RT _ _ _ Shared01.factMWAYUFYM7ND5 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem factSVCHA2PGDWJJ : ¬(∃ o : LinearOrder (spIRIDP725WLYV), @OrderTopology (spIRIDP725WLYV) _ o.toPreorder) :=
  have _h444 : Nonempty TopologyByExample.AlexandroffSquare := conditionUWRW5NWSTCKU
  have _h445 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicUDR2UYFCEUGC _ _ _ _ _ Shared01.factZZVARKLDOYBJ factJCCPUHGAPBJP («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact3ARKFBL4HMWP : ¬(TopologyByExample.DyadicSpace (spIRIDP725WLYV)) :=
  have _h448 : Nonempty TopologyByExample.AlexandroffSquare := conditionUWRW5NWSTCKU
  have _h449 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogic6X4LPGK4BAIJ _ _ _ factGUI4OQRTLLCX («conditional_rule.product-dyadic» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem factZPCKU3H2TRW3 : TopologyByExample.EberleinCompactSpace (spIRIDP725WLYV) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.fact453N2PEUYAEX Shared01.factZAKMKN2Y7EEF (fun _ _ ↦ «conditional_rule.product-eberlein-compact.forward» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem factJOIP4B5RJ7UK : ¬(PreconnectedSpace (spIRIDP725WLYV)) :=
  have _h454 : Nonempty TopologyByExample.AlexandroffSquare := conditionUWRW5NWSTCKU
  have _h455 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factR65YE3TFKFCS («conditional_rule.product-connected» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem factDPCT6OBO4KKJ : CompactSpace (spIRIDP725WLYV) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factZZVARKLDOYBJ Shared01.factD66FVHDWD7OV (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem factYQ7CG4J3FLZT : T2Space (spIRIDP725WLYV) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factSVU3IUWO4PRK Shared01.factE6LKLEVN3DST (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem factPZG6ANVCARRW : ¬(Finite (spEJW7ZHM42V5I)) :=
  have _h462 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h463 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factZIAOTL3BEJVR («conditional_rule.product-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factXRCJTX43Z54B : ¬(Countable (spEJW7ZHM42V5I)) :=
  have _h466 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h467 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factI4CIH7HY653J («conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factHBBDEQSUEQ6K : ¬(TopologicalSpace.MetrizableSpace (spEJW7ZHM42V5I)) :=
  have _h470 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h471 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  propLogicEORSNBC7IGRK _ _ _ Shared01.factPR5S4H7ZNX2D («conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factZL4E65LMZ7RN : TopologyByExample.HasNontrivialConvergentSequence (spEJW7ZHM42V5I) :=
  have _h474 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h475 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  propLogic6MSAPPXFRMD7 _ _ _ Shared01.factGPIYWK2LOKOY («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factUYPQUMFPGHXX : ¬(ExtremallyDisconnected (spEJW7ZHM42V5I)) :=
  have _h478 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  propLogicFMFBO3QBI4TO _ _ Shared01.factYROHH5PF4ZNI («conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factMRAMOGHSWUF7 : ¬(TopologyByExample.FSpace (spEJW7ZHM42V5I)) :=
  have _h481 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h482 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  propLogicAQEP42RROULG _ _ _ Shared01.fact6JGW7JXF7SEC («conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factQXZIGC4VM7VO : ¬(TopologyByExample.DyadicSpace (spEJW7ZHM42V5I)) :=
  have _h485 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h486 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  propLogicEORSNBC7IGRK _ _ _ Shared01.factXL5FRITCNBE5 («conditional_rule.product-dyadic» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact6GFF265XI634 : TopologyByExample.EberleinCompactSpace (spEJW7ZHM42V5I) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factZAKMKN2Y7EEF Shared01.factD2LAZ6SLI7FY (fun _ _ ↦ «conditional_rule.product-eberlein-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factS5YJKAHNYWAW : ¬(PreconnectedSpace (spEJW7ZHM42V5I)) :=
  have _h491 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h492 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factR65YE3TFKFCS («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factRACPOMY4A2BW : ¬(Finite (spCARSDI6QW6AU)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factZIAOTL3BEJVR («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factXSMY5YB3K4UT : ¬(Countable (spCARSDI6QW6AU)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factI4CIH7HY653J («conditional_rule.sum-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factHYQJECXO4JWN : ¬(Cardinal.mk (spCARSDI6QW6AU) ≤ Cardinal.continuum) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factDEBE6IUXNGFQ («conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factUV7NJ3E3QL4L : ¬(TopologyByExample.WeightAtMostContinuum (spCARSDI6QW6AU)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact6DWMH6SKLV7F («conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factAGYDP2NN6RVA : ¬(TopologicalSpace.MetrizableSpace (spCARSDI6QW6AU)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factPR5S4H7ZNX2D («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factMUTTFL4WQMT3 : ¬(TopologicalSpace.SeparableSpace (spCARSDI6QW6AU)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factER7QJZGDO7KY («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factAHMNM2LAFKAP : ¬(∀ S : Set (Set (spCARSDI6QW6AU)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factZVCKO4AFFPXF («conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factJJPUR4IX4YOA : ¬(FirstCountableTopology (spCARSDI6QW6AU)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factDTVAOUG7MAUL («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factI5RVOBUMQ5LY : FrechetUrysohnSpace (spCARSDI6QW6AU) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factRVTVRTLUXKZB Shared01.fact2F43EBUMJVVB («conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factKYKE75DAHSIF : SequentialSpace (spCARSDI6QW6AU) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factXCM3CNSFADM4 Shared01.factDCC4QNC222MC («conditional_rule.sum-sequential» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factHJAPMUYHCBAQ : TopologyByExample.CountablyTightSpace (spCARSDI6QW6AU) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factUUCO5DOJGJFC Shared01.factB5EROFDRKRVN («conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact26BOO4D2WX4T : TopologyByExample.RadialSpace (spCARSDI6QW6AU) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factGHDVPNCEIFKI Shared01.factDW5VBLM4TWIX («conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factYOBK2RFEJ4WN : SeqCompactSpace (spCARSDI6QW6AU) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factFMHGCWFU3HG5 Shared01.factYGZG7QJKMZ7F («conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factEBASUXWRF6KG : TopologyByExample.HasNontrivialConvergentSequence (spCARSDI6QW6AU) :=
  propLogic6MSAPPXFRMD7 _ _ _ Shared01.factGPIYWK2LOKOY («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factOXNIHZ5OTS3N : ¬(TopologyByExample.ContainsBetaNat (spCARSDI6QW6AU)) :=
  propLogicSDYYPOFVIXUN _ _ _ Shared01.factEREFWQ6V76DC Shared01.fact6OWNHUPOCXLM («conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factTLBV25FQVIDT : ¬(PerfectlyNormalSpace (spCARSDI6QW6AU)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factEQKV4KHPLLF3 («conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factL7PFRPTKENP7 : TopologyByExample.HereditarilyParacompactSpace (spCARSDI6QW6AU) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factX2VNRG3JJ6VV Shared01.factGHTAYTMPYPSB («conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factRGJ32XLALXYI : CompletelyNormalSpace (spCARSDI6QW6AU) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factKSLWHEGVZ7VW Shared01.factPQHVF2AGLFBD («conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factLLVLFMVKWZMC : ¬(TopologyByExample.HereditarilySeparableSpace (spCARSDI6QW6AU)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factZHB4VHYFTL2F («conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factHDJNUURTUHZY : ¬(TopologyByExample.ScatteredSpace (spCARSDI6QW6AU)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factNNXT7O6VL4F6 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factUG7AZXGVVBLM : ZeroDimensionalSpace (spCARSDI6QW6AU) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factGEQMZFXENIYF Shared01.factVNEYAVCNQRSQ («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factEFKF4Q2TBK5P : ¬(ExtremallyDisconnected (spCARSDI6QW6AU)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factYROHH5PF4ZNI («conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factKUFASD4QJBB4 : ¬(TopologyByExample.FSpace (spCARSDI6QW6AU)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact6JGW7JXF7SEC («conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factZUH2O3ASOECZ : ¬(∃ o : LinearOrder (spCARSDI6QW6AU), @OrderTopology (spCARSDI6QW6AU) _ o.toPreorder) :=
  propLogicWLSQJ2RNPE6Z _ _ _ _ _ Shared01.factD66FVHDWD7OV Shared01.fact4WJLSJXGPYTC Shared01.factZWXI3AVTVBPE («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact3ZBEFQOSIDRR : ¬(TopologyByExample.DyadicSpace (spCARSDI6QW6AU)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factXL5FRITCNBE5 («conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factOJ3LQMJ77E7B : TopologyByExample.EberleinCompactSpace (spCARSDI6QW6AU) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factZAKMKN2Y7EEF Shared01.factD2LAZ6SLI7FY («conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factS3WIZ6PAUWLI : TopologyByExample.CorsonCompactSpace (spCARSDI6QW6AU) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact4JYKWYJPG7LA Shared01.factC2LD6EID6CN2 («conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact3OYWAQRR7BAQ : ¬(PreconnectedSpace (spCARSDI6QW6AU)) :=
  have _h549 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h550 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factWILLH7GBJWRY : CompactSpace (spCARSDI6QW6AU) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factD66FVHDWD7OV Shared01.fact4WJLSJXGPYTC («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factDFMCOU5YGRNU : T2Space (spCARSDI6QW6AU) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factE6LKLEVN3DST Shared01.factCYRCHJDVSCFT («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact72CAS7A7J3KX : ¬(SecondCountableTopology TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogicBTI3WTX5LYSO _ _ factFDE6NL325QIF (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem factRWN324VIII76 : ¬(SecondCountableTopology (sp4VEXWMZOM2JE)) :=
  propLogicAHLBXSEGHYIE _ _ fact72CAS7A7J3KX («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact6TCZJKCSSWYW : ¬(Finite (sp4VEXWMZOM2JE)) :=
  propLogicHSOW4744KAQM _ _ factRWN324VIII76 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp4VEXWMZOM2JE)))
private theorem factY75PUKZYNIEW : ¬(TopologicalSpace.SeparableSpace (sp4VEXWMZOM2JE)) :=
  propLogicNKU4AAMQSKQG _ _ factMV5BU4LAHOYY («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem factRNSMJOWE7YMR : ¬(Countable (sp4VEXWMZOM2JE)) :=
  propLogicHSOW4744KAQM _ _ factY75PUKZYNIEW (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp4VEXWMZOM2JE)))
private theorem factB7SS6ZXF5KAB : ¬(Cardinal.mk (sp4VEXWMZOM2JE) ≤ Cardinal.continuum) :=
  propLogicNKU4AAMQSKQG _ _ fact72OWAGDHCNUN («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem factEZBKUZCHUIGO : TopologyByExample.WeightAtMostContinuum (sp4VEXWMZOM2JE) :=
  propLogic4PMWLDHUWOJX _ _ factTJEISAD7KLWM («conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem factNWTT57APVNJW : ¬(TopologicalSpace.MetrizableSpace (sp4VEXWMZOM2JE)) :=
  propLogicAHLBXSEGHYIE _ _ factMWINHAKY6XSE («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem factHSK4L2FOL7CA : ¬(∀ S : Set (Set (sp4VEXWMZOM2JE)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogicNKU4AAMQSKQG _ _ factSU3ZBGRD4X7L («conditional_rule.uniform-cone-countable-chain-condition» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem factDYCH57FOS663 : ¬(FirstCountableTopology (sp4VEXWMZOM2JE)) :=
  propLogicNKU4AAMQSKQG _ _ factFDE6NL325QIF («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact6HDZSJOVCMR7 : ¬(FrechetUrysohnSpace (sp4VEXWMZOM2JE)) :=
  propLogicAHLBXSEGHYIE _ _ factYNFHVNZUAIVT («conditional_rule.uniform-cone-frechet-urysohn-reflection» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem factNRMAWZAFWQTC : ¬(SequentialSpace (sp4VEXWMZOM2JE)) :=
  propLogicNKU4AAMQSKQG _ _ factKMM5BN7UMB7T («conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact3SM2MDX2JFLN : ¬(TopologyByExample.CountablyTightSpace (sp4VEXWMZOM2JE)) :=
  propLogicAHLBXSEGHYIE _ _ factL5TXBEHCZQMA («conditional_rule.uniform-cone-countable-tightness-reflection» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact2MQDIYHGZUXF : ¬(TopologyByExample.RadialSpace (sp4VEXWMZOM2JE)) :=
  propLogicAHLBXSEGHYIE _ _ factL5TXBEHCZQMA («conditional_rule.uniform-cone-not-radial-non-countably-tight» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem factGPR2MT446Z6H : SeqCompactSpace (sp4VEXWMZOM2JE) :=
  propLogic4PMWLDHUWOJX _ _ fact5EUGQIFWUZRC («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem factPG7JR2BIKTR7 : TopologyByExample.HasNontrivialConvergentSequence (sp4VEXWMZOM2JE) :=
  have _h587 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition3TLNJXAAONPH
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact4NXNC7YPMABQ : ¬(TopologyByExample.ContainsBetaNat (sp4VEXWMZOM2JE)) :=
  propLogicNKU4AAMQSKQG _ _ fact534F4K33FASK («conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem factAXL2DZYBKK2K : ¬(PerfectlyNormalSpace (sp4VEXWMZOM2JE)) :=
  propLogicNKU4AAMQSKQG _ _ factNXIJHCLGFKMV («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact5L4NBGVIOEIZ : T2Space (sp4VEXWMZOM2JE) :=
  propLogic2ONNXVYZFURY _ _ factFLQQTHVD6JIT (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem factXN47LC62QPBP : ¬(CompletelyNormalSpace (sp4VEXWMZOM2JE)) :=
  propLogicFMFBO3QBI4TO _ _ factNXIJHCLGFKMV («conditional_rule.uniform-cone-not-completely-normal» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem factJQMBAJ6NMJHD : ¬(TopologyByExample.HereditarilyParacompactSpace (sp4VEXWMZOM2JE)) :=
  propLogic4UB2S7LKD7V7 _ _ _ fact5L4NBGVIOEIZ factXN47LC62QPBP (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp4VEXWMZOM2JE)))
private theorem factE6OJKS5BMILJ : ¬(TopologyByExample.HereditarilySeparableSpace (sp4VEXWMZOM2JE)) :=
  propLogicNKU4AAMQSKQG _ _ fact7QEUEBVNEKSC («conditional_rule.uniform-cone-hereditarily-separable» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem factKJRE7PGMHB6U : ¬(TopologyByExample.ScatteredSpace (sp4VEXWMZOM2JE)) :=
  have _h602 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition3TLNJXAAONPH
  propLogicR6E4PL2BOPDS _ («conditional_rule.uniform-cone-not-scattered» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact7K6NMQVLFILK : ¬(ZeroDimensionalSpace (sp4VEXWMZOM2JE)) :=
  have _h605 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition3TLNJXAAONPH
  propLogicR6E4PL2BOPDS _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem factO63RMAZEFIB4 : ¬(LocallyConnectedSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factPG66DQHBCEMY factNXIJHCLGFKMV (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem factDSND2YD3QS4A : ¬(LocallyConnectedSpace (sp4VEXWMZOM2JE)) :=
  propLogicAHLBXSEGHYIE _ _ factO63RMAZEFIB4 («conditional_rule.uniform-cone-locally-connected-reflection» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem factOIHVLI2FT36P : ¬(ExtremallyDisconnected (sp4VEXWMZOM2JE)) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factGPR2MT446Z6H factDSND2YD3QS4A (fun _ _ ↦ «conditional_rule.extremally-disconnected-sequentially-compact-implies-locally-connected» (X := (sp4VEXWMZOM2JE)))
private theorem factFRIGWV3O2ZSX : ¬(TopologyByExample.FSpace (sp4VEXWMZOM2JE)) :=
  have _h614 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition3TLNJXAAONPH
  propLogicR6E4PL2BOPDS _ («conditional_rule.uniform-cone-not-f-space» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem factK42YF76P2YMN : ¬(∃ o : LinearOrder (sp4VEXWMZOM2JE), @OrderTopology (sp4VEXWMZOM2JE) _ o.toPreorder) :=
  propLogicAHLBXSEGHYIE _ _ factTCX445UVOYB6 («conditional_rule.uniform-cone-not-linearly-orderable» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem factXEUCVNHN2DQW : ¬(TopologyByExample.DyadicSpace (sp4VEXWMZOM2JE)) :=
  propLogicAHLBXSEGHYIE _ _ factBSZAU47NBC2W («conditional_rule.uniform-cone-dyadic-reflection» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem factXJH4Q5CJ4FQX : ¬(TopologyByExample.EberleinCompactSpace (sp4VEXWMZOM2JE)) :=
  propLogicNKU4AAMQSKQG _ _ factWMSFE4E5DJNU («conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem factSXIC3W3QCDD4 : ¬(TopologyByExample.CorsonCompactSpace (sp4VEXWMZOM2JE)) :=
  propLogicNKU4AAMQSKQG _ _ fact7JWF7K6R72YJ («conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact4QQ5KUYR6OGO : TopologyByExample.PathPreconnectedSpace (sp4VEXWMZOM2JE) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem factK45MPDDJZZWD : PreconnectedSpace (sp4VEXWMZOM2JE) :=
  propLogicOVQ5B3QYRHE2 _ _ fact4QQ5KUYR6OGO (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp4VEXWMZOM2JE)))
private theorem factOPMBSNZCKBZU : CompactSpace (sp4VEXWMZOM2JE) :=
  have _h629 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition3TLNJXAAONPH
  propLogic2ONNXVYZFURY _ _ factKEZVPMA2G6P3 (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem factDRFDCZSWNH3S : TopologyByExample.HasClosedPoint TopologyByExample.SineInsertionConstruction.Space :=
  have _h634 : Nonempty TopologyByExample.SineInsertionConstruction.Space := conditionMCTCSG7SBOVM
  propLogicOVQ5B3QYRHE2 _ _ factEQH5WUTUZNOH (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factFC25QN5OA7H6 : ¬(SecondCountableTopology TopologyByExample.LexicographicSquare) :=
  propLogicHSOW4744KAQM _ _ Shared01.factRFOIPKB3SASC (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.LexicographicSquare)))
private theorem fact7LUKI6ISILOR : ¬(SecondCountableTopology (spZMJ3NQ6BH3GF)) :=
  propLogicWLSQJ2RNPE6Z _ _ _ _ _ factDRFDCZSWNH3S Shared01.factRQXBCIJ7576Y factFC25QN5OA7H6 («conditional_rule.wedge-second-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factSR4SHVRSSU6V : ¬(Finite (spZMJ3NQ6BH3GF)) :=
  propLogicHSOW4744KAQM _ _ fact7LUKI6ISILOR (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (spZMJ3NQ6BH3GF)))
private theorem factW7DD6B5NVSGO : ¬(Countable (spZMJ3NQ6BH3GF)) :=
  propLogic6GPTSBCZLQNZ _ _ _ _ _ factDRFDCZSWNH3S Shared01.factRQXBCIJ7576Y factCILXCDWPQ42C («conditional_rule.wedge-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factAVWFVKHS4KZ7 : Cardinal.mk TopologyByExample.SineInsertionConstruction.Space ≤ Cardinal.continuum :=
  propLogicQFMCZQKWRTHQ _ _ _ _ factU7327HKGUHSV factOEBXAOVA6WNF factEQH5WUTUZNOH (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact5X3AOSLNOTGF : Cardinal.mk (spZMJ3NQ6BH3GF) ≤ Cardinal.continuum :=
  propLogicRYRCZ6S7WQIX _ _ _ _ _ factDRFDCZSWNH3S Shared01.factRQXBCIJ7576Y factAVWFVKHS4KZ7 Shared01.fact6DA7ZVJVMN6T («conditional_rule.wedge-cardinality-at-most-c» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact3DPURHUWZFW4 : TopologyByExample.WeightAtMostContinuum (spZMJ3NQ6BH3GF) :=
  propLogicMARAV6SXHC4R _ _ _ _ _ factDRFDCZSWNH3S Shared01.factRQXBCIJ7576Y factDQJI6F5T3IRJ Shared01.factFDD5YIK27DVA («conditional_rule.wedge-weight-at-most-c» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact5KZKHFFCAQA3 : ¬(TopologicalSpace.MetrizableSpace (spZMJ3NQ6BH3GF)) :=
  propLogicWLSQJ2RNPE6Z _ _ _ _ _ factDRFDCZSWNH3S Shared01.factRQXBCIJ7576Y Shared01.fact7HCW6MERJF4L («conditional_rule.wedge-metrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factQEE4GMWXAK2U : ¬(TopologicalSpace.SeparableSpace (spZMJ3NQ6BH3GF)) :=
  propLogicWLSQJ2RNPE6Z _ _ _ _ _ factDRFDCZSWNH3S Shared01.factRQXBCIJ7576Y Shared01.factRFOIPKB3SASC («conditional_rule.wedge-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factMGM6SYXBGEY5 : ¬(∀ S : Set (Set (spZMJ3NQ6BH3GF)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogicND7UIFLPMVEB _ _ _ _ _ factDRFDCZSWNH3S Shared01.factRQXBCIJ7576Y Shared01.factXMHSY6KLZIVK («conditional_rule.wedge-countable-chain-condition» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factDROITFPT43DP : FirstCountableTopology (spZMJ3NQ6BH3GF) :=
  propLogicRYRCZ6S7WQIX _ _ _ _ _ factDRFDCZSWNH3S Shared01.factRQXBCIJ7576Y factOEBXAOVA6WNF Shared01.factSABXJKGNF5CE («conditional_rule.wedge-first-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factEFKHVN7KGNQ6 : FrechetUrysohnSpace (spZMJ3NQ6BH3GF) :=
  propLogicRYRCZ6S7WQIX _ _ _ _ _ factDRFDCZSWNH3S Shared01.factRQXBCIJ7576Y fact2JFR54UJWDLG Shared01.factWXPKS62Q7WON («conditional_rule.wedge-frechet-urysohn» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factVRT52CZ23DWB : SequentialSpace (spZMJ3NQ6BH3GF) :=
  propLogicMARAV6SXHC4R _ _ _ _ _ factDRFDCZSWNH3S Shared01.factRQXBCIJ7576Y fact75Q3IU3F5CIC Shared01.fact73A2YDVWFGEL («conditional_rule.wedge-sequential» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factIMJPVAS6WSWZ : TopologyByExample.HereditarilySeparableSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factAUU37Q44PXNP (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factXGFDQDM47QV3 : TopologyByExample.CountablyTightSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factIMJPVAS6WSWZ (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact5ZC43SYJTLI6 : TopologyByExample.CountablyTightSpace (spZMJ3NQ6BH3GF) :=
  propLogicRYRCZ6S7WQIX _ _ _ _ _ factDRFDCZSWNH3S Shared01.factRQXBCIJ7576Y factXGFDQDM47QV3 Shared01.factWUWW5F5PLLSY («conditional_rule.wedge-countable-tightness» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factQTTRYAATNXJL : TopologyByExample.RadialSpace (spZMJ3NQ6BH3GF) :=
  propLogicMARAV6SXHC4R _ _ _ _ _ factDRFDCZSWNH3S Shared01.factRQXBCIJ7576Y factMIGPFN257GJM Shared01.fact3OUHSBW5XRRP («conditional_rule.wedge-radial» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factSJMUT53TBZFD : SeqCompactSpace (spZMJ3NQ6BH3GF) :=
  propLogicMARAV6SXHC4R _ _ _ _ _ factDRFDCZSWNH3S Shared01.factRQXBCIJ7576Y fact7BGJC4P2JQRJ Shared01.factVZAZKBSYJXWU («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact6C4C47IAXTBV : TopologyByExample.HasNontrivialConvergentSequence (spZMJ3NQ6BH3GF) :=
  propLogicQS5PNZKNDLCH _ _ _ _ _ factDRFDCZSWNH3S Shared01.factRQXBCIJ7576Y fact564KUAYGATCE («conditional_rule.wedge-has-nontrivial-convergent-sequence» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factWPHC7NGAOY6K : ¬(TopologyByExample.ContainsBetaNat (spZMJ3NQ6BH3GF)) :=
  propLogicWI6ZQIJASERV _ _ _ _ _ factDRFDCZSWNH3S Shared01.factRQXBCIJ7576Y factVYR42JETGJLU Shared01.factNJHGE6OI5GIS («conditional_rule.wedge-contains-beta-nat» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factODBMMWL57BQZ : ¬(PerfectlyNormalSpace (spZMJ3NQ6BH3GF)) :=
  propLogicWLSQJ2RNPE6Z _ _ _ _ _ factDRFDCZSWNH3S Shared01.factRQXBCIJ7576Y Shared01.factIWK7GRPR53PJ («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factDAE42ORZGBDY : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factYCSOWUEIGPXK (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factQQGCGFXZHK66 : TopologyByExample.HereditarilyParacompactSpace (spZMJ3NQ6BH3GF) :=
  propLogicMARAV6SXHC4R _ _ _ _ _ factDRFDCZSWNH3S Shared01.factRQXBCIJ7576Y factDAE42ORZGBDY Shared01.factHTK4GAQM7FTH («conditional_rule.wedge-hereditarily-paracompact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factY4D6BO5Z7ITP : CompletelyNormalSpace (spZMJ3NQ6BH3GF) :=
  propLogicRYRCZ6S7WQIX _ _ _ _ _ factDRFDCZSWNH3S Shared01.factRQXBCIJ7576Y factFY3A2XKDUN2A Shared01.fact5JUGEJL4I5GY («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factR4HOE45XGVZC : ¬(TopologyByExample.HereditarilySeparableSpace (spZMJ3NQ6BH3GF)) :=
  propLogicWLSQJ2RNPE6Z _ _ _ _ _ factDRFDCZSWNH3S Shared01.factRQXBCIJ7576Y Shared01.fact2J54MOTLI527 («conditional_rule.wedge-hereditarily-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factGDIEKCAV43JJ : ¬(TopologyByExample.ScatteredSpace (spZMJ3NQ6BH3GF)) :=
  propLogic2ZOTYS5NKFXK _ _ _ _ _ factDRFDCZSWNH3S Shared01.factRQXBCIJ7576Y factEUAVOGUMJNTK («conditional_rule.wedge-scattered» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factZGLSL6UEPESE : ¬(ZeroDimensionalSpace (spZMJ3NQ6BH3GF)) :=
  propLogic2ZOTYS5NKFXK _ _ _ _ _ factDRFDCZSWNH3S Shared01.factRQXBCIJ7576Y factSFOY7CFT7Z7L («conditional_rule.wedge-zero-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factUY7WHFJC63WV : T2Space (spZMJ3NQ6BH3GF) :=
  propLogicMARAV6SXHC4R _ _ _ _ _ factDRFDCZSWNH3S Shared01.factRQXBCIJ7576Y factQM3XS4CFQSZK Shared01.factTMAJ4LVCAQHY («conditional_rule.wedge-t2» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factAWRYIDTPCTX7 : ¬(TotallySeparatedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogicBTI3WTX5LYSO _ _ factJIUE7I6OIGDZ (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factTFQIDBXW54UG : ¬(TotallySeparatedSpace (spZMJ3NQ6BH3GF)) :=
  propLogic2ZOTYS5NKFXK _ _ _ _ _ factDRFDCZSWNH3S Shared01.factRQXBCIJ7576Y factAWRYIDTPCTX7 («conditional_rule.wedge-totally-separated» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factEEX3VE7E3MYW : ¬(ExtremallyDisconnected (spZMJ3NQ6BH3GF)) :=
  propLogicPO62FX7M2V75 _ _ _ factUY7WHFJC63WV factTFQIDBXW54UG (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (spZMJ3NQ6BH3GF)))
private theorem fact5UL3X4FHBBUR : ¬(TopologyByExample.FSpace (spZMJ3NQ6BH3GF)) :=
  propLogicBRA6HR2YBC7K _ _ _ _ _ factDRFDCZSWNH3S Shared01.factRQXBCIJ7576Y factFQIKYRLOKIAU («conditional_rule.wedge-f-space-reflection» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factMIEGQ3XUCKM5 : PreconnectedSpace (spZMJ3NQ6BH3GF) :=
  propLogicRYRCZ6S7WQIX _ _ _ _ _ factDRFDCZSWNH3S Shared01.factRQXBCIJ7576Y factUV4KA7RV6MZG Shared01.factR75275RWXWFY («conditional_rule.wedge-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factGEBTGEN3OU7U : ¬(LocallyConnectedSpace (spZMJ3NQ6BH3GF)) :=
  propLogic2ZOTYS5NKFXK _ _ _ _ _ factDRFDCZSWNH3S Shared01.factRQXBCIJ7576Y factKKRTZSTH62TP («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact3LBPVXGFSVDM : ¬(∃ o : LinearOrder (spZMJ3NQ6BH3GF), @OrderTopology (spZMJ3NQ6BH3GF) _ o.toPreorder) := by
  have h703 : (∃ o : LinearOrder (spZMJ3NQ6BH3GF), @OrderTopology (spZMJ3NQ6BH3GF) _ o.toPreorder) → (PreconnectedSpace (spZMJ3NQ6BH3GF)) → (LocallyConnectedSpace (spZMJ3NQ6BH3GF)) := by
    clear * -
    let X : Type _ := spZMJ3NQ6BH3GF
    intro h1 h2
    let : PreconnectedSpace (spZMJ3NQ6BH3GF) := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace (spZMJ3NQ6BH3GF))
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace (spZMJ3NQ6BH3GF))
  have h698 : ¬(∃ o : LinearOrder (spZMJ3NQ6BH3GF), @OrderTopology (spZMJ3NQ6BH3GF) _ o.toPreorder) := propLogicYBXLQPAK6EFF (PreconnectedSpace (spZMJ3NQ6BH3GF)) (∃ o : LinearOrder (spZMJ3NQ6BH3GF), @OrderTopology (spZMJ3NQ6BH3GF) _ o.toPreorder) (LocallyConnectedSpace (spZMJ3NQ6BH3GF)) factMIEGQ3XUCKM5 factGEBTGEN3OU7U h703
  exact h698
private theorem factMHCKEFLNJKBE : ¬(TopologyByExample.DyadicSpace (spZMJ3NQ6BH3GF)) :=
  propLogicBTI3WTX5LYSO _ _ factMGM6SYXBGEY5 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (spZMJ3NQ6BH3GF)))
private theorem fact274T6TACIAFA : ¬(TopologyByExample.EberleinCompactSpace (spZMJ3NQ6BH3GF)) :=
  propLogicND7UIFLPMVEB _ _ _ _ _ factDRFDCZSWNH3S Shared01.factRQXBCIJ7576Y Shared01.factDFQYBYGFA3AR («conditional_rule.wedge-eberlein-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factHZZTDQKHY5DQ : ¬(TopologyByExample.CorsonCompactSpace (spZMJ3NQ6BH3GF)) :=
  propLogicND7UIFLPMVEB _ _ _ _ _ factDRFDCZSWNH3S Shared01.factRQXBCIJ7576Y Shared01.factCI6VL4F4WODP («conditional_rule.wedge-corson-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factR3HRFSEJ7Z5K : CompactSpace (spZMJ3NQ6BH3GF) :=
  propLogicRYRCZ6S7WQIX _ _ _ _ _ factDRFDCZSWNH3S Shared01.factRQXBCIJ7576Y factU7327HKGUHSV Shared01.factVAPGUXWYMGFY («conditional_rule.wedge-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
-- 0001000000011100000000000000: sum(lexicographic-cube-kappa, alexandroff-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness8 : (¬(Finite ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)))) ∧ (¬(Countable ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)))) ∧ (¬(Cardinal.mk ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)))) ∧ (¬(SequentialSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare))) ∧ (SeqCompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)), @OrderTopology ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)))) := ⟨factLOUD6GNI4362, factJ4MRWOTHJQ4F, factNXD7HFOZBVIT, factY62WRXWHB6OW, factUYL7M75Y7UJI, factEFJKJFTWWJW2, factH7QA3AX74DEF, fact44SF2ZHCRSDB, factS23WVUODMIW4, fact2S6T7X4JUDJQ, factLF2UDGKZMV6U, factMBOF3U6WY42B, factWY6ETCPLRYIK, fact6TDDCVSTPUBH, factQK6SMLIC5VSD, fact4QLM4US2WNSV, factAPEJNSAPBWOB, factHNV52677E462, factAHNCGZBIER5A, factFYZ5RLMNO2O2, fact56CMOM6MFTI3, fact3B3TPRTZRVTA, factVXYD4GIPAPSQ, factNYZ3MUNZB446, fact73ORFZTKK4IE, fact47UU7BDPFXYH, factJSFI2MG4YW2Z, factVYNS5PFHBDCN⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises8 : Core.studyRow ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)) = (fun i ↦ (14344 : Nat).testBit i.val) :=
  Core.mk_realises 14344 (dec_false factLOUD6GNI4362) (dec_false factJ4MRWOTHJQ4F) (dec_false factNXD7HFOZBVIT) (dec_true factY62WRXWHB6OW) (dec_false factUYL7M75Y7UJI) (dec_false factEFJKJFTWWJW2) (dec_false factH7QA3AX74DEF) (dec_false fact44SF2ZHCRSDB) (dec_false factS23WVUODMIW4) (dec_false fact2S6T7X4JUDJQ) (dec_false factLF2UDGKZMV6U) (dec_true factMBOF3U6WY42B) (dec_true factWY6ETCPLRYIK) (dec_true fact6TDDCVSTPUBH) (dec_false factQK6SMLIC5VSD) (dec_false fact4QLM4US2WNSV) (dec_false factAPEJNSAPBWOB) (dec_false factHNV52677E462) (dec_false factAHNCGZBIER5A) (dec_false factFYZ5RLMNO2O2) (dec_false fact56CMOM6MFTI3) (dec_false fact3B3TPRTZRVTA) (dec_false factVXYD4GIPAPSQ) (dec_false factNYZ3MUNZB446) (dec_false fact73ORFZTKK4IE) (dec_false fact47UU7BDPFXYH) (dec_false factJSFI2MG4YW2Z) (dec_false factVYNS5PFHBDCN)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow8 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (14344 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)), inferInstance, ⟨factYJ6CFPJTV7XT, factNJOIDZGCWOOM⟩, realises8⟩
-- 0001000000011100010000000000: sum(lexicographic-cube-kappa, arcless-hereditarily-decomposable-continuum)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness23 : (¬(Finite ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(Countable ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) ∧ (SeqCompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (CompletelyNormalSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)), @OrderTopology ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) := ⟨fact7NOXP3K6CQBJ, factPETYIMZTS32F, factDYFOBULAAM34, factAESAUGD4GFYV, fact6SDSHNACGVHC, factHLVJL3HIJ6DN, factYZJCRQTK3CAQ, factI2HIXQHUTU5E, fact4SKTXS7FXHIQ, factAP2QFGKPBXXM, factIIZYIUMFRV7D, factIHSJNQ4JDQKV, factBEAJQTYANMNT, factFNJCOJYM6NVK, factCRF2WZ5AXUZ7, factOZQMTPQHSAAF, factUX76DQG2FN23, fact6VFRBGHTK23A, factW7VW3BIM4RR4, factS4T3D5U5CQVD, factZGFRQF3T4I4V, fact5R2UUYWIRLRC, factOYY3VUXXO2J2, factD2DZGHSE344B, factAGX3ZD4FS4L4, factA5NNV5N2BMP5, factCNEXFQYLTLGZ, factG27NODZ7PM3D⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises23 : Core.studyRow ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)) = (fun i ↦ (145416 : Nat).testBit i.val) :=
  Core.mk_realises 145416 (dec_false fact7NOXP3K6CQBJ) (dec_false factPETYIMZTS32F) (dec_false factDYFOBULAAM34) (dec_true factAESAUGD4GFYV) (dec_false fact6SDSHNACGVHC) (dec_false factHLVJL3HIJ6DN) (dec_false factYZJCRQTK3CAQ) (dec_false factI2HIXQHUTU5E) (dec_false fact4SKTXS7FXHIQ) (dec_false factAP2QFGKPBXXM) (dec_false factIIZYIUMFRV7D) (dec_true factIHSJNQ4JDQKV) (dec_true factBEAJQTYANMNT) (dec_true factFNJCOJYM6NVK) (dec_false factCRF2WZ5AXUZ7) (dec_false factOZQMTPQHSAAF) (dec_false factUX76DQG2FN23) (dec_true fact6VFRBGHTK23A) (dec_false factW7VW3BIM4RR4) (dec_false factS4T3D5U5CQVD) (dec_false factZGFRQF3T4I4V) (dec_false fact5R2UUYWIRLRC) (dec_false factOYY3VUXXO2J2) (dec_false factD2DZGHSE344B) (dec_false factAGX3ZD4FS4L4) (dec_false factA5NNV5N2BMP5) (dec_false factCNEXFQYLTLGZ) (dec_false factG27NODZ7PM3D)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow23 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (145416 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)), inferInstance, ⟨fact7CCMVCRTBRZM, factIMEARVXWBXWK⟩, realises23⟩
-- 0001000000011100000010000000: sum(lexicographic-cube-kappa, rational-sequence-compactification)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness37 : (¬(Finite ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(Countable ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(Cardinal.mk ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(SequentialSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (SeqCompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)), @OrderTopology ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) := ⟨factWKA2MGAL6Z6U, factMNPNDUZH4LR5, factUQN6EBCJTCL7, fact2V5LJ6JM6NSX, factXVG6W3F2K2M5, factPFJ52A2S4KYS, factRX4IYA5SU5SH, factBR7TJKOG4N46, fact2KHOZLMDTECV, factFBJFXSIZNYLU, fact6U5ZGDKN66DC, factAPF4PDMHUNL6, factG7H3HZDHULVW, factTYG266PMT4GW, fact4NWPYNFZD4Z6, factKXP2LVNFENRE, factMN476XHD6KT5, fact7OE72R3FFBIE, factQ6E3HRDOTOLD, factASZ7M4H6FGPN, fact3I7FHTVIT7FS, factBRY4KLFXIUFI, factCQHGDGCNHU34, factGOVGCVSXQUWG, factU5T5IXKPOXPT, factLLJ6XB32VSQI, factAYGARQ4LXONI, fact6W2MZU25NCU4⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises37 : Core.studyRow ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)) = (fun i ↦ (1062920 : Nat).testBit i.val) :=
  Core.mk_realises 1062920 (dec_false factWKA2MGAL6Z6U) (dec_false factMNPNDUZH4LR5) (dec_false factUQN6EBCJTCL7) (dec_true fact2V5LJ6JM6NSX) (dec_false factXVG6W3F2K2M5) (dec_false factPFJ52A2S4KYS) (dec_false factRX4IYA5SU5SH) (dec_false factBR7TJKOG4N46) (dec_false fact2KHOZLMDTECV) (dec_false factFBJFXSIZNYLU) (dec_false fact6U5ZGDKN66DC) (dec_true factAPF4PDMHUNL6) (dec_true factG7H3HZDHULVW) (dec_true factTYG266PMT4GW) (dec_false fact4NWPYNFZD4Z6) (dec_false factKXP2LVNFENRE) (dec_false factMN476XHD6KT5) (dec_false fact7OE72R3FFBIE) (dec_false factQ6E3HRDOTOLD) (dec_false factASZ7M4H6FGPN) (dec_true fact3I7FHTVIT7FS) (dec_false factBRY4KLFXIUFI) (dec_false factCQHGDGCNHU34) (dec_false factGOVGCVSXQUWG) (dec_false factU5T5IXKPOXPT) (dec_false factLLJ6XB32VSQI) (dec_false factAYGARQ4LXONI) (dec_false fact6W2MZU25NCU4)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow37 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062920 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)), inferInstance, ⟨factCXDGFNJL3RGD, factX3ACYZA6AUSB⟩, realises37⟩
-- 0000000011111100000110000000: sum(fort-two-to-c, rational-sequence-compactification)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness68 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (SequentialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) := ⟨factW6UDFUP4IXBY, factODN3ZA2Z2ZAS, factBQB7YGHVRIGD, factF4YF5P62BO5T, factFIFZXJUKRCPN, factAKQKUREDOKHL, factXJ3TPRD7SOQB, factQERI5SQEAO6E, factO425CLQ3QF3R, fact42NJ236BWHB5, fact75EGZHHW7KHF, factP6W2T7EZBLXH, fact77BTNEETRUUB, factCRLR4YAT55HJ, factWDN33XYLX6CF, factWGTPVI5W4K7G, factORERVEAIUSHT, fact337WOZ27JWX4, factSK7L7QVAK4X3, factQOA2VXMVJ7EU, factMID44O5P5ULT, factWL4JR6DIANPC, fact42R4C4IOLYLB, factBW7S5EH74S67, factQLDSYTJTOG75, factEBETJTBTTDKQ, factL4RTRE2KNERT, factUUQH64CTLIHC⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises68 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)) = (fun i ↦ (1588992 : Nat).testBit i.val) :=
  Core.mk_realises 1588992 (dec_false factW6UDFUP4IXBY) (dec_false factODN3ZA2Z2ZAS) (dec_false factBQB7YGHVRIGD) (dec_false factF4YF5P62BO5T) (dec_false factFIFZXJUKRCPN) (dec_false factAKQKUREDOKHL) (dec_false factXJ3TPRD7SOQB) (dec_false factQERI5SQEAO6E) (dec_true factO425CLQ3QF3R) (dec_true fact42NJ236BWHB5) (dec_true fact75EGZHHW7KHF) (dec_true factP6W2T7EZBLXH) (dec_true fact77BTNEETRUUB) (dec_true factCRLR4YAT55HJ) (dec_false factWDN33XYLX6CF) (dec_false factWGTPVI5W4K7G) (dec_false factORERVEAIUSHT) (dec_false fact337WOZ27JWX4) (dec_false factSK7L7QVAK4X3) (dec_true factQOA2VXMVJ7EU) (dec_true factMID44O5P5ULT) (dec_false factWL4JR6DIANPC) (dec_false fact42R4C4IOLYLB) (dec_false factBW7S5EH74S67) (dec_false factQLDSYTJTOG75) (dec_false factEBETJTBTTDKQ) (dec_false factL4RTRE2KNERT) (dec_false factUUQH64CTLIHC)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow68 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1588992 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)), inferInstance, ⟨factKC6JNZA3GI57, factSKISXKLEHJID⟩, realises68⟩
-- 0001000000011100010010010000: lexicographic-cube-kappa
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness87 : (¬(Finite TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(Countable TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicCubeKappa.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(SequentialSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicCubeKappa.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (¬(ExtremallyDisconnected TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(PreconnectedSpace TopologyByExample.LexicographicCubeKappa.Space)) := ⟨factTCX445UVOYB6, fact2FNPTDH6JSBW, fact72OWAGDHCNUN, factTJEISAD7KLWM, factMWINHAKY6XSE, factMV5BU4LAHOYY, factSU3ZBGRD4X7L, factFDE6NL325QIF, factYNFHVNZUAIVT, factKMM5BN7UMB7T, factL5TXBEHCZQMA, factXXFCLHUB67UB, fact5EUGQIFWUZRC, factBFL7UAOUEMUZ, fact534F4K33FASK, factNXIJHCLGFKMV, fact33MYMUEDRXB4, factUN4LFD4IJ5BR, fact7QEUEBVNEKSC, factVJ36BAJAKKA2, factPG66DQHBCEMY, factUDBY5H6VA3LT, fact3JOFTSOMLKHZ, fact7PMJJVNDESPB, factBSZAU47NBC2W, factWMSFE4E5DJNU, fact7JWF7K6R72YJ, factV2FQ7REHM3GW⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises87 : Core.studyRow (TopologyByExample.LexicographicCubeKappa.Space) = (fun i ↦ (9582600 : Nat).testBit i.val) :=
  Core.mk_realises 9582600 (dec_false factTCX445UVOYB6) (dec_false fact2FNPTDH6JSBW) (dec_false fact72OWAGDHCNUN) (dec_true factTJEISAD7KLWM) (dec_false factMWINHAKY6XSE) (dec_false factMV5BU4LAHOYY) (dec_false factSU3ZBGRD4X7L) (dec_false factFDE6NL325QIF) (dec_false factYNFHVNZUAIVT) (dec_false factKMM5BN7UMB7T) (dec_false factL5TXBEHCZQMA) (dec_true factXXFCLHUB67UB) (dec_true fact5EUGQIFWUZRC) (dec_true factBFL7UAOUEMUZ) (dec_false fact534F4K33FASK) (dec_false factNXIJHCLGFKMV) (dec_false fact33MYMUEDRXB4) (dec_true factUN4LFD4IJ5BR) (dec_false fact7QEUEBVNEKSC) (dec_false factVJ36BAJAKKA2) (dec_true factPG66DQHBCEMY) (dec_false factUDBY5H6VA3LT) (dec_false fact3JOFTSOMLKHZ) (dec_true fact7PMJJVNDESPB) (dec_false factBSZAU47NBC2W) (dec_false factWMSFE4E5DJNU) (dec_false fact7JWF7K6R72YJ) (dec_false factV2FQ7REHM3GW)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow87 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (9582600 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.LexicographicCubeKappa.Space), inferInstance, ⟨factKEZVPMA2G6P3, factFLQQTHVD6JIT⟩, realises87⟩
-- 0011000011111100000000000110: product(alexandroff-square, cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness110 : (¬(Finite ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)))) ∧ (¬(Countable ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)))) ∧ (Cardinal.mk ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool))) ∧ (SequentialSpace ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool))) ∧ (SeqCompactSpace ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)), @OrderTopology ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)))) ∧ (TopologyByExample.EberleinCompactSpace ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool))) ∧ (¬(PreconnectedSpace ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)))) := ⟨factSLBK4N6KJ2O4, factG46JAPWUNQ2E, factPCG6WIYLC2BP, factNPX7MYGEJ6SV, fact7QS2BEHFLQMO, factL766464FEHV4, factXRR56FAYKEH4, factEDPS7B5DXC23, factWEA3ZEGSVZUZ, factPQ3BKT7COQLK, fact23H4IMW5ZHH4, fact2U4JEUMPWJ5T, factU6TDHNOF2Q6M, factQGTNKBV7SE4G, fact7RF6SDYT4YRQ, fact4UVOFFIZH443, factGPZIPQ7DOCGJ, factQ2OSG6SIMHCY, factQUZVRGRP5ADG, factFTUX6M55IKVT, factWSDGKC47SHJ7, fact3P5DOXJ2E3VG, factWJBP5EZUAFXY, factSVCHA2PGDWJJ, fact3ARKFBL4HMWP, factZPCKU3H2TRW3, fact54UWEWRFHBZE, factJOIP4B5RJ7UK⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises110 : Core.studyRow ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)) = (fun i ↦ (100679436 : Nat).testBit i.val) :=
  Core.mk_realises 100679436 (dec_false factSLBK4N6KJ2O4) (dec_false factG46JAPWUNQ2E) (dec_true factPCG6WIYLC2BP) (dec_true factNPX7MYGEJ6SV) (dec_false fact7QS2BEHFLQMO) (dec_false factL766464FEHV4) (dec_false factXRR56FAYKEH4) (dec_false factEDPS7B5DXC23) (dec_true factWEA3ZEGSVZUZ) (dec_true factPQ3BKT7COQLK) (dec_true fact23H4IMW5ZHH4) (dec_true fact2U4JEUMPWJ5T) (dec_true factU6TDHNOF2Q6M) (dec_true factQGTNKBV7SE4G) (dec_false fact7RF6SDYT4YRQ) (dec_false fact4UVOFFIZH443) (dec_false factGPZIPQ7DOCGJ) (dec_false factQ2OSG6SIMHCY) (dec_false factQUZVRGRP5ADG) (dec_false factFTUX6M55IKVT) (dec_false factWSDGKC47SHJ7) (dec_false fact3P5DOXJ2E3VG) (dec_false factWJBP5EZUAFXY) (dec_false factSVCHA2PGDWJJ) (dec_false fact3ARKFBL4HMWP) (dec_true factZPCKU3H2TRW3) (dec_true fact54UWEWRFHBZE) (dec_false factJOIP4B5RJ7UK)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow110 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (100679436 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)), inferInstance, ⟨factDPCT6OBO4KKJ, factYQ7CG4J3FLZT⟩, realises110⟩
-- 0000000011111100000010000110: product(cantor-set, fort-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness115 : (¬(Finite ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Countable ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Cardinal.mk ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (FrechetUrysohnSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ∧ (SequentialSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ∧ (SeqCompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) := ⟨factPZG6ANVCARRW, factXRCJTX43Z54B, Shared01.factCHOMW66S57IZ, Shared01.factMYXNTAFF26FD, factHBBDEQSUEQ6K, Shared01.factRNY2WU6NYWYP, Shared01.fact7G73HV75PJP2, Shared01.fact4G6IDHIOHXVW, Shared01.factKAJ3IT4ZEJ2M, Shared01.fact3ZJHQ4RLGO45, Shared01.factRX3N37APHQEJ, Shared01.fact36IUZHOPSGJH, Shared01.factLG7IVIS3MV7U, factZL4E65LMZ7RN, Shared01.factMJJA5JFN4W4P, Shared01.factPZRTE5PXUBPI, Shared01.factRY4KED2UHQQH, Shared01.factFDJNCNBSCINI, Shared01.factVSIMJV7P3MBH, Shared01.factN7MMZWOOBANB, Shared01.factESWRAVVFAC3D, factUYPQUMFPGHXX, factMRAMOGHSWUF7, Shared01.factYTKKV7AVD4DS, factQXZIGC4VM7VO, fact6GFF265XI634, Shared01.factYIRLGJX6O2OJ, factS5YJKAHNYWAW⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises115 : Core.studyRow ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) = (fun i ↦ (101728000 : Nat).testBit i.val) :=
  Core.mk_realises 101728000 (dec_false factPZG6ANVCARRW) (dec_false factXRCJTX43Z54B) (dec_false Shared01.factCHOMW66S57IZ) (dec_false Shared01.factMYXNTAFF26FD) (dec_false factHBBDEQSUEQ6K) (dec_false Shared01.factRNY2WU6NYWYP) (dec_false Shared01.fact7G73HV75PJP2) (dec_false Shared01.fact4G6IDHIOHXVW) (dec_true Shared01.factKAJ3IT4ZEJ2M) (dec_true Shared01.fact3ZJHQ4RLGO45) (dec_true Shared01.factRX3N37APHQEJ) (dec_true Shared01.fact36IUZHOPSGJH) (dec_true Shared01.factLG7IVIS3MV7U) (dec_true factZL4E65LMZ7RN) (dec_false Shared01.factMJJA5JFN4W4P) (dec_false Shared01.factPZRTE5PXUBPI) (dec_false Shared01.factRY4KED2UHQQH) (dec_false Shared01.factFDJNCNBSCINI) (dec_false Shared01.factVSIMJV7P3MBH) (dec_false Shared01.factN7MMZWOOBANB) (dec_true Shared01.factESWRAVVFAC3D) (dec_false factUYPQUMFPGHXX) (dec_false factMRAMOGHSWUF7) (dec_false Shared01.factYTKKV7AVD4DS) (dec_false factQXZIGC4VM7VO) (dec_true fact6GFF265XI634) (dec_true Shared01.factYIRLGJX6O2OJ) (dec_false factS5YJKAHNYWAW)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow115 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (101728000 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)), inferInstance, ⟨Shared01.factJKHK3BGLW56W, Shared01.factV5KQBAL5PTXM⟩, realises115⟩
-- 0000000011111100110010000110: sum(cantor-set, fort-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness118 : (¬(Finite ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Cardinal.mk ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (FrechetUrysohnSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (SequentialSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (SeqCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (CompletelyNormalSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) := ⟨factRACPOMY4A2BW, factXSMY5YB3K4UT, factHYQJECXO4JWN, factUV7NJ3E3QL4L, factAGYDP2NN6RVA, factMUTTFL4WQMT3, factAHMNM2LAFKAP, factJJPUR4IX4YOA, factI5RVOBUMQ5LY, factKYKE75DAHSIF, factHJAPMUYHCBAQ, fact26BOO4D2WX4T, factYOBK2RFEJ4WN, factEBASUXWRF6KG, factOXNIHZ5OTS3N, factTLBV25FQVIDT, factL7PFRPTKENP7, factRGJ32XLALXYI, factLLVLFMVKWZMC, factHDJNUURTUHZY, factUG7AZXGVVBLM, factEFKF4Q2TBK5P, factKUFASD4QJBB4, factZUH2O3ASOECZ, fact3ZBEFQOSIDRR, factOJ3LQMJ77E7B, factS3WIZ6PAUWLI, fact3OYWAQRR7BAQ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises118 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)) = (fun i ↦ (101924608 : Nat).testBit i.val) :=
  Core.mk_realises 101924608 (dec_false factRACPOMY4A2BW) (dec_false factXSMY5YB3K4UT) (dec_false factHYQJECXO4JWN) (dec_false factUV7NJ3E3QL4L) (dec_false factAGYDP2NN6RVA) (dec_false factMUTTFL4WQMT3) (dec_false factAHMNM2LAFKAP) (dec_false factJJPUR4IX4YOA) (dec_true factI5RVOBUMQ5LY) (dec_true factKYKE75DAHSIF) (dec_true factHJAPMUYHCBAQ) (dec_true fact26BOO4D2WX4T) (dec_true factYOBK2RFEJ4WN) (dec_true factEBASUXWRF6KG) (dec_false factOXNIHZ5OTS3N) (dec_false factTLBV25FQVIDT) (dec_true factL7PFRPTKENP7) (dec_true factRGJ32XLALXYI) (dec_false factLLVLFMVKWZMC) (dec_false factHDJNUURTUHZY) (dec_true factUG7AZXGVVBLM) (dec_false factEFKF4Q2TBK5P) (dec_false factKUFASD4QJBB4) (dec_false factZUH2O3ASOECZ) (dec_false fact3ZBEFQOSIDRR) (dec_true factOJ3LQMJ77E7B) (dec_true factS3WIZ6PAUWLI) (dec_false fact3OYWAQRR7BAQ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow118 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (101924608 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)), inferInstance, ⟨factWILLH7GBJWRY, factDFMCOU5YGRNU⟩, realises118⟩
-- 0001000000001100000000000001: uniform-cone(lexicographic-cube-kappa)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness131 : (¬(Finite (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(Countable (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)), @OrderTopology (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space))) := ⟨fact6TCZJKCSSWYW, factRNSMJOWE7YMR, factB7SS6ZXF5KAB, factEZBKUZCHUIGO, factNWTT57APVNJW, factY75PUKZYNIEW, factHSK4L2FOL7CA, factDYCH57FOS663, fact6HDZSJOVCMR7, factNRMAWZAFWQTC, fact3SM2MDX2JFLN, fact2MQDIYHGZUXF, factGPR2MT446Z6H, factPG7JR2BIKTR7, fact4NXNC7YPMABQ, factAXL2DZYBKK2K, factJQMBAJ6NMJHD, factXN47LC62QPBP, factE6OJKS5BMILJ, factKJRE7PGMHB6U, fact7K6NMQVLFILK, factOIHVLI2FT36P, factFRIGWV3O2ZSX, factK42YF76P2YMN, factXEUCVNHN2DQW, factXJH4Q5CJ4FQX, factSXIC3W3QCDD4, factK45MPDDJZZWD⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises131 : Core.studyRow (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)) = (fun i ↦ (134230024 : Nat).testBit i.val) :=
  Core.mk_realises 134230024 (dec_false fact6TCZJKCSSWYW) (dec_false factRNSMJOWE7YMR) (dec_false factB7SS6ZXF5KAB) (dec_true factEZBKUZCHUIGO) (dec_false factNWTT57APVNJW) (dec_false factY75PUKZYNIEW) (dec_false factHSK4L2FOL7CA) (dec_false factDYCH57FOS663) (dec_false fact6HDZSJOVCMR7) (dec_false factNRMAWZAFWQTC) (dec_false fact3SM2MDX2JFLN) (dec_false fact2MQDIYHGZUXF) (dec_true factGPR2MT446Z6H) (dec_true factPG7JR2BIKTR7) (dec_false fact4NXNC7YPMABQ) (dec_false factAXL2DZYBKK2K) (dec_false factJQMBAJ6NMJHD) (dec_false factXN47LC62QPBP) (dec_false factE6OJKS5BMILJ) (dec_false factKJRE7PGMHB6U) (dec_false fact7K6NMQVLFILK) (dec_false factOIHVLI2FT36P) (dec_false factFRIGWV3O2ZSX) (dec_false factK42YF76P2YMN) (dec_false factXEUCVNHN2DQW) (dec_false factXJH4Q5CJ4FQX) (dec_false factSXIC3W3QCDD4) (dec_true factK45MPDDJZZWD)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow131 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134230024 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)), inferInstance, ⟨factOPMBSNZCKBZU, fact5L4NBGVIOEIZ⟩, realises131⟩
-- 0011000111111100110000000001: wedge(arcless-hereditarily-decomposable-continuum, lexicographic-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness157 : (¬(Finite (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(Countable (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare)))) ∧ (Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare))) ∧ (FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare))) ∧ (SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare))) ∧ (SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare)))) ∧ (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare))) ∧ (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare))) := ⟨factSR4SHVRSSU6V, factW7DD6B5NVSGO, fact5X3AOSLNOTGF, fact3DPURHUWZFW4, fact5KZKHFFCAQA3, factQEE4GMWXAK2U, factMGM6SYXBGEY5, factDROITFPT43DP, factEFKHVN7KGNQ6, factVRT52CZ23DWB, fact5ZC43SYJTLI6, factQTTRYAATNXJL, factSJMUT53TBZFD, fact6C4C47IAXTBV, factWPHC7NGAOY6K, factODBMMWL57BQZ, factQQGCGFXZHK66, factY4D6BO5Z7ITP, factR4HOE45XGVZC, factGDIEKCAV43JJ, factZGLSL6UEPESE, factEEX3VE7E3MYW, fact5UL3X4FHBBUR, fact3LBPVXGFSVDM, factMHCKEFLNJKBE, fact274T6TACIAFA, factHZZTDQKHY5DQ, factMIEGQ3XUCKM5⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises157 : Core.studyRow (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare)) = (fun i ↦ (134430604 : Nat).testBit i.val) :=
  Core.mk_realises 134430604 (dec_false factSR4SHVRSSU6V) (dec_false factW7DD6B5NVSGO) (dec_true fact5X3AOSLNOTGF) (dec_true fact3DPURHUWZFW4) (dec_false fact5KZKHFFCAQA3) (dec_false factQEE4GMWXAK2U) (dec_false factMGM6SYXBGEY5) (dec_true factDROITFPT43DP) (dec_true factEFKHVN7KGNQ6) (dec_true factVRT52CZ23DWB) (dec_true fact5ZC43SYJTLI6) (dec_true factQTTRYAATNXJL) (dec_true factSJMUT53TBZFD) (dec_true fact6C4C47IAXTBV) (dec_false factWPHC7NGAOY6K) (dec_false factODBMMWL57BQZ) (dec_true factQQGCGFXZHK66) (dec_true factY4D6BO5Z7ITP) (dec_false factR4HOE45XGVZC) (dec_false factGDIEKCAV43JJ) (dec_false factZGLSL6UEPESE) (dec_false factEEX3VE7E3MYW) (dec_false fact5UL3X4FHBBUR) (dec_false fact3LBPVXGFSVDM) (dec_false factMHCKEFLNJKBE) (dec_false fact274T6TACIAFA) (dec_false factHZZTDQKHY5DQ) (dec_true factMIEGQ3XUCKM5)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow157 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134430604 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare)), inferInstance, ⟨factR3HRFSEJ7Z5K, factUY7WHFJC63WV⟩, realises157⟩
-- 0011000011111100000000000111: alexandroff-square
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness171 : (¬(Finite TopologyByExample.AlexandroffSquare)) ∧ (¬(Countable TopologyByExample.AlexandroffSquare)) ∧ (Cardinal.mk TopologyByExample.AlexandroffSquare ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.AlexandroffSquare) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffSquare)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffSquare)) ∧ (¬(∀ S : Set (Set TopologyByExample.AlexandroffSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.AlexandroffSquare)) ∧ (FrechetUrysohnSpace TopologyByExample.AlexandroffSquare) ∧ (SequentialSpace TopologyByExample.AlexandroffSquare) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.AlexandroffSquare) ∧ (TopologyByExample.RadialSpace TopologyByExample.AlexandroffSquare) ∧ (SeqCompactSpace TopologyByExample.AlexandroffSquare) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.AlexandroffSquare) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.AlexandroffSquare)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.AlexandroffSquare)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.AlexandroffSquare)) ∧ (¬(CompletelyNormalSpace TopologyByExample.AlexandroffSquare)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.AlexandroffSquare)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.AlexandroffSquare)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.AlexandroffSquare)) ∧ (¬(ExtremallyDisconnected TopologyByExample.AlexandroffSquare)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.AlexandroffSquare)) ∧ (¬(∃ o : LinearOrder TopologyByExample.AlexandroffSquare, @OrderTopology TopologyByExample.AlexandroffSquare _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.AlexandroffSquare)) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.AlexandroffSquare) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.AlexandroffSquare) ∧ (PreconnectedSpace TopologyByExample.AlexandroffSquare) := ⟨Shared01.factTK4SHPQ3ON7N, Shared01.fact3J3WBB5FV576, Shared01.factEWCMZ7W3NYDV, Shared01.factMNOKCKFFB3NS, Shared01.factIVQHR6TJ2TEY, Shared01.factPPHTEE5VIXSR, Shared01.factUX2ETHJ7NYSX, Shared01.factALWHARIXWMZN, Shared01.fact2BPWZXOFLPLL, Shared01.factJJNK7CLPF6B3, Shared01.factGEFAVG6FBZHR, Shared01.factUV4ANKHM5FVD, Shared01.fact4QIM27B2EO2E, Shared01.factYMZMCC7GCRIO, Shared01.fact6MBT7K2KFH3G, Shared01.factA2QEQBUWDNCX, Shared01.factLUJRQX5JUUFF, Shared01.factXF4ZGH2DA7LT, Shared01.fact4K6OHSZU25KL, Shared01.factFSHEHO4ZJESH, Shared01.fact36D2E5ILO3RR, factA5TM5E43L3OR, Shared01.factMWAYUFYM7ND5, factJCCPUHGAPBJP, factGUI4OQRTLLCX, Shared01.fact453N2PEUYAEX, Shared01.factLJAHRVGJU5AL, Shared01.factWNPUHJW43KAM⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises171 : Core.studyRow (TopologyByExample.AlexandroffSquare) = (fun i ↦ (234897164 : Nat).testBit i.val) :=
  Core.mk_realises 234897164 (dec_false Shared01.factTK4SHPQ3ON7N) (dec_false Shared01.fact3J3WBB5FV576) (dec_true Shared01.factEWCMZ7W3NYDV) (dec_true Shared01.factMNOKCKFFB3NS) (dec_false Shared01.factIVQHR6TJ2TEY) (dec_false Shared01.factPPHTEE5VIXSR) (dec_false Shared01.factUX2ETHJ7NYSX) (dec_false Shared01.factALWHARIXWMZN) (dec_true Shared01.fact2BPWZXOFLPLL) (dec_true Shared01.factJJNK7CLPF6B3) (dec_true Shared01.factGEFAVG6FBZHR) (dec_true Shared01.factUV4ANKHM5FVD) (dec_true Shared01.fact4QIM27B2EO2E) (dec_true Shared01.factYMZMCC7GCRIO) (dec_false Shared01.fact6MBT7K2KFH3G) (dec_false Shared01.factA2QEQBUWDNCX) (dec_false Shared01.factLUJRQX5JUUFF) (dec_false Shared01.factXF4ZGH2DA7LT) (dec_false Shared01.fact4K6OHSZU25KL) (dec_false Shared01.factFSHEHO4ZJESH) (dec_false Shared01.fact36D2E5ILO3RR) (dec_false factA5TM5E43L3OR) (dec_false Shared01.factMWAYUFYM7ND5) (dec_false factJCCPUHGAPBJP) (dec_false factGUI4OQRTLLCX) (dec_true Shared01.fact453N2PEUYAEX) (dec_true Shared01.factLJAHRVGJU5AL) (dec_true Shared01.factWNPUHJW43KAM)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow171 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (234897164 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.AlexandroffSquare), inferInstance, ⟨Shared01.factZZVARKLDOYBJ, Shared01.factSVU3IUWO4PRK⟩, realises171⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
