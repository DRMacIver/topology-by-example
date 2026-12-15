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
public import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.CompactHausdorffBatch6CorEb
public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BlockPermutations
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CardinalityBoundCoverage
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
import TopologyByExample.Theorems.CompactTests
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.CompletelyNormalCoherent
import TopologyByExample.Theorems.ConeIntegers
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.CountableSpread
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
import TopologyByExample.Theorems.MediumCluster9MainClosures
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
import TopologyByExample.Theorems.SeparationMore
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
import TopologyByExample.Theorems.SquareConeArcs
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
Generated witness proof shard 01 for explicit study spaces.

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
private noncomputable abbrev spIL6IXJGNXIYF := TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)
private noncomputable abbrev spJXXLS47HBEUV := TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)
private noncomputable abbrev spMNBYQG5EKLJE := (TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)
private noncomputable abbrev spDZNOEBWDTQO7 := (TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)
private noncomputable abbrev spSQZ5KGKWH72V := (TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)
private noncomputable abbrev spAYBISIOQWDFT := (TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)
private noncomputable abbrev sp6HMY2CAORQRZ := (TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)
private noncomputable abbrev spRPCXNACGJ3HX := (TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)
private theorem factARWCBF24WEUC : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.hasNontrivialConvergentSequence
private theorem factZVEZRLAVQFTA : ¬(Finite TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic2LID34P6SCUI _ _ factARWCBF24WEUC (fun _ ↦ «conditional_rule.finite-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionOTWLLEUKW2HT : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := by
  have h4 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  exact h4
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionIMGGUEOVB35I : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := by
  have h6 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  exact h6
private theorem factNQ5UMOCVRACP : ¬(Finite (spMNBYQG5EKLJE)) :=
  have _h5 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := conditionOTWLLEUKW2HT
  have _h7 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := conditionIMGGUEOVB35I
  propLogicEORSNBC7IGRK _ _ _ factZVEZRLAVQFTA («conditional_rule.product-finite» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact3SCQL2XWYUXR : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.ConnectedLexicographicCubeKappa.Space) := TopologyByExample.Theorems.MediumCluster9MainClosures.connectedLexicographicCubeKappa_not_hasCountableDispersionSet
private theorem factKNENZVX2BG4D : ¬(Countable TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogicHSOW4744KAQM _ _ fact3SCQL2XWYUXR (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact3G3JLF7T3Q6A : ¬(Countable (spMNBYQG5EKLJE)) :=
  have _h12 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := conditionOTWLLEUKW2HT
  have _h13 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := conditionIMGGUEOVB35I
  propLogicEORSNBC7IGRK _ _ _ factKNENZVX2BG4D («conditional_rule.product-countable» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem factPVJKHB7DR4ND : ¬(Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space ≤ Cardinal.continuum) := TopologyByExample.ConnectedLexicographicCubeKappa.not_cardinalityAtMostContinuum
private theorem factYJC2ENQJ2G5G : ¬(Cardinal.mk (spMNBYQG5EKLJE) ≤ Cardinal.continuum) :=
  have _h16 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := conditionOTWLLEUKW2HT
  have _h17 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := conditionIMGGUEOVB35I
  propLogicEORSNBC7IGRK _ _ _ factPVJKHB7DR4ND («conditional_rule.product-cardinality-at-most-c» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact4HJ4RUJHMPTN : TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.weightAtMostContinuum
private theorem factDFCKZ42RRVFI : TopologyByExample.WeightAtMostContinuum TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.weightAtMostContinuum
private theorem factJVFPJOAKANS5 : TopologyByExample.WeightAtMostContinuum (spMNBYQG5EKLJE) :=
  propLogicZ5QG5UVBVFQI _ _ _ fact4HJ4RUJHMPTN factDFCKZ42RRVFI (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact5LUQUARZLXWC : CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.compactSpace
private theorem factJVAIALNJJGLC : T2Space TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.t2Space
private theorem factR3OVPSATYAUN : ¬(FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogicKLNOMKWJHMBL _ _ _ _ fact5LUQUARZLXWC factJVAIALNJJGLC factPVJKHB7DR4ND (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem factS2IGRFBKXYYA : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogicBTI3WTX5LYSO _ _ factR3OVPSATYAUN (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem factVTACRYYLTGNX : ¬(TopologicalSpace.MetrizableSpace (spMNBYQG5EKLJE)) :=
  have _h26 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := conditionOTWLLEUKW2HT
  have _h27 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := conditionIMGGUEOVB35I
  propLogicEORSNBC7IGRK _ _ _ factS2IGRFBKXYYA («conditional_rule.product-metrizable» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact654VFY2SNXJF : ¬(∀ S : Set (Set TopologyByExample.LexicographicIntervalCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LexicographicIntervalCantor.not_countableChainCondition
private theorem factXPHB3VIOLMJ7 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogicBTI3WTX5LYSO _ _ fact654VFY2SNXJF (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem factXR6XYWFUWGDI : ¬(TopologicalSpace.SeparableSpace (spMNBYQG5EKLJE)) :=
  have _h32 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := conditionIMGGUEOVB35I
  propLogicFMFBO3QBI4TO _ _ factXPHB3VIOLMJ7 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem factATHKTIPK2OCP : ¬(∀ S : Set (Set (spMNBYQG5EKLJE)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h35 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := conditionIMGGUEOVB35I
  propLogicFMFBO3QBI4TO _ _ fact654VFY2SNXJF («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem factA2YVL36ZLFOG : ¬(FirstCountableTopology (spMNBYQG5EKLJE)) :=
  have _h38 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := conditionOTWLLEUKW2HT
  propLogicFMFBO3QBI4TO _ _ factR3OVPSATYAUN («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem factVHOKMJST4BVF : ¬(SequentialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic2I2ZZXXGPT5M _ _ _ _ factJVAIALNJJGLC factDFCKZ42RRVFI factPVJKHB7DR4ND (fun _ _ _ ↦ «conditional_rule.t2-sequential-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem factRAOKDJAGLR5Y : ¬(SequentialSpace (spMNBYQG5EKLJE)) :=
  have _h44 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := conditionOTWLLEUKW2HT
  have _h45 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := conditionIMGGUEOVB35I
  propLogicYVBQRYXDBRBZ _ _ _ factVHOKMJST4BVF («conditional_rule.product-sequential-factors» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem factGVLLOYPKQBV4 : ¬(FrechetUrysohnSpace (spMNBYQG5EKLJE)) :=
  propLogicHSOW4744KAQM _ _ factRAOKDJAGLR5Y (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (spMNBYQG5EKLJE)))
private theorem factXYSGPRAUEL3D : ∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder := TopologyByExample.ConnectedLexicographicCubeKappa.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factA3POXPTCVWTW : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
  have h50 : (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) → (TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ConnectedLexicographicCubeKappa.Space
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space)
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space)
  have h49 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := propLogicNDFIW4KYMVYV (TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) factXYSGPRAUEL3D factR3OVPSATYAUN h50
  exact h49
private theorem factXFQVHYNMGOZU : ¬(TopologyByExample.CountablyTightSpace (spMNBYQG5EKLJE)) :=
  have _h51 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := conditionOTWLLEUKW2HT
  have _h52 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := conditionIMGGUEOVB35I
  propLogicYVBQRYXDBRBZ _ _ _ factA3POXPTCVWTW («conditional_rule.product-countable-tightness-factors» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact4B7XNF6GK7GJ : T2Space TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.t2Space
private theorem factWPKVO7UAHJE4 : T1Space TopologyByExample.LexicographicIntervalCantor.Space :=
  propLogicOVQ5B3QYRHE2 _ _ fact4B7XNF6GK7GJ (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem factTWZ2NEAOIGBE : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.hasNontrivialConvergentSequence
private theorem factBINI3GZB5YZF : ¬(TopologyByExample.RadialSpace (spMNBYQG5EKLJE)) :=
  propLogicPJMUZAZIDRS5 _ _ _ _ _ _ _ factWPKVO7UAHJE4 factA3POXPTCVWTW factTWZ2NEAOIGBE («conditional_rule.product-not-radial-non-countably-tight-convergent-sequence» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem factGCOPTGO4WRDL : ∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder := TopologyByExample.LexicographicIntervalCantor.linearlyOrderable
private theorem factM5HESXNAJE2K : CompactSpace TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.compactSpace
private theorem factKKCA3MDM6HVR : CountablyCompactSpace TopologyByExample.LexicographicIntervalCantor.Space :=
  propLogic2ONNXVYZFURY _ _ factM5HESXNAJE2K (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact4DLIAJTOEYAH : SeqCompactSpace TopologyByExample.LexicographicIntervalCantor.Space := by
  first
  | infer_instance
  |
    have h62 : (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) → (SeqCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicIntervalCantor.Space
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.LexicographicIntervalCantor.Space := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.LexicographicIntervalCantor.Space)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.LexicographicIntervalCantor.Space)
    have h59 : SeqCompactSpace TopologyByExample.LexicographicIntervalCantor.Space := propLogicIRMZMUXRMMDI (CountablyCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) (SeqCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) factGCOPTGO4WRDL factKKCA3MDM6HVR h62
    exact h59
private theorem factF3V7QI57YAUI : CountablyCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space :=
  propLogic2ONNXVYZFURY _ _ fact5LUQUARZLXWC (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factRUDVX2XWP7NH : SeqCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := by
  first
  | infer_instance
  |
    have h66 : (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (SeqCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.ConnectedLexicographicCubeKappa.Space
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)
    have h63 : SeqCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := propLogicIRMZMUXRMMDI (CountablyCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) (SeqCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) factXYSGPRAUEL3D factF3V7QI57YAUI h66
    exact h63
private theorem fact5T542YIBV5DB : SeqCompactSpace (spMNBYQG5EKLJE) :=
  propLogicZ5QG5UVBVFQI _ _ _ fact4DLIAJTOEYAH factRUDVX2XWP7NH (fun _ _ ↦ «conditional_rule.product-sequentially-compact.forward» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem factZC4QT3VA5ITY : TopologyByExample.HasNontrivialConvergentSequence (spMNBYQG5EKLJE) :=
  have _h69 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := conditionOTWLLEUKW2HT
  have _h70 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := conditionIMGGUEOVB35I
  propLogic6HVVHUFGWDES _ _ _ factARWCBF24WEUC («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem factBBRDAEXZI3IH : T2Space (spMNBYQG5EKLJE) :=
  propLogicZ5QG5UVBVFQI _ _ _ fact4B7XNF6GK7GJ factJVAIALNJJGLC (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact4X55JAZ34DPM : ¬(TopologyByExample.ContainsBetaNat (spMNBYQG5EKLJE)) :=
  propLogicZGL55DEJL2HQ _ _ _ factBBRDAEXZI3IH fact5T542YIBV5DB (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (spMNBYQG5EKLJE)))
private theorem factUQJWCL5GKUW5 : TopologyByExample.CompactTests.KOmega false TopologyByExample.LexicographicIntervalCantor.Space :=
  propLogic2ONNXVYZFURY _ _ factM5HESXNAJE2K (fun _ ↦ «conditional_rule.compact-implies-k-omega-1-space» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem factKXEV7YTMWGY2 : ¬(TopologyByExample.CountableSpread TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogicBTI3WTX5LYSO _ _ fact654VFY2SNXJF (fun _ ↦ «conditional_rule.countable-spread-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem factUGQ65JAQX3C7 : ¬(TopologyByExample.GDeltaSpace TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic4UB2S7LKD7V7 _ _ _ factUQJWCL5GKUW5 factKXEV7YTMWGY2 (fun _ h2 ↦ «conditional_rule.gdelta-space-k-omega-1-space-implies-countable-spread» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (h2 := h2))
private theorem factDQBLUD43QBZU : ¬(PerfectlyNormalSpace TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogicBTI3WTX5LYSO _ _ factUGQ65JAQX3C7 (fun _ ↦ «conditional_rule.perfectly-normal-implies-gdelta-space» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem factM6KU5OFLLE4V : ¬(PerfectlyNormalSpace (spMNBYQG5EKLJE)) :=
  have _h85 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := conditionIMGGUEOVB35I
  propLogicFMFBO3QBI4TO _ _ factDQBLUD43QBZU («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factDKX5JIFSMUDW : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
  have h89 : (CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ConnectedLexicographicCubeKappa.Space
    intro h1 h2 h3
    let : CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := h1
    let : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := h3
    first
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := h2) : FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space)
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space)
  have h88 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := propLogicJ54KLJ3CLPXU (CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) fact5LUQUARZLXWC factXYSGPRAUEL3D factR3OVPSATYAUN h89
  exact h88
private theorem factB73NZ4VOOKCU : ¬(TopologyByExample.HereditarilyParacompactSpace (spMNBYQG5EKLJE)) :=
  have _h90 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := conditionOTWLLEUKW2HT
  have _h91 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := conditionIMGGUEOVB35I
  propLogicYVBQRYXDBRBZ _ _ _ factDKX5JIFSMUDW («conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem factDMH6IDG2GQAE : ¬(PerfectlyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic35ABAMOZBBM3 _ _ _ factF3V7QI57YAUI factR3OVPSATYAUN (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem factD3H7IG4LUZAG : FirstCountableTopology TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.firstCountableTopology
private theorem factR7WCW6L4GVDR : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LexicographicIntervalCantor.Space) := TopologyByExample.LexicographicIntervalCantor.not_scatteredSpace
private theorem factSMWED6VZTDUE : ¬(DiscreteTopology TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogicHSOW4744KAQM _ _ factR7WCW6L4GVDR (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact3FAOZYQ3BPC4 : ¬(CompletelyNormalSpace (spMNBYQG5EKLJE)) :=
  propLogicQVZ43UGTFQBG _ _ _ _ _ _ _ _ _ factDMH6IDG2GQAE factWPKVO7UAHJE4 factD3H7IG4LUZAG factSMWED6VZTDUE («conditional_rule.product-first-countable-not-completely-normal» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factP54SDJHBDTDK : TopologyByExample.RadialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := by
  first
  | infer_instance
  |
    have h103 : (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) → (TopologyByExample.RadialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.ConnectedLexicographicCubeKappa.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)
    have h102 : TopologyByExample.RadialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := propLogic2ONNXVYZFURY (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) (TopologyByExample.RadialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) factXYSGPRAUEL3D h103
    exact h102
private theorem factLMY5ZUKK6W27 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogicACVFWZZZLADW _ _ _ _ factJVAIALNJJGLC factP54SDJHBDTDK factPVJKHB7DR4ND (fun _ _ _ ↦ «conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem factJ2IDKJNLSL7L : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogicHSOW4744KAQM _ _ factLMY5ZUKK6W27 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem factRXSVXU2WTNLA : ¬(TopologyByExample.HereditarilySeparableSpace (spMNBYQG5EKLJE)) :=
  have _h106 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := conditionOTWLLEUKW2HT
  have _h107 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := conditionIMGGUEOVB35I
  propLogicYVBQRYXDBRBZ _ _ _ factJ2IDKJNLSL7L («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem factFGRMOSFCWGOT : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic4UB2S7LKD7V7 _ _ _ factDFCKZ42RRVFI factPVJKHB7DR4ND (fun _ _ ↦ «conditional_rule.scattered-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem factJB4M2JKIRQX4 : ¬(TopologyByExample.ScatteredSpace (spMNBYQG5EKLJE)) :=
  have _h112 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := conditionOTWLLEUKW2HT
  have _h113 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := conditionIMGGUEOVB35I
  propLogicEORSNBC7IGRK _ _ _ factFGRMOSFCWGOT («conditional_rule.product-scattered» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact2TBCM4O24Y6J : T1Space TopologyByExample.ConnectedLexicographicCubeKappa.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factJVAIALNJJGLC (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact2XKC3L6YV2M5 : T0Space TopologyByExample.ConnectedLexicographicCubeKappa.Space :=
  propLogicOVQ5B3QYRHE2 _ _ fact2TBCM4O24Y6J (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem factKRWORFZVS242 : ¬(TotallyDisconnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogicBTI3WTX5LYSO _ _ fact3SCQL2XWYUXR (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem factCF633C5S5WJN : ¬(TotallySeparatedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogicBTI3WTX5LYSO _ _ factKRWORFZVS242 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem factDGHQFT5OEQ4S : ¬(ZeroDimensionalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogicCEAWPNL42FWE _ _ _ fact2XKC3L6YV2M5 factCF633C5S5WJN (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact57EIEEARQHGI : ¬(ZeroDimensionalSpace (spMNBYQG5EKLJE)) :=
  have _h126 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := conditionOTWLLEUKW2HT
  have _h127 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := conditionIMGGUEOVB35I
  propLogicEORSNBC7IGRK _ _ _ factDGHQFT5OEQ4S («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem factBN37MEUS7JAB : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogicMWKKQGY7A2YT _ _ factTWZ2NEAOIGBE (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem factTZPF4TFP4I6S : ¬(ExtremallyDisconnected TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogicT6Q6UI2ZKA6R _ _ _ fact4B7XNF6GK7GJ factBN37MEUS7JAB (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem factI7PVU4IZBURC : ¬(ExtremallyDisconnected (spMNBYQG5EKLJE)) :=
  have _h134 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := conditionIMGGUEOVB35I
  propLogicFMFBO3QBI4TO _ _ factTZPF4TFP4I6S («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem factINJ745QVWQMO : TopologyByExample.CompactTests.KOmega false TopologyByExample.ConnectedLexicographicCubeKappa.Space :=
  propLogic2ONNXVYZFURY _ _ fact5LUQUARZLXWC (fun _ ↦ «conditional_rule.compact-implies-k-omega-1-space» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem factYEUBQBLSKY2H : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space :=
  propLogicNA4FZDH3CX7X _ _ _ factINJ745QVWQMO factJVAIALNJJGLC (fun h1 _ ↦ «conditional_rule.k-omega-1-space-t2-implies-functionally-hausdorff» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (h1 := h1))
private theorem factJMSAFHATOPSH : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogicMWKKQGY7A2YT _ _ factARWCBF24WEUC (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem factR3Q3PHZVMH7H : ¬(TopologyByExample.FSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogicNXLAYIACK4BU _ _ _ factYEUBQBLSKY2H factJMSAFHATOPSH (fun _ _ ↦ «conditional_rule.functionally-hausdorff-f-space-implies-sequentially-discrete» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem factDERSKLJDDIJM : ¬(TopologyByExample.FSpace (spMNBYQG5EKLJE)) :=
  have _h145 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := conditionOTWLLEUKW2HT
  have _h146 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := conditionIMGGUEOVB35I
  propLogicYVBQRYXDBRBZ _ _ _ factR3Q3PHZVMH7H («conditional_rule.product-f-space-factors» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factKCN3G4TS6KDG : ¬(∃ o : LinearOrder (spMNBYQG5EKLJE), @OrderTopology (spMNBYQG5EKLJE) _ o.toPreorder) := by
  have h149 : (∃ o : LinearOrder (spMNBYQG5EKLJE), @OrderTopology (spMNBYQG5EKLJE) _ o.toPreorder) → (CompletelyNormalSpace (spMNBYQG5EKLJE)) := by
    clear * -
    let X : Type _ := spMNBYQG5EKLJE
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (spMNBYQG5EKLJE))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (spMNBYQG5EKLJE))
  have h148 : ¬(∃ o : LinearOrder (spMNBYQG5EKLJE), @OrderTopology (spMNBYQG5EKLJE) _ o.toPreorder) := propLogicBTI3WTX5LYSO (CompletelyNormalSpace (spMNBYQG5EKLJE)) (∃ o : LinearOrder (spMNBYQG5EKLJE), @OrderTopology (spMNBYQG5EKLJE) _ o.toPreorder) fact3FAOZYQ3BPC4 h149
  exact h148
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factU3OTTN3WABSW : ¬(∀ S : Set (Set TopologyByExample.ConnectedLexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  have h153 : (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) → (∀ S : Set (Set TopologyByExample.ConnectedLexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ConnectedLexicographicCubeKappa.Space
    intro h1 h2
    first
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space)
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space)
  have h152 : ¬(∀ S : Set (Set TopologyByExample.ConnectedLexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := propLogicNDFIW4KYMVYV (∀ S : Set (Set TopologyByExample.ConnectedLexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) factXYSGPRAUEL3D factR3OVPSATYAUN h153
  exact h152
private theorem factDX4N6V6MVUQV : ¬(TopologyByExample.DyadicSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogicBTI3WTX5LYSO _ _ factU3OTTN3WABSW (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem factWVSNAEKOYNLU : ¬(TopologyByExample.DyadicSpace (spMNBYQG5EKLJE)) :=
  have _h155 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := conditionOTWLLEUKW2HT
  have _h156 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := conditionIMGGUEOVB35I
  propLogicEORSNBC7IGRK _ _ _ factDX4N6V6MVUQV («conditional_rule.product-dyadic» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem factIHQLB35PHWG3 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic4UB2S7LKD7V7 _ _ _ factDFCKZ42RRVFI factPVJKHB7DR4ND (fun _ _ ↦ «conditional_rule.corson-compact-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem factNCL7X4L7EB5M : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogicBTI3WTX5LYSO _ _ factIHQLB35PHWG3 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem factR5DQHU3XADHD : ¬(TopologyByExample.EberleinCompactSpace (spMNBYQG5EKLJE)) :=
  have _h163 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := conditionOTWLLEUKW2HT
  have _h164 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := conditionIMGGUEOVB35I
  propLogicEORSNBC7IGRK _ _ _ factNCL7X4L7EB5M («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem factRS3JZYTIPUYE : ¬(TopologyByExample.CorsonCompactSpace (spMNBYQG5EKLJE)) :=
  have _h167 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := conditionOTWLLEUKW2HT
  have _h168 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := conditionIMGGUEOVB35I
  propLogicEORSNBC7IGRK _ _ _ factIHQLB35PHWG3 («conditional_rule.product-corson-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem factUNA64QYQMBH6 : ¬(PreconnectedSpace TopologyByExample.LexicographicIntervalCantor.Space) := TopologyByExample.LexicographicIntervalCantor.not_preconnectedSpace
private theorem factFNAG3QMWM4IN : ¬(PreconnectedSpace (spMNBYQG5EKLJE)) :=
  have _h171 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := conditionOTWLLEUKW2HT
  have _h172 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := conditionIMGGUEOVB35I
  propLogic6LDRQV7FJAA5 _ _ _ factUNA64QYQMBH6 («conditional_rule.product-connected» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact6JDIVX7L6B4W : CompactSpace (spMNBYQG5EKLJE) :=
  propLogicZ5QG5UVBVFQI _ _ _ factM5HESXNAJE2K fact5LUQUARZLXWC (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem factBFL7UAOUEMUZ : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.hasNontrivialConvergentSequence
private theorem factTCX445UVOYB6 : ¬(Finite TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic2LID34P6SCUI _ _ factBFL7UAOUEMUZ (fun _ ↦ «conditional_rule.finite-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition3TLNJXAAONPH : Nonempty TopologyByExample.LexicographicCubeKappa.Space := by
  have h180 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  exact h180
private theorem factKPI5SUVGCKI5 : ¬(Finite (spAYBISIOQWDFT)) :=
  have _h179 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := conditionOTWLLEUKW2HT
  have _h181 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition3TLNJXAAONPH
  propLogicEORSNBC7IGRK _ _ _ factTCX445UVOYB6 («conditional_rule.product-finite» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem factKEZVPMA2G6P3 : CompactSpace TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.compactSpace
private theorem factFLQQTHVD6JIT : T2Space TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.t2Space
private theorem factVJ36BAJAKKA2 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LexicographicCubeKappa.Space) := TopologyByExample.LexicographicCubeKappa.not_scatteredSpace
private theorem fact2FNPTDH6JSBW : ¬(Countable TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogicFWRLLQ4LAOT4 _ _ _ _ factKEZVPMA2G6P3 factFLQQTHVD6JIT factVJ36BAJAKKA2 (fun _ _ _ ↦ «conditional_rule.compact-t2-countable-implies-scattered» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem factGUSMPEHKOELY : ¬(Countable (spAYBISIOQWDFT)) :=
  have _h186 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := conditionOTWLLEUKW2HT
  have _h187 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition3TLNJXAAONPH
  propLogicEORSNBC7IGRK _ _ _ fact2FNPTDH6JSBW («conditional_rule.product-countable» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact72OWAGDHCNUN : ¬(Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum) := TopologyByExample.LexicographicCubeKappa.not_cardinalityAtMostContinuum
private theorem factCMFE6CZUU7B7 : ¬(Cardinal.mk (spAYBISIOQWDFT) ≤ Cardinal.continuum) :=
  have _h190 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := conditionOTWLLEUKW2HT
  have _h191 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition3TLNJXAAONPH
  propLogicEORSNBC7IGRK _ _ _ fact72OWAGDHCNUN («conditional_rule.product-cardinality-at-most-c» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem factTJEISAD7KLWM : TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.weightAtMostContinuum
private theorem factML5RZLJBX5X6 : TopologyByExample.WeightAtMostContinuum (spAYBISIOQWDFT) :=
  propLogicZ5QG5UVBVFQI _ _ _ fact4HJ4RUJHMPTN factTJEISAD7KLWM (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem factFDE6NL325QIF : ¬(FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogicKLNOMKWJHMBL _ _ _ _ factKEZVPMA2G6P3 factFLQQTHVD6JIT fact72OWAGDHCNUN (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem factMWINHAKY6XSE : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogicBTI3WTX5LYSO _ _ factFDE6NL325QIF (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem factGVFFM6JAUNCC : ¬(TopologicalSpace.MetrizableSpace (spAYBISIOQWDFT)) :=
  have _h200 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := conditionOTWLLEUKW2HT
  have _h201 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition3TLNJXAAONPH
  propLogicEORSNBC7IGRK _ _ _ factMWINHAKY6XSE («conditional_rule.product-metrizable» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem factRYNS7YOEDPIU : ¬(TopologicalSpace.SeparableSpace (spAYBISIOQWDFT)) :=
  have _h204 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition3TLNJXAAONPH
  propLogicFMFBO3QBI4TO _ _ factXPHB3VIOLMJ7 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem factUJ7XZSZV52CT : ¬(∀ S : Set (Set (spAYBISIOQWDFT)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h207 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition3TLNJXAAONPH
  propLogicFMFBO3QBI4TO _ _ fact654VFY2SNXJF («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem factXYVEUE6OFWLH : ¬(FirstCountableTopology (spAYBISIOQWDFT)) :=
  have _h210 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := conditionOTWLLEUKW2HT
  propLogicFMFBO3QBI4TO _ _ factFDE6NL325QIF («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem factKMM5BN7UMB7T : ¬(SequentialSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic2I2ZZXXGPT5M _ _ _ _ factFLQQTHVD6JIT factTJEISAD7KLWM fact72OWAGDHCNUN (fun _ _ _ ↦ «conditional_rule.t2-sequential-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact3EQQ73U3Y6RK : ¬(SequentialSpace (spAYBISIOQWDFT)) :=
  have _h216 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := conditionOTWLLEUKW2HT
  have _h217 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition3TLNJXAAONPH
  propLogicYVBQRYXDBRBZ _ _ _ factKMM5BN7UMB7T («conditional_rule.product-sequential-factors» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem factMSKDTATSXTCH : ¬(FrechetUrysohnSpace (spAYBISIOQWDFT)) :=
  propLogicHSOW4744KAQM _ _ fact3EQQ73U3Y6RK (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (spAYBISIOQWDFT)))
private theorem fact7PMJJVNDESPB : ∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder := TopologyByExample.LexicographicCubeKappa.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factL5TXBEHCZQMA : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space) := by
  have h222 : (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space) → (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
  have h221 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space) := propLogicNDFIW4KYMVYV (TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space) (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) fact7PMJJVNDESPB factFDE6NL325QIF h222
  exact h221
private theorem fact4JGW63I6ZBR2 : ¬(TopologyByExample.CountablyTightSpace (spAYBISIOQWDFT)) :=
  have _h223 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := conditionOTWLLEUKW2HT
  have _h224 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition3TLNJXAAONPH
  propLogicYVBQRYXDBRBZ _ _ _ factL5TXBEHCZQMA («conditional_rule.product-countable-tightness-factors» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem factQJO53FCL6DAE : ¬(TopologyByExample.RadialSpace (spAYBISIOQWDFT)) :=
  propLogicPJMUZAZIDRS5 _ _ _ _ _ _ _ factWPKVO7UAHJE4 factL5TXBEHCZQMA factTWZ2NEAOIGBE («conditional_rule.product-not-radial-non-countably-tight-convergent-sequence» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem factWY77CMYXZOH6 : CountablyCompactSpace TopologyByExample.LexicographicCubeKappa.Space :=
  propLogic2ONNXVYZFURY _ _ factKEZVPMA2G6P3 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact5EUGQIFWUZRC : SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space := by
  first
  | infer_instance
  |
    have h232 : (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.LexicographicCubeKappa.Space) → (SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.LexicographicCubeKappa.Space := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space)
    have h229 : SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space := propLogicIRMZMUXRMMDI (CountablyCompactSpace TopologyByExample.LexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) (SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space) fact7PMJJVNDESPB factWY77CMYXZOH6 h232
    exact h229
private theorem factXMGO3YCB2FYX : SeqCompactSpace (spAYBISIOQWDFT) :=
  propLogicZ5QG5UVBVFQI _ _ _ fact4DLIAJTOEYAH fact5EUGQIFWUZRC (fun _ _ ↦ «conditional_rule.product-sequentially-compact.forward» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem factQXHRPLSTZNEA : TopologyByExample.HasNontrivialConvergentSequence (spAYBISIOQWDFT) :=
  have _h235 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := conditionOTWLLEUKW2HT
  have _h236 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition3TLNJXAAONPH
  propLogic6HVVHUFGWDES _ _ _ factBFL7UAOUEMUZ («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem factB536X2U7LIEE : T2Space (spAYBISIOQWDFT) :=
  propLogicZ5QG5UVBVFQI _ _ _ fact4B7XNF6GK7GJ factFLQQTHVD6JIT (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem factWLXK3VPFA5BD : ¬(TopologyByExample.ContainsBetaNat (spAYBISIOQWDFT)) :=
  propLogicZGL55DEJL2HQ _ _ _ factB536X2U7LIEE factXMGO3YCB2FYX (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (spAYBISIOQWDFT)))
private theorem factQD6C6W7SGMPW : ¬(PerfectlyNormalSpace (spAYBISIOQWDFT)) :=
  have _h243 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition3TLNJXAAONPH
  propLogicFMFBO3QBI4TO _ _ factDQBLUD43QBZU («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact33MYMUEDRXB4 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicCubeKappa.Space) := by
  have h247 : (CompactSpace TopologyByExample.LexicographicCubeKappa.Space) → (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicCubeKappa.Space) → (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
    intro h1 h2 h3
    let : CompactSpace TopologyByExample.LexicographicCubeKappa.Space := h1
    let : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicCubeKappa.Space := h3
    first
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := h2) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
  have h246 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicCubeKappa.Space) := propLogicJ54KLJ3CLPXU (CompactSpace TopologyByExample.LexicographicCubeKappa.Space) (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) factKEZVPMA2G6P3 fact7PMJJVNDESPB factFDE6NL325QIF h247
  exact h246
private theorem factOS7PKCXRUHBI : ¬(TopologyByExample.HereditarilyParacompactSpace (spAYBISIOQWDFT)) :=
  have _h248 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := conditionOTWLLEUKW2HT
  have _h249 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition3TLNJXAAONPH
  propLogicYVBQRYXDBRBZ _ _ _ fact33MYMUEDRXB4 («conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem factNXIJHCLGFKMV : ¬(PerfectlyNormalSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic35ABAMOZBBM3 _ _ _ factWY77CMYXZOH6 factFDE6NL325QIF (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem factGEMOYEZAGOKN : ¬(CompletelyNormalSpace (spAYBISIOQWDFT)) :=
  propLogicQVZ43UGTFQBG _ _ _ _ _ _ _ _ _ factNXIJHCLGFKMV factWPKVO7UAHJE4 factD3H7IG4LUZAG factSMWED6VZTDUE («conditional_rule.product-first-countable-not-completely-normal» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factXXFCLHUB67UB : TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space := by
  first
  | infer_instance
  |
    have h259 : (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space)
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space)
    have h258 : TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space := propLogic2ONNXVYZFURY (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) (TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space) fact7PMJJVNDESPB h259
    exact h258
private theorem factMV5BU4LAHOYY : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogicACVFWZZZLADW _ _ _ _ factFLQQTHVD6JIT factXXFCLHUB67UB fact72OWAGDHCNUN (fun _ _ _ ↦ «conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact7QEUEBVNEKSC : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogicHSOW4744KAQM _ _ factMV5BU4LAHOYY (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact73AKPWBAKS2T : ¬(TopologyByExample.HereditarilySeparableSpace (spAYBISIOQWDFT)) :=
  have _h262 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := conditionOTWLLEUKW2HT
  have _h263 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition3TLNJXAAONPH
  propLogicYVBQRYXDBRBZ _ _ _ fact7QEUEBVNEKSC («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem factMZFQPI2XHET3 : ¬(TopologyByExample.ScatteredSpace (spAYBISIOQWDFT)) :=
  have _h266 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := conditionOTWLLEUKW2HT
  have _h267 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition3TLNJXAAONPH
  propLogicEORSNBC7IGRK _ _ _ factVJ36BAJAKKA2 («conditional_rule.product-scattered» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem factMS3G6L45XKXU : ZeroDimensionalSpace TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.zeroDimensionalSpace
private theorem factPG66DQHBCEMY : ZeroDimensionalSpace TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.zeroDimensionalSpace
private theorem factRYHQTNGUV3BR : ZeroDimensionalSpace (spAYBISIOQWDFT) :=
  propLogicZ5QG5UVBVFQI _ _ _ factMS3G6L45XKXU factPG66DQHBCEMY (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact5E2ZDSXNQPQM : ¬(ExtremallyDisconnected (spAYBISIOQWDFT)) :=
  have _h272 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition3TLNJXAAONPH
  propLogicFMFBO3QBI4TO _ _ factTZPF4TFP4I6S («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem factAYUW2NYWAYSM : CompletelyRegularSpace TopologyByExample.LexicographicCubeKappa.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factPG66DQHBCEMY (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact3JOFTSOMLKHZ : ¬(TopologyByExample.FSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogicXQ3FXTAH5SJH _ _ _ _ factAYUW2NYWAYSM factFLQQTHVD6JIT factBFL7UAOUEMUZ (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem factEXZULS6GG43R : ¬(TopologyByExample.FSpace (spAYBISIOQWDFT)) :=
  have _h279 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := conditionOTWLLEUKW2HT
  have _h280 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition3TLNJXAAONPH
  propLogicYVBQRYXDBRBZ _ _ _ fact3JOFTSOMLKHZ («conditional_rule.product-f-space-factors» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact3ZRSVHPOLT6B : ¬(∃ o : LinearOrder (spAYBISIOQWDFT), @OrderTopology (spAYBISIOQWDFT) _ o.toPreorder) := by
  have h283 : (∃ o : LinearOrder (spAYBISIOQWDFT), @OrderTopology (spAYBISIOQWDFT) _ o.toPreorder) → (CompletelyNormalSpace (spAYBISIOQWDFT)) := by
    clear * -
    let X : Type _ := spAYBISIOQWDFT
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (spAYBISIOQWDFT))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (spAYBISIOQWDFT))
  have h282 : ¬(∃ o : LinearOrder (spAYBISIOQWDFT), @OrderTopology (spAYBISIOQWDFT) _ o.toPreorder) := propLogicBTI3WTX5LYSO (CompletelyNormalSpace (spAYBISIOQWDFT)) (∃ o : LinearOrder (spAYBISIOQWDFT), @OrderTopology (spAYBISIOQWDFT) _ o.toPreorder) factGEMOYEZAGOKN h283
  exact h282
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factSU3ZBGRD4X7L : ¬(∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  have h287 : (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
    intro h1 h2
    first
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
  have h286 : ¬(∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := propLogicNDFIW4KYMVYV (∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) fact7PMJJVNDESPB factFDE6NL325QIF h287
  exact h286
private theorem factBSZAU47NBC2W : ¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogicBTI3WTX5LYSO _ _ factSU3ZBGRD4X7L (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem factH6LI4CUSMSY4 : ¬(TopologyByExample.DyadicSpace (spAYBISIOQWDFT)) :=
  have _h289 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := conditionOTWLLEUKW2HT
  have _h290 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition3TLNJXAAONPH
  propLogicEORSNBC7IGRK _ _ _ factBSZAU47NBC2W («conditional_rule.product-dyadic» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact7JWF7K6R72YJ : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic4UB2S7LKD7V7 _ _ _ factTJEISAD7KLWM fact72OWAGDHCNUN (fun _ _ ↦ «conditional_rule.corson-compact-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem factWMSFE4E5DJNU : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogicBTI3WTX5LYSO _ _ fact7JWF7K6R72YJ (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem factSCAN2I65O3DD : ¬(TopologyByExample.EberleinCompactSpace (spAYBISIOQWDFT)) :=
  have _h297 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := conditionOTWLLEUKW2HT
  have _h298 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition3TLNJXAAONPH
  propLogicEORSNBC7IGRK _ _ _ factWMSFE4E5DJNU («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem factARHMKWZK2RAB : ¬(TopologyByExample.CorsonCompactSpace (spAYBISIOQWDFT)) :=
  have _h301 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := conditionOTWLLEUKW2HT
  have _h302 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition3TLNJXAAONPH
  propLogicEORSNBC7IGRK _ _ _ fact7JWF7K6R72YJ («conditional_rule.product-corson-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem factV2FQ7REHM3GW : ¬(PreconnectedSpace TopologyByExample.LexicographicCubeKappa.Space) := TopologyByExample.LexicographicCubeKappa.not_preconnectedSpace
private theorem factQLO5KLSJNQCP : ¬(PreconnectedSpace (spAYBISIOQWDFT)) :=
  have _h305 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := conditionOTWLLEUKW2HT
  have _h306 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition3TLNJXAAONPH
  propLogicEORSNBC7IGRK _ _ _ factV2FQ7REHM3GW («conditional_rule.product-connected» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem factTGMLCHLCWP7H : CompactSpace (spAYBISIOQWDFT) :=
  propLogicZ5QG5UVBVFQI _ _ _ factM5HESXNAJE2K factKEZVPMA2G6P3 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem factJ6T4M75ANJDS : ¬(Finite (sp6HMY2CAORQRZ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factUWVUJGGAAPKC («conditional_rule.sum-finite» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factEUXOKIMJJ56O : ¬(Countable (sp6HMY2CAORQRZ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factEYBB2HVQASXX («conditional_rule.sum-countable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factSJS436DDKPBY : ¬(Cardinal.mk (sp6HMY2CAORQRZ) ≤ Cardinal.continuum) :=
  propLogic6LDRQV7FJAA5 _ _ _ fact72OWAGDHCNUN («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factNDCUOZFNUZNB : TopologyByExample.WeightAtMostContinuum (sp6HMY2CAORQRZ) :=
  propLogicWZFWVUAVDWQS _ _ _ factTJEISAD7KLWM Shared00.factYLSRZDC6GL7L («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact2WOF4RZO2JOZ : ¬(TopologicalSpace.MetrizableSpace (sp6HMY2CAORQRZ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factQSNBNAICVQZC («conditional_rule.sum-metrizable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factGA5ECJS6UA4X : ¬(TopologicalSpace.SeparableSpace (sp6HMY2CAORQRZ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factCXZM6464L3HT («conditional_rule.sum-separable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factVLZLYX4QGZ2C : ¬(∀ S : Set (Set (sp6HMY2CAORQRZ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact3J6L3TXIJNFU («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact4K47IRS32H4R : ¬(FirstCountableTopology (sp6HMY2CAORQRZ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factFDE6NL325QIF («conditional_rule.sum-first-countable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factYNFHVNZUAIVT : ¬(FrechetUrysohnSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogicHSOW4744KAQM _ _ factKMM5BN7UMB7T (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact5TRH4V4UXQIL : ¬(FrechetUrysohnSpace (sp6HMY2CAORQRZ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factYNFHVNZUAIVT («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factALS77RP4HSWO : ¬(SequentialSpace (sp6HMY2CAORQRZ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factKMM5BN7UMB7T («conditional_rule.sum-sequential» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factLCNSUM2VP6NR : ¬(TopologyByExample.CountablyTightSpace (sp6HMY2CAORQRZ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factL5TXBEHCZQMA («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factSC46FW7DSXLT : TopologyByExample.RadialSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogicKYWSBY647C7G _ _ Shared00.factGHDVPNCEIFKI («conditional_rule.alexandroff-duplicate-radial» (X := (ℕ → Bool)))
private theorem fact5LXQBDOTI6EF : TopologyByExample.RadialSpace (sp6HMY2CAORQRZ) :=
  propLogicWZFWVUAVDWQS _ _ _ factXXFCLHUB67UB factSC46FW7DSXLT («conditional_rule.sum-radial» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact64F7OVFKPL6K : SeqCompactSpace (sp6HMY2CAORQRZ) :=
  propLogicWZFWVUAVDWQS _ _ _ fact5EUGQIFWUZRC Shared00.factH2AHY6CG4IWW («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factW2I4DJUQFRYB : TopologyByExample.HasNontrivialConvergentSequence (sp6HMY2CAORQRZ) :=
  propLogic6HVVHUFGWDES _ _ _ Shared00.fact6LADFWVW5UCH («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factUN4LFD4IJ5BR : CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space := by
  first
  | infer_instance
  |
    have h345 : (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space)
    have h344 : CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space := propLogicOVQ5B3QYRHE2 (CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) fact7PMJJVNDESPB h345
    exact h344
private theorem fact534F4K33FASK : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogicMWKKQGY7A2YT _ _ factUN4LFD4IJ5BR (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem factUXZWPT4YHREO : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.hereditarilyParacompactSpace
private theorem factRN5UJCZS4F4E : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic2LID34P6SCUI _ _ factUXZWPT4YHREO (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-hereditarily-paracompact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factPRTYGRNDRIGZ : ¬(TopologyByExample.ContainsBetaNat (sp6HMY2CAORQRZ)) :=
  propLogicSDYYPOFVIXUN _ _ _ fact534F4K33FASK factRN5UJCZS4F4E («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factAXKLMIYLXDAB : ¬(PerfectlyNormalSpace (sp6HMY2CAORQRZ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factM4TM5SNPEIIX («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact7R2WNB5KG6JN : ¬(TopologyByExample.HereditarilyParacompactSpace (sp6HMY2CAORQRZ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ fact33MYMUEDRXB4 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factAZYMLBUTRFSL : CompletelyNormalSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogicKYWSBY647C7G _ _ Shared00.factKSLWHEGVZ7VW («conditional_rule.alexandroff-duplicate-completely-normal» (X := (ℕ → Bool)))
private theorem fact4NGLLIC5PSVZ : CompletelyNormalSpace (sp6HMY2CAORQRZ) :=
  propLogicWZFWVUAVDWQS _ _ _ factUN4LFD4IJ5BR factAZYMLBUTRFSL («conditional_rule.sum-completely-normal» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factB2DZIIQZA7MV : ¬(TopologyByExample.HereditarilySeparableSpace (sp6HMY2CAORQRZ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factNWYNY2YDFVHN («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factB6Y3JJ4NLEZW : ¬(TopologyByExample.ScatteredSpace (sp6HMY2CAORQRZ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact4ZP32X2YN4CC («conditional_rule.sum-scattered» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact43IZTOW3WGXY : ZeroDimensionalSpace (sp6HMY2CAORQRZ) :=
  propLogicWZFWVUAVDWQS _ _ _ factPG66DQHBCEMY Shared00.factC64RAF3DNLIU («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factNJG6WRGSBQ3I : ¬(ExtremallyDisconnected (sp6HMY2CAORQRZ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factSX74XAKANO5S («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factVY57CBNRA7Q4 : ¬(TopologyByExample.FSpace (sp6HMY2CAORQRZ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factMPTOXAF56HZH («conditional_rule.sum-f-space» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factIJEJ5WKDNR6U : ¬(∃ o : LinearOrder (sp6HMY2CAORQRZ), @OrderTopology (sp6HMY2CAORQRZ) _ o.toPreorder) :=
  propLogicWLSQJ2RNPE6Z _ _ _ _ _ factKEZVPMA2G6P3 Shared00.fact6EQQNG2OQ3DL Shared00.factPAPHR2ZFGNVD («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factZAUYR63UHSGI : ¬(TopologyByExample.DyadicSpace (sp6HMY2CAORQRZ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factMRAG3HFSXI6Z («conditional_rule.sum-dyadic» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factORL77QFA6JQJ : ¬(TopologyByExample.EberleinCompactSpace (sp6HMY2CAORQRZ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factWMSFE4E5DJNU («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factZAKRWLF2VRUZ : ¬(TopologyByExample.CorsonCompactSpace (sp6HMY2CAORQRZ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ fact7JWF7K6R72YJ («conditional_rule.sum-corson-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionKP4MDLPLBWKL : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := by
  have h378 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  exact h378
private theorem factJKFO2KZAJYQT : ¬(PreconnectedSpace (sp6HMY2CAORQRZ)) :=
  have _h377 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition3TLNJXAAONPH
  have _h379 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := conditionKP4MDLPLBWKL
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factHTQZD63CH3DW : CompactSpace (sp6HMY2CAORQRZ) :=
  propLogicWZFWVUAVDWQS _ _ _ factKEZVPMA2G6P3 Shared00.fact6EQQNG2OQ3DL («conditional_rule.sum-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact7CLVFRHG6GA5 : T2Space (sp6HMY2CAORQRZ) :=
  propLogicWZFWVUAVDWQS _ _ _ factFLQQTHVD6JIT Shared00.factMTUEYHXTSV3W («conditional_rule.sum-t2» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factVZYQLENKH5LX : ¬(Finite (spRPCXNACGJ3HX)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factUWVUJGGAAPKC («conditional_rule.sum-finite» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem factEE5R73IUELUX : ¬(Countable (spRPCXNACGJ3HX)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factEYBB2HVQASXX («conditional_rule.sum-countable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact2M57WBRWBN6Y : Cardinal.mk (spRPCXNACGJ3HX) ≤ Cardinal.continuum :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factQAHRRFPIUSEZ Shared00.factM3H5PIHFB7P2 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact76I76DIG2WXH : TopologyByExample.WeightAtMostContinuum (spRPCXNACGJ3HX) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factYLSRZDC6GL7L Shared00.fact35X5PUNVS27S («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem factPXNI622KA53U : ¬(TopologicalSpace.MetrizableSpace (spRPCXNACGJ3HX)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factQSNBNAICVQZC («conditional_rule.sum-metrizable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem factZDWTB4T36PAU : ¬(TopologicalSpace.SeparableSpace (spRPCXNACGJ3HX)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factCXZM6464L3HT («conditional_rule.sum-separable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem factSDVI4C4RWEDG : ¬(∀ S : Set (Set (spRPCXNACGJ3HX)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact3J6L3TXIJNFU («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem factOZMMLFBKR7RX : FirstCountableTopology (spRPCXNACGJ3HX) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factGGJ36F4VEAKO Shared00.factHEXU44SQF4N3 («conditional_rule.sum-first-countable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem factFIWS7W6IX7AT : FrechetUrysohnSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic2ONNXVYZFURY _ _ Shared00.factGGJ36F4VEAKO (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factCWPQW7YFENWV : FrechetUrysohnSpace (spRPCXNACGJ3HX) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factFIWS7W6IX7AT Shared00.factEQVGDS6AE6EQ («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem factPOWQHLYW52XT : SequentialSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogicKYWSBY647C7G _ _ Shared00.factXCM3CNSFADM4 («conditional_rule.alexandroff-duplicate-sequential» (X := (ℕ → Bool)))
private theorem fact36RE45RXN362 : SequentialSpace (spRPCXNACGJ3HX) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factPOWQHLYW52XT Shared00.factJX3FBDEXTSWK («conditional_rule.sum-sequential» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem factBOQP6K5LGGDF : TopologyByExample.CountablyTightSpace (spRPCXNACGJ3HX) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factIJJXE2CG42CZ Shared00.factE6XCIZ3EPA4N («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem factQJUX5DYJUGGC : TopologyByExample.RadialSpace (spRPCXNACGJ3HX) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factSC46FW7DSXLT Shared00.factVHFYORSRS3CG («conditional_rule.sum-radial» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem factD3TUEUQSNLIT : SeqCompactSpace (spRPCXNACGJ3HX) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factH2AHY6CG4IWW Shared00.factLC3GA4QODHDO («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem factT576FHSJUXQF : TopologyByExample.HasNontrivialConvergentSequence (spRPCXNACGJ3HX) :=
  propLogicVQRFM6QVM4GF _ _ _ Shared00.fact6LADFWVW5UCH («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem factBUTW5X3UF4G7 : ¬(TopologyByExample.ContainsBetaNat (spRPCXNACGJ3HX)) :=
  propLogicJZ4QQWTL2QRT _ _ _ factRN5UJCZS4F4E Shared00.factVF3U2OJLET55 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact6OM2OODDIDNY : ¬(PerfectlyNormalSpace (spRPCXNACGJ3HX)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factM4TM5SNPEIIX («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem factGKWT6EZHNQW7 : TopologyByExample.HereditarilyParacompactSpace (spRPCXNACGJ3HX) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factUXZWPT4YHREO Shared00.fact3PCUU5SJFOXK («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem factUFTQKIFBD5UY : CompletelyNormalSpace (spRPCXNACGJ3HX) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factAZYMLBUTRFSL Shared00.fact6HYWVTPH4SIL («conditional_rule.sum-completely-normal» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem factEAFPI2ON3HDV : ¬(TopologyByExample.HereditarilySeparableSpace (spRPCXNACGJ3HX)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factNWYNY2YDFVHN («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem factEBHFG4XLXVWB : ¬(TopologyByExample.ScatteredSpace (spRPCXNACGJ3HX)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact4ZP32X2YN4CC («conditional_rule.sum-scattered» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem factLVK72AYIGA2V : ZeroDimensionalSpace (spRPCXNACGJ3HX) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factC64RAF3DNLIU Shared00.fact7VR2GSCPEPBW («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem factE4FR5WBYPBDK : ¬(ExtremallyDisconnected (spRPCXNACGJ3HX)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factSX74XAKANO5S («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem factCXPVHAIK3MRN : ¬(TopologyByExample.FSpace (spRPCXNACGJ3HX)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factMPTOXAF56HZH («conditional_rule.sum-f-space» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem factVWWD42ASR3DS : ¬(∃ o : LinearOrder (spRPCXNACGJ3HX), @OrderTopology (spRPCXNACGJ3HX) _ o.toPreorder) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ Shared00.fact6EQQNG2OQ3DL Shared00.factWYYTXTCRNNG4 Shared00.factPAPHR2ZFGNVD («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem factMYV2XRRF6XYW : ¬(TopologyByExample.DyadicSpace (spRPCXNACGJ3HX)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factMRAG3HFSXI6Z («conditional_rule.sum-dyadic» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem factIIYP3PY5YIEL : ¬(TopologyByExample.EberleinCompactSpace (spRPCXNACGJ3HX)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factZHM3WHVCBBU4 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem factKJK24DS5Y3VK : ¬(TopologyByExample.CorsonCompactSpace (spRPCXNACGJ3HX)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factJ6C33BNT56MB («conditional_rule.sum-corson-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionK2KBTH54XMGL : Nonempty TopologyByExample.DoubleArrow := by
  have h445 : Nonempty TopologyByExample.DoubleArrow := inferInstance
  exact h445
private theorem factDFOSKVCKYBBY : ¬(PreconnectedSpace (spRPCXNACGJ3HX)) :=
  have _h444 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := conditionKP4MDLPLBWKL
  have _h446 : Nonempty TopologyByExample.DoubleArrow := conditionK2KBTH54XMGL
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem factPEM32QDMXOG7 : CompactSpace (spRPCXNACGJ3HX) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact6EQQNG2OQ3DL Shared00.factWYYTXTCRNNG4 («conditional_rule.sum-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact3QOM6XVWJBDH : T2Space (spRPCXNACGJ3HX) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factMTUEYHXTSV3W Shared00.fact6RFMG6WABC4G («conditional_rule.sum-t2» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem factLW34INAVCMNY : ¬(Finite (spDZNOEBWDTQO7)) :=
  propLogicEORSNBC7IGRK _ _ _ factZVEZRLAVQFTA («conditional_rule.sum-finite» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem factJZQQLTIAGKW6 : ¬(Countable (spDZNOEBWDTQO7)) :=
  propLogicEORSNBC7IGRK _ _ _ factKNENZVX2BG4D («conditional_rule.sum-countable» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem factLXLMZ6KAV2WC : ¬(Cardinal.mk (spDZNOEBWDTQO7) ≤ Cardinal.continuum) :=
  propLogicEORSNBC7IGRK _ _ _ factPVJKHB7DR4ND («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem factHGUJ3OVBJMZ2 : TopologyByExample.WeightAtMostContinuum (spDZNOEBWDTQO7) :=
  propLogicWZFWVUAVDWQS _ _ _ fact4HJ4RUJHMPTN factDFCKZ42RRVFI («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem factR2XUBPETNYXZ : ¬(TopologicalSpace.MetrizableSpace (spDZNOEBWDTQO7)) :=
  propLogicEORSNBC7IGRK _ _ _ factS2IGRFBKXYYA («conditional_rule.sum-metrizable» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem factUUKPAWFWDQTX : ¬(TopologicalSpace.SeparableSpace (spDZNOEBWDTQO7)) :=
  propLogicEORSNBC7IGRK _ _ _ factLMY5ZUKK6W27 («conditional_rule.sum-separable» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem factAHPIJRWEE5LC : ¬(∀ S : Set (Set (spDZNOEBWDTQO7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogicEORSNBC7IGRK _ _ _ factU3OTTN3WABSW («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact7OTPFAENVFNK : ¬(FirstCountableTopology (spDZNOEBWDTQO7)) :=
  propLogicEORSNBC7IGRK _ _ _ factR3OVPSATYAUN («conditional_rule.sum-first-countable» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem factH5DCPFNYTQF5 : ¬(FrechetUrysohnSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogicHSOW4744KAQM _ _ factVHOKMJST4BVF (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem factRTVPQDJ5PE4Z : ¬(FrechetUrysohnSpace (spDZNOEBWDTQO7)) :=
  propLogicEORSNBC7IGRK _ _ _ factH5DCPFNYTQF5 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem factCR7B32HAXOSC : ¬(SequentialSpace (spDZNOEBWDTQO7)) :=
  propLogicEORSNBC7IGRK _ _ _ factVHOKMJST4BVF («conditional_rule.sum-sequential» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem factDSLV4V3QJLE4 : ¬(TopologyByExample.CountablyTightSpace (spDZNOEBWDTQO7)) :=
  propLogicEORSNBC7IGRK _ _ _ factA3POXPTCVWTW («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact43ULJFOKK3LH : TopologyByExample.RadialSpace TopologyByExample.LexicographicIntervalCantor.Space := by
  first
  | infer_instance
  |
    have h478 : (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) → (TopologyByExample.RadialSpace TopologyByExample.LexicographicIntervalCantor.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicIntervalCantor.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace TopologyByExample.LexicographicIntervalCantor.Space)
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace TopologyByExample.LexicographicIntervalCantor.Space)
    have h477 : TopologyByExample.RadialSpace TopologyByExample.LexicographicIntervalCantor.Space := propLogic2ONNXVYZFURY (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) (TopologyByExample.RadialSpace TopologyByExample.LexicographicIntervalCantor.Space) factGCOPTGO4WRDL h478
    exact h477
private theorem factYSWS4OTCS2HG : TopologyByExample.RadialSpace (spDZNOEBWDTQO7) :=
  propLogicWZFWVUAVDWQS _ _ _ fact43ULJFOKK3LH factP54SDJHBDTDK («conditional_rule.sum-radial» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem factTJGC7IIHPBAL : SeqCompactSpace (spDZNOEBWDTQO7) :=
  propLogicWZFWVUAVDWQS _ _ _ fact4DLIAJTOEYAH factRUDVX2XWP7NH («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem factVIA7W34FGOEM : TopologyByExample.HasNontrivialConvergentSequence (spDZNOEBWDTQO7) :=
  propLogic6HVVHUFGWDES _ _ _ factARWCBF24WEUC («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factWVURSFCUHUOQ : CompletelyNormalSpace TopologyByExample.LexicographicIntervalCantor.Space := by
  first
  | infer_instance
  |
    have h487 : (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LexicographicIntervalCantor.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicIntervalCantor.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LexicographicIntervalCantor.Space)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LexicographicIntervalCantor.Space)
    have h486 : CompletelyNormalSpace TopologyByExample.LexicographicIntervalCantor.Space := propLogicOVQ5B3QYRHE2 (CompletelyNormalSpace TopologyByExample.LexicographicIntervalCantor.Space) (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) factGCOPTGO4WRDL h487
    exact h486
private theorem factLZJWK44IZZDQ : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogicMWKKQGY7A2YT _ _ factWVURSFCUHUOQ (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factAZAAIK7ETHTV : CompletelyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := by
  first
  | infer_instance
  |
    have h491 : (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.ConnectedLexicographicCubeKappa.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)
    have h490 : CompletelyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := propLogicOVQ5B3QYRHE2 (CompletelyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) factXYSGPRAUEL3D h491
    exact h490
private theorem factIJWHCSJEM36Z : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogicMWKKQGY7A2YT _ _ factAZAAIK7ETHTV (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact6DJ3JYC24BPD : ¬(TopologyByExample.ContainsBetaNat (spDZNOEBWDTQO7)) :=
  propLogicSDYYPOFVIXUN _ _ _ factLZJWK44IZZDQ factIJWHCSJEM36Z («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact6V4YRW2LZNF5 : ¬(PerfectlyNormalSpace (spDZNOEBWDTQO7)) :=
  propLogicEORSNBC7IGRK _ _ _ factDMH6IDG2GQAE («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem factN3HG324KJ7VY : ¬(TopologyByExample.HereditarilyParacompactSpace (spDZNOEBWDTQO7)) :=
  propLogicEORSNBC7IGRK _ _ _ factDKX5JIFSMUDW («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem factWZG5JUREXTT4 : CompletelyNormalSpace (spDZNOEBWDTQO7) :=
  propLogicWZFWVUAVDWQS _ _ _ factWVURSFCUHUOQ factAZAAIK7ETHTV («conditional_rule.sum-completely-normal» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem factI62DPV4GEDB6 : ¬(TopologyByExample.HereditarilySeparableSpace (spDZNOEBWDTQO7)) :=
  propLogicEORSNBC7IGRK _ _ _ factJ2IDKJNLSL7L («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem factXTCVHRMEJSCV : ¬(TopologyByExample.ScatteredSpace (spDZNOEBWDTQO7)) :=
  propLogicEORSNBC7IGRK _ _ _ factFGRMOSFCWGOT («conditional_rule.sum-scattered» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem factZOOTALDTUBVA : ¬(ZeroDimensionalSpace (spDZNOEBWDTQO7)) :=
  propLogicEORSNBC7IGRK _ _ _ factDGHQFT5OEQ4S («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem factBE4SFN6JQTAV : ¬(ExtremallyDisconnected TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factJVAIALNJJGLC factJMSAFHATOPSH (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem factJOWWYQQITMRA : ¬(ExtremallyDisconnected (spDZNOEBWDTQO7)) :=
  propLogicEORSNBC7IGRK _ _ _ factBE4SFN6JQTAV («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact2S2L6TKMDSMT : ¬(TopologyByExample.FSpace (spDZNOEBWDTQO7)) :=
  propLogicEORSNBC7IGRK _ _ _ factR3Q3PHZVMH7H («conditional_rule.sum-f-space» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact56ZOT4HLNHAK : ∃ o : LinearOrder (spDZNOEBWDTQO7), @OrderTopology (spDZNOEBWDTQO7) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h513 : (((CompactSpace TopologyByExample.LexicographicIntervalCantor.Space) → (CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) → (∃ o : LinearOrder (spDZNOEBWDTQO7), @OrderTopology (spDZNOEBWDTQO7) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.LexicographicIntervalCantor.Space) → (CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (∃ o : LinearOrder (spDZNOEBWDTQO7), @OrderTopology (spDZNOEBWDTQO7) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.LexicographicIntervalCantor.Space) → (CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (∃ o : LinearOrder (spDZNOEBWDTQO7), @OrderTopology (spDZNOEBWDTQO7) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder))) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicIntervalCantor.Space
      let Y : Type _ := TopologyByExample.ConnectedLexicographicCubeKappa.Space
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace TopologyByExample.LexicographicIntervalCantor.Space) → (CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) → (∃ o : LinearOrder (spDZNOEBWDTQO7), @OrderTopology (spDZNOEBWDTQO7) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.LexicographicIntervalCantor.Space) → (CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (∃ o : LinearOrder (spDZNOEBWDTQO7), @OrderTopology (spDZNOEBWDTQO7) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.LexicographicIntervalCantor.Space) → (CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (∃ o : LinearOrder (spDZNOEBWDTQO7), @OrderTopology (spDZNOEBWDTQO7) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder)))
    have h512 : ∃ o : LinearOrder (spDZNOEBWDTQO7), @OrderTopology (spDZNOEBWDTQO7) _ o.toPreorder := propLogicMARAV6SXHC4R (CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (CompactSpace TopologyByExample.LexicographicIntervalCantor.Space) (∃ o : LinearOrder (spDZNOEBWDTQO7), @OrderTopology (spDZNOEBWDTQO7) _ o.toPreorder) (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) factM5HESXNAJE2K fact5LUQUARZLXWC factGCOPTGO4WRDL factXYSGPRAUEL3D h513
    exact h512
private theorem factNOWIK2SR2S2J : ¬(TopologyByExample.DyadicSpace (spDZNOEBWDTQO7)) :=
  propLogicEORSNBC7IGRK _ _ _ factDX4N6V6MVUQV («conditional_rule.sum-dyadic» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem factBEUEIRYCIEVA : ¬(TopologyByExample.EberleinCompactSpace (spDZNOEBWDTQO7)) :=
  propLogicEORSNBC7IGRK _ _ _ factNCL7X4L7EB5M («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem factCW22MIUYK5QF : ¬(TopologyByExample.CorsonCompactSpace (spDZNOEBWDTQO7)) :=
  propLogicEORSNBC7IGRK _ _ _ factIHQLB35PHWG3 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact7IAD4ZYTYMHX : ¬(PreconnectedSpace (spDZNOEBWDTQO7)) :=
  have _h521 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := conditionOTWLLEUKW2HT
  have _h522 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := conditionIMGGUEOVB35I
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem factVJFEUPT4KVMH : CompactSpace (spDZNOEBWDTQO7) :=
  propLogicWZFWVUAVDWQS _ _ _ factM5HESXNAJE2K fact5LUQUARZLXWC («conditional_rule.sum-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem factUZK3OJJBE6KH : T2Space (spDZNOEBWDTQO7) :=
  propLogicWZFWVUAVDWQS _ _ _ fact4B7XNF6GK7GJ factJVAIALNJJGLC («conditional_rule.sum-t2» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem factPMKLY364A2P7 : ¬(Finite TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic2LID34P6SCUI _ _ factTWZ2NEAOIGBE (fun _ ↦ «conditional_rule.finite-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem factPCSTPFCT2UWL : ¬(Countable TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogicFWRLLQ4LAOT4 _ _ _ _ factM5HESXNAJE2K fact4B7XNF6GK7GJ factR7WCW6L4GVDR (fun _ _ _ ↦ «conditional_rule.compact-t2-countable-implies-scattered» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem factRXJ6JIGTUCHW : Cardinal.mk TopologyByExample.LexicographicIntervalCantor.Space = Cardinal.continuum := TopologyByExample.CardinalityOnlyMainClosures.lexicographicIntervalCantor_cardinalityContinuum
private theorem fact6VGKSK3E4QCO : Cardinal.mk TopologyByExample.LexicographicIntervalCantor.Space ≤ Cardinal.continuum :=
  propLogicOVQ5B3QYRHE2 _ _ factRXJ6JIGTUCHW (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (h1 := h1))
private theorem factRGHKDRNEDBQ3 : ¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogicBTI3WTX5LYSO _ _ fact654VFY2SNXJF (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact7DPC3AJAVFBJ : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic35ABAMOZBBM3 _ _ _ factM5HESXNAJE2K factRGHKDRNEDBQ3 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem factGTB57XJLAQWU : FrechetUrysohnSpace TopologyByExample.LexicographicIntervalCantor.Space :=
  propLogic2ONNXVYZFURY _ _ factD3H7IG4LUZAG (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem factTKJ4FQZZ34FQ : SequentialSpace TopologyByExample.LexicographicIntervalCantor.Space :=
  propLogic2ONNXVYZFURY _ _ factGTB57XJLAQWU (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem factWSANEXL2NXRZ : TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicIntervalCantor.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factTKJ4FQZZ34FQ (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factD5ADG22CFHZ2 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicIntervalCantor.Space := by
  first
  | infer_instance
  |
    have h545 : (CompactSpace TopologyByExample.LexicographicIntervalCantor.Space) → (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) → (FirstCountableTopology TopologyByExample.LexicographicIntervalCantor.Space) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicIntervalCantor.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicIntervalCantor.Space
      intro h1 h2 h3
      let : CompactSpace TopologyByExample.LexicographicIntervalCantor.Space := h1
      let : FirstCountableTopology TopologyByExample.LexicographicIntervalCantor.Space := h3
      first
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicIntervalCantor.Space)
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicIntervalCantor.Space)
    have h544 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicIntervalCantor.Space := propLogicXGS5HABBK3YX (CompactSpace TopologyByExample.LexicographicIntervalCantor.Space) (FirstCountableTopology TopologyByExample.LexicographicIntervalCantor.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicIntervalCantor.Space) (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) factM5HESXNAJE2K factGCOPTGO4WRDL factD3H7IG4LUZAG h545
    exact h544
private theorem factX3GPPWSK6L6T : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogicHSOW4744KAQM _ _ factXPHB3VIOLMJ7 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem factZV2A3L564AJ2 : CompletelyRegularSpace TopologyByExample.LexicographicIntervalCantor.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factMS3G6L45XKXU (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem factIG3AHU2QO5ZD : ¬(TopologyByExample.FSpace TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogicXQ3FXTAH5SJH _ _ _ _ factZV2A3L564AJ2 fact4B7XNF6GK7GJ factTWZ2NEAOIGBE (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factIAHYS764PZ24 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) := by
  have h554 : (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) → (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) → (TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicIntervalCantor.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.LexicographicIntervalCantor.Space
    intro h1 h2
    let : TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicIntervalCantor.Space := h1
    first
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicIntervalCantor.Space)
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicIntervalCantor.Space)
  have h553 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) := propLogicPO62FX7M2V75 (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) (TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicIntervalCantor.Space) factGCOPTGO4WRDL fact7DPC3AJAVFBJ h554
  exact h553
private theorem factW7MRYZJCXMSO : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogicBTI3WTX5LYSO _ _ factIAHYS764PZ24 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionLZMBMHKXBKZA : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := by
  have h558 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  exact h558
private theorem factHBNXR73PIS2G : ¬(Finite (spSQZ5KGKWH72V)) :=
  have _h557 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := conditionKP4MDLPLBWKL
  have _h559 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := conditionLZMBMHKXBKZA
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factUWVUJGGAAPKC («conditional_rule.product-finite» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factXF3JGXQW5I34 : ¬(Countable (spSQZ5KGKWH72V)) :=
  have _h562 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := conditionKP4MDLPLBWKL
  have _h563 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := conditionLZMBMHKXBKZA
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factEYBB2HVQASXX («conditional_rule.product-countable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factZNCTFAYJBFST : Cardinal.mk (spSQZ5KGKWH72V) ≤ Cardinal.continuum :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factQAHRRFPIUSEZ Shared00.factCYVZILQG7AEW (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) (h1 := h1) (h2 := h2))
private theorem factAM2ZJMLMOLL4 : TopologyByExample.WeightAtMostContinuum (spSQZ5KGKWH72V) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factYLSRZDC6GL7L Shared00.factPUKIBX7QNL2U (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact7TTGWAFODLTU : ¬(TopologicalSpace.MetrizableSpace (spSQZ5KGKWH72V)) :=
  have _h570 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := conditionKP4MDLPLBWKL
  have _h571 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := conditionLZMBMHKXBKZA
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factQSNBNAICVQZC («conditional_rule.product-metrizable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factO2CRKLMZGAWE : ¬(TopologicalSpace.SeparableSpace (spSQZ5KGKWH72V)) :=
  have _h574 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := conditionLZMBMHKXBKZA
  propLogicFMFBO3QBI4TO _ _ Shared00.factCXZM6464L3HT («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factXFZG7HWSISD4 : ¬(∀ S : Set (Set (spSQZ5KGKWH72V)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h577 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := conditionLZMBMHKXBKZA
  propLogicFMFBO3QBI4TO _ _ Shared00.fact3J6L3TXIJNFU («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factN6OHW63NYYPR : FirstCountableTopology (spSQZ5KGKWH72V) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factGGJ36F4VEAKO Shared00.factFNNJWAXQC2Q2 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact7D65APIAV7M5 : FrechetUrysohnSpace (spSQZ5KGKWH72V) :=
  propLogic2ONNXVYZFURY _ _ factN6OHW63NYYPR (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (spSQZ5KGKWH72V)))
private theorem fact6V25FW4ZHMGE : SequentialSpace (spSQZ5KGKWH72V) :=
  propLogic5NZIUHTSNP7B _ _ _ _ _ _ _ _ _ Shared00.fact6EQQNG2OQ3DL Shared00.factMTUEYHXTSV3W Shared00.factGGJ36F4VEAKO Shared00.factQX44ME3CKP6Y («conditional_rule.product-sequential-compact-t2-first-countable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factHGNQT4HI7WMI : TopologyByExample.CountablyTightSpace (spSQZ5KGKWH72V) :=
  propLogicQQKEV3KZTFF6 _ _ _ _ _ _ _ Shared00.fact6EQQNG2OQ3DL Shared00.factMTUEYHXTSV3W Shared00.factIJJXE2CG42CZ Shared00.fact33AEKCBGGCXX («conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factG6M3JJTKMA56 : TopologyByExample.RadialSpace (spSQZ5KGKWH72V) :=
  propLogic2ONNXVYZFURY _ _ fact7D65APIAV7M5 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (spSQZ5KGKWH72V)))
private theorem factBDIDRCL6AGCG : SeqCompactSpace (spSQZ5KGKWH72V) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factH2AHY6CG4IWW Shared00.factDI2RCENWXP75 (fun _ _ ↦ «conditional_rule.product-sequentially-compact.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factBFB6HAKJYWTQ : TopologyByExample.HasNontrivialConvergentSequence (spSQZ5KGKWH72V) :=
  have _h592 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := conditionKP4MDLPLBWKL
  have _h593 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := conditionLZMBMHKXBKZA
  propLogicVQRFM6QVM4GF _ _ _ Shared00.fact6LADFWVW5UCH («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factWRTOUSCHC5GG : ¬(TopologyByExample.ContainsBetaNat (spSQZ5KGKWH72V)) :=
  propLogic2LID34P6SCUI _ _ factHGNQT4HI7WMI (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (spSQZ5KGKWH72V)))
private theorem factXUQRZA7VDTAQ : ¬(PerfectlyNormalSpace (spSQZ5KGKWH72V)) :=
  have _h598 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := conditionLZMBMHKXBKZA
  propLogicFMFBO3QBI4TO _ _ Shared00.factM4TM5SNPEIIX («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factU2ITOMECZWRN : T2Space (spSQZ5KGKWH72V) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factMTUEYHXTSV3W Shared00.factE3BJSZGHRY5Y (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factZ426LGIEXNYC : T1Space TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
  propLogicOVQ5B3QYRHE2 _ _ Shared00.factE3BJSZGHRY5Y (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factZN37ATO4LLVT : ¬(TopologyByExample.ScatteredSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) := TopologyByExample.FirstCountableCorsonNonEberlein.not_scatteredSpace
private theorem factR3J7BAFWFBYI : ¬(DiscreteTopology TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
  propLogicHSOW4744KAQM _ _ factZN37ATO4LLVT (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factEIOR5M5HE7XK : ¬(CompletelyNormalSpace (spSQZ5KGKWH72V)) :=
  propLogicILIYUMPCGUUS _ _ _ _ _ _ _ _ _ Shared00.factM4TM5SNPEIIX factZ426LGIEXNYC Shared00.factFNNJWAXQC2Q2 factR3J7BAFWFBYI («conditional_rule.product-first-countable-not-completely-normal» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factSHHYILXLBCYH : ¬(TopologyByExample.HereditarilyParacompactSpace (spSQZ5KGKWH72V)) :=
  propLogic4UB2S7LKD7V7 _ _ _ factU2ITOMECZWRN factEIOR5M5HE7XK (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (spSQZ5KGKWH72V)))
private theorem factAK34UVKGCWPE : ¬(TopologyByExample.HereditarilySeparableSpace (spSQZ5KGKWH72V)) :=
  have _h611 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := conditionKP4MDLPLBWKL
  have _h612 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := conditionLZMBMHKXBKZA
  propLogicNACS6WE5I6RT _ _ _ Shared00.factNWYNY2YDFVHN («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factY7AYQOMQJYAS : ¬(TopologyByExample.ScatteredSpace (spSQZ5KGKWH72V)) :=
  have _h615 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := conditionKP4MDLPLBWKL
  have _h616 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := conditionLZMBMHKXBKZA
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact4ZP32X2YN4CC («conditional_rule.product-scattered» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factIGUBXPGEDN6Q : ZeroDimensionalSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.zeroDimensionalSpace
private theorem factOH5RTISUHYBJ : ZeroDimensionalSpace (spSQZ5KGKWH72V) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factC64RAF3DNLIU factIGUBXPGEDN6Q (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factMGYNTNRDBHXE : ¬(ExtremallyDisconnected (spSQZ5KGKWH72V)) :=
  have _h621 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := conditionLZMBMHKXBKZA
  propLogicFMFBO3QBI4TO _ _ Shared00.factSX74XAKANO5S («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factPV6AASDDMHCE : ¬(TopologyByExample.FSpace (spSQZ5KGKWH72V)) :=
  have _h624 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := conditionKP4MDLPLBWKL
  have _h625 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := conditionLZMBMHKXBKZA
  propLogicNACS6WE5I6RT _ _ _ Shared00.factMPTOXAF56HZH («conditional_rule.product-f-space-factors» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factC7O3RB6KB7M2 : ¬(∃ o : LinearOrder (spSQZ5KGKWH72V), @OrderTopology (spSQZ5KGKWH72V) _ o.toPreorder) :=
  have _h628 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := conditionKP4MDLPLBWKL
  have _h629 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := conditionLZMBMHKXBKZA
  propLogicUDR2UYFCEUGC _ _ _ _ _ Shared00.fact6EQQNG2OQ3DL Shared00.factPAPHR2ZFGNVD («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factKQQYY2YP5N33 : ¬(TopologyByExample.DyadicSpace (spSQZ5KGKWH72V)) :=
  have _h632 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := conditionKP4MDLPLBWKL
  have _h633 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := conditionLZMBMHKXBKZA
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factMRAG3HFSXI6Z («conditional_rule.product-dyadic» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factPRHMAG6UXW5X : ¬(TopologyByExample.EberleinCompactSpace (spSQZ5KGKWH72V)) :=
  have _h636 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := conditionKP4MDLPLBWKL
  have _h637 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := conditionLZMBMHKXBKZA
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factTVZJ523JGDEX («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factMZTP52I52FAX : TopologyByExample.EberleinCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.eberleinCompactSpace
private theorem factXAIU5XLBKE7M : TopologyByExample.CorsonCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factMZTP52I52FAX (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factI7PAA66VVVAB : TopologyByExample.CorsonCompactSpace (spSQZ5KGKWH72V) :=
  propLogicNA4FZDH3CX7X _ _ _ factXAIU5XLBKE7M Shared00.factU6QFYDYQNJN7 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factYHL74MFKVLDN : ¬(PreconnectedSpace (spSQZ5KGKWH72V)) :=
  have _h644 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := conditionKP4MDLPLBWKL
  have _h645 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := conditionLZMBMHKXBKZA
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factDJKLEBKN56KU («conditional_rule.product-connected» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factXZE5A2WF3H5I : CompactSpace (spSQZ5KGKWH72V) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.fact6EQQNG2OQ3DL Shared00.factGJW6IU2KCVDK (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factSMYB3J2EI4YX : ¬(Countable TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
  propLogicFWRLLQ4LAOT4 _ _ _ _ Shared00.factGJW6IU2KCVDK Shared00.factE3BJSZGHRY5Y factZN37ATO4LLVT (fun _ _ _ ↦ «conditional_rule.compact-t2-countable-implies-scattered» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact5ZCKUT7YNGS2 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ Shared00.fact2I6SZU4R3EIH factR3J7BAFWFBYI (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem factUPRDLPXQMD2C : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
  propLogic64LFZQ3K5FAQ _ _ _ factZ426LGIEXNYC fact5ZCKUT7YNGS2 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) (h2 := h2))
private theorem factWBB53GQS7N3L : ¬(ExtremallyDisconnected TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
  propLogicT6Q6UI2ZKA6R _ _ _ Shared00.factE3BJSZGHRY5Y fact5ZCKUT7YNGS2 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact6JY7RTAVBAFV : ¬(TopologyByExample.FSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
  propLogicC4LLWLEAFANP _ _ _ _ _ Shared00.factGJW6IU2KCVDK Shared00.factE3BJSZGHRY5Y Shared00.factH6YGRYUHWE73 Shared00.fact4BSGAUJBJ664 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) (h4 := h4))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factRMFPPH55PN7S : ¬(∃ o : LinearOrder TopologyByExample.FirstCountableCorsonNonEberlein.Space, @OrderTopology TopologyByExample.FirstCountableCorsonNonEberlein.Space _ o.toPreorder) := by
  have h660 : (TopologyByExample.CorsonCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) → (∃ o : LinearOrder TopologyByExample.FirstCountableCorsonNonEberlein.Space, @OrderTopology TopologyByExample.FirstCountableCorsonNonEberlein.Space _ o.toPreorder) → (TopologicalSpace.MetrizableSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.FirstCountableCorsonNonEberlein.Space
    intro h1 h2
    let : TopologyByExample.CorsonCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space := h1
    first
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space)
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologicalSpace.MetrizableSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space)
  have h659 : ¬(∃ o : LinearOrder TopologyByExample.FirstCountableCorsonNonEberlein.Space, @OrderTopology TopologyByExample.FirstCountableCorsonNonEberlein.Space _ o.toPreorder) := propLogicZZGHTQPGM6GV (TopologyByExample.CorsonCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) (∃ o : LinearOrder TopologyByExample.FirstCountableCorsonNonEberlein.Space, @OrderTopology TopologyByExample.FirstCountableCorsonNonEberlein.Space _ o.toPreorder) (TopologicalSpace.MetrizableSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) Shared00.factU6QFYDYQNJN7 Shared00.factVNQIBCC2NA5P h660
  exact h659
private theorem factO5XEWV4DIB7B : TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space :=
  have _h664 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := conditionIMGGUEOVB35I
  propLogicOVQ5B3QYRHE2 _ _ fact2TBCM4O24Y6J (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem factSVU3IUWO4PRK : T2Space TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.t2Space
private theorem factZQX6IDYA3CIK : T1Space TopologyByExample.AlexandroffSquare :=
  propLogicOVQ5B3QYRHE2 _ _ factSVU3IUWO4PRK (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.AlexandroffSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionUWRW5NWSTCKU : Nonempty TopologyByExample.AlexandroffSquare := by
  have h669 : Nonempty TopologyByExample.AlexandroffSquare := inferInstance
  exact h669
private theorem fact4FPXWG7XRR4O : TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare :=
  have _h670 : Nonempty TopologyByExample.AlexandroffSquare := conditionUWRW5NWSTCKU
  propLogicOVQ5B3QYRHE2 _ _ factZQX6IDYA3CIK (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.AlexandroffSquare)))
private theorem factALWHARIXWMZN : ¬(FirstCountableTopology TopologyByExample.AlexandroffSquare) := TopologyByExample.AlexandroffSquare.not_firstCountableTopology
private theorem factDQ3ODNGGHPG7 : ¬(SecondCountableTopology TopologyByExample.AlexandroffSquare) :=
  propLogicBTI3WTX5LYSO _ _ factALWHARIXWMZN (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.AlexandroffSquare)))
private theorem factG7XCAS5AQDT2 : ¬(SecondCountableTopology (spJXXLS47HBEUV)) :=
  propLogicDQWBWCXTILRU _ _ _ _ _ factO5XEWV4DIB7B fact4FPXWG7XRR4O factDQ3ODNGGHPG7 («conditional_rule.wedge-second-countable» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem factPL6VJZ226L2V : ¬(Finite (spJXXLS47HBEUV)) :=
  propLogicHSOW4744KAQM _ _ factG7XCAS5AQDT2 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (spJXXLS47HBEUV)))
private theorem factEGZG6ZQIZQP7 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.AlexandroffSquare) := TopologyByExample.Theorems.DispersionSetOnlyMainClosures.alexandroffSquare_not_hasCountableDispersionSet
private theorem fact3J3WBB5FV576 : ¬(Countable TopologyByExample.AlexandroffSquare) :=
  propLogicHSOW4744KAQM _ _ factEGZG6ZQIZQP7 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.AlexandroffSquare)))
private theorem factY7ERJLGBBWBH : ¬(Countable (spJXXLS47HBEUV)) :=
  propLogic6FZYLLB2UDBC _ _ _ _ _ factO5XEWV4DIB7B fact4FPXWG7XRR4O fact3J3WBB5FV576 («conditional_rule.wedge-countable» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem factYLZBFSFPLI2Y : ¬(Cardinal.mk (spJXXLS47HBEUV) ≤ Cardinal.continuum) :=
  propLogicGBQ5FYZVU3G2 _ _ _ _ _ factO5XEWV4DIB7B fact4FPXWG7XRR4O factPVJKHB7DR4ND («conditional_rule.wedge-cardinality-at-most-c» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem factZZVARKLDOYBJ : CompactSpace TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.compactSpace
private theorem fact4S52U4AITTSC : Cardinal.mk TopologyByExample.AlexandroffSquare = Cardinal.continuum := TopologyByExample.CardinalityBoundCoverage.alexandroffSquare
private theorem factEWCMZ7W3NYDV : Cardinal.mk TopologyByExample.AlexandroffSquare ≤ Cardinal.continuum :=
  propLogicOVQ5B3QYRHE2 _ _ fact4S52U4AITTSC (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.AlexandroffSquare)) (h1 := h1))
private theorem factMNOKCKFFB3NS : TopologyByExample.WeightAtMostContinuum TopologyByExample.AlexandroffSquare :=
  propLogic6OOMF226FIUI _ _ _ _ factZZVARKLDOYBJ factSVU3IUWO4PRK factEWCMZ7W3NYDV (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.AlexandroffSquare)) (h3 := h3))
private theorem fact2E4LKZMAS23O : TopologyByExample.WeightAtMostContinuum (spJXXLS47HBEUV) :=
  propLogicWCOUL6QGTS24 _ _ _ _ _ factO5XEWV4DIB7B fact4FPXWG7XRR4O factDFCKZ42RRVFI factMNOKCKFFB3NS («conditional_rule.wedge-weight-at-most-c» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem factIVQHR6TJ2TEY : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffSquare) :=
  propLogicBTI3WTX5LYSO _ _ factALWHARIXWMZN (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.AlexandroffSquare)))
private theorem factMNJDQHDAGROA : ¬(TopologicalSpace.MetrizableSpace (spJXXLS47HBEUV)) :=
  propLogicDQWBWCXTILRU _ _ _ _ _ factO5XEWV4DIB7B fact4FPXWG7XRR4O factIVQHR6TJ2TEY («conditional_rule.wedge-metrizable» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem factUX2ETHJ7NYSX : ¬(∀ S : Set (Set TopologyByExample.AlexandroffSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.AlexandroffSquare.not_countableChainCondition
private theorem factPPHTEE5VIXSR : ¬(TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffSquare) :=
  propLogicBTI3WTX5LYSO _ _ factUX2ETHJ7NYSX (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.AlexandroffSquare)))
private theorem factOTEJN3RUKY2R : ¬(TopologicalSpace.SeparableSpace (spJXXLS47HBEUV)) :=
  propLogicDQWBWCXTILRU _ _ _ _ _ factO5XEWV4DIB7B fact4FPXWG7XRR4O factPPHTEE5VIXSR («conditional_rule.wedge-separable» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact67LAFKSJTBEZ : ¬(∀ S : Set (Set (spJXXLS47HBEUV)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic6FZYLLB2UDBC _ _ _ _ _ factO5XEWV4DIB7B fact4FPXWG7XRR4O factUX2ETHJ7NYSX («conditional_rule.wedge-countable-chain-condition» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact3L4BDT2L4J3Y : ¬(FirstCountableTopology (spJXXLS47HBEUV)) :=
  propLogic6FZYLLB2UDBC _ _ _ _ _ factO5XEWV4DIB7B fact4FPXWG7XRR4O factALWHARIXWMZN («conditional_rule.wedge-first-countable» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem factSP3YNKJ6XEW3 : ¬(FrechetUrysohnSpace (spJXXLS47HBEUV)) :=
  propLogicGBQ5FYZVU3G2 _ _ _ _ _ factO5XEWV4DIB7B fact4FPXWG7XRR4O factH5DCPFNYTQF5 («conditional_rule.wedge-frechet-urysohn» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem factC5N2JWEVFPUK : ¬(SequentialSpace (spJXXLS47HBEUV)) :=
  propLogicAWYAJSLNZPFD _ _ _ _ _ factO5XEWV4DIB7B fact4FPXWG7XRR4O factVHOKMJST4BVF («conditional_rule.wedge-sequential» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem factRL2VLHOKJ3HN : ¬(TopologyByExample.CountablyTightSpace (spJXXLS47HBEUV)) :=
  propLogicGBQ5FYZVU3G2 _ _ _ _ _ factO5XEWV4DIB7B fact4FPXWG7XRR4O factA3POXPTCVWTW («conditional_rule.wedge-countable-tightness» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact453N2PEUYAEX : TopologyByExample.EberleinCompactSpace TopologyByExample.AlexandroffSquare := TopologyByExample.CompactHausdorff.alexandroffSquare_eberleinCompact
private theorem factLJAHRVGJU5AL : TopologyByExample.CorsonCompactSpace TopologyByExample.AlexandroffSquare :=
  propLogicOVQ5B3QYRHE2 _ _ fact453N2PEUYAEX (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.AlexandroffSquare)))
private theorem fact2BPWZXOFLPLL : FrechetUrysohnSpace TopologyByExample.AlexandroffSquare :=
  propLogic2ONNXVYZFURY _ _ factLJAHRVGJU5AL (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.AlexandroffSquare)))
private theorem factUV4ANKHM5FVD : TopologyByExample.RadialSpace TopologyByExample.AlexandroffSquare :=
  propLogic2ONNXVYZFURY _ _ fact2BPWZXOFLPLL (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.AlexandroffSquare)))
private theorem fact7FAR4IMAV5ME : TopologyByExample.RadialSpace (spJXXLS47HBEUV) :=
  propLogicWCOUL6QGTS24 _ _ _ _ _ factO5XEWV4DIB7B fact4FPXWG7XRR4O factP54SDJHBDTDK factUV4ANKHM5FVD («conditional_rule.wedge-radial» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact4QIM27B2EO2E : SeqCompactSpace TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.seqCompactSpace
private theorem factWCCOEA4CUTBO : SeqCompactSpace (spJXXLS47HBEUV) :=
  propLogicWCOUL6QGTS24 _ _ _ _ _ factO5XEWV4DIB7B fact4FPXWG7XRR4O factRUDVX2XWP7NH fact4QIM27B2EO2E («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem factTK4SHPQ3ON7N : ¬(Finite TopologyByExample.AlexandroffSquare) :=
  propLogicHSOW4744KAQM _ _ factDQ3ODNGGHPG7 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.AlexandroffSquare)))
private theorem factYMZMCC7GCRIO : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.AlexandroffSquare :=
  propLogicFEAQZA76HAL6 _ _ _ fact4QIM27B2EO2E factTK4SHPQ3ON7N (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.AlexandroffSquare)) (h2 := h2))
private theorem factUICZSE3WFNAH : TopologyByExample.HasNontrivialConvergentSequence (spJXXLS47HBEUV) :=
  propLogicU6OZO3UDVVCG _ _ _ _ _ factO5XEWV4DIB7B fact4FPXWG7XRR4O factYMZMCC7GCRIO («conditional_rule.wedge-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact6MBT7K2KFH3G : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.AlexandroffSquare) :=
  propLogicZGL55DEJL2HQ _ _ _ factSVU3IUWO4PRK fact4QIM27B2EO2E (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.AlexandroffSquare)))
private theorem factQPSK5KQ4W5MF : ¬(TopologyByExample.ContainsBetaNat (spJXXLS47HBEUV)) :=
  propLogicD4BHRVL5I6VR _ _ _ _ _ factO5XEWV4DIB7B fact4FPXWG7XRR4O factIJWHCSJEM36Z fact6MBT7K2KFH3G («conditional_rule.wedge-contains-beta-nat» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem factXF4ZGH2DA7LT : ¬(CompletelyNormalSpace TopologyByExample.AlexandroffSquare) := TopologyByExample.AlexandroffSquare.not_completelyNormalSpace
private theorem factA2QEQBUWDNCX : ¬(PerfectlyNormalSpace TopologyByExample.AlexandroffSquare) :=
  propLogicBTI3WTX5LYSO _ _ factXF4ZGH2DA7LT (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.AlexandroffSquare)))
private theorem factFROQ2TNSEJAR : ¬(PerfectlyNormalSpace (spJXXLS47HBEUV)) :=
  propLogicDQWBWCXTILRU _ _ _ _ _ factO5XEWV4DIB7B fact4FPXWG7XRR4O factA2QEQBUWDNCX («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem factLUJRQX5JUUFF : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.AlexandroffSquare) :=
  propLogic4UB2S7LKD7V7 _ _ _ factSVU3IUWO4PRK factXF4ZGH2DA7LT (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.AlexandroffSquare)))
private theorem factJM2MHULLINMQ : ¬(TopologyByExample.HereditarilyParacompactSpace (spJXXLS47HBEUV)) :=
  propLogicDQWBWCXTILRU _ _ _ _ _ factO5XEWV4DIB7B fact4FPXWG7XRR4O factLUJRQX5JUUFF («conditional_rule.wedge-hereditarily-paracompact» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact2PKLP2WHACES : ¬(CompletelyNormalSpace (spJXXLS47HBEUV)) :=
  propLogic6FZYLLB2UDBC _ _ _ _ _ factO5XEWV4DIB7B fact4FPXWG7XRR4O factXF4ZGH2DA7LT («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact4K6OHSZU25KL : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.AlexandroffSquare) :=
  propLogicHSOW4744KAQM _ _ factPPHTEE5VIXSR (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.AlexandroffSquare)))
private theorem factTEFPY2QB2A7R : ¬(TopologyByExample.HereditarilySeparableSpace (spJXXLS47HBEUV)) :=
  propLogicDQWBWCXTILRU _ _ _ _ _ factO5XEWV4DIB7B fact4FPXWG7XRR4O fact4K6OHSZU25KL («conditional_rule.wedge-hereditarily-separable» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem factPPDSJWS7PQNU : ¬(TotallyDisconnectedSpace TopologyByExample.AlexandroffSquare) :=
  propLogicBTI3WTX5LYSO _ _ factEGZG6ZQIZQP7 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.AlexandroffSquare)))
private theorem factFSHEHO4ZJESH : ¬(TopologyByExample.ScatteredSpace TopologyByExample.AlexandroffSquare) :=
  propLogicPO62FX7M2V75 _ _ _ factZQX6IDYA3CIK factPPDSJWS7PQNU (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.AlexandroffSquare)))
private theorem factMMVLL54VO77Y : ¬(TopologyByExample.ScatteredSpace (spJXXLS47HBEUV)) :=
  propLogicDQWBWCXTILRU _ _ _ _ _ factO5XEWV4DIB7B fact4FPXWG7XRR4O factFSHEHO4ZJESH («conditional_rule.wedge-scattered» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem factG332UYQGEQXY : T0Space TopologyByExample.AlexandroffSquare :=
  propLogicOVQ5B3QYRHE2 _ _ factZQX6IDYA3CIK (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.AlexandroffSquare)))
private theorem factTMZH3H2Q7M4L : ¬(TotallySeparatedSpace TopologyByExample.AlexandroffSquare) :=
  propLogicBTI3WTX5LYSO _ _ factPPDSJWS7PQNU (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.AlexandroffSquare)))
private theorem fact36D2E5ILO3RR : ¬(ZeroDimensionalSpace TopologyByExample.AlexandroffSquare) :=
  propLogicCEAWPNL42FWE _ _ _ factG332UYQGEQXY factTMZH3H2Q7M4L (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.AlexandroffSquare)))
private theorem factTWLL5E7NJGXA : ¬(ZeroDimensionalSpace (spJXXLS47HBEUV)) :=
  propLogicDQWBWCXTILRU _ _ _ _ _ factO5XEWV4DIB7B fact4FPXWG7XRR4O fact36D2E5ILO3RR («conditional_rule.wedge-zero-dimensional» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact4GUFGIOXHXKR : T2Space (spJXXLS47HBEUV) :=
  propLogicWCOUL6QGTS24 _ _ _ _ _ factO5XEWV4DIB7B fact4FPXWG7XRR4O factJVAIALNJJGLC factSVU3IUWO4PRK («conditional_rule.wedge-t2» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem factV2FHABOBZSKH : ¬(TotallySeparatedSpace (spJXXLS47HBEUV)) :=
  propLogicDQWBWCXTILRU _ _ _ _ _ factO5XEWV4DIB7B fact4FPXWG7XRR4O factTMZH3H2Q7M4L («conditional_rule.wedge-totally-separated» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact2IJZYDZQ4YGF : ¬(ExtremallyDisconnected (spJXXLS47HBEUV)) :=
  propLogicPO62FX7M2V75 _ _ _ fact4GUFGIOXHXKR factV2FHABOBZSKH (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (spJXXLS47HBEUV)))
private theorem factMWAYUFYM7ND5 : ¬(TopologyByExample.FSpace TopologyByExample.AlexandroffSquare) :=
  propLogicC4LLWLEAFANP _ _ _ _ _ factZZVARKLDOYBJ factSVU3IUWO4PRK factTK4SHPQ3ON7N fact6MBT7K2KFH3G (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.AlexandroffSquare)) (h4 := h4))
private theorem fact3MZK7XRUDAU3 : ¬(TopologyByExample.FSpace (spJXXLS47HBEUV)) :=
  propLogicJXNM6KHMOPNV _ _ _ _ _ factO5XEWV4DIB7B fact4FPXWG7XRR4O factMWAYUFYM7ND5 («conditional_rule.wedge-f-space-reflection» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factBW3DN3OOEJI4 : ¬(∃ o : LinearOrder (spJXXLS47HBEUV), @OrderTopology (spJXXLS47HBEUV) _ o.toPreorder) := by
  have h765 : (∃ o : LinearOrder (spJXXLS47HBEUV), @OrderTopology (spJXXLS47HBEUV) _ o.toPreorder) → (CompletelyNormalSpace (spJXXLS47HBEUV)) := by
    clear * -
    let X : Type _ := spJXXLS47HBEUV
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (spJXXLS47HBEUV))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (spJXXLS47HBEUV))
  have h764 : ¬(∃ o : LinearOrder (spJXXLS47HBEUV), @OrderTopology (spJXXLS47HBEUV) _ o.toPreorder) := propLogicBTI3WTX5LYSO (CompletelyNormalSpace (spJXXLS47HBEUV)) (∃ o : LinearOrder (spJXXLS47HBEUV), @OrderTopology (spJXXLS47HBEUV) _ o.toPreorder) fact2PKLP2WHACES h765
  exact h764
private theorem factSZD55MC524L6 : ¬(TopologyByExample.DyadicSpace (spJXXLS47HBEUV)) :=
  propLogicBTI3WTX5LYSO _ _ fact67LAFKSJTBEZ (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (spJXXLS47HBEUV)))
private theorem factUMS6X4B2BGLH : ¬(TopologyByExample.EberleinCompactSpace (spJXXLS47HBEUV)) :=
  propLogicGBQ5FYZVU3G2 _ _ _ _ _ factO5XEWV4DIB7B fact4FPXWG7XRR4O factNCL7X4L7EB5M («conditional_rule.wedge-eberlein-compact» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem factPOBBZKHYUP7B : ¬(TopologyByExample.CorsonCompactSpace (spJXXLS47HBEUV)) :=
  propLogicGBQ5FYZVU3G2 _ _ _ _ _ factO5XEWV4DIB7B fact4FPXWG7XRR4O factIHQLB35PHWG3 («conditional_rule.wedge-corson-compact» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem factWQMERWKGXAW2 : PreconnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.preconnectedSpace
private theorem factGWOTX2T5WLQL : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.injectivelyPathConnectedSpace
private theorem factWPNR6GI5GQJW : TopologyByExample.PathPreconnectedSpace TopologyByExample.AlexandroffSquare :=
  propLogic2ONNXVYZFURY _ _ factGWOTX2T5WLQL (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.AlexandroffSquare)))
private theorem factWNPUHJW43KAM : PreconnectedSpace TopologyByExample.AlexandroffSquare :=
  propLogicOVQ5B3QYRHE2 _ _ factWPNR6GI5GQJW (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.AlexandroffSquare)))
private theorem factPPK57J3AB2IU : PreconnectedSpace (spJXXLS47HBEUV) :=
  propLogic46PKNTAQLXCM _ _ _ _ _ factO5XEWV4DIB7B fact4FPXWG7XRR4O factWQMERWKGXAW2 factWNPUHJW43KAM («conditional_rule.wedge-connected» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem factDFWUUBRSGKOH : CompactSpace (spJXXLS47HBEUV) :=
  propLogic46PKNTAQLXCM _ _ _ _ _ factO5XEWV4DIB7B fact4FPXWG7XRR4O fact5LUQUARZLXWC factZZVARKLDOYBJ («conditional_rule.wedge-compact» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionMCTCSG7SBOVM : Nonempty TopologyByExample.SineInsertionConstruction.Space := by
  have h783 : Nonempty TopologyByExample.SineInsertionConstruction.Space := inferInstance
  exact h783
private theorem factDRFDCZSWNH3S : TopologyByExample.HasClosedPoint TopologyByExample.SineInsertionConstruction.Space :=
  have _h784 : Nonempty TopologyByExample.SineInsertionConstruction.Space := conditionMCTCSG7SBOVM
  propLogicOVQ5B3QYRHE2 _ _ Shared00.factEQH5WUTUZNOH (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factDNEC4EYORSXX : ¬(SecondCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogicBTI3WTX5LYSO _ _ factR3OVPSATYAUN (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem factRIEPAHCNJHEK : ¬(SecondCountableTopology (spIL6IXJGNXIYF)) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ factO5XEWV4DIB7B factDRFDCZSWNH3S factDNEC4EYORSXX («conditional_rule.wedge-second-countable» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factAJJFJI4LO4CX : ¬(Finite (spIL6IXJGNXIYF)) :=
  propLogicHSOW4744KAQM _ _ factRIEPAHCNJHEK (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (spIL6IXJGNXIYF)))
private theorem factWHW2V6HJWSNB : ¬(Countable (spIL6IXJGNXIYF)) :=
  propLogicNQLZIYIIQOQL _ _ _ _ _ factO5XEWV4DIB7B factDRFDCZSWNH3S Shared00.factCILXCDWPQ42C («conditional_rule.wedge-countable» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factK3RPIR3QU2CL : ¬(Cardinal.mk (spIL6IXJGNXIYF) ≤ Cardinal.continuum) :=
  propLogicWUR73UHCHVX7 _ _ _ _ _ factO5XEWV4DIB7B factDRFDCZSWNH3S factPVJKHB7DR4ND («conditional_rule.wedge-cardinality-at-most-c» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact7FUCAXXMMXCB : TopologyByExample.WeightAtMostContinuum (spIL6IXJGNXIYF) :=
  propLogicO7CHVQ2DCDCU _ _ _ _ _ factO5XEWV4DIB7B factDRFDCZSWNH3S factDFCKZ42RRVFI Shared00.factDQJI6F5T3IRJ («conditional_rule.wedge-weight-at-most-c» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factKPA6KVNHW4GQ : ¬(TopologicalSpace.MetrizableSpace (spIL6IXJGNXIYF)) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ factO5XEWV4DIB7B factDRFDCZSWNH3S factS2IGRFBKXYYA («conditional_rule.wedge-metrizable» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact7OVTX22MP2XH : ¬(TopologicalSpace.SeparableSpace (spIL6IXJGNXIYF)) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ factO5XEWV4DIB7B factDRFDCZSWNH3S factLMY5ZUKK6W27 («conditional_rule.wedge-separable» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factSXFJBHUNPBRV : ¬(∀ S : Set (Set (spIL6IXJGNXIYF)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogicWUR73UHCHVX7 _ _ _ _ _ factO5XEWV4DIB7B factDRFDCZSWNH3S factU3OTTN3WABSW («conditional_rule.wedge-countable-chain-condition» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factU3TWYWKPWHZM : ¬(FirstCountableTopology (spIL6IXJGNXIYF)) :=
  propLogicWUR73UHCHVX7 _ _ _ _ _ factO5XEWV4DIB7B factDRFDCZSWNH3S factR3OVPSATYAUN («conditional_rule.wedge-first-countable» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factJ6YJUEWWZYLH : ¬(FrechetUrysohnSpace (spIL6IXJGNXIYF)) :=
  propLogicWUR73UHCHVX7 _ _ _ _ _ factO5XEWV4DIB7B factDRFDCZSWNH3S factH5DCPFNYTQF5 («conditional_rule.wedge-frechet-urysohn» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact532YZLVRQHP5 : ¬(SequentialSpace (spIL6IXJGNXIYF)) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ factO5XEWV4DIB7B factDRFDCZSWNH3S factVHOKMJST4BVF («conditional_rule.wedge-sequential» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factYXOWGKMK2DP5 : ¬(TopologyByExample.CountablyTightSpace (spIL6IXJGNXIYF)) :=
  propLogicWUR73UHCHVX7 _ _ _ _ _ factO5XEWV4DIB7B factDRFDCZSWNH3S factA3POXPTCVWTW («conditional_rule.wedge-countable-tightness» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact2JFR54UJWDLG : FrechetUrysohnSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic2ONNXVYZFURY _ _ Shared00.factOEBXAOVA6WNF (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factMIGPFN257GJM : TopologyByExample.RadialSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic2ONNXVYZFURY _ _ fact2JFR54UJWDLG (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factL3XZ6XRRMQHD : TopologyByExample.RadialSpace (spIL6IXJGNXIYF) :=
  propLogicO7CHVQ2DCDCU _ _ _ _ _ factO5XEWV4DIB7B factDRFDCZSWNH3S factP54SDJHBDTDK factMIGPFN257GJM («conditional_rule.wedge-radial» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact75Q3IU3F5CIC : SequentialSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic2ONNXVYZFURY _ _ fact2JFR54UJWDLG (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factB4MCLA7ETKUI : CountablyCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic2ONNXVYZFURY _ _ Shared00.factU7327HKGUHSV (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact7BGJC4P2JQRJ : SeqCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogicIRMZMUXRMMDI _ _ _ fact75Q3IU3F5CIC factB4MCLA7ETKUI (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factHYJONOEL6472 : SeqCompactSpace (spIL6IXJGNXIYF) :=
  propLogicO7CHVQ2DCDCU _ _ _ _ _ factO5XEWV4DIB7B factDRFDCZSWNH3S factRUDVX2XWP7NH fact7BGJC4P2JQRJ («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact4LVV6QAURRDB : TopologyByExample.HasNontrivialConvergentSequence (spIL6IXJGNXIYF) :=
  propLogic3X2FMZ5RTIFW _ _ _ _ _ factO5XEWV4DIB7B factDRFDCZSWNH3S Shared00.fact564KUAYGATCE («conditional_rule.wedge-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factTZRBOBIJUKCR : HereditarilyLindelofSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogicOVQ5B3QYRHE2 _ _ Shared00.factAUU37Q44PXNP (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-lindelof» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factVYR42JETGJLU : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic2LID34P6SCUI _ _ factTZRBOBIJUKCR (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-hereditarily-lindelof» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact2XYGMQIJ4QGZ : ¬(TopologyByExample.ContainsBetaNat (spIL6IXJGNXIYF)) :=
  propLogic67LCN257G4DQ _ _ _ _ _ factO5XEWV4DIB7B factDRFDCZSWNH3S factIJWHCSJEM36Z factVYR42JETGJLU («conditional_rule.wedge-contains-beta-nat» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factTA7KVBTS22JD : ¬(PerfectlyNormalSpace (spIL6IXJGNXIYF)) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ factO5XEWV4DIB7B factDRFDCZSWNH3S factDMH6IDG2GQAE («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factV7WL5QB35K2V : ¬(TopologyByExample.HereditarilyParacompactSpace (spIL6IXJGNXIYF)) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ factO5XEWV4DIB7B factDRFDCZSWNH3S factDKX5JIFSMUDW («conditional_rule.wedge-hereditarily-paracompact» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factR4DOXS2NIMO6 : PerfectlyNormalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic2ONNXVYZFURY _ _ Shared00.factYCSOWUEIGPXK (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factFY3A2XKDUN2A : CompletelyNormalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factR4DOXS2NIMO6 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factOZMHTCMZ63OC : CompletelyNormalSpace (spIL6IXJGNXIYF) :=
  propLogicE6IMU72RJ7XM _ _ _ _ _ factO5XEWV4DIB7B factDRFDCZSWNH3S factAZAAIK7ETHTV factFY3A2XKDUN2A («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact5G2TYG6HNGFB : ¬(TopologyByExample.HereditarilySeparableSpace (spIL6IXJGNXIYF)) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ factO5XEWV4DIB7B factDRFDCZSWNH3S factJ2IDKJNLSL7L («conditional_rule.wedge-hereditarily-separable» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factLDDIVZMTKERM : ¬(TopologyByExample.ScatteredSpace (spIL6IXJGNXIYF)) :=
  propLogicMCLWPFQYMM7N _ _ _ _ _ factO5XEWV4DIB7B factDRFDCZSWNH3S Shared00.factEUAVOGUMJNTK («conditional_rule.wedge-scattered» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factKZLDERKJFAPU : ¬(ZeroDimensionalSpace (spIL6IXJGNXIYF)) :=
  propLogicMCLWPFQYMM7N _ _ _ _ _ factO5XEWV4DIB7B factDRFDCZSWNH3S Shared00.factSFOY7CFT7Z7L («conditional_rule.wedge-zero-dimensional» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factZWTONQ3DRCWV : T2Space (spIL6IXJGNXIYF) :=
  propLogicO7CHVQ2DCDCU _ _ _ _ _ factO5XEWV4DIB7B factDRFDCZSWNH3S factJVAIALNJJGLC Shared00.factQM3XS4CFQSZK («conditional_rule.wedge-t2» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factAWRYIDTPCTX7 : ¬(TotallySeparatedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogicBTI3WTX5LYSO _ _ Shared00.factJIUE7I6OIGDZ (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factP4V2LCTA5XUJ : ¬(TotallySeparatedSpace (spIL6IXJGNXIYF)) :=
  propLogicMCLWPFQYMM7N _ _ _ _ _ factO5XEWV4DIB7B factDRFDCZSWNH3S factAWRYIDTPCTX7 («conditional_rule.wedge-totally-separated» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factD2SWDIBI6TEM : ¬(ExtremallyDisconnected (spIL6IXJGNXIYF)) :=
  propLogicPO62FX7M2V75 _ _ _ factZWTONQ3DRCWV factP4V2LCTA5XUJ (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (spIL6IXJGNXIYF)))
private theorem factLKWPR56DTGY6 : ¬(TopologyByExample.FSpace (spIL6IXJGNXIYF)) :=
  propLogicTRH5IU64QYWH _ _ _ _ _ factO5XEWV4DIB7B factDRFDCZSWNH3S Shared00.factFQIKYRLOKIAU («conditional_rule.wedge-f-space-reflection» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factNLOZEMZIGZSI : PreconnectedSpace (spIL6IXJGNXIYF) :=
  propLogicE6IMU72RJ7XM _ _ _ _ _ factO5XEWV4DIB7B factDRFDCZSWNH3S factWQMERWKGXAW2 Shared00.factUV4KA7RV6MZG («conditional_rule.wedge-connected» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factELX6UILKRR4U : ¬(LocallyConnectedSpace (spIL6IXJGNXIYF)) :=
  propLogicMCLWPFQYMM7N _ _ _ _ _ factO5XEWV4DIB7B factDRFDCZSWNH3S Shared00.factKKRTZSTH62TP («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factZJN2RN745ZEA : ¬(∃ o : LinearOrder (spIL6IXJGNXIYF), @OrderTopology (spIL6IXJGNXIYF) _ o.toPreorder) := by
  have h863 : (∃ o : LinearOrder (spIL6IXJGNXIYF), @OrderTopology (spIL6IXJGNXIYF) _ o.toPreorder) → (PreconnectedSpace (spIL6IXJGNXIYF)) → (LocallyConnectedSpace (spIL6IXJGNXIYF)) := by
    clear * -
    let X : Type _ := spIL6IXJGNXIYF
    intro h1 h2
    let : PreconnectedSpace (spIL6IXJGNXIYF) := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace (spIL6IXJGNXIYF))
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace (spIL6IXJGNXIYF))
  have h858 : ¬(∃ o : LinearOrder (spIL6IXJGNXIYF), @OrderTopology (spIL6IXJGNXIYF) _ o.toPreorder) := propLogicYBXLQPAK6EFF (PreconnectedSpace (spIL6IXJGNXIYF)) (∃ o : LinearOrder (spIL6IXJGNXIYF), @OrderTopology (spIL6IXJGNXIYF) _ o.toPreorder) (LocallyConnectedSpace (spIL6IXJGNXIYF)) factNLOZEMZIGZSI factELX6UILKRR4U h863
  exact h858
private theorem fact2HRG2THG2MB7 : ¬(TopologyByExample.DyadicSpace (spIL6IXJGNXIYF)) :=
  propLogicBTI3WTX5LYSO _ _ factSXFJBHUNPBRV (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (spIL6IXJGNXIYF)))
private theorem fact5S5G5VO25EQX : ¬(TopologyByExample.EberleinCompactSpace (spIL6IXJGNXIYF)) :=
  propLogicWUR73UHCHVX7 _ _ _ _ _ factO5XEWV4DIB7B factDRFDCZSWNH3S factNCL7X4L7EB5M («conditional_rule.wedge-eberlein-compact» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factJONEC44RGTO3 : ¬(TopologyByExample.CorsonCompactSpace (spIL6IXJGNXIYF)) :=
  propLogicWUR73UHCHVX7 _ _ _ _ _ factO5XEWV4DIB7B factDRFDCZSWNH3S factIHQLB35PHWG3 («conditional_rule.wedge-corson-compact» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factTFQCWURWQLQB : CompactSpace (spIL6IXJGNXIYF) :=
  propLogicE6IMU72RJ7XM _ _ _ _ _ factO5XEWV4DIB7B factDRFDCZSWNH3S fact5LUQUARZLXWC Shared00.factU7327HKGUHSV («conditional_rule.wedge-compact» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
-- 0001000000001100000000000000: product(lexicographic-interval-cantor, connected-lexicographic-cube-kappa)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1 : (¬(Finite ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(Countable ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (SeqCompactSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)), @OrderTopology ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) := ⟨factNQ5UMOCVRACP, fact3G3JLF7T3Q6A, factYJC2ENQJ2G5G, factJVFPJOAKANS5, factVTACRYYLTGNX, factXR6XYWFUWGDI, factATHKTIPK2OCP, factA2YVL36ZLFOG, factGVLLOYPKQBV4, factRAOKDJAGLR5Y, factXFQVHYNMGOZU, factBINI3GZB5YZF, fact5T542YIBV5DB, factZC4QT3VA5ITY, fact4X55JAZ34DPM, factM6KU5OFLLE4V, factB73NZ4VOOKCU, fact3FAOZYQ3BPC4, factRXSVXU2WTNLA, factJB4M2JKIRQX4, fact57EIEEARQHGI, factI7PVU4IZBURC, factDERSKLJDDIJM, factKCN3G4TS6KDG, factWVSNAEKOYNLU, factR5DQHU3XADHD, factRS3JZYTIPUYE, factFNAG3QMWM4IN⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1 : Core.studyRow ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) = (fun i ↦ (12296 : Nat).testBit i.val) :=
  Core.mk_realises 12296 (dec_false factNQ5UMOCVRACP) (dec_false fact3G3JLF7T3Q6A) (dec_false factYJC2ENQJ2G5G) (dec_true factJVFPJOAKANS5) (dec_false factVTACRYYLTGNX) (dec_false factXR6XYWFUWGDI) (dec_false factATHKTIPK2OCP) (dec_false factA2YVL36ZLFOG) (dec_false factGVLLOYPKQBV4) (dec_false factRAOKDJAGLR5Y) (dec_false factXFQVHYNMGOZU) (dec_false factBINI3GZB5YZF) (dec_true fact5T542YIBV5DB) (dec_true factZC4QT3VA5ITY) (dec_false fact4X55JAZ34DPM) (dec_false factM6KU5OFLLE4V) (dec_false factB73NZ4VOOKCU) (dec_false fact3FAOZYQ3BPC4) (dec_false factRXSVXU2WTNLA) (dec_false factJB4M2JKIRQX4) (dec_false fact57EIEEARQHGI) (dec_false factI7PVU4IZBURC) (dec_false factDERSKLJDDIJM) (dec_false factKCN3G4TS6KDG) (dec_false factWVSNAEKOYNLU) (dec_false factR5DQHU3XADHD) (dec_false factRS3JZYTIPUYE) (dec_false factFNAG3QMWM4IN)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (12296 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)), inferInstance, ⟨fact6JDIVX7L6B4W, factBBRDAEXZI3IH⟩, realises1⟩
-- 0001000000001100000010000000: product(lexicographic-interval-cantor, lexicographic-cube-kappa)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness30 : (¬(Finite ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(Countable ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (SeqCompactSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)), @OrderTopology ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) := ⟨factKPI5SUVGCKI5, factGUSMPEHKOELY, factCMFE6CZUU7B7, factML5RZLJBX5X6, factGVFFM6JAUNCC, factRYNS7YOEDPIU, factUJ7XZSZV52CT, factXYVEUE6OFWLH, factMSKDTATSXTCH, fact3EQQ73U3Y6RK, fact4JGW63I6ZBR2, factQJO53FCL6DAE, factXMGO3YCB2FYX, factQXHRPLSTZNEA, factWLXK3VPFA5BD, factQD6C6W7SGMPW, factOS7PKCXRUHBI, factGEMOYEZAGOKN, fact73AKPWBAKS2T, factMZFQPI2XHET3, factRYHQTNGUV3BR, fact5E2ZDSXNQPQM, factEXZULS6GG43R, fact3ZRSVHPOLT6B, factH6LI4CUSMSY4, factSCAN2I65O3DD, factARHMKWZK2RAB, factQLO5KLSJNQCP⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises30 : Core.studyRow ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)) = (fun i ↦ (1060872 : Nat).testBit i.val) :=
  Core.mk_realises 1060872 (dec_false factKPI5SUVGCKI5) (dec_false factGUSMPEHKOELY) (dec_false factCMFE6CZUU7B7) (dec_true factML5RZLJBX5X6) (dec_false factGVFFM6JAUNCC) (dec_false factRYNS7YOEDPIU) (dec_false factUJ7XZSZV52CT) (dec_false factXYVEUE6OFWLH) (dec_false factMSKDTATSXTCH) (dec_false fact3EQQ73U3Y6RK) (dec_false fact4JGW63I6ZBR2) (dec_false factQJO53FCL6DAE) (dec_true factXMGO3YCB2FYX) (dec_true factQXHRPLSTZNEA) (dec_false factWLXK3VPFA5BD) (dec_false factQD6C6W7SGMPW) (dec_false factOS7PKCXRUHBI) (dec_false factGEMOYEZAGOKN) (dec_false fact73AKPWBAKS2T) (dec_false factMZFQPI2XHET3) (dec_true factRYHQTNGUV3BR) (dec_false fact5E2ZDSXNQPQM) (dec_false factEXZULS6GG43R) (dec_false fact3ZRSVHPOLT6B) (dec_false factH6LI4CUSMSY4) (dec_false factSCAN2I65O3DD) (dec_false factARHMKWZK2RAB) (dec_false factQLO5KLSJNQCP)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow30 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1060872 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)), inferInstance, ⟨factTGMLCHLCWP7H, factB536X2U7LIEE⟩, realises30⟩
-- 0001000000011100010010000000: sum(lexicographic-cube-kappa, alexandroff-duplicate-cantor)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness54 : (¬(Finite ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(Countable ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (SeqCompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (CompletelyNormalSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)), @OrderTopology ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) := ⟨factJ6T4M75ANJDS, factEUXOKIMJJ56O, factSJS436DDKPBY, factNDCUOZFNUZNB, fact2WOF4RZO2JOZ, factGA5ECJS6UA4X, factVLZLYX4QGZ2C, fact4K47IRS32H4R, fact5TRH4V4UXQIL, factALS77RP4HSWO, factLCNSUM2VP6NR, fact5LXQBDOTI6EF, fact64F7OVFKPL6K, factW2I4DJUQFRYB, factPRTYGRNDRIGZ, factAXKLMIYLXDAB, fact7R2WNB5KG6JN, fact4NGLLIC5PSVZ, factB2DZIIQZA7MV, factB6Y3JJ4NLEZW, fact43IZTOW3WGXY, factNJG6WRGSBQ3I, factVY57CBNRA7Q4, factIJEJ5WKDNR6U, factZAUYR63UHSGI, factORL77QFA6JQJ, factZAKRWLF2VRUZ, factJKFO2KZAJYQT⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises54 : Core.studyRow ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)) = (fun i ↦ (1193992 : Nat).testBit i.val) :=
  Core.mk_realises 1193992 (dec_false factJ6T4M75ANJDS) (dec_false factEUXOKIMJJ56O) (dec_false factSJS436DDKPBY) (dec_true factNDCUOZFNUZNB) (dec_false fact2WOF4RZO2JOZ) (dec_false factGA5ECJS6UA4X) (dec_false factVLZLYX4QGZ2C) (dec_false fact4K47IRS32H4R) (dec_false fact5TRH4V4UXQIL) (dec_false factALS77RP4HSWO) (dec_false factLCNSUM2VP6NR) (dec_true fact5LXQBDOTI6EF) (dec_true fact64F7OVFKPL6K) (dec_true factW2I4DJUQFRYB) (dec_false factPRTYGRNDRIGZ) (dec_false factAXKLMIYLXDAB) (dec_false fact7R2WNB5KG6JN) (dec_true fact4NGLLIC5PSVZ) (dec_false factB2DZIIQZA7MV) (dec_false factB6Y3JJ4NLEZW) (dec_true fact43IZTOW3WGXY) (dec_false factNJG6WRGSBQ3I) (dec_false factVY57CBNRA7Q4) (dec_false factIJEJ5WKDNR6U) (dec_false factZAUYR63UHSGI) (dec_false factORL77QFA6JQJ) (dec_false factZAKRWLF2VRUZ) (dec_false factJKFO2KZAJYQT)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow54 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1193992 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)), inferInstance, ⟨factHTQZD63CH3DW, fact7CLVFRHG6GA5⟩, realises54⟩
-- 0011000111111100110010000000: sum(alexandroff-duplicate-cantor, double-arrow)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness58 : (¬(Finite ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(Countable ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (Cardinal.mk ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (FrechetUrysohnSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (SequentialSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (SeqCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (CompletelyNormalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)), @OrderTopology ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) := ⟨factVZYQLENKH5LX, factEE5R73IUELUX, fact2M57WBRWBN6Y, fact76I76DIG2WXH, factPXNI622KA53U, factZDWTB4T36PAU, factSDVI4C4RWEDG, factOZMMLFBKR7RX, factCWPQW7YFENWV, fact36RE45RXN362, factBOQP6K5LGGDF, factQJUX5DYJUGGC, factD3TUEUQSNLIT, factT576FHSJUXQF, factBUTW5X3UF4G7, fact6OM2OODDIDNY, factGKWT6EZHNQW7, factUFTQKIFBD5UY, factEAFPI2ON3HDV, factEBHFG4XLXVWB, factLVK72AYIGA2V, factE4FR5WBYPBDK, factCXPVHAIK3MRN, factVWWD42ASR3DS, factMYV2XRRF6XYW, factIIYP3PY5YIEL, factKJK24DS5Y3VK, factDFOSKVCKYBBY⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises58 : Core.studyRow ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)) = (fun i ↦ (1261452 : Nat).testBit i.val) :=
  Core.mk_realises 1261452 (dec_false factVZYQLENKH5LX) (dec_false factEE5R73IUELUX) (dec_true fact2M57WBRWBN6Y) (dec_true fact76I76DIG2WXH) (dec_false factPXNI622KA53U) (dec_false factZDWTB4T36PAU) (dec_false factSDVI4C4RWEDG) (dec_true factOZMMLFBKR7RX) (dec_true factCWPQW7YFENWV) (dec_true fact36RE45RXN362) (dec_true factBOQP6K5LGGDF) (dec_true factQJUX5DYJUGGC) (dec_true factD3TUEUQSNLIT) (dec_true factT576FHSJUXQF) (dec_false factBUTW5X3UF4G7) (dec_false fact6OM2OODDIDNY) (dec_true factGKWT6EZHNQW7) (dec_true factUFTQKIFBD5UY) (dec_false factEAFPI2ON3HDV) (dec_false factEBHFG4XLXVWB) (dec_true factLVK72AYIGA2V) (dec_false factE4FR5WBYPBDK) (dec_false factCXPVHAIK3MRN) (dec_false factVWWD42ASR3DS) (dec_false factMYV2XRRF6XYW) (dec_false factIIYP3PY5YIEL) (dec_false factKJK24DS5Y3VK) (dec_false factDFOSKVCKYBBY)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow58 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1261452 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)), inferInstance, ⟨factPEM32QDMXOG7, fact3QOM6XVWJBDH⟩, realises58⟩
-- 0001000000011100010000010000: sum(lexicographic-interval-cantor, connected-lexicographic-cube-kappa)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness82 : (¬(Finite ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(Countable ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) ∧ (SeqCompactSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (CompletelyNormalSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (∃ o : LinearOrder ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)), @OrderTopology ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) := ⟨factLW34INAVCMNY, factJZQQLTIAGKW6, factLXLMZ6KAV2WC, factHGUJ3OVBJMZ2, factR2XUBPETNYXZ, factUUKPAWFWDQTX, factAHPIJRWEE5LC, fact7OTPFAENVFNK, factRTVPQDJ5PE4Z, factCR7B32HAXOSC, factDSLV4V3QJLE4, factYSWS4OTCS2HG, factTJGC7IIHPBAL, factVIA7W34FGOEM, fact6DJ3JYC24BPD, fact6V4YRW2LZNF5, factN3HG324KJ7VY, factWZG5JUREXTT4, factI62DPV4GEDB6, factXTCVHRMEJSCV, factZOOTALDTUBVA, factJOWWYQQITMRA, fact2S2L6TKMDSMT, fact56ZOT4HLNHAK, factNOWIK2SR2S2J, factBEUEIRYCIEVA, factCW22MIUYK5QF, fact7IAD4ZYTYMHX⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises82 : Core.studyRow ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) = (fun i ↦ (8534024 : Nat).testBit i.val) :=
  Core.mk_realises 8534024 (dec_false factLW34INAVCMNY) (dec_false factJZQQLTIAGKW6) (dec_false factLXLMZ6KAV2WC) (dec_true factHGUJ3OVBJMZ2) (dec_false factR2XUBPETNYXZ) (dec_false factUUKPAWFWDQTX) (dec_false factAHPIJRWEE5LC) (dec_false fact7OTPFAENVFNK) (dec_false factRTVPQDJ5PE4Z) (dec_false factCR7B32HAXOSC) (dec_false factDSLV4V3QJLE4) (dec_true factYSWS4OTCS2HG) (dec_true factTJGC7IIHPBAL) (dec_true factVIA7W34FGOEM) (dec_false fact6DJ3JYC24BPD) (dec_false fact6V4YRW2LZNF5) (dec_false factN3HG324KJ7VY) (dec_true factWZG5JUREXTT4) (dec_false factI62DPV4GEDB6) (dec_false factXTCVHRMEJSCV) (dec_false factZOOTALDTUBVA) (dec_false factJOWWYQQITMRA) (dec_false fact2S2L6TKMDSMT) (dec_true fact56ZOT4HLNHAK) (dec_false factNOWIK2SR2S2J) (dec_false factBEUEIRYCIEVA) (dec_false factCW22MIUYK5QF) (dec_false fact7IAD4ZYTYMHX)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow82 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8534024 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)), inferInstance, ⟨factVJFEUPT4KVMH, factUZK3OJJBE6KH⟩, realises82⟩
-- 0011000111111100110010010000: lexicographic-interval-cantor
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness89 : (¬(Finite TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (¬(Countable TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (Cardinal.mk TopologyByExample.LexicographicIntervalCantor.Space ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicIntervalCantor.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.LexicographicIntervalCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology TopologyByExample.LexicographicIntervalCantor.Space) ∧ (FrechetUrysohnSpace TopologyByExample.LexicographicIntervalCantor.Space) ∧ (SequentialSpace TopologyByExample.LexicographicIntervalCantor.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicIntervalCantor.Space) ∧ (TopologyByExample.RadialSpace TopologyByExample.LexicographicIntervalCantor.Space) ∧ (SeqCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicIntervalCantor.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicIntervalCantor.Space) ∧ (CompletelyNormalSpace TopologyByExample.LexicographicIntervalCantor.Space) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.LexicographicIntervalCantor.Space) ∧ (¬(ExtremallyDisconnected TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (¬(PreconnectedSpace TopologyByExample.LexicographicIntervalCantor.Space)) := ⟨factPMKLY364A2P7, factPCSTPFCT2UWL, fact6VGKSK3E4QCO, fact4HJ4RUJHMPTN, fact7DPC3AJAVFBJ, factXPHB3VIOLMJ7, fact654VFY2SNXJF, factD3H7IG4LUZAG, factGTB57XJLAQWU, factTKJ4FQZZ34FQ, factWSANEXL2NXRZ, fact43ULJFOKK3LH, fact4DLIAJTOEYAH, factTWZ2NEAOIGBE, factLZJWK44IZZDQ, factDQBLUD43QBZU, factD5ADG22CFHZ2, factWVURSFCUHUOQ, factX3GPPWSK6L6T, factR7WCW6L4GVDR, factMS3G6L45XKXU, factTZPF4TFP4I6S, factIG3AHU2QO5ZD, factGCOPTGO4WRDL, factRGHKDRNEDBQ3, factW7MRYZJCXMSO, factIAHYS764PZ24, factUNA64QYQMBH6⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises89 : Core.studyRow (TopologyByExample.LexicographicIntervalCantor.Space) = (fun i ↦ (9650060 : Nat).testBit i.val) :=
  Core.mk_realises 9650060 (dec_false factPMKLY364A2P7) (dec_false factPCSTPFCT2UWL) (dec_true fact6VGKSK3E4QCO) (dec_true fact4HJ4RUJHMPTN) (dec_false fact7DPC3AJAVFBJ) (dec_false factXPHB3VIOLMJ7) (dec_false fact654VFY2SNXJF) (dec_true factD3H7IG4LUZAG) (dec_true factGTB57XJLAQWU) (dec_true factTKJ4FQZZ34FQ) (dec_true factWSANEXL2NXRZ) (dec_true fact43ULJFOKK3LH) (dec_true fact4DLIAJTOEYAH) (dec_true factTWZ2NEAOIGBE) (dec_false factLZJWK44IZZDQ) (dec_false factDQBLUD43QBZU) (dec_true factD5ADG22CFHZ2) (dec_true factWVURSFCUHUOQ) (dec_false factX3GPPWSK6L6T) (dec_false factR7WCW6L4GVDR) (dec_true factMS3G6L45XKXU) (dec_false factTZPF4TFP4I6S) (dec_false factIG3AHU2QO5ZD) (dec_true factGCOPTGO4WRDL) (dec_false factRGHKDRNEDBQ3) (dec_false factW7MRYZJCXMSO) (dec_false factIAHYS764PZ24) (dec_false factUNA64QYQMBH6)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow89 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (9650060 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.LexicographicIntervalCantor.Space), inferInstance, ⟨factM5HESXNAJE2K, fact4B7XNF6GK7GJ⟩, realises89⟩
-- 0011000111111100000010000010: product(alexandroff-duplicate-cantor, first-countable-corson-non-eberlein)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness105 : (¬(Finite ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(Countable ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (Cardinal.mk ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (FrechetUrysohnSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (SequentialSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (SeqCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)), @OrderTopology ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (¬(PreconnectedSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) := ⟨factHBNXR73PIS2G, factXF3JGXQW5I34, factZNCTFAYJBFST, factAM2ZJMLMOLL4, fact7TTGWAFODLTU, factO2CRKLMZGAWE, factXFZG7HWSISD4, factN6OHW63NYYPR, fact7D65APIAV7M5, fact6V25FW4ZHMGE, factHGNQT4HI7WMI, factG6M3JJTKMA56, factBDIDRCL6AGCG, factBFB6HAKJYWTQ, factWRTOUSCHC5GG, factXUQRZA7VDTAQ, factSHHYILXLBCYH, factEIOR5M5HE7XK, factAK34UVKGCWPE, factY7AYQOMQJYAS, factOH5RTISUHYBJ, factMGYNTNRDBHXE, factPV6AASDDMHCE, factC7O3RB6KB7M2, factKQQYY2YP5N33, factPRHMAG6UXW5X, factI7PAA66VVVAB, factYHL74MFKVLDN⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises105 : Core.studyRow ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) = (fun i ↦ (68173708 : Nat).testBit i.val) :=
  Core.mk_realises 68173708 (dec_false factHBNXR73PIS2G) (dec_false factXF3JGXQW5I34) (dec_true factZNCTFAYJBFST) (dec_true factAM2ZJMLMOLL4) (dec_false fact7TTGWAFODLTU) (dec_false factO2CRKLMZGAWE) (dec_false factXFZG7HWSISD4) (dec_true factN6OHW63NYYPR) (dec_true fact7D65APIAV7M5) (dec_true fact6V25FW4ZHMGE) (dec_true factHGNQT4HI7WMI) (dec_true factG6M3JJTKMA56) (dec_true factBDIDRCL6AGCG) (dec_true factBFB6HAKJYWTQ) (dec_false factWRTOUSCHC5GG) (dec_false factXUQRZA7VDTAQ) (dec_false factSHHYILXLBCYH) (dec_false factEIOR5M5HE7XK) (dec_false factAK34UVKGCWPE) (dec_false factY7AYQOMQJYAS) (dec_true factOH5RTISUHYBJ) (dec_false factMGYNTNRDBHXE) (dec_false factPV6AASDDMHCE) (dec_false factC7O3RB6KB7M2) (dec_false factKQQYY2YP5N33) (dec_false factPRHMAG6UXW5X) (dec_true factI7PAA66VVVAB) (dec_false factYHL74MFKVLDN)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow105 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (68173708 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)), inferInstance, ⟨factXZE5A2WF3H5I, factU2ITOMECZWRN⟩, realises105⟩
-- 0011000111111100110010000010: first-countable-corson-non-eberlein
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness108 : (¬(Finite TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ∧ (¬(Countable TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ∧ (Cardinal.mk TopologyByExample.FirstCountableCorsonNonEberlein.Space ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.FirstCountableCorsonNonEberlein.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.FirstCountableCorsonNonEberlein.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology TopologyByExample.FirstCountableCorsonNonEberlein.Space) ∧ (FrechetUrysohnSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) ∧ (SequentialSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) ∧ (TopologyByExample.RadialSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) ∧ (SeqCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FirstCountableCorsonNonEberlein.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) ∧ (CompletelyNormalSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) ∧ (¬(ExtremallyDisconnected TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.FirstCountableCorsonNonEberlein.Space, @OrderTopology TopologyByExample.FirstCountableCorsonNonEberlein.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) ∧ (¬(PreconnectedSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space)) := ⟨Shared00.factH6YGRYUHWE73, factSMYB3J2EI4YX, Shared00.factCYVZILQG7AEW, Shared00.factPUKIBX7QNL2U, Shared00.factVNQIBCC2NA5P, Shared00.factRJL4VBGKKJWQ, Shared00.factJCHATGQTPS6J, Shared00.factFNNJWAXQC2Q2, Shared00.fact2I6SZU4R3EIH, Shared00.factQX44ME3CKP6Y, Shared00.fact33AEKCBGGCXX, Shared00.factYMC6UMJVD2Z3, Shared00.factDI2RCENWXP75, factUPRDLPXQMD2C, Shared00.fact4BSGAUJBJ664, Shared00.factH26SBHIV6C4Q, Shared00.factKPUZ3ISKC2JU, Shared00.factA5OLWYSGIUUI, Shared00.factCXX4A2CTGG75, factZN37ATO4LLVT, factIGUBXPGEDN6Q, factWBB53GQS7N3L, fact6JY7RTAVBAFV, factRMFPPH55PN7S, Shared00.fact6NTU7QQ6BJCC, Shared00.factTVZJ523JGDEX, Shared00.factU6QFYDYQNJN7, Shared00.factFSLCPN4TRY3Q⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises108 : Core.studyRow (TopologyByExample.FirstCountableCorsonNonEberlein.Space) = (fun i ↦ (68370316 : Nat).testBit i.val) :=
  Core.mk_realises 68370316 (dec_false Shared00.factH6YGRYUHWE73) (dec_false factSMYB3J2EI4YX) (dec_true Shared00.factCYVZILQG7AEW) (dec_true Shared00.factPUKIBX7QNL2U) (dec_false Shared00.factVNQIBCC2NA5P) (dec_false Shared00.factRJL4VBGKKJWQ) (dec_false Shared00.factJCHATGQTPS6J) (dec_true Shared00.factFNNJWAXQC2Q2) (dec_true Shared00.fact2I6SZU4R3EIH) (dec_true Shared00.factQX44ME3CKP6Y) (dec_true Shared00.fact33AEKCBGGCXX) (dec_true Shared00.factYMC6UMJVD2Z3) (dec_true Shared00.factDI2RCENWXP75) (dec_true factUPRDLPXQMD2C) (dec_false Shared00.fact4BSGAUJBJ664) (dec_false Shared00.factH26SBHIV6C4Q) (dec_true Shared00.factKPUZ3ISKC2JU) (dec_true Shared00.factA5OLWYSGIUUI) (dec_false Shared00.factCXX4A2CTGG75) (dec_false factZN37ATO4LLVT) (dec_true factIGUBXPGEDN6Q) (dec_false factWBB53GQS7N3L) (dec_false fact6JY7RTAVBAFV) (dec_false factRMFPPH55PN7S) (dec_false Shared00.fact6NTU7QQ6BJCC) (dec_false Shared00.factTVZJ523JGDEX) (dec_true Shared00.factU6QFYDYQNJN7) (dec_false Shared00.factFSLCPN4TRY3Q)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow108 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (68370316 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.FirstCountableCorsonNonEberlein.Space), inferInstance, ⟨Shared00.factGJW6IU2KCVDK, Shared00.factE3BJSZGHRY5Y⟩, realises108⟩
-- 0011000111111100110010000110: alexandroff-duplicate-cantor
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness120 : (¬(Finite TopologyByExample.AlexandroffDuplicateCantor.Space)) ∧ (¬(Countable TopologyByExample.AlexandroffDuplicateCantor.Space)) ∧ (Cardinal.mk TopologyByExample.AlexandroffDuplicateCantor.Space ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.AlexandroffDuplicateCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (FrechetUrysohnSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (SequentialSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (TopologyByExample.RadialSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (SeqCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.AlexandroffDuplicateCantor.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (CompletelyNormalSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (¬(ExtremallyDisconnected TopologyByExample.AlexandroffDuplicateCantor.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.AlexandroffDuplicateCantor.Space, @OrderTopology TopologyByExample.AlexandroffDuplicateCantor.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (¬(PreconnectedSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) := ⟨Shared00.factUWVUJGGAAPKC, Shared00.factEYBB2HVQASXX, Shared00.factQAHRRFPIUSEZ, Shared00.factYLSRZDC6GL7L, Shared00.factQSNBNAICVQZC, Shared00.factCXZM6464L3HT, Shared00.fact3J6L3TXIJNFU, Shared00.factGGJ36F4VEAKO, factFIWS7W6IX7AT, factPOWQHLYW52XT, Shared00.factIJJXE2CG42CZ, factSC46FW7DSXLT, Shared00.factH2AHY6CG4IWW, Shared00.fact6LADFWVW5UCH, factRN5UJCZS4F4E, Shared00.factM4TM5SNPEIIX, factUXZWPT4YHREO, factAZYMLBUTRFSL, Shared00.factNWYNY2YDFVHN, Shared00.fact4ZP32X2YN4CC, Shared00.factC64RAF3DNLIU, Shared00.factSX74XAKANO5S, Shared00.factMPTOXAF56HZH, Shared00.factPAPHR2ZFGNVD, Shared00.factMRAG3HFSXI6Z, factMZTP52I52FAX, factXAIU5XLBKE7M, Shared00.factDJKLEBKN56KU⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises120 : Core.studyRow (TopologyByExample.AlexandroffDuplicateCantor.Space) = (fun i ↦ (101924748 : Nat).testBit i.val) :=
  Core.mk_realises 101924748 (dec_false Shared00.factUWVUJGGAAPKC) (dec_false Shared00.factEYBB2HVQASXX) (dec_true Shared00.factQAHRRFPIUSEZ) (dec_true Shared00.factYLSRZDC6GL7L) (dec_false Shared00.factQSNBNAICVQZC) (dec_false Shared00.factCXZM6464L3HT) (dec_false Shared00.fact3J6L3TXIJNFU) (dec_true Shared00.factGGJ36F4VEAKO) (dec_true factFIWS7W6IX7AT) (dec_true factPOWQHLYW52XT) (dec_true Shared00.factIJJXE2CG42CZ) (dec_true factSC46FW7DSXLT) (dec_true Shared00.factH2AHY6CG4IWW) (dec_true Shared00.fact6LADFWVW5UCH) (dec_false factRN5UJCZS4F4E) (dec_false Shared00.factM4TM5SNPEIIX) (dec_true factUXZWPT4YHREO) (dec_true factAZYMLBUTRFSL) (dec_false Shared00.factNWYNY2YDFVHN) (dec_false Shared00.fact4ZP32X2YN4CC) (dec_true Shared00.factC64RAF3DNLIU) (dec_false Shared00.factSX74XAKANO5S) (dec_false Shared00.factMPTOXAF56HZH) (dec_false Shared00.factPAPHR2ZFGNVD) (dec_false Shared00.factMRAG3HFSXI6Z) (dec_true factMZTP52I52FAX) (dec_true factXAIU5XLBKE7M) (dec_false Shared00.factDJKLEBKN56KU)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow120 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (101924748 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.AlexandroffDuplicateCantor.Space), inferInstance, ⟨Shared00.fact6EQQNG2OQ3DL, Shared00.factMTUEYHXTSV3W⟩, realises120⟩
-- 0001000000011100000000000001: wedge(connected-lexicographic-cube-kappa, alexandroff-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness138 : (¬(Finite (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(Countable (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare))) ∧ (SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare))) := ⟨factPL6VJZ226L2V, factY7ERJLGBBWBH, factYLZBFSFPLI2Y, fact2E4LKZMAS23O, factMNJDQHDAGROA, factOTEJN3RUKY2R, fact67LAFKSJTBEZ, fact3L4BDT2L4J3Y, factSP3YNKJ6XEW3, factC5N2JWEVFPUK, factRL2VLHOKJ3HN, fact7FAR4IMAV5ME, factWCCOEA4CUTBO, factUICZSE3WFNAH, factQPSK5KQ4W5MF, factFROQ2TNSEJAR, factJM2MHULLINMQ, fact2PKLP2WHACES, factTEFPY2QB2A7R, factMMVLL54VO77Y, factTWLL5E7NJGXA, fact2IJZYDZQ4YGF, fact3MZK7XRUDAU3, factBW3DN3OOEJI4, factSZD55MC524L6, factUMS6X4B2BGLH, factPOBBZKHYUP7B, factPPK57J3AB2IU⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises138 : Core.studyRow (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)) = (fun i ↦ (134232072 : Nat).testBit i.val) :=
  Core.mk_realises 134232072 (dec_false factPL6VJZ226L2V) (dec_false factY7ERJLGBBWBH) (dec_false factYLZBFSFPLI2Y) (dec_true fact2E4LKZMAS23O) (dec_false factMNJDQHDAGROA) (dec_false factOTEJN3RUKY2R) (dec_false fact67LAFKSJTBEZ) (dec_false fact3L4BDT2L4J3Y) (dec_false factSP3YNKJ6XEW3) (dec_false factC5N2JWEVFPUK) (dec_false factRL2VLHOKJ3HN) (dec_true fact7FAR4IMAV5ME) (dec_true factWCCOEA4CUTBO) (dec_true factUICZSE3WFNAH) (dec_false factQPSK5KQ4W5MF) (dec_false factFROQ2TNSEJAR) (dec_false factJM2MHULLINMQ) (dec_false fact2PKLP2WHACES) (dec_false factTEFPY2QB2A7R) (dec_false factMMVLL54VO77Y) (dec_false factTWLL5E7NJGXA) (dec_false fact2IJZYDZQ4YGF) (dec_false fact3MZK7XRUDAU3) (dec_false factBW3DN3OOEJI4) (dec_false factSZD55MC524L6) (dec_false factUMS6X4B2BGLH) (dec_false factPOBBZKHYUP7B) (dec_true factPPK57J3AB2IU)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow138 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134232072 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)), inferInstance, ⟨factDFWUUBRSGKOH, fact4GUFGIOXHXKR⟩, realises138⟩
-- 0001000000011100010000000001: wedge(connected-lexicographic-cube-kappa, arcless-hereditarily-decomposable-continuum)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness153 : (¬(Finite (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(Countable (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space))) ∧ (SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space))) := ⟨factAJJFJI4LO4CX, factWHW2V6HJWSNB, factK3RPIR3QU2CL, fact7FUCAXXMMXCB, factKPA6KVNHW4GQ, fact7OVTX22MP2XH, factSXFJBHUNPBRV, factU3TWYWKPWHZM, factJ6YJUEWWZYLH, fact532YZLVRQHP5, factYXOWGKMK2DP5, factL3XZ6XRRMQHD, factHYJONOEL6472, fact4LVV6QAURRDB, fact2XYGMQIJ4QGZ, factTA7KVBTS22JD, factV7WL5QB35K2V, factOZMHTCMZ63OC, fact5G2TYG6HNGFB, factLDDIVZMTKERM, factKZLDERKJFAPU, factD2SWDIBI6TEM, factLKWPR56DTGY6, factZJN2RN745ZEA, fact2HRG2THG2MB7, fact5S5G5VO25EQX, factJONEC44RGTO3, factNLOZEMZIGZSI⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises153 : Core.studyRow (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)) = (fun i ↦ (134363144 : Nat).testBit i.val) :=
  Core.mk_realises 134363144 (dec_false factAJJFJI4LO4CX) (dec_false factWHW2V6HJWSNB) (dec_false factK3RPIR3QU2CL) (dec_true fact7FUCAXXMMXCB) (dec_false factKPA6KVNHW4GQ) (dec_false fact7OVTX22MP2XH) (dec_false factSXFJBHUNPBRV) (dec_false factU3TWYWKPWHZM) (dec_false factJ6YJUEWWZYLH) (dec_false fact532YZLVRQHP5) (dec_false factYXOWGKMK2DP5) (dec_true factL3XZ6XRRMQHD) (dec_true factHYJONOEL6472) (dec_true fact4LVV6QAURRDB) (dec_false fact2XYGMQIJ4QGZ) (dec_false factTA7KVBTS22JD) (dec_false factV7WL5QB35K2V) (dec_true factOZMHTCMZ63OC) (dec_false fact5G2TYG6HNGFB) (dec_false factLDDIVZMTKERM) (dec_false factKZLDERKJFAPU) (dec_false factD2SWDIBI6TEM) (dec_false factLKWPR56DTGY6) (dec_false factZJN2RN745ZEA) (dec_false fact2HRG2THG2MB7) (dec_false fact5S5G5VO25EQX) (dec_false factJONEC44RGTO3) (dec_true factNLOZEMZIGZSI)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow153 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134363144 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)), inferInstance, ⟨factTFQCWURWQLQB, factZWTONQ3DRCWV⟩, realises153⟩
-- 0001000000011100010000010001: connected-lexicographic-cube-kappa
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness162 : (¬(Finite TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(Countable TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.ConnectedLexicographicCubeKappa.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.ConnectedLexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(SequentialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (TopologyByExample.RadialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) ∧ (SeqCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConnectedLexicographicCubeKappa.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (CompletelyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(ExtremallyDisconnected TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (PreconnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := ⟨factZVEZRLAVQFTA, factKNENZVX2BG4D, factPVJKHB7DR4ND, factDFCKZ42RRVFI, factS2IGRFBKXYYA, factLMY5ZUKK6W27, factU3OTTN3WABSW, factR3OVPSATYAUN, factH5DCPFNYTQF5, factVHOKMJST4BVF, factA3POXPTCVWTW, factP54SDJHBDTDK, factRUDVX2XWP7NH, factARWCBF24WEUC, factIJWHCSJEM36Z, factDMH6IDG2GQAE, factDKX5JIFSMUDW, factAZAAIK7ETHTV, factJ2IDKJNLSL7L, factFGRMOSFCWGOT, factDGHQFT5OEQ4S, factBE4SFN6JQTAV, factR3Q3PHZVMH7H, factXYSGPRAUEL3D, factDX4N6V6MVUQV, factNCL7X4L7EB5M, factIHQLB35PHWG3, factWQMERWKGXAW2⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises162 : Core.studyRow (TopologyByExample.ConnectedLexicographicCubeKappa.Space) = (fun i ↦ (142751752 : Nat).testBit i.val) :=
  Core.mk_realises 142751752 (dec_false factZVEZRLAVQFTA) (dec_false factKNENZVX2BG4D) (dec_false factPVJKHB7DR4ND) (dec_true factDFCKZ42RRVFI) (dec_false factS2IGRFBKXYYA) (dec_false factLMY5ZUKK6W27) (dec_false factU3OTTN3WABSW) (dec_false factR3OVPSATYAUN) (dec_false factH5DCPFNYTQF5) (dec_false factVHOKMJST4BVF) (dec_false factA3POXPTCVWTW) (dec_true factP54SDJHBDTDK) (dec_true factRUDVX2XWP7NH) (dec_true factARWCBF24WEUC) (dec_false factIJWHCSJEM36Z) (dec_false factDMH6IDG2GQAE) (dec_false factDKX5JIFSMUDW) (dec_true factAZAAIK7ETHTV) (dec_false factJ2IDKJNLSL7L) (dec_false factFGRMOSFCWGOT) (dec_false factDGHQFT5OEQ4S) (dec_false factBE4SFN6JQTAV) (dec_false factR3Q3PHZVMH7H) (dec_true factXYSGPRAUEL3D) (dec_false factDX4N6V6MVUQV) (dec_false factNCL7X4L7EB5M) (dec_false factIHQLB35PHWG3) (dec_true factWQMERWKGXAW2)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow162 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (142751752 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ConnectedLexicographicCubeKappa.Space), inferInstance, ⟨fact5LUQUARZLXWC, factJVAIALNJJGLC⟩, realises162⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
