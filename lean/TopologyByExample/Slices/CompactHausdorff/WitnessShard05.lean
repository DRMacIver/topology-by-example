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
public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Spaces.AntipodalSequences
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CantorSet
import TopologyByExample.Spaces.Circle
import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Spaces.FixedPointPseudocircle
import TopologyByExample.Spaces.FranklinRajagopalan
import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.Helly
import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.Presentation.Cells
public import TopologyByExample.Spaces.Presentation.ConeHomology
public import TopologyByExample.Spaces.SuslinCantorCone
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
public import TopologyByExample.Theorems.CompactHausdorffBatch3Harvest
import TopologyByExample.Theorems.CompactHausdorffExamples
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
Generated witness proof shard 05 for explicit study spaces.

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
private noncomputable abbrev sp32SD7WB6YEE2 := TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)
private noncomputable abbrev spEV66YJPFJ7VV := (TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))
private noncomputable abbrev spBEXS6RCQOJUD := (TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)
private noncomputable abbrev spUDWBV4XHOIR3 := (TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)
private noncomputable abbrev spEEVOBVTKVJ3Y := TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)
private noncomputable abbrev spIZX22RJSQHLE := (TopologyByExample.ConcentricCircles) × (Circle × Circle)
private noncomputable abbrev spU76LRMLMBQIW := (ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)
private noncomputable abbrev spWTUBWBVS5JP7 := (Circle × Circle) ⊕ (Circle × Circle)
private theorem factOC6P3KLHF2KP : ¬(Finite TopologyByExample.ConcentricCircles) :=
  propLogicNKU4AAMQSKQG _ _ Shared00.factJETZUMMSPDJB («conditional_rule.alexandroff-duplicate-finite» (X := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition5EBRNIIBVTLG : Nonempty TopologyByExample.ConcentricCircles := by
  have h4 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  exact h4
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionUI37MSZ2UWZE : Nonempty TopologyByExample.FranklinCompact.Space := by
  have h6 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  exact h6
private theorem factY4VRKS2V5P2F : ¬(Finite (spUDWBV4XHOIR3)) :=
  have _h5 : Nonempty TopologyByExample.ConcentricCircles := condition5EBRNIIBVTLG
  have _h7 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogic6X4LPGK4BAIJ _ _ _ factOC6P3KLHF2KP («conditional_rule.product-finite» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factB4QB76TNYBIJ : ¬(Countable TopologyByExample.ConcentricCircles) :=
  propLogicNKU4AAMQSKQG _ _ Shared00.fact2PKR7OFCGQRC («conditional_rule.alexandroff-duplicate-countable» (X := (Circle)))
private theorem factNYEJCBTYKDSG : ¬(Countable (spUDWBV4XHOIR3)) :=
  have _h12 : Nonempty TopologyByExample.ConcentricCircles := condition5EBRNIIBVTLG
  have _h13 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogic6X4LPGK4BAIJ _ _ _ factB4QB76TNYBIJ («conditional_rule.product-countable» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factB7LBNNOSV7QF : Cardinal.mk TopologyByExample.ConcentricCircles = Cardinal.continuum := TopologyByExample.CoordinateCardinalities.concentricCircles
private theorem fact4HCLJLEHVBSS : Cardinal.mk TopologyByExample.ConcentricCircles ≤ Cardinal.continuum :=
  propLogicOVQ5B3QYRHE2 _ _ factB7LBNNOSV7QF (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.ConcentricCircles)) (h1 := h1))
private theorem fact5CVCWVN3QAKF : Cardinal.mk (spUDWBV4XHOIR3) ≤ Cardinal.continuum :=
  propLogicNA4FZDH3CX7X _ _ _ fact4HCLJLEHVBSS Shared00.factJIIPJCNEI63Y (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)) (h1 := h1) (h2 := h2))
private theorem factHSMMV6PF7IT2 : FirstCountableTopology TopologyByExample.ConcentricCircles := TopologyByExample.ConcentricCircles.firstCountableTopology
private theorem factVIRPQECNIV5R : TopologyByExample.WeightAtMostContinuum TopologyByExample.ConcentricCircles :=
  propLogicIRMZMUXRMMDI _ _ _ factHSMMV6PF7IT2 fact4HCLJLEHVBSS (fun _ h2 ↦ «conditional_rule.first-countable-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.ConcentricCircles)) (h2 := h2))
private theorem factYVH6ATDNGK3R : TopologyByExample.WeightAtMostContinuum (spUDWBV4XHOIR3) :=
  propLogicNA4FZDH3CX7X _ _ _ factVIRPQECNIV5R Shared00.fact2A2KWPDAAIQD (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factTEVRI4M5X6D6 : SigmaCompactSpace Circle :=
  propLogic2ONNXVYZFURY _ _ Shared00.factZDGZINGKFVX6 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Circle)))
private theorem factQLHDATECT2NC : LindelofSpace Circle :=
  propLogicOVQ5B3QYRHE2 _ _ factTEVRI4M5X6D6 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (Circle)))
private theorem factG3PSQQJYGGRD : LindelofSpace TopologyByExample.ConcentricCircles :=
  propLogic4PMWLDHUWOJX _ _ factQLHDATECT2NC («conditional_rule.alexandroff-duplicate-lindelof» (X := (Circle)))
private theorem factVUNPIQWCQJON : ¬(∀ S : Set (Set TopologyByExample.ConcentricCircles), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.ConcentricCircles.not_countableChainCondition
private theorem factLLTIP4Z3F2EB : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ConcentricCircles) :=
  propLogicBTI3WTX5LYSO _ _ factVUNPIQWCQJON (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.ConcentricCircles)))
private theorem factOKOXBYY47RI7 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConcentricCircles) :=
  propLogicYBXLQPAK6EFF _ _ _ factG3PSQQJYGGRD factLLTIP4Z3F2EB (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.ConcentricCircles)))
private theorem factHELBTHPSXPOO : ¬(TopologicalSpace.MetrizableSpace (spUDWBV4XHOIR3)) :=
  have _h34 : Nonempty TopologyByExample.ConcentricCircles := condition5EBRNIIBVTLG
  have _h35 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogic6X4LPGK4BAIJ _ _ _ factOKOXBYY47RI7 («conditional_rule.product-metrizable» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factNA3IAUSB57IY : ¬(TopologicalSpace.SeparableSpace (spUDWBV4XHOIR3)) :=
  have _h38 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogicFMFBO3QBI4TO _ _ factLLTIP4Z3F2EB («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact5A4OYU5F53YN : ¬(∀ S : Set (Set (spUDWBV4XHOIR3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h41 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogicFMFBO3QBI4TO _ _ factVUNPIQWCQJON («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factNJJOGTL3XPLF : ¬(FirstCountableTopology (spUDWBV4XHOIR3)) :=
  have _h44 : Nonempty TopologyByExample.ConcentricCircles := condition5EBRNIIBVTLG
  propLogicFMFBO3QBI4TO _ _ Shared00.factEIF6WO4HPCG6 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact7WEC2ZM5GV4B : ¬(TopologyByExample.RadialSpace (spUDWBV4XHOIR3)) :=
  have _h48 : Nonempty TopologyByExample.ConcentricCircles := condition5EBRNIIBVTLG
  have _h49 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogicJTINVRQPEKBV _ _ _ Shared00.factO7UQWY7RDTW3 («conditional_rule.product-radial-factors» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factYPKFHIAPX2X5 : ¬(FrechetUrysohnSpace (spUDWBV4XHOIR3)) :=
  propLogicHSOW4744KAQM _ _ fact7WEC2ZM5GV4B (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (spUDWBV4XHOIR3)))
private theorem factKKW2KCE72B3I : CompactSpace TopologyByExample.ConcentricCircles := TopologyByExample.ConcentricCircles.compactSpace
private theorem fact2TZ5B7BDLUQB : T2Space TopologyByExample.ConcentricCircles := TopologyByExample.ConcentricCircles.t2Space
private theorem fact5DEVRO6B7XKT : SequentialSpace (spUDWBV4XHOIR3) :=
  propLogic5NZIUHTSNP7B _ _ _ _ _ _ _ _ _ factKKW2KCE72B3I fact2TZ5B7BDLUQB factHSMMV6PF7IT2 Shared00.factVLPGSHHQMWD3 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact6QH5GQ7JNZBV : TopologyByExample.CountablyTightSpace TopologyByExample.ConcentricCircles :=
  propLogic4PMWLDHUWOJX _ _ Shared00.factBCSK4AP5S37X («conditional_rule.alexandroff-duplicate-countable-tightness» (X := (Circle)))
private theorem factLUFP3YFQZVFN : TopologyByExample.CountablyTightSpace (spUDWBV4XHOIR3) :=
  propLogicQQKEV3KZTFF6 _ _ _ _ _ _ _ factKKW2KCE72B3I fact2TZ5B7BDLUQB fact6QH5GQ7JNZBV Shared00.factTEJQOTZ3D6ZQ («conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factETNARKUOGYD3 : SeqCompactSpace TopologyByExample.ConcentricCircles :=
  propLogic4PMWLDHUWOJX _ _ Shared00.factYQ4BY4LAWPVG («conditional_rule.alexandroff-duplicate-sequentially-compact» (X := (Circle)))
private theorem factFEDRMRER75NB : SeqCompactSpace (spUDWBV4XHOIR3) :=
  propLogicNA4FZDH3CX7X _ _ _ factETNARKUOGYD3 Shared00.factRA7XJQW73JG6 (fun _ _ ↦ «conditional_rule.product-sequentially-compact.forward» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factXCWSC4XUAUKQ : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConcentricCircles :=
  propLogic4PMWLDHUWOJX _ _ Shared00.factP4RYFTBNYFES («conditional_rule.alexandroff-duplicate-has-nontrivial-convergent-sequence» (X := (Circle)))
private theorem fact4HARTAQXEZI3 : TopologyByExample.HasNontrivialConvergentSequence (spUDWBV4XHOIR3) :=
  have _h65 : Nonempty TopologyByExample.ConcentricCircles := condition5EBRNIIBVTLG
  have _h66 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogicVQRFM6QVM4GF _ _ _ factXCWSC4XUAUKQ («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factXM7W6R36F4EO : ¬(TopologyByExample.ContainsBetaNat (spUDWBV4XHOIR3)) :=
  propLogic2LID34P6SCUI _ _ factLUFP3YFQZVFN (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (spUDWBV4XHOIR3)))
private theorem factPY6GJGRONBXO : ¬(HereditarilyLindelofSpace TopologyByExample.ConcentricCircles) :=
  propLogicBTI3WTX5LYSO _ _ factVUNPIQWCQJON (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.ConcentricCircles)))
private theorem factTSQA7L6W6O2G : ¬(PerfectlyNormalSpace TopologyByExample.ConcentricCircles) :=
  propLogicHXGCY2TARWSJ _ _ _ factG3PSQQJYGGRD factPY6GJGRONBXO (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.ConcentricCircles)))
private theorem factNG2VS6JB2GPD : ¬(PerfectlyNormalSpace (spUDWBV4XHOIR3)) :=
  have _h75 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogicFMFBO3QBI4TO _ _ factTSQA7L6W6O2G («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factUVBK7XGGZ23W : ¬(TopologyByExample.HereditarilyParacompactSpace (spUDWBV4XHOIR3)) :=
  have _h78 : Nonempty TopologyByExample.ConcentricCircles := condition5EBRNIIBVTLG
  have _h79 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogicJTINVRQPEKBV _ _ _ Shared00.factSPKR4ATCU4V4 («conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factPGSA5AERZ3BI : ¬(CompletelyNormalSpace (spUDWBV4XHOIR3)) :=
  have _h82 : Nonempty TopologyByExample.ConcentricCircles := condition5EBRNIIBVTLG
  propLogicFMFBO3QBI4TO _ _ Shared00.factFAQIG5DQJV4H («conditional_rule.product-completely-normal-second-factor» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factH6RAST4NTPDA : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConcentricCircles) :=
  propLogicHSOW4744KAQM _ _ factLLTIP4Z3F2EB (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact5YGILMRSITVH : ¬(TopologyByExample.HereditarilySeparableSpace (spUDWBV4XHOIR3)) :=
  have _h87 : Nonempty TopologyByExample.ConcentricCircles := condition5EBRNIIBVTLG
  have _h88 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogicNACS6WE5I6RT _ _ _ factH6RAST4NTPDA («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factAILLE446UH6Q : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ConcentricCircles) :=
  propLogicNKU4AAMQSKQG _ _ Shared00.factS7TSYJ6LNJIU («conditional_rule.alexandroff-duplicate-scattered» (X := (Circle)))
private theorem fact3ZIGXZ426Y54 : ¬(TopologyByExample.ScatteredSpace (spUDWBV4XHOIR3)) :=
  have _h93 : Nonempty TopologyByExample.ConcentricCircles := condition5EBRNIIBVTLG
  have _h94 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogic6X4LPGK4BAIJ _ _ _ factAILLE446UH6Q («conditional_rule.product-scattered» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factPBISLT33MQOY : ¬(ZeroDimensionalSpace TopologyByExample.ConcentricCircles) :=
  propLogicNKU4AAMQSKQG _ _ Shared00.factQXCBVKXH47MD («conditional_rule.alexandroff-duplicate-zero-dimensional» (X := (Circle)))
private theorem factQ5NNP3LR2W7B : ¬(ZeroDimensionalSpace (spUDWBV4XHOIR3)) :=
  have _h99 : Nonempty TopologyByExample.ConcentricCircles := condition5EBRNIIBVTLG
  have _h100 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogic6X4LPGK4BAIJ _ _ _ factPBISLT33MQOY («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factK2SXAWJO3G7U : ¬(ExtremallyDisconnected TopologyByExample.ConcentricCircles) :=
  propLogicAHLBXSEGHYIE _ _ Shared00.factPOWGB4AUKFSZ («conditional_rule.alexandroff-duplicate-extremally-disconnected» (X := (Circle)))
private theorem factFFZGUUKJTFJK : ¬(ExtremallyDisconnected (spUDWBV4XHOIR3)) :=
  have _h105 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogicFMFBO3QBI4TO _ _ factK2SXAWJO3G7U («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factLBE6SXABLJE7 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.ConcentricCircles :=
  propLogic4PMWLDHUWOJX _ _ Shared00.factAP6LHEUVMO4V («conditional_rule.alexandroff-duplicate-functionally-hausdorff» (X := (Circle)))
private theorem fact3YQ3YCPQ7GQ3 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ConcentricCircles) := TopologyByExample.ConcentricCircles.not_totallyPathDisconnectedSpace
private theorem factMCBJSKFXQDIW : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.ConcentricCircles) :=
  propLogicHSOW4744KAQM _ _ fact3YQ3YCPQ7GQ3 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.ConcentricCircles)))
private theorem factF4WJOAPZKP3R : ¬(TopologyByExample.FSpace TopologyByExample.ConcentricCircles) :=
  propLogicNXLAYIACK4BU _ _ _ factLBE6SXABLJE7 factMCBJSKFXQDIW (fun _ _ ↦ «conditional_rule.functionally-hausdorff-f-space-implies-sequentially-discrete» (X := (TopologyByExample.ConcentricCircles)))
private theorem factUSAHX6TEDH7C : ¬(TopologyByExample.FSpace (spUDWBV4XHOIR3)) :=
  have _h114 : Nonempty TopologyByExample.ConcentricCircles := condition5EBRNIIBVTLG
  have _h115 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogicNACS6WE5I6RT _ _ _ factF4WJOAPZKP3R («conditional_rule.product-f-space-factors» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factKDAXWOWFG7AW : ¬(∃ o : LinearOrder TopologyByExample.ConcentricCircles, @OrderTopology TopologyByExample.ConcentricCircles _ o.toPreorder) := TopologyByExample.CompactHausdorff.concentricCircles_not_linearlyOrderable
private theorem factS2UHYUIVAQCJ : ¬(∃ o : LinearOrder (spUDWBV4XHOIR3), @OrderTopology (spUDWBV4XHOIR3) _ o.toPreorder) :=
  have _h118 : Nonempty TopologyByExample.ConcentricCircles := condition5EBRNIIBVTLG
  have _h119 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogicUDR2UYFCEUGC _ _ _ _ _ factKKW2KCE72B3I factKDAXWOWFG7AW («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factLM5EXXDCZQXB : ¬(TopologyByExample.DyadicSpace TopologyByExample.ConcentricCircles) :=
  propLogicBTI3WTX5LYSO _ _ factVUNPIQWCQJON (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact7CZBXO4QISNI : ¬(TopologyByExample.DyadicSpace (spUDWBV4XHOIR3)) :=
  have _h124 : Nonempty TopologyByExample.ConcentricCircles := condition5EBRNIIBVTLG
  have _h125 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogic6X4LPGK4BAIJ _ _ _ factLM5EXXDCZQXB («conditional_rule.product-dyadic» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factRIXU2IE2WRWK : ¬(TopologyByExample.EberleinCompactSpace (spUDWBV4XHOIR3)) :=
  have _h128 : Nonempty TopologyByExample.ConcentricCircles := condition5EBRNIIBVTLG
  have _h129 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factEZ3MOJN4UPKM («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factFL3SLQO4WF7D : ¬(TopologyByExample.CorsonCompactSpace (spUDWBV4XHOIR3)) :=
  have _h132 : Nonempty TopologyByExample.ConcentricCircles := condition5EBRNIIBVTLG
  have _h133 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogicFV2LFWBCLOWO _ _ _ Shared00.fact2C3Y6Q7X4HUX («conditional_rule.product-corson-compact» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factNAUHPUETICBC : ¬(PreconnectedSpace TopologyByExample.ConcentricCircles) := TopologyByExample.ConcentricCircles.not_preconnectedSpace
private theorem factF7VEDXCHIWML : ¬(PreconnectedSpace (spUDWBV4XHOIR3)) :=
  have _h136 : Nonempty TopologyByExample.ConcentricCircles := condition5EBRNIIBVTLG
  have _h137 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogic6X4LPGK4BAIJ _ _ _ factNAUHPUETICBC («conditional_rule.product-connected» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factSPBNEKVBEM6S : CompactSpace (spUDWBV4XHOIR3) :=
  propLogicNA4FZDH3CX7X _ _ _ factKKW2KCE72B3I Shared00.factRC3FUE2NFOHG (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factETBMHK6Y27HZ : T2Space (spUDWBV4XHOIR3) :=
  propLogicNA4FZDH3CX7X _ _ _ fact2TZ5B7BDLUQB Shared00.factBXZE7NGBNAYX (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2KHXQHFEUXUJ : Nonempty (ℕ → Bool) := by
  have h144 : Nonempty (ℕ → Bool) := inferInstance
  exact h144
private theorem factFXRFKM7RNYFL : ¬(Finite (spU76LRMLMBQIW)) :=
  have _h145 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h146 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factZIAOTL3BEJVR («conditional_rule.product-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact6JMSLQTBVTH7 : ¬(Countable (spU76LRMLMBQIW)) :=
  have _h149 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h150 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factI4CIH7HY653J («conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factSMZLMKQMTSNU : Cardinal.mk (spU76LRMLMBQIW) ≤ Cardinal.continuum :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factZAWA42PZE7XQ Shared00.factJIIPJCNEI63Y (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)) (h1 := h1) (h2 := h2))
private theorem factFT7MN3TFUGF2 : TopologyByExample.WeightAtMostContinuum (spU76LRMLMBQIW) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.fact4QQPIY6UIRTA Shared00.fact2A2KWPDAAIQD (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factPTRTHBTRHUN7 : ¬(TopologicalSpace.MetrizableSpace (spU76LRMLMBQIW)) :=
  have _h157 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h158 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogicEORSNBC7IGRK _ _ _ Shared00.factUO6I45WEVW4M («conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factW4KQ2MRBA2O7 : TopologicalSpace.SeparableSpace (spU76LRMLMBQIW) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factK6ZP6FDQYJS2 Shared00.factC3TI6OPIVH46 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact3POR7JVG6XND : ∀ S : Set (Set (spU76LRMLMBQIW)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogicOVQ5B3QYRHE2 _ _ factW4KQ2MRBA2O7 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (spU76LRMLMBQIW)))
private theorem factT3IPLVHLNAR6 : ¬(FirstCountableTopology (spU76LRMLMBQIW)) :=
  have _h165 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicFMFBO3QBI4TO _ _ Shared00.factEIF6WO4HPCG6 («conditional_rule.product-first-countable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factALWBP7ZLXIHG : ¬(TopologyByExample.RadialSpace (spU76LRMLMBQIW)) :=
  have _h169 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h170 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogicYVBQRYXDBRBZ _ _ _ Shared00.factO7UQWY7RDTW3 («conditional_rule.product-radial-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factTZQL6U27FTGG : ¬(FrechetUrysohnSpace (spU76LRMLMBQIW)) :=
  propLogicHSOW4744KAQM _ _ factALWBP7ZLXIHG (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (spU76LRMLMBQIW)))
private theorem fact2ITVN3LE4L2D : SequentialSpace (spU76LRMLMBQIW) :=
  propLogic4QIHXSWCWTCT _ _ _ _ _ _ _ _ _ Shared00.factD66FVHDWD7OV Shared00.factE6LKLEVN3DST Shared00.factRNSTAMWE3J3H Shared00.factVLPGSHHQMWD3 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factZTDDA5OEHCMB : TopologyByExample.CountablyTightSpace (spU76LRMLMBQIW) :=
  propLogicRRGHMM7ITHWL _ _ _ _ _ _ _ Shared00.factD66FVHDWD7OV Shared00.factE6LKLEVN3DST Shared00.factUUCO5DOJGJFC Shared00.factTEJQOTZ3D6ZQ («conditional_rule.product-countable-tightness-compact-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factBLKJIX5E6HVK : SeqCompactSpace (spU76LRMLMBQIW) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factFMHGCWFU3HG5 Shared00.factRA7XJQW73JG6 (fun _ _ ↦ «conditional_rule.product-sequentially-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factPBO435YSQ4MC : TopologyByExample.HasNontrivialConvergentSequence (spU76LRMLMBQIW) :=
  have _h180 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h181 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogic6MSAPPXFRMD7 _ _ _ Shared00.factGPIYWK2LOKOY («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factJV2VTFR3IX43 : ¬(TopologyByExample.ContainsBetaNat (spU76LRMLMBQIW)) :=
  propLogic2LID34P6SCUI _ _ factZTDDA5OEHCMB (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (spU76LRMLMBQIW)))
private theorem fact2VUYY5JHQQLG : ¬(PerfectlyNormalSpace (spU76LRMLMBQIW)) :=
  have _h186 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicFMFBO3QBI4TO _ _ Shared00.factFBROMSH5GSO3 («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factPHALHRYJEN3D : ¬(TopologyByExample.HereditarilyParacompactSpace (spU76LRMLMBQIW)) :=
  have _h189 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h190 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogicYVBQRYXDBRBZ _ _ _ Shared00.factSPKR4ATCU4V4 («conditional_rule.product-hereditarily-paracompact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factSL4GRI7ACZIT : ¬(CompletelyNormalSpace (spU76LRMLMBQIW)) :=
  have _h193 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicFMFBO3QBI4TO _ _ Shared00.factFAQIG5DQJV4H («conditional_rule.product-completely-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factKP3J6CTERUFG : ¬(TopologyByExample.HereditarilySeparableSpace (spU76LRMLMBQIW)) :=
  have _h196 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h197 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogicYVBQRYXDBRBZ _ _ _ Shared00.factAEOQW4B4QPH7 («conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factVSIG2ITKODZS : ¬(TopologyByExample.ScatteredSpace (spU76LRMLMBQIW)) :=
  have _h200 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h201 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factNNXT7O6VL4F6 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factCW3RIPXSNUED : ZeroDimensionalSpace (spU76LRMLMBQIW) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factGEQMZFXENIYF Shared00.factWKO3QUECFLR2 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact2AEO7OWQIOWS : ¬(ExtremallyDisconnected (spU76LRMLMBQIW)) :=
  have _h206 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogicFMFBO3QBI4TO _ _ Shared00.factYROHH5PF4ZNI («conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factSUI5Y4MXTQOT : ¬(TopologyByExample.FSpace (spU76LRMLMBQIW)) :=
  have _h209 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h210 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogicAQEP42RROULG _ _ _ Shared00.fact6JGW7JXF7SEC («conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factMLMP7EWTZQVA : ¬(∃ o : LinearOrder (spU76LRMLMBQIW), @OrderTopology (spU76LRMLMBQIW) _ o.toPreorder) :=
  have _h213 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h214 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogicR6F25WCI4NXW _ _ _ _ _ Shared00.factRC3FUE2NFOHG Shared00.factBRMAT63EQX53 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factB47H7IGZM4GG : ¬(TopologyByExample.DyadicSpace (spU76LRMLMBQIW)) :=
  have _h217 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h218 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogicEORSNBC7IGRK _ _ _ Shared00.factTNUGHZRTCVX6 («conditional_rule.product-dyadic» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factD2LEZ3WJBEGO : ¬(TopologyByExample.EberleinCompactSpace (spU76LRMLMBQIW)) :=
  have _h221 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h222 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogicEORSNBC7IGRK _ _ _ Shared00.factEZ3MOJN4UPKM («conditional_rule.product-eberlein-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact4N5SC3TKM7Q5 : ¬(TopologyByExample.CorsonCompactSpace (spU76LRMLMBQIW)) :=
  have _h225 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h226 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact2C3Y6Q7X4HUX («conditional_rule.product-corson-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factU5Q33F73JFRF : ¬(PreconnectedSpace (spU76LRMLMBQIW)) :=
  have _h229 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h230 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factR65YE3TFKFCS («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factAU3QE3FY633H : CompactSpace (spU76LRMLMBQIW) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factD66FVHDWD7OV Shared00.factRC3FUE2NFOHG (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factUZXO6MEJCN22 : T2Space (spU76LRMLMBQIW) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factE6LKLEVN3DST Shared00.factBXZE7NGBNAYX (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factUDYQIJC4EZMD : ¬(Finite TopologyByExample.FranklinRajagopalan) :=
  propLogicBTI3WTX5LYSO _ _ Shared00.factR7NK6W53YBFP (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem factEYHHGNDKLI7M : ¬(Finite TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic65OWCPMFE6TS _ _ factUDYQIJC4EZMD («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem factCHFE5PUJFFET : ¬(Finite (spBEXS6RCQOJUD)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factEYHHGNDKLI7M («conditional_rule.sum-finite» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factKFJOKJQX4JAK : ¬(Countable (spBEXS6RCQOJUD)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factVKFLQPQGO26D («conditional_rule.sum-countable» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factL4Y3NPAVIC3F : Cardinal.mk (spBEXS6RCQOJUD) ≤ Cardinal.continuum :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factHGF65HDQAKS4 Shared00.factJIIPJCNEI63Y («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factTN6S7CU6CNOL : TopologyByExample.WeightAtMostContinuum (spBEXS6RCQOJUD) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact3W6LMGO3HFBY Shared00.fact2A2KWPDAAIQD («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factSXN2AMB6UYJH : ¬(TopologicalSpace.MetrizableSpace (spBEXS6RCQOJUD)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factSE22TKL353DF («conditional_rule.sum-metrizable» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factJICELSI27HCW : TopologicalSpace.SeparableSpace (spBEXS6RCQOJUD) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factRHFU2UAJOLJB Shared00.factC3TI6OPIVH46 («conditional_rule.sum-separable» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact6B46WSUEKEZF : ∀ S : Set (Set (spBEXS6RCQOJUD)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factYYYPXZTNBLGE Shared00.fact5RBRYQTI42O5 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factZSBEK6OOL2MA : ¬(FirstCountableTopology (spBEXS6RCQOJUD)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact6NH4QYKVK46R («conditional_rule.sum-first-countable» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factNLQZARJMHHQL : ¬(FrechetUrysohnSpace (spBEXS6RCQOJUD)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factMBDVUZNHZOTQ («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factYKQBYNJ6JYWR : ¬(SequentialSpace (spBEXS6RCQOJUD)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factQCEI55TO5PZI («conditional_rule.sum-sequential» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factV2DL6KKMJ4JD : ¬(TopologyByExample.CountablyTightSpace (spBEXS6RCQOJUD)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factAXD7VYVZPXDE («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factFOOMAC5UG4E4 : ¬(TopologyByExample.RadialSpace (spBEXS6RCQOJUD)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factDPNIEKTVHKSV («conditional_rule.sum-radial» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact5MWFRYNGSBRB : SeqCompactSpace (spBEXS6RCQOJUD) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factPJENHMDZTZWO Shared00.factRA7XJQW73JG6 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact2MQEHQ7A4ZVN : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FranklinRajagopalan :=
  propLogicFEAQZA76HAL6 _ _ _ Shared00.factDE6JH3X5INBY factUDYQIJC4EZMD (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FranklinRajagopalan)) (h2 := h2))
private theorem factC3M3AC52IB6W : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactFranklinRajagopalan :=
  propLogicOVQ5B3QYRHE2 _ _ fact2MQEHQ7A4ZVN (fun _ ↦ «conditional_rule.one-point-compactification-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact4SOSUQ5ELADY : TopologyByExample.HasNontrivialConvergentSequence (spBEXS6RCQOJUD) :=
  propLogicVQRFM6QVM4GF _ _ _ factC3M3AC52IB6W («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factD5CE3HWDWES2 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.FranklinRajagopalan) :=
  propLogic2LID34P6SCUI _ _ Shared00.factA66YXWCH26SL (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-scattered» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem factFLYRY6HNJUFZ : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.CompactFranklinRajagopalan) :=
  propLogicFMFBO3QBI4TO _ _ factD5CE3HWDWES2 («conditional_rule.one-point-compactification-contains-beta-nat-reflects» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem factAGKFJVWG3F5S : ¬(TopologyByExample.ContainsBetaNat (spBEXS6RCQOJUD)) :=
  propLogicJZ4QQWTL2QRT _ _ _ factFLYRY6HNJUFZ Shared00.fact5VU652EE3NVX («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact5FA6I2ZZ7BB4 : ¬(PerfectlyNormalSpace (spBEXS6RCQOJUD)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factUK6N566DNC6N («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factIAJVDIGIRHJO : ¬(TopologyByExample.HereditarilyParacompactSpace (spBEXS6RCQOJUD)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factBK7SSQ5UMH7F («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factLM4AJLYFZGKO : ¬(CompletelyNormalSpace (spBEXS6RCQOJUD)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factFAQIG5DQJV4H («conditional_rule.sum-completely-normal» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factYGGXXIFVUESH : ¬(TopologyByExample.HereditarilySeparableSpace (spBEXS6RCQOJUD)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factAAAD4UGH2S7A («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factC4CS56HOBXFI : TopologyByExample.ScatteredSpace (spBEXS6RCQOJUD) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factIOXQCF5P3DU3 Shared00.factUWOM2CZDALP3 («conditional_rule.sum-scattered» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factJBFLAS32T4WM : ZeroDimensionalSpace (spBEXS6RCQOJUD) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factCO7TJSF5MVCX Shared00.factWKO3QUECFLR2 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factBGEXQCA24WBQ : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ Shared00.factDE6JH3X5INBY factUDYQIJC4EZMD (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem factS2FMYGT3EAW5 : ¬(ExtremallyDisconnected TopologyByExample.FranklinRajagopalan) :=
  propLogicT6Q6UI2ZKA6R _ _ _ Shared00.factO3DJVCGIHRQY factBGEXQCA24WBQ (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem factXSE2BRXVF4B4 : ¬(ExtremallyDisconnected TopologyByExample.CompactFranklinRajagopalan) :=
  propLogicFMFBO3QBI4TO _ _ factS2FMYGT3EAW5 («conditional_rule.one-point-compactification-extremally-disconnected» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem factHSUFIAKVMLOB : ¬(ExtremallyDisconnected (spBEXS6RCQOJUD)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factXSE2BRXVF4B4 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factURXKU2NSHKQW : CompletelyRegularSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogicXNMFIWURJSDA _ _ _ _ Shared00.factO3DJVCGIHRQY Shared00.factTHXCEZCHINTB («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem factCWCAITVA25ZN : ¬(TopologyByExample.FSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogicHCJW77YT22FH _ _ _ _ factURXKU2NSHKQW Shared00.factYYYPXZTNBLGE factXSE2BRXVF4B4 (fun _ _ h3 ↦ «conditional_rule.completely-regular-f-space-ccc-implies-extremally-disconnected» (X := (TopologyByExample.CompactFranklinRajagopalan)) (h3 := h3))
private theorem factHKDUEOUJKC3C : ¬(TopologyByExample.FSpace (spBEXS6RCQOJUD)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factCWCAITVA25ZN («conditional_rule.sum-f-space» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact5RET3IX2TSBB : ¬(∃ o : LinearOrder (spBEXS6RCQOJUD), @OrderTopology (spBEXS6RCQOJUD) _ o.toPreorder) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ Shared00.factO445VATANYZJ Shared00.factRC3FUE2NFOHG Shared00.factOETJ272FSCSX («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factOLXFQPW25OIF : ¬(TopologyByExample.DyadicSpace (spBEXS6RCQOJUD)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factK7L3XBTEXBQX («conditional_rule.sum-dyadic» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factAX2OKMHA7HDA : ¬(TopologyByExample.EberleinCompactSpace (spBEXS6RCQOJUD)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factGA76UEGRBJY6 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factN6LYKL5HL456 : ¬(TopologyByExample.CorsonCompactSpace (spBEXS6RCQOJUD)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factCKZ3AVH6AB7U («conditional_rule.sum-corson-compact» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionL5C2AOWYQXJT : Nonempty TopologyByExample.CompactFranklinRajagopalan := by
  have h313 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  exact h313
private theorem factHRSPZCJKKRSY : ¬(PreconnectedSpace (spBEXS6RCQOJUD)) :=
  have _h314 : Nonempty TopologyByExample.CompactFranklinRajagopalan := conditionL5C2AOWYQXJT
  have _h315 : Nonempty TopologyByExample.FranklinCompact.Space := conditionUI37MSZ2UWZE
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factSE6IYE75P34T : CompactSpace (spBEXS6RCQOJUD) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factO445VATANYZJ Shared00.factRC3FUE2NFOHG («conditional_rule.sum-compact» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem factCCT6V2YELT7M : T2Space (spBEXS6RCQOJUD) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factEIYDYXU2YZQM Shared00.factBXZE7NGBNAYX («conditional_rule.sum-t2» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionTDZT5IY3ECRS : Nonempty Circle := by
  have h324 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h324
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionWDZH25TRUVHH : Nonempty (Circle × Circle) := by
  have h325 : Nonempty Circle := conditionTDZT5IY3ECRS
  let : Nonempty Circle := h325
  have h326 : Nonempty Circle := conditionTDZT5IY3ECRS
  let : Nonempty Circle := h326
  have h323 : Nonempty (Circle × Circle) := inferInstance
  exact h323
private theorem factT22KIO4HKA5H : ¬(Finite (spIZX22RJSQHLE)) :=
  have _h322 : Nonempty TopologyByExample.ConcentricCircles := condition5EBRNIIBVTLG
  have _h327 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogic6LDRQV7FJAA5 _ _ _ factOC6P3KLHF2KP («conditional_rule.product-finite» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem factI5CVI7ZOERJP : ¬(Countable (spIZX22RJSQHLE)) :=
  have _h330 : Nonempty TopologyByExample.ConcentricCircles := condition5EBRNIIBVTLG
  have _h331 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogic6LDRQV7FJAA5 _ _ _ factB4QB76TNYBIJ («conditional_rule.product-countable» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact3LGHTUAW7LHJ : Cardinal.mk (spIZX22RJSQHLE) ≤ Cardinal.continuum :=
  propLogicZ5QG5UVBVFQI _ _ _ fact4HCLJLEHVBSS Shared00.factKOVPRFOR4KDD (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)) (h1 := h1) (h2 := h2))
private theorem factFXASDNX5I2FW : TopologyByExample.WeightAtMostContinuum (spIZX22RJSQHLE) :=
  propLogicZ5QG5UVBVFQI _ _ _ factVIRPQECNIV5R Shared00.factHHU6G7QOPSUU (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact2NB6T6C3QPTP : ¬(TopologicalSpace.MetrizableSpace (spIZX22RJSQHLE)) :=
  have _h338 : Nonempty TopologyByExample.ConcentricCircles := condition5EBRNIIBVTLG
  have _h339 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogic6LDRQV7FJAA5 _ _ _ factOKOXBYY47RI7 («conditional_rule.product-metrizable» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem factQREH6DRUFVCW : ¬(TopologicalSpace.SeparableSpace (spIZX22RJSQHLE)) :=
  have _h342 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogicFMFBO3QBI4TO _ _ factLLTIP4Z3F2EB («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem factZLF2I2SGKD7L : ¬(∀ S : Set (Set (spIZX22RJSQHLE)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h345 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogicFMFBO3QBI4TO _ _ factVUNPIQWCQJON («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact5EVTTFFHKNJD : FirstCountableTopology (spIZX22RJSQHLE) :=
  propLogicZ5QG5UVBVFQI _ _ _ factHSMMV6PF7IT2 Shared00.factA6JNWXPNA5SC (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem factYBCDIOB2E37B : FrechetUrysohnSpace (spIZX22RJSQHLE) :=
  propLogic2ONNXVYZFURY _ _ fact5EVTTFFHKNJD (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (spIZX22RJSQHLE)))
private theorem factUWCDVKDFOE5X : SequentialSpace (Circle × Circle) :=
  propLogicHLWKQEN4ZIXX _ _ _ _ _ Shared00.factZDGZINGKFVX6 Shared00.factWAWTMTDH57HF Shared00.factKYHRFZJUFH7A Shared00.factWTZG65JWWGJQ («conditional_rule.product-sequential-compact-t2-first-countable» (X := (Circle)) (Y := (Circle)))
private theorem factACGLTFQ2HBOA : SequentialSpace (spIZX22RJSQHLE) :=
  propLogic4QIHXSWCWTCT _ _ _ _ _ _ _ _ _ factKKW2KCE72B3I fact2TZ5B7BDLUQB factHSMMV6PF7IT2 factUWCDVKDFOE5X («conditional_rule.product-sequential-compact-t2-first-countable» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem factMUUAY35Z6CIB : TopologyByExample.CountablyTightSpace (spIZX22RJSQHLE) :=
  propLogicRRGHMM7ITHWL _ _ _ _ _ _ _ factKKW2KCE72B3I fact2TZ5B7BDLUQB fact6QH5GQ7JNZBV Shared00.fact5QYCSIQXLGQL («conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact3MD2XXLGXASF : TopologyByExample.RadialSpace (spIZX22RJSQHLE) :=
  propLogic2ONNXVYZFURY _ _ factYBCDIOB2E37B (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (spIZX22RJSQHLE)))
private theorem factDNZMYKBOPMH7 : SeqCompactSpace (spIZX22RJSQHLE) :=
  propLogicZ5QG5UVBVFQI _ _ _ factETNARKUOGYD3 Shared00.fact5BGILKK75WWC (fun _ _ ↦ «conditional_rule.product-sequentially-compact.forward» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem factC5M2XTWYT6SO : TopologyByExample.HasNontrivialConvergentSequence (spIZX22RJSQHLE) :=
  have _h362 : Nonempty TopologyByExample.ConcentricCircles := condition5EBRNIIBVTLG
  have _h363 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogic6MSAPPXFRMD7 _ _ _ factXCWSC4XUAUKQ («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact5XNR4W3SVE3U : ¬(TopologyByExample.ContainsBetaNat (spIZX22RJSQHLE)) :=
  propLogic2LID34P6SCUI _ _ factMUUAY35Z6CIB (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (spIZX22RJSQHLE)))
private theorem fact4XOD4UYZL7GH : ¬(PerfectlyNormalSpace (spIZX22RJSQHLE)) :=
  have _h368 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogicFMFBO3QBI4TO _ _ factTSQA7L6W6O2G («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem factQYMACB4UZGBK : T2Space (spIZX22RJSQHLE) :=
  propLogicZ5QG5UVBVFQI _ _ _ fact2TZ5B7BDLUQB Shared00.factDOUG2WRTL3ZT (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem factSDHBS7CIXZEY : ¬(CompletelyNormalSpace (spIZX22RJSQHLE)) :=
  propLogicMDA6VEVDFBBE _ _ _ _ _ _ _ _ _ factTSQA7L6W6O2G Shared00.factW4GWKEEKABAF Shared00.factA6JNWXPNA5SC Shared00.factTKO6SGY7NYV3 («conditional_rule.product-first-countable-not-completely-normal» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem factVEPG24G6OLN2 : ¬(TopologyByExample.HereditarilyParacompactSpace (spIZX22RJSQHLE)) :=
  propLogic4UB2S7LKD7V7 _ _ _ factQYMACB4UZGBK factSDHBS7CIXZEY (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (spIZX22RJSQHLE)))
private theorem factLIIX447GAYTN : ¬(TopologyByExample.HereditarilySeparableSpace (spIZX22RJSQHLE)) :=
  have _h377 : Nonempty TopologyByExample.ConcentricCircles := condition5EBRNIIBVTLG
  have _h378 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogicAQEP42RROULG _ _ _ factH6RAST4NTPDA («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem factOGNWSKXW3K7A : ¬(TopologyByExample.ScatteredSpace (spIZX22RJSQHLE)) :=
  have _h381 : Nonempty TopologyByExample.ConcentricCircles := condition5EBRNIIBVTLG
  have _h382 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogic6LDRQV7FJAA5 _ _ _ factAILLE446UH6Q («conditional_rule.product-scattered» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem factVF3PVZXSDIND : ¬(ZeroDimensionalSpace (spIZX22RJSQHLE)) :=
  have _h385 : Nonempty TopologyByExample.ConcentricCircles := condition5EBRNIIBVTLG
  have _h386 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogic6LDRQV7FJAA5 _ _ _ factPBISLT33MQOY («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem factHLDUERG4XRJH : ¬(ExtremallyDisconnected (spIZX22RJSQHLE)) :=
  have _h389 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogicFMFBO3QBI4TO _ _ factK2SXAWJO3G7U («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem factZW4APDEPM7TM : ¬(TopologyByExample.FSpace (spIZX22RJSQHLE)) :=
  have _h392 : Nonempty TopologyByExample.ConcentricCircles := condition5EBRNIIBVTLG
  have _h393 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogicAQEP42RROULG _ _ _ factF4WJOAPZKP3R («conditional_rule.product-f-space-factors» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem factAN2SHZLP3UNU : ¬(∃ o : LinearOrder (spIZX22RJSQHLE), @OrderTopology (spIZX22RJSQHLE) _ o.toPreorder) :=
  have _h396 : Nonempty TopologyByExample.ConcentricCircles := condition5EBRNIIBVTLG
  have _h397 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogic2MUNLGQSMBXY _ _ _ _ _ factKKW2KCE72B3I factKDAXWOWFG7AW («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact764AFXK2OIZB : ¬(TopologyByExample.DyadicSpace (spIZX22RJSQHLE)) :=
  have _h400 : Nonempty TopologyByExample.ConcentricCircles := condition5EBRNIIBVTLG
  have _h401 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogic6LDRQV7FJAA5 _ _ _ factLM5EXXDCZQXB («conditional_rule.product-dyadic» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem factUXJPTP2GEDKI : TopologyByExample.EberleinCompactSpace TopologyByExample.ConcentricCircles := TopologyByExample.CompactHausdorff.concentricCircles_eberleinCompact
private theorem factUKF677FKKHF7 : TopologyByExample.EberleinCompactSpace (Circle × Circle) :=
  propLogic42THJ6MRAORO _ _ Shared00.fact5IR7TU5H3NMR Shared00.fact5IR7TU5H3NMR (fun _ _ ↦ «conditional_rule.product-eberlein-compact.forward» (X := (Circle)) (Y := (Circle)))
private theorem factEGXGUVR7Y6PP : TopologyByExample.EberleinCompactSpace (spIZX22RJSQHLE) :=
  propLogicZ5QG5UVBVFQI _ _ _ factUXJPTP2GEDKI factUKF677FKKHF7 (fun _ _ ↦ «conditional_rule.product-eberlein-compact.forward» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem factM4QADP2LHWTG : TopologyByExample.CorsonCompactSpace TopologyByExample.ConcentricCircles :=
  propLogicOVQ5B3QYRHE2 _ _ factUXJPTP2GEDKI (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.ConcentricCircles)))
private theorem factQBO6FFNLICQP : TopologyByExample.CorsonCompactSpace (spIZX22RJSQHLE) :=
  propLogicZ5QG5UVBVFQI _ _ _ factM4QADP2LHWTG Shared00.fact7FJLRXFWQ66R (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem factAWTFKY4MWL5J : ¬(PreconnectedSpace (spIZX22RJSQHLE)) :=
  have _h412 : Nonempty TopologyByExample.ConcentricCircles := condition5EBRNIIBVTLG
  have _h413 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogic6LDRQV7FJAA5 _ _ _ factNAUHPUETICBC («conditional_rule.product-connected» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem factS5ZSRLADPSEX : CompactSpace (spIZX22RJSQHLE) :=
  propLogicZ5QG5UVBVFQI _ _ _ factKKW2KCE72B3I Shared00.factV64C2AT5MJKR (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem factQUFOVEI6DMJ7 : FrechetUrysohnSpace TopologyByExample.ConcentricCircles :=
  propLogic2ONNXVYZFURY _ _ factHSMMV6PF7IT2 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ConcentricCircles)))
private theorem factLLGCJMSRHY2V : SequentialSpace TopologyByExample.ConcentricCircles :=
  propLogic4PMWLDHUWOJX _ _ Shared00.factWTZG65JWWGJQ («conditional_rule.alexandroff-duplicate-sequential» (X := (Circle)))
private theorem factN2UST2WPTNQL : TopologyByExample.RadialSpace TopologyByExample.ConcentricCircles :=
  propLogic4PMWLDHUWOJX _ _ Shared00.factICC7UWVIMQXP («conditional_rule.alexandroff-duplicate-radial» (X := (Circle)))
private theorem fact3TCMM2SB7YBT : CompletelyNormalSpace TopologyByExample.ConcentricCircles := TopologyByExample.ConcentricCircles.completelyNormalSpace
private theorem factVBD3H4OW4C3F : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.ConcentricCircles) :=
  propLogicMWKKQGY7A2YT _ _ fact3TCMM2SB7YBT (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.ConcentricCircles)))
private theorem factOX7Q47V2KR3Q : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConcentricCircles := TopologyByExample.CompactHausdorff.concentricCircles_hereditarilyParacompact
private theorem factGG54CE5IYXUF : ¬(Finite (Circle × Circle)) :=
  have _h427 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h428 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicZ3UQKDYSAYKN _ _ Shared00.factJETZUMMSPDJB («conditional_rule.product-finite» (X := (Circle)) (Y := (Circle)))
private theorem fact5KSPJRONXCSJ : ¬(Finite (spWTUBWBVS5JP7)) :=
  propLogic7PWUW42FGD5U _ _ factGG54CE5IYXUF («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact2EBBBXUJTNSQ : ¬(Countable (Circle × Circle)) :=
  have _h433 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h434 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicZ3UQKDYSAYKN _ _ Shared00.fact2PKR7OFCGQRC («conditional_rule.product-countable» (X := (Circle)) (Y := (Circle)))
private theorem factA36FD4IEVEU5 : ¬(Countable (spWTUBWBVS5JP7)) :=
  propLogic7PWUW42FGD5U _ _ fact2EBBBXUJTNSQ («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem factIQLACC2HD6A3 : Cardinal.mk (spWTUBWBVS5JP7) ≤ Cardinal.continuum :=
  propLogicX3MB5SXUIVIZ _ _ Shared00.factKOVPRFOR4KDD Shared00.factKOVPRFOR4KDD («conditional_rule.sum-cardinality-at-most-c» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem factKUBCD372C57C : TopologyByExample.WeightAtMostContinuum (spWTUBWBVS5JP7) :=
  propLogicX3MB5SXUIVIZ _ _ Shared00.factHHU6G7QOPSUU Shared00.factHHU6G7QOPSUU («conditional_rule.sum-weight-at-most-c» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem factXSQIRSDW6Z54 : TopologicalSpace.MetrizableSpace (Circle × Circle) :=
  propLogic42THJ6MRAORO _ _ Shared00.factIY3QLZ5QH3WA Shared00.factIY3QLZ5QH3WA (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (Circle)) (Y := (Circle)))
private theorem factRRPQMHRMRDO6 : TopologicalSpace.MetrizableSpace (spWTUBWBVS5JP7) :=
  propLogicX3MB5SXUIVIZ _ _ factXSQIRSDW6Z54 factXSQIRSDW6Z54 («conditional_rule.sum-metrizable» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem factJD2OTRVZU7KU : TopologicalSpace.SeparableSpace (Circle × Circle) :=
  propLogic42THJ6MRAORO _ _ Shared00.factTGINRJEPPBZW Shared00.factTGINRJEPPBZW (fun _ _ ↦ «conditional_rule.product-separable» (X := (Circle)) (Y := (Circle)))
private theorem factRJ25F6RD7DSG : TopologicalSpace.SeparableSpace (spWTUBWBVS5JP7) :=
  propLogicX3MB5SXUIVIZ _ _ factJD2OTRVZU7KU factJD2OTRVZU7KU («conditional_rule.sum-separable» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem factA6ONBHORNXQS : ∀ S : Set (Set (Circle × Circle)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogicOVQ5B3QYRHE2 _ _ factJD2OTRVZU7KU (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (Circle × Circle)))
private theorem factEKUYGBCBNN3K : ∀ S : Set (Set (spWTUBWBVS5JP7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogicX3MB5SXUIVIZ _ _ factA6ONBHORNXQS factA6ONBHORNXQS («conditional_rule.sum-countable-chain-condition» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem factG2U2QKTNDTXL : FirstCountableTopology (spWTUBWBVS5JP7) :=
  propLogicX3MB5SXUIVIZ _ _ Shared00.factA6JNWXPNA5SC Shared00.factA6JNWXPNA5SC («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem factRCF2UBRK6JWS : FrechetUrysohnSpace (Circle × Circle) :=
  propLogic2ONNXVYZFURY _ _ Shared00.factA6JNWXPNA5SC (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (Circle × Circle)))
private theorem fact4YF2JHX5QPB7 : FrechetUrysohnSpace (spWTUBWBVS5JP7) :=
  propLogicX3MB5SXUIVIZ _ _ factRCF2UBRK6JWS factRCF2UBRK6JWS («conditional_rule.sum-frechet-urysohn» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact44CD4V4GSV6L : SequentialSpace (spWTUBWBVS5JP7) :=
  propLogicX3MB5SXUIVIZ _ _ factUWCDVKDFOE5X factUWCDVKDFOE5X («conditional_rule.sum-sequential» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem factSHMNTEQDRIYB : TopologyByExample.CountablyTightSpace (spWTUBWBVS5JP7) :=
  propLogicX3MB5SXUIVIZ _ _ Shared00.fact5QYCSIQXLGQL Shared00.fact5QYCSIQXLGQL («conditional_rule.sum-countable-tightness» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem factFWOXBU5RFWVK : TopologyByExample.RadialSpace (Circle × Circle) :=
  propLogic2ONNXVYZFURY _ _ factRCF2UBRK6JWS (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (Circle × Circle)))
private theorem factNSZOANXLPYAX : TopologyByExample.RadialSpace (spWTUBWBVS5JP7) :=
  propLogicX3MB5SXUIVIZ _ _ factFWOXBU5RFWVK factFWOXBU5RFWVK («conditional_rule.sum-radial» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact4VIWH7TEWXCK : SeqCompactSpace (spWTUBWBVS5JP7) :=
  propLogicX3MB5SXUIVIZ _ _ Shared00.fact5BGILKK75WWC Shared00.fact5BGILKK75WWC («conditional_rule.sum-sequentially-compact» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem factK7YBBH4PJRKO : TopologyByExample.HasNontrivialConvergentSequence (Circle × Circle) :=
  have _h471 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h472 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicPCKTLNX6HL5C _ _ Shared00.factP4RYFTBNYFES («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (Circle)) (Y := (Circle)))
private theorem factNOII6IWNQHWR : TopologyByExample.HasNontrivialConvergentSequence (spWTUBWBVS5JP7) :=
  propLogicWXYVPW27YQUA _ _ factK7YBBH4PJRKO («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact3CVXQBE6SLET : ¬(TopologyByExample.ContainsBetaNat (Circle × Circle)) :=
  propLogic2LID34P6SCUI _ _ Shared00.fact5QYCSIQXLGQL (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (Circle × Circle)))
private theorem factF4ZTQGHU4QGD : ¬(TopologyByExample.ContainsBetaNat (spWTUBWBVS5JP7)) :=
  propLogicAIGMGRVLSCZC _ _ fact3CVXQBE6SLET fact3CVXQBE6SLET («conditional_rule.sum-contains-beta-nat» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem factZMIH2WLE7WN7 : SecondCountableTopology Circle :=
  propLogicB6XQEAJICZUX _ _ _ Shared00.factIY3QLZ5QH3WA Shared00.factTGINRJEPPBZW (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (Circle)))
private theorem factTBFCN7MD3OTN : PerfectlyNormalSpace (Circle × Circle) :=
  propLogicD5XNTM54ZHI5 _ _ _ _ _ Shared00.factZDGZINGKFVX6 Shared00.factWAWTMTDH57HF Shared00.fact3PQXF2TLSPZ4 Shared00.factZDGZINGKFVX6 Shared00.factWAWTMTDH57HF Shared00.fact3PQXF2TLSPZ4 factZMIH2WLE7WN7 («conditional_rule.product-compact-perfectly-normal-second-countable-first» (X := (Circle)) (Y := (Circle)))
private theorem factARDLNG55M33P : PerfectlyNormalSpace (spWTUBWBVS5JP7) :=
  propLogicX3MB5SXUIVIZ _ _ factTBFCN7MD3OTN factTBFCN7MD3OTN («conditional_rule.sum-perfectly-normal» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem factGXJ2WBHOAUI2 : TopologyByExample.HereditarilyParacompactSpace (Circle × Circle) :=
  propLogicOVQ5B3QYRHE2 _ _ factXSQIRSDW6Z54 (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (Circle × Circle)))
private theorem factQ2YWBMFYFUQ2 : TopologyByExample.HereditarilyParacompactSpace (spWTUBWBVS5JP7) :=
  propLogicX3MB5SXUIVIZ _ _ factGXJ2WBHOAUI2 factGXJ2WBHOAUI2 («conditional_rule.sum-hereditarily-paracompact» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact2HJLSM4TBAII : CompletelyNormalSpace (Circle × Circle) :=
  propLogicOVQ5B3QYRHE2 _ _ factTBFCN7MD3OTN (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Circle × Circle)))
private theorem factUTOIQSKY6KGZ : CompletelyNormalSpace (spWTUBWBVS5JP7) :=
  propLogicX3MB5SXUIVIZ _ _ fact2HJLSM4TBAII fact2HJLSM4TBAII («conditional_rule.sum-completely-normal» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem factQDQZJ7COMZLJ : TopologyByExample.HereditarilySeparableSpace Circle :=
  propLogicNA4FZDH3CX7X _ _ _ factTEVRI4M5X6D6 Shared00.factYPJRQY3PVBXI (fun _ _ ↦ «conditional_rule.sigma-compact-submetrizable-implies-hereditarily-separable» (X := (Circle)))
private theorem factXS7DV5LX5DLF : TopologyByExample.HereditarilySeparableSpace (Circle × Circle) :=
  propLogic6IKMPGDVYBQP _ _ _ factQDQZJ7COMZLJ factZMIH2WLE7WN7 («conditional_rule.product-hereditarily-separable-second-countable» (X := (Circle)) (Y := (Circle)))
private theorem factUBC5QXXTXG3U : TopologyByExample.HereditarilySeparableSpace (spWTUBWBVS5JP7) :=
  propLogicX3MB5SXUIVIZ _ _ factXS7DV5LX5DLF factXS7DV5LX5DLF («conditional_rule.sum-hereditarily-separable» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem factAZD7WI6TNZ34 : ¬(TopologyByExample.ScatteredSpace (Circle × Circle)) :=
  have _h501 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h502 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicZ3UQKDYSAYKN _ _ Shared00.factS7TSYJ6LNJIU («conditional_rule.product-scattered» (X := (Circle)) (Y := (Circle)))
private theorem fact3GSD3DPNTJK4 : ¬(TopologyByExample.ScatteredSpace (spWTUBWBVS5JP7)) :=
  propLogic7PWUW42FGD5U _ _ factAZD7WI6TNZ34 («conditional_rule.sum-scattered» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact5DOQ6ECM5VE4 : ¬(ZeroDimensionalSpace (spWTUBWBVS5JP7)) :=
  propLogic7PWUW42FGD5U _ _ Shared00.factS6JBHC3XODHW («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem factNZXPVPV7ISTW : ¬(ExtremallyDisconnected (Circle × Circle)) :=
  have _h509 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicAHLBXSEGHYIE _ _ Shared00.factPOWGB4AUKFSZ («conditional_rule.product-extremally-disconnected-first-factor» (X := (Circle)) (Y := (Circle)))
private theorem factCZRP4H2VY4GO : ¬(ExtremallyDisconnected (spWTUBWBVS5JP7)) :=
  propLogic7PWUW42FGD5U _ _ factNZXPVPV7ISTW («conditional_rule.sum-extremally-disconnected» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem factUNGZL7BFM3LY : ¬(TopologyByExample.FSpace (Circle × Circle)) :=
  have _h514 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h515 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogic2A4QOZ2YRGUV _ _ Shared00.factBJWUOZIXA3HI («conditional_rule.product-f-space-factors» (X := (Circle)) (Y := (Circle)))
private theorem factJRKD5E5K3BJB : ¬(TopologyByExample.FSpace (spWTUBWBVS5JP7)) :=
  propLogic7PWUW42FGD5U _ _ factUNGZL7BFM3LY («conditional_rule.sum-f-space» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem factQM66LLGKDR23 : ¬(TopologyByExample.LocallyOrderableSpace (Circle × Circle)) := TopologyByExample.LocalOrder.torus
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factW23UWWG2WPIO : ¬(∃ o : LinearOrder (Circle × Circle), @OrderTopology (Circle × Circle) _ o.toPreorder) := by
  have h520 : (∃ o : LinearOrder (Circle × Circle), @OrderTopology (Circle × Circle) _ o.toPreorder) → (TopologyByExample.LocallyOrderableSpace (Circle × Circle)) := by
    clear * -
    let X : Type _ := Circle × Circle
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-locally-orderable» (X := X) (h1 := h1) : TopologyByExample.LocallyOrderableSpace (Circle × Circle))
    | exact («conditional_rule.linearly-orderable-implies-locally-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.LocallyOrderableSpace (Circle × Circle))
  have h519 : ¬(∃ o : LinearOrder (Circle × Circle), @OrderTopology (Circle × Circle) _ o.toPreorder) := propLogicHSOW4744KAQM (∃ o : LinearOrder (Circle × Circle), @OrderTopology (Circle × Circle) _ o.toPreorder) (TopologyByExample.LocallyOrderableSpace (Circle × Circle)) factQM66LLGKDR23 h520
  exact h519
private theorem factDYIHQ5I3FY56 : ¬(∃ o : LinearOrder (spWTUBWBVS5JP7), @OrderTopology (spWTUBWBVS5JP7) _ o.toPreorder) :=
  propLogicW5SMEAZP4IVH _ _ _ Shared00.factV64C2AT5MJKR Shared00.factV64C2AT5MJKR factW23UWWG2WPIO («conditional_rule.sum-linearly-orderable-compact» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem factWSKYWD4CNVIJ : TopologyByExample.DyadicSpace Circle :=
  propLogicB6XQEAJICZUX _ _ _ Shared00.factZDGZINGKFVX6 Shared00.factIY3QLZ5QH3WA (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (Circle)))
private theorem factUQVI7UIHWUX2 : TopologyByExample.DyadicSpace (Circle × Circle) :=
  propLogic42THJ6MRAORO _ _ factWSKYWD4CNVIJ factWSKYWD4CNVIJ (fun _ _ ↦ «conditional_rule.product-dyadic.forward» (X := (Circle)) (Y := (Circle)))
private theorem factECHZTH5N7C4C : TopologyByExample.DyadicSpace (spWTUBWBVS5JP7) :=
  propLogicX3MB5SXUIVIZ _ _ factUQVI7UIHWUX2 factUQVI7UIHWUX2 («conditional_rule.sum-dyadic» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem factLEBR4YOTJXRV : TopologyByExample.EberleinCompactSpace (spWTUBWBVS5JP7) :=
  propLogicX3MB5SXUIVIZ _ _ factUKF677FKKHF7 factUKF677FKKHF7 («conditional_rule.sum-eberlein-compact» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem factAGTC4JWKQTUW : TopologyByExample.CorsonCompactSpace (spWTUBWBVS5JP7) :=
  propLogicX3MB5SXUIVIZ _ _ Shared00.fact7FJLRXFWQ66R Shared00.fact7FJLRXFWQ66R («conditional_rule.sum-corson-compact» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem factL3FMURPUIWWG : ¬(PreconnectedSpace (spWTUBWBVS5JP7)) :=
  have _h533 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  have _h534 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem factZVUOBHUSY2CN : CompactSpace (spWTUBWBVS5JP7) :=
  propLogicX3MB5SXUIVIZ _ _ Shared00.factV64C2AT5MJKR Shared00.factV64C2AT5MJKR («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact7LN7NL4HK64Q : T2Space (spWTUBWBVS5JP7) :=
  propLogicX3MB5SXUIVIZ _ _ Shared00.factDOUG2WRTL3ZT Shared00.factDOUG2WRTL3ZT («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact4DGTQ2BEY3LT : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) := TopologyByExample.CompactHausdorff.helly_not_hereditarilySeparable
private theorem factDU54PNYRSXMA : ¬(SecondCountableTopology TopologyByExample.Helly.Space) :=
  propLogicBTI3WTX5LYSO _ _ fact4DGTQ2BEY3LT (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space)))
private theorem factJZCPSUPY3D7S : ¬(Finite TopologyByExample.Helly.Space) :=
  propLogicHSOW4744KAQM _ _ factDU54PNYRSXMA (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.Helly.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionMUVINPMIHQEM : Nonempty TopologyByExample.Helly.Space := by
  have h545 : Nonempty TopologyByExample.Helly.Space := inferInstance
  exact h545
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionDZBT7BDXA77V : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := by
  have h547 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := inferInstance
  exact h547
private theorem factVZLX4U7ZLAWD : ¬(Finite (spEV66YJPFJ7VV)) :=
  have _h546 : Nonempty TopologyByExample.Helly.Space := conditionMUVINPMIHQEM
  have _h548 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := conditionDZBT7BDXA77V
  propLogic6X4LPGK4BAIJ _ _ _ factJZCPSUPY3D7S («conditional_rule.product-finite» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem factRMK44LP7DE5L : ¬(Countable TopologyByExample.Helly.Space) :=
  propLogicHSOW4744KAQM _ _ Shared00.factMBSSATQUVHVW (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.Helly.Space)))
private theorem factAPNZENAZO4AU : ¬(Countable (spEV66YJPFJ7VV)) :=
  have _h553 : Nonempty TopologyByExample.Helly.Space := conditionMUVINPMIHQEM
  have _h554 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := conditionDZBT7BDXA77V
  propLogic6X4LPGK4BAIJ _ _ _ factRMK44LP7DE5L («conditional_rule.product-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem factFUVDKPRB3UTB : Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) ≤ Cardinal.continuum :=
  propLogic4PMWLDHUWOJX _ _ Shared00.factHGF65HDQAKS4 («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factT4OYAFY6IKCO : Cardinal.mk (spEV66YJPFJ7VV) ≤ Cardinal.continuum :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factEMGS4N55NZXA factFUVDKPRB3UTB (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) (h1 := h1) (h2 := h2))
private theorem factB7Q2SONAZNSJ : TopologyByExample.WeightAtMostContinuum TopologyByExample.Helly.Space :=
  propLogicIRMZMUXRMMDI _ _ _ Shared00.factA63NVSGGRKAG Shared00.factEMGS4N55NZXA (fun _ h2 ↦ «conditional_rule.first-countable-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.Helly.Space)) (h2 := h2))
private theorem factGEV4XALMIDOE : TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) :=
  propLogic4PMWLDHUWOJX _ _ Shared00.fact3W6LMGO3HFBY («conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factBYMYQOOLW65N : TopologyByExample.WeightAtMostContinuum (spEV66YJPFJ7VV) :=
  propLogicNA4FZDH3CX7X _ _ _ factB7Q2SONAZNSJ factGEV4XALMIDOE (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem factAXL4ZG4U7LHK : ¬(TopologicalSpace.MetrizableSpace (spEV66YJPFJ7VV)) :=
  have _h567 : Nonempty TopologyByExample.Helly.Space := conditionMUVINPMIHQEM
  have _h568 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := conditionDZBT7BDXA77V
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact65CBKLQEFMP6 («conditional_rule.product-metrizable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem factHJXHQMHHRPS5 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) :=
  propLogic4PMWLDHUWOJX _ _ Shared00.factRHFU2UAJOLJB («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factXNTFZB6HGKU5 : TopologicalSpace.SeparableSpace (spEV66YJPFJ7VV) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factSSZ5MT6TJ7TC factHJXHQMHHRPS5 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem factC4C2H7SUQAEF : ∀ S : Set (Set (spEV66YJPFJ7VV)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogicOVQ5B3QYRHE2 _ _ factXNTFZB6HGKU5 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (spEV66YJPFJ7VV)))
private theorem factDL63QVYZCRIH : ¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogicNKU4AAMQSKQG _ _ Shared00.fact6NH4QYKVK46R («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factYDT2MBPLB2GH : ¬(FirstCountableTopology (spEV66YJPFJ7VV)) :=
  have _h579 : Nonempty TopologyByExample.Helly.Space := conditionMUVINPMIHQEM
  propLogicFMFBO3QBI4TO _ _ factDL63QVYZCRIH («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem factP36CAB7HU6S2 : ¬(SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogicNKU4AAMQSKQG _ _ Shared00.factQCEI55TO5PZI («conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact6FBV2WRMDM4P : ¬(SequentialSpace (spEV66YJPFJ7VV)) :=
  have _h585 : Nonempty TopologyByExample.Helly.Space := conditionMUVINPMIHQEM
  have _h586 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := conditionDZBT7BDXA77V
  propLogicJTINVRQPEKBV _ _ _ factP36CAB7HU6S2 («conditional_rule.product-sequential-factors» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem factGKFTLRFKERB5 : ¬(FrechetUrysohnSpace (spEV66YJPFJ7VV)) :=
  propLogicHSOW4744KAQM _ _ fact6FBV2WRMDM4P (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (spEV66YJPFJ7VV)))
private theorem factVTTAXFGGZU32 : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogicAHLBXSEGHYIE _ _ Shared00.factAXD7VYVZPXDE («conditional_rule.uniform-cone-countable-tightness-reflection» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factPT4HQ3OQP3BO : ¬(TopologyByExample.CountablyTightSpace (spEV66YJPFJ7VV)) :=
  have _h592 : Nonempty TopologyByExample.Helly.Space := conditionMUVINPMIHQEM
  have _h593 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := conditionDZBT7BDXA77V
  propLogicJTINVRQPEKBV _ _ _ factVTTAXFGGZU32 («conditional_rule.product-countable-tightness-factors» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem factYYZ7YQUKLOBQ : ¬(TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogicAHLBXSEGHYIE _ _ Shared00.factAXD7VYVZPXDE («conditional_rule.uniform-cone-not-radial-non-countably-tight» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factXDCSBZPAJIA5 : ¬(TopologyByExample.RadialSpace (spEV66YJPFJ7VV)) :=
  have _h598 : Nonempty TopologyByExample.Helly.Space := conditionMUVINPMIHQEM
  have _h599 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := conditionDZBT7BDXA77V
  propLogicJTINVRQPEKBV _ _ _ factYYZ7YQUKLOBQ («conditional_rule.product-radial-factors» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem factXKN7SJF5Q6SX : SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) :=
  propLogic4PMWLDHUWOJX _ _ Shared00.factPJENHMDZTZWO («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factGHGRATNFH4DT : SeqCompactSpace (spEV66YJPFJ7VV) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factVYGS5PGUWMYV factXKN7SJF5Q6SX (fun _ _ ↦ «conditional_rule.product-sequentially-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem factCLQZWQEQ43YV : SigmaCompactSpace TopologyByExample.Helly.Space :=
  propLogic2ONNXVYZFURY _ _ Shared00.fact3IBJFTWI3RUR (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.Helly.Space)))
private theorem factZADC6ZDGR7BN : ¬(TopologyByExample.AnticompactSpace TopologyByExample.Helly.Space) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factCLQZWQEQ43YV factRMK44LP7DE5L (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (TopologyByExample.Helly.Space)))
private theorem factWUNE4IIRDDG3 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.Helly.Space :=
  propLogicOW3YLCBCYJKC _ _ _ Shared00.factA63NVSGGRKAG factZADC6ZDGR7BN (fun _ h2 ↦ «conditional_rule.first-countable-not-has-nontrivial-convergent-sequence-implies-anticompact» (X := (TopologyByExample.Helly.Space)) (h2 := h2))
private theorem fact2XZ34MO5FI46 : TopologyByExample.HasNontrivialConvergentSequence (spEV66YJPFJ7VV) :=
  have _h612 : Nonempty TopologyByExample.Helly.Space := conditionMUVINPMIHQEM
  have _h613 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := conditionDZBT7BDXA77V
  propLogicVQRFM6QVM4GF _ _ _ factWUNE4IIRDDG3 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact4WSY4MHDLNM4 : T2Space (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) :=
  propLogic2ONNXVYZFURY _ _ Shared00.factEIYDYXU2YZQM (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factAIE53LFTGNFN : T2Space (spEV66YJPFJ7VV) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factCD4GP2WXJEGX fact4WSY4MHDLNM4 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem factSTIZSPQAVQ25 : ¬(TopologyByExample.ContainsBetaNat (spEV66YJPFJ7VV)) :=
  propLogicZGL55DEJL2HQ _ _ _ factAIE53LFTGNFN factGHGRATNFH4DT (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (spEV66YJPFJ7VV)))
private theorem fact5DIA2NBQMTM2 : ¬(PerfectlyNormalSpace (spEV66YJPFJ7VV)) :=
  have _h622 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := conditionDZBT7BDXA77V
  propLogicFMFBO3QBI4TO _ _ Shared00.factNLV2U3WPK5HJ («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact3LUOAQLE76T3 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Helly.Space) :=
  propLogic4UB2S7LKD7V7 _ _ _ Shared00.factCD4GP2WXJEGX Shared00.factK7EQZ7JVTK5G (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.Helly.Space)))
private theorem factRLFSYYQFWZJK : ¬(TopologyByExample.HereditarilyParacompactSpace (spEV66YJPFJ7VV)) :=
  have _h627 : Nonempty TopologyByExample.Helly.Space := conditionMUVINPMIHQEM
  have _h628 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := conditionDZBT7BDXA77V
  propLogicNACS6WE5I6RT _ _ _ fact3LUOAQLE76T3 («conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem factEV3ODP7PXWW3 : ¬(CompletelyNormalSpace (spEV66YJPFJ7VV)) :=
  have _h631 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := conditionDZBT7BDXA77V
  propLogicFMFBO3QBI4TO _ _ Shared00.factK7EQZ7JVTK5G («conditional_rule.product-completely-normal-first-factor» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem factMBPXP5X7WR2M : ¬(TopologyByExample.HereditarilySeparableSpace (spEV66YJPFJ7VV)) :=
  have _h634 : Nonempty TopologyByExample.Helly.Space := conditionMUVINPMIHQEM
  have _h635 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := conditionDZBT7BDXA77V
  propLogicNACS6WE5I6RT _ _ _ fact4DGTQ2BEY3LT («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem factKAMJVCCNO6UC : ¬(TopologyByExample.ScatteredSpace (spEV66YJPFJ7VV)) :=
  have _h638 : Nonempty TopologyByExample.Helly.Space := conditionMUVINPMIHQEM
  have _h639 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := conditionDZBT7BDXA77V
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factKFBHHXQGKG22 («conditional_rule.product-scattered» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem factNERMNTGFVPJI : ¬(ZeroDimensionalSpace (spEV66YJPFJ7VV)) :=
  have _h642 : Nonempty TopologyByExample.Helly.Space := conditionMUVINPMIHQEM
  have _h643 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := conditionDZBT7BDXA77V
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factIHLEG57BBU3F («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact5RDMA5SGTLY2 : ¬(ExtremallyDisconnected TopologyByExample.Helly.Space) :=
  propLogicPO62FX7M2V75 _ _ _ Shared00.factCD4GP2WXJEGX Shared00.fact52YTN6KII44T (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (TopologyByExample.Helly.Space)))
private theorem factIFHLWBMBDR4Z : ¬(ExtremallyDisconnected (spEV66YJPFJ7VV)) :=
  have _h648 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := conditionDZBT7BDXA77V
  propLogicFMFBO3QBI4TO _ _ fact5RDMA5SGTLY2 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem factKHRMCBE752CR : ¬(TopologyByExample.FSpace TopologyByExample.Helly.Space) :=
  propLogicC4LLWLEAFANP _ _ _ _ _ Shared00.fact3IBJFTWI3RUR Shared00.factCD4GP2WXJEGX factJZCPSUPY3D7S Shared00.factQVCHBRIFVZHN (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.Helly.Space)) (h4 := h4))
private theorem factRWJIJC4SYB52 : ¬(TopologyByExample.FSpace (spEV66YJPFJ7VV)) :=
  have _h653 : Nonempty TopologyByExample.Helly.Space := conditionMUVINPMIHQEM
  have _h654 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := conditionDZBT7BDXA77V
  propLogicNACS6WE5I6RT _ _ _ factKHRMCBE752CR («conditional_rule.product-f-space-factors» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem factSTV6GJKQKZLX : ¬(∃ o : LinearOrder (spEV66YJPFJ7VV), @OrderTopology (spEV66YJPFJ7VV) _ o.toPreorder) :=
  have _h657 : Nonempty TopologyByExample.Helly.Space := conditionMUVINPMIHQEM
  have _h658 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := conditionDZBT7BDXA77V
  propLogicUDR2UYFCEUGC _ _ _ _ _ Shared00.fact3IBJFTWI3RUR Shared00.factGPLGFUPIBT24 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem factF7MHRVJA7HVR : ¬(TopologyByExample.DyadicSpace (spEV66YJPFJ7VV)) :=
  have _h661 : Nonempty TopologyByExample.Helly.Space := conditionMUVINPMIHQEM
  have _h662 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := conditionDZBT7BDXA77V
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factGFBWPIXXCZBY («conditional_rule.product-dyadic» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem factIEKGLHO7YNQF : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.Helly.Space) :=
  propLogicYBXLQPAK6EFF _ _ _ Shared00.factER6KDFUKZQIX Shared00.fact65CBKLQEFMP6 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.Helly.Space)) (h2 := h2))
private theorem fact5E6Y6D3F56LL : ¬(TopologyByExample.EberleinCompactSpace (spEV66YJPFJ7VV)) :=
  have _h667 : Nonempty TopologyByExample.Helly.Space := conditionMUVINPMIHQEM
  have _h668 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := conditionDZBT7BDXA77V
  propLogic6X4LPGK4BAIJ _ _ _ factIEKGLHO7YNQF («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem factUWHX45Y3O24W : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.Helly.Space) :=
  propLogicT6Q6UI2ZKA6R _ _ _ Shared00.factSSZ5MT6TJ7TC Shared00.fact65CBKLQEFMP6 (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (TopologyByExample.Helly.Space)))
private theorem factACKY772PQP7K : ¬(TopologyByExample.CorsonCompactSpace (spEV66YJPFJ7VV)) :=
  have _h673 : Nonempty TopologyByExample.Helly.Space := conditionMUVINPMIHQEM
  have _h674 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := conditionDZBT7BDXA77V
  propLogic6X4LPGK4BAIJ _ _ _ factUWHX45Y3O24W («conditional_rule.product-corson-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem factCMTKERZXCQRV : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.Helly.Space := TopologyByExample.Helly.injectivelyPathConnectedSpace
private theorem factX7BX2YS4PUDN : TopologyByExample.PathPreconnectedSpace TopologyByExample.Helly.Space :=
  propLogic2ONNXVYZFURY _ _ factCMTKERZXCQRV (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.Helly.Space)))
private theorem fact6IRTXPYGLMN7 : PreconnectedSpace TopologyByExample.Helly.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factX7BX2YS4PUDN (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Helly.Space)))
private theorem factRZZPNTHJQX37 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factCUE77CFFW6MN : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) :=
  propLogicOVQ5B3QYRHE2 _ _ factRZZPNTHJQX37 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem factOGQ76JG32GAK : PreconnectedSpace (spEV66YJPFJ7VV) :=
  propLogicNA4FZDH3CX7X _ _ _ fact6IRTXPYGLMN7 factCUE77CFFW6MN (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem factE5LU3C2JULBC : CompactSpace (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) :=
  have _h688 : Nonempty TopologyByExample.CompactFranklinRajagopalan := conditionL5C2AOWYQXJT
  propLogic2ONNXVYZFURY _ _ Shared00.factO445VATANYZJ (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact3SFLDXO2R5AB : CompactSpace (spEV66YJPFJ7VV) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.fact3IBJFTWI3RUR factE5LU3C2JULBC (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem factS2IKXOGZE7N4 : TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space :=
  have _h694 : Nonempty TopologyByExample.Helly.Space := conditionMUVINPMIHQEM
  propLogicOVQ5B3QYRHE2 _ _ Shared00.factJDXJ3TEIZWEV (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.Helly.Space)))
private theorem fact2XFMYNRTKUIB : ¬(SecondCountableTopology (sp32SD7WB6YEE2)) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ Shared00.factBI3ZXBUNPWKE factS2IKXOGZE7N4 Shared00.factVRVS3VZZGT5D («conditional_rule.wedge-second-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact2OEUZ43TXYDK : ¬(Finite (sp32SD7WB6YEE2)) :=
  propLogicHSOW4744KAQM _ _ fact2XFMYNRTKUIB (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp32SD7WB6YEE2)))
private theorem factGQ7AI63YOYYD : ¬(Countable (sp32SD7WB6YEE2)) :=
  propLogicWUR73UHCHVX7 _ _ _ _ _ Shared00.factBI3ZXBUNPWKE factS2IKXOGZE7N4 Shared00.fact7TPOASQWI2FK («conditional_rule.wedge-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factGF5Z2NGDJ7L4 : ¬(Cardinal.mk (sp32SD7WB6YEE2) ≤ Cardinal.continuum) :=
  propLogicWUR73UHCHVX7 _ _ _ _ _ Shared00.factBI3ZXBUNPWKE factS2IKXOGZE7N4 Shared00.factJAUUCSAAW7HR («conditional_rule.wedge-cardinality-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact6YDZSVJANJ3V : ¬(TopologyByExample.WeightAtMostContinuum (sp32SD7WB6YEE2)) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ Shared00.factBI3ZXBUNPWKE factS2IKXOGZE7N4 Shared00.factXWYCVWYRWMX5 («conditional_rule.wedge-weight-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factZ4TBEIJSRD2Y : ¬(TopologicalSpace.MetrizableSpace (sp32SD7WB6YEE2)) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ Shared00.factBI3ZXBUNPWKE factS2IKXOGZE7N4 Shared00.factJ7HHOPYS5DLJ («conditional_rule.wedge-metrizable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factCTLZRQM6QE5I : ¬(TopologicalSpace.SeparableSpace (sp32SD7WB6YEE2)) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ Shared00.factBI3ZXBUNPWKE factS2IKXOGZE7N4 Shared00.factQG6BMXCF7JUF («conditional_rule.wedge-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factK6L5FGFCPP7K : ¬(∀ S : Set (Set (sp32SD7WB6YEE2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogicWUR73UHCHVX7 _ _ _ _ _ Shared00.factBI3ZXBUNPWKE factS2IKXOGZE7N4 Shared00.factPTGROHKRHX5E («conditional_rule.wedge-countable-chain-condition» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factEQEXEHMDCCRJ : ¬(FirstCountableTopology (sp32SD7WB6YEE2)) :=
  propLogicWUR73UHCHVX7 _ _ _ _ _ Shared00.factBI3ZXBUNPWKE factS2IKXOGZE7N4 Shared00.factOKC7UMYRLBZA («conditional_rule.wedge-first-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factY3CSLDFSNBYE : FrechetUrysohnSpace (sp32SD7WB6YEE2) :=
  propLogicE6IMU72RJ7XM _ _ _ _ _ Shared00.factBI3ZXBUNPWKE factS2IKXOGZE7N4 Shared00.factYDULGU4GFM3X Shared00.factJ6JPJ3RSHJNV («conditional_rule.wedge-frechet-urysohn» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factESTNIFFA2XLA : SequentialSpace (sp32SD7WB6YEE2) :=
  propLogicO7CHVQ2DCDCU _ _ _ _ _ Shared00.factBI3ZXBUNPWKE factS2IKXOGZE7N4 Shared00.factQKGXO2KY2NZV Shared00.factP4NTPMIEM6TP («conditional_rule.wedge-sequential» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factI725FCJH3NVG : TopologyByExample.CountablyTightSpace TopologyByExample.Helly.Space :=
  propLogicOVQ5B3QYRHE2 _ _ Shared00.factP4NTPMIEM6TP (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.Helly.Space)))
private theorem factILZBRQBBUNJR : TopologyByExample.CountablyTightSpace (sp32SD7WB6YEE2) :=
  propLogicE6IMU72RJ7XM _ _ _ _ _ Shared00.factBI3ZXBUNPWKE factS2IKXOGZE7N4 Shared00.fact6ZMCNJTUCLQF factI725FCJH3NVG («conditional_rule.wedge-countable-tightness» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact2DUSNEVOSCUH : TopologyByExample.RadialSpace (sp32SD7WB6YEE2) :=
  propLogicO7CHVQ2DCDCU _ _ _ _ _ Shared00.factBI3ZXBUNPWKE factS2IKXOGZE7N4 Shared00.fact3HX56MQAQOA2 Shared00.fact3QMZTUJTHBIP («conditional_rule.wedge-radial» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factX7FGIH567AVH : SeqCompactSpace (sp32SD7WB6YEE2) :=
  propLogicO7CHVQ2DCDCU _ _ _ _ _ Shared00.factBI3ZXBUNPWKE factS2IKXOGZE7N4 Shared00.factNMGHZNL5JFJB Shared00.factVYGS5PGUWMYV («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factAU76Y3EMGH7E : TopologyByExample.HasNontrivialConvergentSequence (sp32SD7WB6YEE2) :=
  propLogicYS2BP3YFGNSZ _ _ _ _ _ Shared00.factBI3ZXBUNPWKE factS2IKXOGZE7N4 Shared00.fact7OQG47BTPYZH («conditional_rule.wedge-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factAAAJPLM5OXGY : ¬(TopologyByExample.ContainsBetaNat (sp32SD7WB6YEE2)) :=
  propLogic67LCN257G4DQ _ _ _ _ _ Shared00.factBI3ZXBUNPWKE factS2IKXOGZE7N4 Shared00.factNIPWRXSF7Q33 Shared00.factQVCHBRIFVZHN («conditional_rule.wedge-contains-beta-nat» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factVOONKV5CK7AY : ¬(PerfectlyNormalSpace (sp32SD7WB6YEE2)) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ Shared00.factBI3ZXBUNPWKE factS2IKXOGZE7N4 Shared00.fact2FEILW4WWLTP («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factQXLIOEXNBJSD : ¬(TopologyByExample.HereditarilyParacompactSpace (sp32SD7WB6YEE2)) :=
  propLogicMCLWPFQYMM7N _ _ _ _ _ Shared00.factBI3ZXBUNPWKE factS2IKXOGZE7N4 fact3LUOAQLE76T3 («conditional_rule.wedge-hereditarily-paracompact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factVITFTNYBTRQF : ¬(CompletelyNormalSpace (sp32SD7WB6YEE2)) :=
  propLogicNQLZIYIIQOQL _ _ _ _ _ Shared00.factBI3ZXBUNPWKE factS2IKXOGZE7N4 Shared00.factK7EQZ7JVTK5G («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factUAHJGVWC2TN5 : ¬(TopologyByExample.HereditarilySeparableSpace (sp32SD7WB6YEE2)) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ Shared00.factBI3ZXBUNPWKE factS2IKXOGZE7N4 Shared00.factBKC3FESAINLV («conditional_rule.wedge-hereditarily-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factSINS6WYCJK3V : ¬(TopologyByExample.ScatteredSpace (sp32SD7WB6YEE2)) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ Shared00.factBI3ZXBUNPWKE factS2IKXOGZE7N4 Shared00.factRXP7OFOLLJO6 («conditional_rule.wedge-scattered» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factFDEW434YF3EC : ¬(ZeroDimensionalSpace (sp32SD7WB6YEE2)) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ Shared00.factBI3ZXBUNPWKE factS2IKXOGZE7N4 Shared00.factAW6NKRMRU25I («conditional_rule.wedge-zero-dimensional» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factPMS77QKEXP3Q : T2Space (sp32SD7WB6YEE2) :=
  propLogicO7CHVQ2DCDCU _ _ _ _ _ Shared00.factBI3ZXBUNPWKE factS2IKXOGZE7N4 Shared00.factG5LSWRJ6WG7V Shared00.factCD4GP2WXJEGX («conditional_rule.wedge-t2» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factK2OG7DOTPHJY : ¬(TotallySeparatedSpace (sp32SD7WB6YEE2)) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ Shared00.factBI3ZXBUNPWKE factS2IKXOGZE7N4 Shared00.factG4ESDLEFKBBI («conditional_rule.wedge-totally-separated» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact7GPIKHYG3MKA : ¬(ExtremallyDisconnected (sp32SD7WB6YEE2)) :=
  propLogicPO62FX7M2V75 _ _ _ factPMS77QKEXP3Q factK2OG7DOTPHJY (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (sp32SD7WB6YEE2)))
private theorem factHYLNHGCKIRKX : ¬(TopologyByExample.FSpace (sp32SD7WB6YEE2)) :=
  propLogicNXBXYWRXBIWK _ _ _ _ _ Shared00.factBI3ZXBUNPWKE factS2IKXOGZE7N4 Shared00.factDHNFSXN7MKMX («conditional_rule.wedge-f-space-reflection» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factFFKD2C4UW73F : ¬(∃ o : LinearOrder (sp32SD7WB6YEE2), @OrderTopology (sp32SD7WB6YEE2) _ o.toPreorder) := by
  have h749 : (∃ o : LinearOrder (sp32SD7WB6YEE2), @OrderTopology (sp32SD7WB6YEE2) _ o.toPreorder) → (CompletelyNormalSpace (sp32SD7WB6YEE2)) := by
    clear * -
    let X : Type _ := sp32SD7WB6YEE2
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (sp32SD7WB6YEE2))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (sp32SD7WB6YEE2))
  have h748 : ¬(∃ o : LinearOrder (sp32SD7WB6YEE2), @OrderTopology (sp32SD7WB6YEE2) _ o.toPreorder) := propLogicBTI3WTX5LYSO (CompletelyNormalSpace (sp32SD7WB6YEE2)) (∃ o : LinearOrder (sp32SD7WB6YEE2), @OrderTopology (sp32SD7WB6YEE2) _ o.toPreorder) factVITFTNYBTRQF h749
  exact h748
private theorem factWU6XUK7PQVEC : ¬(TopologyByExample.DyadicSpace (sp32SD7WB6YEE2)) :=
  propLogicBTI3WTX5LYSO _ _ factK6L5FGFCPP7K (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (sp32SD7WB6YEE2)))
private theorem fact6LBMXNYRBXAA : ¬(TopologyByExample.EberleinCompactSpace (sp32SD7WB6YEE2)) :=
  propLogicNQLZIYIIQOQL _ _ _ _ _ Shared00.factBI3ZXBUNPWKE factS2IKXOGZE7N4 factIEKGLHO7YNQF («conditional_rule.wedge-eberlein-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factG7SAHDVYS2D3 : ¬(TopologyByExample.CorsonCompactSpace (sp32SD7WB6YEE2)) :=
  propLogicNQLZIYIIQOQL _ _ _ _ _ Shared00.factBI3ZXBUNPWKE factS2IKXOGZE7N4 factUWHX45Y3O24W («conditional_rule.wedge-corson-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factL76BPY2YMLW6 : PreconnectedSpace (sp32SD7WB6YEE2) :=
  propLogicE6IMU72RJ7XM _ _ _ _ _ Shared00.factBI3ZXBUNPWKE factS2IKXOGZE7N4 Shared00.factGS5LLJKJLRTH fact6IRTXPYGLMN7 («conditional_rule.wedge-connected» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factHP6VURDA2I3G : CompactSpace (sp32SD7WB6YEE2) :=
  propLogicE6IMU72RJ7XM _ _ _ _ _ Shared00.factBI3ZXBUNPWKE factS2IKXOGZE7N4 Shared00.factBZONAKATQRLH Shared00.fact3IBJFTWI3RUR («conditional_rule.wedge-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factT464VBUMSSVU : ¬(SecondCountableTopology TopologyByExample.ConcentricCircles) :=
  propLogicHSOW4744KAQM _ _ factLLTIP4Z3F2EB (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ConcentricCircles)))
private theorem factLXOHMT2DVKSB : ¬(SecondCountableTopology (spEEVOBVTKVJ3Y)) :=
  propLogicAHLBXSEGHYIE _ _ factT464VBUMSSVU («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.ConcentricCircles)))
private theorem factEREB3QYSMWOR : ¬(Finite (spEEVOBVTKVJ3Y)) :=
  propLogicHSOW4744KAQM _ _ factLXOHMT2DVKSB (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (spEEVOBVTKVJ3Y)))
private theorem factY34ZB5DRVQRB : ¬(TopologicalSpace.SeparableSpace (spEEVOBVTKVJ3Y)) :=
  propLogicNKU4AAMQSKQG _ _ factLLTIP4Z3F2EB («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.ConcentricCircles)))
private theorem factF3MWGXUYCNJA : ¬(Countable (spEEVOBVTKVJ3Y)) :=
  propLogicHSOW4744KAQM _ _ factY34ZB5DRVQRB (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (spEEVOBVTKVJ3Y)))
private theorem factZCBELXY7WF47 : Cardinal.mk (spEEVOBVTKVJ3Y) ≤ Cardinal.continuum :=
  propLogic4PMWLDHUWOJX _ _ fact4HCLJLEHVBSS («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact33MBSB2PSJGI : TopologyByExample.WeightAtMostContinuum (spEEVOBVTKVJ3Y) :=
  propLogic4PMWLDHUWOJX _ _ factVIRPQECNIV5R («conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.ConcentricCircles)))
private theorem factYQI4AJG6O43C : ¬(TopologicalSpace.MetrizableSpace (spEEVOBVTKVJ3Y)) :=
  propLogicAHLBXSEGHYIE _ _ factOKOXBYY47RI7 («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact7KADP2OJ5LO7 : ¬(∀ S : Set (Set (spEEVOBVTKVJ3Y)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogicNKU4AAMQSKQG _ _ factVUNPIQWCQJON («conditional_rule.uniform-cone-countable-chain-condition» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact6SVFID37MEIF : FirstCountableTopology (spEEVOBVTKVJ3Y) :=
  propLogic4PMWLDHUWOJX _ _ factHSMMV6PF7IT2 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.ConcentricCircles)))
private theorem factPHDE5SOZ56MY : FrechetUrysohnSpace (spEEVOBVTKVJ3Y) :=
  propLogic2ONNXVYZFURY _ _ fact6SVFID37MEIF (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (spEEVOBVTKVJ3Y)))
private theorem fact3KQ4YF2NEURF : SequentialSpace (spEEVOBVTKVJ3Y) :=
  propLogic4PMWLDHUWOJX _ _ factLLGCJMSRHY2V («conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.ConcentricCircles)))
private theorem factGVFMLIEV34GM : TopologyByExample.CountablyTightSpace (spEEVOBVTKVJ3Y) :=
  propLogicKLL6N4T3N4IC _ _ _ _ factKKW2KCE72B3I fact2TZ5B7BDLUQB fact6QH5GQ7JNZBV («conditional_rule.uniform-cone-countable-tightness» (X := (TopologyByExample.ConcentricCircles)))
private theorem factG6WRRXQTCFAO : TopologyByExample.RadialSpace (spEEVOBVTKVJ3Y) :=
  propLogic2ONNXVYZFURY _ _ factPHDE5SOZ56MY (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (spEEVOBVTKVJ3Y)))
private theorem fact6UUYUYSMUWL4 : SeqCompactSpace (spEEVOBVTKVJ3Y) :=
  propLogic4PMWLDHUWOJX _ _ factETNARKUOGYD3 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.ConcentricCircles)))
private theorem factWLOHQ22ZW7RM : TopologyByExample.HasNontrivialConvergentSequence (spEEVOBVTKVJ3Y) :=
  have _h791 : Nonempty TopologyByExample.ConcentricCircles := condition5EBRNIIBVTLG
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ConcentricCircles)))
private theorem factQ3FA4ZWYQTLY : ¬(TopologyByExample.ContainsBetaNat (spEEVOBVTKVJ3Y)) :=
  propLogicNKU4AAMQSKQG _ _ factVBD3H4OW4C3F («conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.ConcentricCircles)))
private theorem factXKWNYZTKRGSA : ¬(PerfectlyNormalSpace (spEEVOBVTKVJ3Y)) :=
  propLogicNKU4AAMQSKQG _ _ factTSQA7L6W6O2G («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.ConcentricCircles)))
private theorem factC3TDIXMKS3OP : T2Space (spEEVOBVTKVJ3Y) :=
  propLogic2ONNXVYZFURY _ _ fact2TZ5B7BDLUQB (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.ConcentricCircles)))
private theorem factGK6F7NNCK2SQ : ¬(CompletelyNormalSpace (spEEVOBVTKVJ3Y)) :=
  propLogicFMFBO3QBI4TO _ _ factTSQA7L6W6O2G («conditional_rule.uniform-cone-not-completely-normal» (X := (TopologyByExample.ConcentricCircles)))
private theorem factA4VY5AH5SNLJ : ¬(TopologyByExample.HereditarilyParacompactSpace (spEEVOBVTKVJ3Y)) :=
  propLogic4UB2S7LKD7V7 _ _ _ factC3TDIXMKS3OP factGK6F7NNCK2SQ (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (spEEVOBVTKVJ3Y)))
private theorem factWIYX4VWQIM7L : ¬(TopologyByExample.HereditarilySeparableSpace (spEEVOBVTKVJ3Y)) :=
  propLogicNKU4AAMQSKQG _ _ factH6RAST4NTPDA («conditional_rule.uniform-cone-hereditarily-separable» (X := (TopologyByExample.ConcentricCircles)))
private theorem factK7TF52XKRQA3 : ¬(TopologyByExample.ScatteredSpace (spEEVOBVTKVJ3Y)) :=
  have _h806 : Nonempty TopologyByExample.ConcentricCircles := condition5EBRNIIBVTLG
  propLogicR6E4PL2BOPDS _ («conditional_rule.uniform-cone-not-scattered» (X := (TopologyByExample.ConcentricCircles)))
private theorem factSGQE7SR5MEQC : ¬(ZeroDimensionalSpace (spEEVOBVTKVJ3Y)) :=
  have _h809 : Nonempty TopologyByExample.ConcentricCircles := condition5EBRNIIBVTLG
  propLogicR6E4PL2BOPDS _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.ConcentricCircles)))
private theorem factDXABJX4GRMZC : ¬(LocallyConnectedSpace TopologyByExample.ConcentricCircles) := TopologyByExample.ConcentricCircles.not_locallyConnectedSpace
private theorem factFWGJA42QCS3K : ¬(LocallyConnectedSpace (spEEVOBVTKVJ3Y)) :=
  propLogicAHLBXSEGHYIE _ _ factDXABJX4GRMZC («conditional_rule.uniform-cone-locally-connected-reflection» (X := (TopologyByExample.ConcentricCircles)))
private theorem factKXXJO7ZO6ZBG : ¬(ExtremallyDisconnected (spEEVOBVTKVJ3Y)) :=
  propLogicT6Q6UI2ZKA6R _ _ _ fact6UUYUYSMUWL4 factFWGJA42QCS3K (fun _ _ ↦ «conditional_rule.extremally-disconnected-sequentially-compact-implies-locally-connected» (X := (spEEVOBVTKVJ3Y)))
private theorem fact5ICLZQX7I7KU : ¬(TopologyByExample.FSpace (spEEVOBVTKVJ3Y)) :=
  have _h816 : Nonempty TopologyByExample.ConcentricCircles := condition5EBRNIIBVTLG
  propLogicR6E4PL2BOPDS _ («conditional_rule.uniform-cone-not-f-space» (X := (TopologyByExample.ConcentricCircles)))
private theorem factQBLXRV7JDC7I : ¬(∃ o : LinearOrder (spEEVOBVTKVJ3Y), @OrderTopology (spEEVOBVTKVJ3Y) _ o.toPreorder) :=
  propLogicAHLBXSEGHYIE _ _ factOC6P3KLHF2KP («conditional_rule.uniform-cone-not-linearly-orderable» (X := (TopologyByExample.ConcentricCircles)))
private theorem factLCQFCH5WGUOK : ¬(TopologyByExample.DyadicSpace (spEEVOBVTKVJ3Y)) :=
  propLogicAHLBXSEGHYIE _ _ factLM5EXXDCZQXB («conditional_rule.uniform-cone-dyadic-reflection» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact7CLR6AG6VNIW : TopologyByExample.EberleinCompactSpace (spEEVOBVTKVJ3Y) :=
  propLogic4PMWLDHUWOJX _ _ factUXJPTP2GEDKI («conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.ConcentricCircles)))
private theorem factYZWAD4BVJKRR : TopologyByExample.CorsonCompactSpace (spEEVOBVTKVJ3Y) :=
  propLogic4PMWLDHUWOJX _ _ factM4QADP2LHWTG («conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.ConcentricCircles)))
private theorem factSSPN6GWDPC5J : TopologyByExample.PathPreconnectedSpace (spEEVOBVTKVJ3Y) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.ConcentricCircles)))
private theorem factXYZ4WJM6EMT5 : PreconnectedSpace (spEEVOBVTKVJ3Y) :=
  propLogicOVQ5B3QYRHE2 _ _ factSSPN6GWDPC5J (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (spEEVOBVTKVJ3Y)))
private theorem fact77SPERWYWYZN : CompactSpace (spEEVOBVTKVJ3Y) :=
  have _h831 : Nonempty TopologyByExample.ConcentricCircles := condition5EBRNIIBVTLG
  propLogic2ONNXVYZFURY _ _ factKKW2KCE72B3I (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.ConcentricCircles)))
-- 0011000001101100000000000000: product(concentric-circles, franklin-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness5 : (¬(Finite ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(Countable ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (Cardinal.mk ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (SequentialSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (SeqCompactSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)), @OrderTopology ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) := ⟨factY4VRKS2V5P2F, factNYEJCBTYKDSG, fact5CVCWVN3QAKF, factYVH6ATDNGK3R, factHELBTHPSXPOO, factNA3IAUSB57IY, fact5A4OYU5F53YN, factNJJOGTL3XPLF, factYPKFHIAPX2X5, fact5DEVRO6B7XKT, factLUFP3YFQZVFN, fact7WEC2ZM5GV4B, factFEDRMRER75NB, fact4HARTAQXEZI3, factXM7W6R36F4EO, factNG2VS6JB2GPD, factUVBK7XGGZ23W, factPGSA5AERZ3BI, fact5YGILMRSITVH, fact3ZIGXZ426Y54, factQ5NNP3LR2W7B, factFFZGUUKJTFJK, factUSAHX6TEDH7C, factS2UHYUIVAQCJ, fact7CZBXO4QISNI, factRIXU2IE2WRWK, factFL3SLQO4WF7D, factF7VEDXCHIWML⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises5 : Core.studyRow ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)) = (fun i ↦ (13836 : Nat).testBit i.val) :=
  Core.mk_realises 13836 (dec_false factY4VRKS2V5P2F) (dec_false factNYEJCBTYKDSG) (dec_true fact5CVCWVN3QAKF) (dec_true factYVH6ATDNGK3R) (dec_false factHELBTHPSXPOO) (dec_false factNA3IAUSB57IY) (dec_false fact5A4OYU5F53YN) (dec_false factNJJOGTL3XPLF) (dec_false factYPKFHIAPX2X5) (dec_true fact5DEVRO6B7XKT) (dec_true factLUFP3YFQZVFN) (dec_false fact7WEC2ZM5GV4B) (dec_true factFEDRMRER75NB) (dec_true fact4HARTAQXEZI3) (dec_false factXM7W6R36F4EO) (dec_false factNG2VS6JB2GPD) (dec_false factUVBK7XGGZ23W) (dec_false factPGSA5AERZ3BI) (dec_false fact5YGILMRSITVH) (dec_false fact3ZIGXZ426Y54) (dec_false factQ5NNP3LR2W7B) (dec_false factFFZGUUKJTFJK) (dec_false factUSAHX6TEDH7C) (dec_false factS2UHYUIVAQCJ) (dec_false fact7CZBXO4QISNI) (dec_false factRIXU2IE2WRWK) (dec_false factFL3SLQO4WF7D) (dec_false factF7VEDXCHIWML)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow5 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (13836 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)), inferInstance, ⟨factSPBNEKVBEM6S, factETBMHK6Y27HZ⟩, realises5⟩
-- 0011011001101100000010000000: product(cantor-set, franklin-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness35 : (¬(Finite ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(Countable ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (Cardinal.mk ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space))) ∧ (∀ S : Set (Set ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (SequentialSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.RadialSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (SeqCompactSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) := ⟨factFXRFKM7RNYFL, fact6JMSLQTBVTH7, factSMZLMKQMTSNU, factFT7MN3TFUGF2, factPTRTHBTRHUN7, factW4KQ2MRBA2O7, fact3POR7JVG6XND, factT3IPLVHLNAR6, factTZQL6U27FTGG, fact2ITVN3LE4L2D, factZTDDA5OEHCMB, factALWBP7ZLXIHG, factBLKJIX5E6HVK, factPBO435YSQ4MC, factJV2VTFR3IX43, fact2VUYY5JHQQLG, factPHALHRYJEN3D, factSL4GRI7ACZIT, factKP3J6CTERUFG, factVSIG2ITKODZS, factCW3RIPXSNUED, fact2AEO7OWQIOWS, factSUI5Y4MXTQOT, factMLMP7EWTZQVA, factB47H7IGZM4GG, factD2LEZ3WJBEGO, fact4N5SC3TKM7Q5, factU5Q33F73JFRF⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises35 : Core.studyRow ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)) = (fun i ↦ (1062508 : Nat).testBit i.val) :=
  Core.mk_realises 1062508 (dec_false factFXRFKM7RNYFL) (dec_false fact6JMSLQTBVTH7) (dec_true factSMZLMKQMTSNU) (dec_true factFT7MN3TFUGF2) (dec_false factPTRTHBTRHUN7) (dec_true factW4KQ2MRBA2O7) (dec_true fact3POR7JVG6XND) (dec_false factT3IPLVHLNAR6) (dec_false factTZQL6U27FTGG) (dec_true fact2ITVN3LE4L2D) (dec_true factZTDDA5OEHCMB) (dec_false factALWBP7ZLXIHG) (dec_true factBLKJIX5E6HVK) (dec_true factPBO435YSQ4MC) (dec_false factJV2VTFR3IX43) (dec_false fact2VUYY5JHQQLG) (dec_false factPHALHRYJEN3D) (dec_false factSL4GRI7ACZIT) (dec_false factKP3J6CTERUFG) (dec_false factVSIG2ITKODZS) (dec_true factCW3RIPXSNUED) (dec_false fact2AEO7OWQIOWS) (dec_false factSUI5Y4MXTQOT) (dec_false factMLMP7EWTZQVA) (dec_false factB47H7IGZM4GG) (dec_false factD2LEZ3WJBEGO) (dec_false fact4N5SC3TKM7Q5) (dec_false factU5Q33F73JFRF)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow35 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062508 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)), inferInstance, ⟨factAU3QE3FY633H, factUZXO6MEJCN22⟩, realises35⟩
-- 0011011000001100000110000000: sum(compact-franklin-rajagopalan, franklin-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness62 : (¬(Finite ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(Countable ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (Cardinal.mk ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologicalSpace.SeparableSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (∀ S : Set (Set ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (SeqCompactSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.ScatteredSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (ZeroDimensionalSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)), @OrderTopology ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) := ⟨factCHFE5PUJFFET, factKFJOKJQX4JAK, factL4Y3NPAVIC3F, factTN6S7CU6CNOL, factSXN2AMB6UYJH, factJICELSI27HCW, fact6B46WSUEKEZF, factZSBEK6OOL2MA, factNLQZARJMHHQL, factYKQBYNJ6JYWR, factV2DL6KKMJ4JD, factFOOMAC5UG4E4, fact5MWFRYNGSBRB, fact4SOSUQ5ELADY, factAGKFJVWG3F5S, fact5FA6I2ZZ7BB4, factIAJVDIGIRHJO, factLM4AJLYFZGKO, factYGGXXIFVUESH, factC4CS56HOBXFI, factJBFLAS32T4WM, factHSUFIAKVMLOB, factHKDUEOUJKC3C, fact5RET3IX2TSBB, factOLXFQPW25OIF, factAX2OKMHA7HDA, factN6LYKL5HL456, factHRSPZCJKKRSY⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises62 : Core.studyRow ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)) = (fun i ↦ (1585260 : Nat).testBit i.val) :=
  Core.mk_realises 1585260 (dec_false factCHFE5PUJFFET) (dec_false factKFJOKJQX4JAK) (dec_true factL4Y3NPAVIC3F) (dec_true factTN6S7CU6CNOL) (dec_false factSXN2AMB6UYJH) (dec_true factJICELSI27HCW) (dec_true fact6B46WSUEKEZF) (dec_false factZSBEK6OOL2MA) (dec_false factNLQZARJMHHQL) (dec_false factYKQBYNJ6JYWR) (dec_false factV2DL6KKMJ4JD) (dec_false factFOOMAC5UG4E4) (dec_true fact5MWFRYNGSBRB) (dec_true fact4SOSUQ5ELADY) (dec_false factAGKFJVWG3F5S) (dec_false fact5FA6I2ZZ7BB4) (dec_false factIAJVDIGIRHJO) (dec_false factLM4AJLYFZGKO) (dec_false factYGGXXIFVUESH) (dec_true factC4CS56HOBXFI) (dec_true factJBFLAS32T4WM) (dec_false factHSUFIAKVMLOB) (dec_false factHKDUEOUJKC3C) (dec_false fact5RET3IX2TSBB) (dec_false factOLXFQPW25OIF) (dec_false factAX2OKMHA7HDA) (dec_false factN6LYKL5HL456) (dec_false factHRSPZCJKKRSY)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow62 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1585260 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, ⟨factSE6IYE75P34T, factCCT6V2YELT7M⟩, realises62⟩
-- 0011011001101100000110000000: franklin-compact
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness65 : (¬(Finite TopologyByExample.FranklinCompact.Space)) ∧ (¬(Countable TopologyByExample.FranklinCompact.Space)) ∧ (Cardinal.mk TopologyByExample.FranklinCompact.Space ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinCompact.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.FranklinCompact.Space)) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.FranklinCompact.Space) ∧ (∀ S : Set (Set TopologyByExample.FranklinCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology TopologyByExample.FranklinCompact.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space)) ∧ (SequentialSpace TopologyByExample.FranklinCompact.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.FranklinCompact.Space)) ∧ (SeqCompactSpace TopologyByExample.FranklinCompact.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FranklinCompact.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.FranklinCompact.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.FranklinCompact.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FranklinCompact.Space)) ∧ (¬(CompletelyNormalSpace TopologyByExample.FranklinCompact.Space)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinCompact.Space)) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.FranklinCompact.Space) ∧ (ZeroDimensionalSpace TopologyByExample.FranklinCompact.Space) ∧ (¬(ExtremallyDisconnected TopologyByExample.FranklinCompact.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.FranklinCompact.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.FranklinCompact.Space, @OrderTopology TopologyByExample.FranklinCompact.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.FranklinCompact.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.FranklinCompact.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.FranklinCompact.Space)) ∧ (¬(PreconnectedSpace TopologyByExample.FranklinCompact.Space)) := ⟨Shared00.factRYLFTEEO3W5O, Shared00.fact7REO7X5VBPRO, Shared00.factJIIPJCNEI63Y, Shared00.fact2A2KWPDAAIQD, Shared00.factUO6I45WEVW4M, Shared00.factC3TI6OPIVH46, Shared00.fact5RBRYQTI42O5, Shared00.factEIF6WO4HPCG6, Shared00.factNYM7LZU4CV6S, Shared00.factVLPGSHHQMWD3, Shared00.factTEJQOTZ3D6ZQ, Shared00.factO7UQWY7RDTW3, Shared00.factRA7XJQW73JG6, Shared00.factKOSUUJDHOPB6, Shared00.fact5VU652EE3NVX, Shared00.factFBROMSH5GSO3, Shared00.factSPKR4ATCU4V4, Shared00.factFAQIG5DQJV4H, Shared00.factAEOQW4B4QPH7, Shared00.factUWOM2CZDALP3, Shared00.factWKO3QUECFLR2, Shared00.factUD4YVGD7Q5L4, Shared00.factLWF364ITCI4I, Shared00.factBRMAT63EQX53, Shared00.factTNUGHZRTCVX6, Shared00.factEZ3MOJN4UPKM, Shared00.fact2C3Y6Q7X4HUX, Shared00.factMCMRDRU3ELGX⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises65 : Core.studyRow (TopologyByExample.FranklinCompact.Space) = (fun i ↦ (1586796 : Nat).testBit i.val) :=
  Core.mk_realises 1586796 (dec_false Shared00.factRYLFTEEO3W5O) (dec_false Shared00.fact7REO7X5VBPRO) (dec_true Shared00.factJIIPJCNEI63Y) (dec_true Shared00.fact2A2KWPDAAIQD) (dec_false Shared00.factUO6I45WEVW4M) (dec_true Shared00.factC3TI6OPIVH46) (dec_true Shared00.fact5RBRYQTI42O5) (dec_false Shared00.factEIF6WO4HPCG6) (dec_false Shared00.factNYM7LZU4CV6S) (dec_true Shared00.factVLPGSHHQMWD3) (dec_true Shared00.factTEJQOTZ3D6ZQ) (dec_false Shared00.factO7UQWY7RDTW3) (dec_true Shared00.factRA7XJQW73JG6) (dec_true Shared00.factKOSUUJDHOPB6) (dec_false Shared00.fact5VU652EE3NVX) (dec_false Shared00.factFBROMSH5GSO3) (dec_false Shared00.factSPKR4ATCU4V4) (dec_false Shared00.factFAQIG5DQJV4H) (dec_false Shared00.factAEOQW4B4QPH7) (dec_true Shared00.factUWOM2CZDALP3) (dec_true Shared00.factWKO3QUECFLR2) (dec_false Shared00.factUD4YVGD7Q5L4) (dec_false Shared00.factLWF364ITCI4I) (dec_false Shared00.factBRMAT63EQX53) (dec_false Shared00.factTNUGHZRTCVX6) (dec_false Shared00.factEZ3MOJN4UPKM) (dec_false Shared00.fact2C3Y6Q7X4HUX) (dec_false Shared00.factMCMRDRU3ELGX)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow65 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1586796 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.FranklinCompact.Space), inferInstance, ⟨Shared00.factRC3FUE2NFOHG, Shared00.factBXZE7NGBNAYX⟩, realises65⟩
-- 0011000111111100000000000110: product(concentric-circles, torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness111 : (¬(Finite ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (¬(Countable ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (Cardinal.mk ((TopologyByExample.ConcentricCircles) × (Circle × Circle)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.ConcentricCircles) × (Circle × Circle))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.ConcentricCircles) × (Circle × Circle))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology ((TopologyByExample.ConcentricCircles) × (Circle × Circle))) ∧ (FrechetUrysohnSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle))) ∧ (SequentialSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle))) ∧ (SeqCompactSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.ConcentricCircles) × (Circle × Circle))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.ConcentricCircles) × (Circle × Circle)), @OrderTopology ((TopologyByExample.ConcentricCircles) × (Circle × Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (TopologyByExample.EberleinCompactSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle))) ∧ (¬(PreconnectedSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) := ⟨factT22KIO4HKA5H, factI5CVI7ZOERJP, fact3LGHTUAW7LHJ, factFXASDNX5I2FW, fact2NB6T6C3QPTP, factQREH6DRUFVCW, factZLF2I2SGKD7L, fact5EVTTFFHKNJD, factYBCDIOB2E37B, factACGLTFQ2HBOA, factMUUAY35Z6CIB, fact3MD2XXLGXASF, factDNZMYKBOPMH7, factC5M2XTWYT6SO, fact5XNR4W3SVE3U, fact4XOD4UYZL7GH, factVEPG24G6OLN2, factSDHBS7CIXZEY, factLIIX447GAYTN, factOGNWSKXW3K7A, factVF3PVZXSDIND, factHLDUERG4XRJH, factZW4APDEPM7TM, factAN2SHZLP3UNU, fact764AFXK2OIZB, factEGXGUVR7Y6PP, factQBO6FFNLICQP, factAWTFKY4MWL5J⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises111 : Core.studyRow ((TopologyByExample.ConcentricCircles) × (Circle × Circle)) = (fun i ↦ (100679564 : Nat).testBit i.val) :=
  Core.mk_realises 100679564 (dec_false factT22KIO4HKA5H) (dec_false factI5CVI7ZOERJP) (dec_true fact3LGHTUAW7LHJ) (dec_true factFXASDNX5I2FW) (dec_false fact2NB6T6C3QPTP) (dec_false factQREH6DRUFVCW) (dec_false factZLF2I2SGKD7L) (dec_true fact5EVTTFFHKNJD) (dec_true factYBCDIOB2E37B) (dec_true factACGLTFQ2HBOA) (dec_true factMUUAY35Z6CIB) (dec_true fact3MD2XXLGXASF) (dec_true factDNZMYKBOPMH7) (dec_true factC5M2XTWYT6SO) (dec_false fact5XNR4W3SVE3U) (dec_false fact4XOD4UYZL7GH) (dec_false factVEPG24G6OLN2) (dec_false factSDHBS7CIXZEY) (dec_false factLIIX447GAYTN) (dec_false factOGNWSKXW3K7A) (dec_false factVF3PVZXSDIND) (dec_false factHLDUERG4XRJH) (dec_false factZW4APDEPM7TM) (dec_false factAN2SHZLP3UNU) (dec_false fact764AFXK2OIZB) (dec_true factEGXGUVR7Y6PP) (dec_true factQBO6FFNLICQP) (dec_false factAWTFKY4MWL5J)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow111 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (100679564 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ConcentricCircles) × (Circle × Circle)), inferInstance, ⟨factS5ZSRLADPSEX, factQYMACB4UZGBK⟩, realises111⟩
-- 0011000111111100110000000110: concentric-circles
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness114 : (¬(Finite TopologyByExample.ConcentricCircles)) ∧ (¬(Countable TopologyByExample.ConcentricCircles)) ∧ (Cardinal.mk TopologyByExample.ConcentricCircles ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.ConcentricCircles) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConcentricCircles)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.ConcentricCircles)) ∧ (¬(∀ S : Set (Set TopologyByExample.ConcentricCircles), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology TopologyByExample.ConcentricCircles) ∧ (FrechetUrysohnSpace TopologyByExample.ConcentricCircles) ∧ (SequentialSpace TopologyByExample.ConcentricCircles) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.ConcentricCircles) ∧ (TopologyByExample.RadialSpace TopologyByExample.ConcentricCircles) ∧ (SeqCompactSpace TopologyByExample.ConcentricCircles) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConcentricCircles) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.ConcentricCircles)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.ConcentricCircles)) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConcentricCircles) ∧ (CompletelyNormalSpace TopologyByExample.ConcentricCircles) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConcentricCircles)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.ConcentricCircles)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ConcentricCircles)) ∧ (¬(ExtremallyDisconnected TopologyByExample.ConcentricCircles)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.ConcentricCircles)) ∧ (¬(∃ o : LinearOrder TopologyByExample.ConcentricCircles, @OrderTopology TopologyByExample.ConcentricCircles _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.ConcentricCircles)) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.ConcentricCircles) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.ConcentricCircles) ∧ (¬(PreconnectedSpace TopologyByExample.ConcentricCircles)) := ⟨factOC6P3KLHF2KP, factB4QB76TNYBIJ, fact4HCLJLEHVBSS, factVIRPQECNIV5R, factOKOXBYY47RI7, factLLTIP4Z3F2EB, factVUNPIQWCQJON, factHSMMV6PF7IT2, factQUFOVEI6DMJ7, factLLGCJMSRHY2V, fact6QH5GQ7JNZBV, factN2UST2WPTNQL, factETNARKUOGYD3, factXCWSC4XUAUKQ, factVBD3H4OW4C3F, factTSQA7L6W6O2G, factOX7Q47V2KR3Q, fact3TCMM2SB7YBT, factH6RAST4NTPDA, factAILLE446UH6Q, factPBISLT33MQOY, factK2SXAWJO3G7U, factF4WJOAPZKP3R, factKDAXWOWFG7AW, factLM5EXXDCZQXB, factUXJPTP2GEDKI, factM4QADP2LHWTG, factNAUHPUETICBC⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises114 : Core.studyRow (TopologyByExample.ConcentricCircles) = (fun i ↦ (100876172 : Nat).testBit i.val) :=
  Core.mk_realises 100876172 (dec_false factOC6P3KLHF2KP) (dec_false factB4QB76TNYBIJ) (dec_true fact4HCLJLEHVBSS) (dec_true factVIRPQECNIV5R) (dec_false factOKOXBYY47RI7) (dec_false factLLTIP4Z3F2EB) (dec_false factVUNPIQWCQJON) (dec_true factHSMMV6PF7IT2) (dec_true factQUFOVEI6DMJ7) (dec_true factLLGCJMSRHY2V) (dec_true fact6QH5GQ7JNZBV) (dec_true factN2UST2WPTNQL) (dec_true factETNARKUOGYD3) (dec_true factXCWSC4XUAUKQ) (dec_false factVBD3H4OW4C3F) (dec_false factTSQA7L6W6O2G) (dec_true factOX7Q47V2KR3Q) (dec_true fact3TCMM2SB7YBT) (dec_false factH6RAST4NTPDA) (dec_false factAILLE446UH6Q) (dec_false factPBISLT33MQOY) (dec_false factK2SXAWJO3G7U) (dec_false factF4WJOAPZKP3R) (dec_false factKDAXWOWFG7AW) (dec_false factLM5EXXDCZQXB) (dec_true factUXJPTP2GEDKI) (dec_true factM4QADP2LHWTG) (dec_false factNAUHPUETICBC)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow114 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (100876172 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ConcentricCircles), inferInstance, ⟨factKKW2KCE72B3I, fact2TZ5B7BDLUQB⟩, realises114⟩
-- 0011111111111101111000001110: sum(torus, torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness125 : (¬(Finite ((Circle × Circle) ⊕ (Circle × Circle)))) ∧ (¬(Countable ((Circle × Circle) ⊕ (Circle × Circle)))) ∧ (Cardinal.mk ((Circle × Circle) ⊕ (Circle × Circle)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (TopologicalSpace.MetrizableSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (TopologicalSpace.SeparableSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (∀ S : Set (Set ((Circle × Circle) ⊕ (Circle × Circle))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (FrechetUrysohnSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (SequentialSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (TopologyByExample.CountablyTightSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (TopologyByExample.RadialSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (SeqCompactSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (¬(TopologyByExample.ContainsBetaNat ((Circle × Circle) ⊕ (Circle × Circle)))) ∧ (PerfectlyNormalSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (CompletelyNormalSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (TopologyByExample.HereditarilySeparableSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle × Circle) ⊕ (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (Circle × Circle)))) ∧ (¬(ExtremallyDisconnected ((Circle × Circle) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.FSpace ((Circle × Circle) ⊕ (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder ((Circle × Circle) ⊕ (Circle × Circle)), @OrderTopology ((Circle × Circle) ⊕ (Circle × Circle)) _ o.toPreorder)) ∧ (TopologyByExample.DyadicSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (TopologyByExample.EberleinCompactSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (TopologyByExample.CorsonCompactSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (¬(PreconnectedSpace ((Circle × Circle) ⊕ (Circle × Circle)))) := ⟨fact5KSPJRONXCSJ, factA36FD4IEVEU5, factIQLACC2HD6A3, factKUBCD372C57C, factRRPQMHRMRDO6, factRJ25F6RD7DSG, factEKUYGBCBNN3K, factG2U2QKTNDTXL, fact4YF2JHX5QPB7, fact44CD4V4GSV6L, factSHMNTEQDRIYB, factNSZOANXLPYAX, fact4VIWH7TEWXCK, factNOII6IWNQHWR, factF4ZTQGHU4QGD, factARDLNG55M33P, factQ2YWBMFYFUQ2, factUTOIQSKY6KGZ, factUBC5QXXTXG3U, fact3GSD3DPNTJK4, fact5DOQ6ECM5VE4, factCZRP4H2VY4GO, factJRKD5E5K3BJB, factDYIHQ5I3FY56, factECHZTH5N7C4C, factLEBR4YOTJXRV, factAGTC4JWKQTUW, factL3FMURPUIWWG⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises125 : Core.studyRow ((Circle × Circle) ⊕ (Circle × Circle)) = (fun i ↦ (117948412 : Nat).testBit i.val) :=
  Core.mk_realises 117948412 (dec_false fact5KSPJRONXCSJ) (dec_false factA36FD4IEVEU5) (dec_true factIQLACC2HD6A3) (dec_true factKUBCD372C57C) (dec_true factRRPQMHRMRDO6) (dec_true factRJ25F6RD7DSG) (dec_true factEKUYGBCBNN3K) (dec_true factG2U2QKTNDTXL) (dec_true fact4YF2JHX5QPB7) (dec_true fact44CD4V4GSV6L) (dec_true factSHMNTEQDRIYB) (dec_true factNSZOANXLPYAX) (dec_true fact4VIWH7TEWXCK) (dec_true factNOII6IWNQHWR) (dec_false factF4ZTQGHU4QGD) (dec_true factARDLNG55M33P) (dec_true factQ2YWBMFYFUQ2) (dec_true factUTOIQSKY6KGZ) (dec_true factUBC5QXXTXG3U) (dec_false fact3GSD3DPNTJK4) (dec_false fact5DOQ6ECM5VE4) (dec_false factCZRP4H2VY4GO) (dec_false factJRKD5E5K3BJB) (dec_false factDYIHQ5I3FY56) (dec_true factECHZTH5N7C4C) (dec_true factLEBR4YOTJXRV) (dec_true factAGTC4JWKQTUW) (dec_false factL3FMURPUIWWG)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow125 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (117948412 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (Circle × Circle)), inferInstance, ⟨factZVUOBHUSY2CN, fact7LN7NL4HK64Q⟩, realises125⟩
-- 0011011000001100000000000001: product(helly-space, uniform-cone(compact-franklin-rajagopalan))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness133 : (¬(Finite ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (Cardinal.mk ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (TopologicalSpace.SeparableSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (∀ S : Set (Set ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(SequentialSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (SeqCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))), @OrderTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (PreconnectedSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)))) := ⟨factVZLX4U7ZLAWD, factAPNZENAZO4AU, factT4OYAFY6IKCO, factBYMYQOOLW65N, factAXL4ZG4U7LHK, factXNTFZB6HGKU5, factC4C2H7SUQAEF, factYDT2MBPLB2GH, factGKFTLRFKERB5, fact6FBV2WRMDM4P, factPT4HQ3OQP3BO, factXDCSBZPAJIA5, factGHGRATNFH4DT, fact2XZ34MO5FI46, factSTIZSPQAVQ25, fact5DIA2NBQMTM2, factRLFSYYQFWZJK, factEV3ODP7PXWW3, factMBPXP5X7WR2M, factKAMJVCCNO6UC, factNERMNTGFVPJI, factIFHLWBMBDR4Z, factRWJIJC4SYB52, factSTV6GJKQKZLX, factF7MHRVJA7HVR, fact5E6Y6D3F56LL, factACKY772PQP7K, factOGQ76JG32GAK⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises133 : Core.studyRow ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) = (fun i ↦ (134230124 : Nat).testBit i.val) :=
  Core.mk_realises 134230124 (dec_false factVZLX4U7ZLAWD) (dec_false factAPNZENAZO4AU) (dec_true factT4OYAFY6IKCO) (dec_true factBYMYQOOLW65N) (dec_false factAXL4ZG4U7LHK) (dec_true factXNTFZB6HGKU5) (dec_true factC4C2H7SUQAEF) (dec_false factYDT2MBPLB2GH) (dec_false factGKFTLRFKERB5) (dec_false fact6FBV2WRMDM4P) (dec_false factPT4HQ3OQP3BO) (dec_false factXDCSBZPAJIA5) (dec_true factGHGRATNFH4DT) (dec_true fact2XZ34MO5FI46) (dec_false factSTIZSPQAVQ25) (dec_false fact5DIA2NBQMTM2) (dec_false factRLFSYYQFWZJK) (dec_false factEV3ODP7PXWW3) (dec_false factMBPXP5X7WR2M) (dec_false factKAMJVCCNO6UC) (dec_false factNERMNTGFVPJI) (dec_false factIFHLWBMBDR4Z) (dec_false factRWJIJC4SYB52) (dec_false factSTV6GJKQKZLX) (dec_false factF7MHRVJA7HVR) (dec_false fact5E6Y6D3F56LL) (dec_false factACKY772PQP7K) (dec_true factOGQ76JG32GAK)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow133 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134230124 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))), inferInstance, ⟨fact3SFLDXO2R5AB, factAIE53LFTGNFN⟩, realises133⟩
-- 0000000011111100000000000001: wedge(compact-supercontinuum-star, helly-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness140 : (¬(Finite (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(Countable (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space))) ∧ (SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space))) ∧ (SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space))) := ⟨fact2OEUZ43TXYDK, factGQ7AI63YOYYD, factGF5Z2NGDJ7L4, fact6YDZSVJANJ3V, factZ4TBEIJSRD2Y, factCTLZRQM6QE5I, factK6L5FGFCPP7K, factEQEXEHMDCCRJ, factY3CSLDFSNBYE, factESTNIFFA2XLA, factILZBRQBBUNJR, fact2DUSNEVOSCUH, factX7FGIH567AVH, factAU76Y3EMGH7E, factAAAJPLM5OXGY, factVOONKV5CK7AY, factQXLIOEXNBJSD, factVITFTNYBTRQF, factUAHJGVWC2TN5, factSINS6WYCJK3V, factFDEW434YF3EC, fact7GPIKHYG3MKA, factHYLNHGCKIRKX, factFFKD2C4UW73F, factWU6XUK7PQVEC, fact6LBMXNYRBXAA, factG7SAHDVYS2D3, factL76BPY2YMLW6⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises140 : Core.studyRow (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)) = (fun i ↦ (134233856 : Nat).testBit i.val) :=
  Core.mk_realises 134233856 (dec_false fact2OEUZ43TXYDK) (dec_false factGQ7AI63YOYYD) (dec_false factGF5Z2NGDJ7L4) (dec_false fact6YDZSVJANJ3V) (dec_false factZ4TBEIJSRD2Y) (dec_false factCTLZRQM6QE5I) (dec_false factK6L5FGFCPP7K) (dec_false factEQEXEHMDCCRJ) (dec_true factY3CSLDFSNBYE) (dec_true factESTNIFFA2XLA) (dec_true factILZBRQBBUNJR) (dec_true fact2DUSNEVOSCUH) (dec_true factX7FGIH567AVH) (dec_true factAU76Y3EMGH7E) (dec_false factAAAJPLM5OXGY) (dec_false factVOONKV5CK7AY) (dec_false factQXLIOEXNBJSD) (dec_false factVITFTNYBTRQF) (dec_false factUAHJGVWC2TN5) (dec_false factSINS6WYCJK3V) (dec_false factFDEW434YF3EC) (dec_false fact7GPIKHYG3MKA) (dec_false factHYLNHGCKIRKX) (dec_false factFFKD2C4UW73F) (dec_false factWU6XUK7PQVEC) (dec_false fact6LBMXNYRBXAA) (dec_false factG7SAHDVYS2D3) (dec_true factL76BPY2YMLW6)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow140 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134233856 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)), inferInstance, ⟨factHP6VURDA2I3G, factPMS77QKEXP3Q⟩, realises140⟩
-- 0011000111111100000000000111: uniform-cone(concentric-circles)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness172 : (¬(Finite (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)))) ∧ (¬(Countable (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)))) ∧ (Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles))) ∧ (FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles))) ∧ (SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles))) ∧ (SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)), @OrderTopology (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)))) ∧ (TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles))) ∧ (TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles))) := ⟨factEREB3QYSMWOR, factF3MWGXUYCNJA, factZCBELXY7WF47, fact33MBSB2PSJGI, factYQI4AJG6O43C, factY34ZB5DRVQRB, fact7KADP2OJ5LO7, fact6SVFID37MEIF, factPHDE5SOZ56MY, fact3KQ4YF2NEURF, factGVFMLIEV34GM, factG6WRRXQTCFAO, fact6UUYUYSMUWL4, factWLOHQ22ZW7RM, factQ3FA4ZWYQTLY, factXKWNYZTKRGSA, factA4VY5AH5SNLJ, factGK6F7NNCK2SQ, factWIYX4VWQIM7L, factK7TF52XKRQA3, factSGQE7SR5MEQC, factKXXJO7ZO6ZBG, fact5ICLZQX7I7KU, factQBLXRV7JDC7I, factLCQFCH5WGUOK, fact7CLR6AG6VNIW, factYZWAD4BVJKRR, factXYZ4WJM6EMT5⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises172 : Core.studyRow (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)) = (fun i ↦ (234897292 : Nat).testBit i.val) :=
  Core.mk_realises 234897292 (dec_false factEREB3QYSMWOR) (dec_false factF3MWGXUYCNJA) (dec_true factZCBELXY7WF47) (dec_true fact33MBSB2PSJGI) (dec_false factYQI4AJG6O43C) (dec_false factY34ZB5DRVQRB) (dec_false fact7KADP2OJ5LO7) (dec_true fact6SVFID37MEIF) (dec_true factPHDE5SOZ56MY) (dec_true fact3KQ4YF2NEURF) (dec_true factGVFMLIEV34GM) (dec_true factG6WRRXQTCFAO) (dec_true fact6UUYUYSMUWL4) (dec_true factWLOHQ22ZW7RM) (dec_false factQ3FA4ZWYQTLY) (dec_false factXKWNYZTKRGSA) (dec_false factA4VY5AH5SNLJ) (dec_false factGK6F7NNCK2SQ) (dec_false factWIYX4VWQIM7L) (dec_false factK7TF52XKRQA3) (dec_false factSGQE7SR5MEQC) (dec_false factKXXJO7ZO6ZBG) (dec_false fact5ICLZQX7I7KU) (dec_false factQBLXRV7JDC7I) (dec_false factLCQFCH5WGUOK) (dec_true fact7CLR6AG6VNIW) (dec_true factYZWAD4BVJKRR) (dec_true factXYZ4WJM6EMT5)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow172 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (234897292 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)), inferInstance, ⟨fact77SPERWYWYZN, factC3TDIXMKS3OP⟩, realises172⟩
-- 0000000011111100110000000111: compact-supercontinuum-star
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness173 : (¬(Finite TopologyByExample.CompactSupercontinuumStar.Space)) ∧ (¬(Countable TopologyByExample.CompactSupercontinuumStar.Space)) ∧ (¬(Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactSupercontinuumStar.Space)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.CompactSupercontinuumStar.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space)) ∧ (FrechetUrysohnSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (SequentialSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (TopologyByExample.RadialSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (SeqCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactSupercontinuumStar.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.CompactSupercontinuumStar.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (CompletelyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ (¬(ExtremallyDisconnected TopologyByExample.CompactSupercontinuumStar.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.CompactSupercontinuumStar.Space, @OrderTopology TopologyByExample.CompactSupercontinuumStar.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (PreconnectedSpace TopologyByExample.CompactSupercontinuumStar.Space) := ⟨Shared00.factKPQNMXQPI4ON, Shared00.fact7TPOASQWI2FK, Shared00.factJAUUCSAAW7HR, Shared00.factXWYCVWYRWMX5, Shared00.factJ7HHOPYS5DLJ, Shared00.factQG6BMXCF7JUF, Shared00.factPTGROHKRHX5E, Shared00.factOKC7UMYRLBZA, Shared00.factYDULGU4GFM3X, Shared00.factQKGXO2KY2NZV, Shared00.fact6ZMCNJTUCLQF, Shared00.fact3HX56MQAQOA2, Shared00.factNMGHZNL5JFJB, Shared00.fact7OQG47BTPYZH, Shared00.factNIPWRXSF7Q33, Shared00.fact2FEILW4WWLTP, Shared00.factGN75ZKUNOEBO, Shared00.factXEGG5ADLQP7O, Shared00.factBKC3FESAINLV, Shared00.factRXP7OFOLLJO6, Shared00.factAW6NKRMRU25I, Shared00.factMTNAZHGDXLEA, Shared00.factDHNFSXN7MKMX, Shared00.fact6DA6N4C2DQ5K, Shared00.factQUNFW24RO4ZI, Shared00.factIZB2NACPOOJC, Shared00.fact2K5BQJCQYRUR, Shared00.factGS5LLJKJLRTH⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises173 : Core.studyRow (TopologyByExample.CompactSupercontinuumStar.Space) = (fun i ↦ (235093760 : Nat).testBit i.val) :=
  Core.mk_realises 235093760 (dec_false Shared00.factKPQNMXQPI4ON) (dec_false Shared00.fact7TPOASQWI2FK) (dec_false Shared00.factJAUUCSAAW7HR) (dec_false Shared00.factXWYCVWYRWMX5) (dec_false Shared00.factJ7HHOPYS5DLJ) (dec_false Shared00.factQG6BMXCF7JUF) (dec_false Shared00.factPTGROHKRHX5E) (dec_false Shared00.factOKC7UMYRLBZA) (dec_true Shared00.factYDULGU4GFM3X) (dec_true Shared00.factQKGXO2KY2NZV) (dec_true Shared00.fact6ZMCNJTUCLQF) (dec_true Shared00.fact3HX56MQAQOA2) (dec_true Shared00.factNMGHZNL5JFJB) (dec_true Shared00.fact7OQG47BTPYZH) (dec_false Shared00.factNIPWRXSF7Q33) (dec_false Shared00.fact2FEILW4WWLTP) (dec_true Shared00.factGN75ZKUNOEBO) (dec_true Shared00.factXEGG5ADLQP7O) (dec_false Shared00.factBKC3FESAINLV) (dec_false Shared00.factRXP7OFOLLJO6) (dec_false Shared00.factAW6NKRMRU25I) (dec_false Shared00.factMTNAZHGDXLEA) (dec_false Shared00.factDHNFSXN7MKMX) (dec_false Shared00.fact6DA6N4C2DQ5K) (dec_false Shared00.factQUNFW24RO4ZI) (dec_true Shared00.factIZB2NACPOOJC) (dec_true Shared00.fact2K5BQJCQYRUR) (dec_true Shared00.factGS5LLJKJLRTH)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow173 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (235093760 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CompactSupercontinuumStar.Space), inferInstance, ⟨Shared00.factBZONAKATQRLH, Shared00.factG5LSWRJ6WG7V⟩, realises173⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
