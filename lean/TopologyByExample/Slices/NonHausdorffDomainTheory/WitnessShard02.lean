/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.NonHausdorffDomainTheory.WitnessCore
import TopologyByExample.Slices.NonHausdorffDomainTheory.WitnessShared00
import TopologyByExample.Slices.NonHausdorffDomainTheory.WitnessShared01
import TopologyByExample.Slices.NonHausdorffDomainTheory.WitnessShared02
import TopologyByExample.Slices.NonHausdorffDomainTheory.WitnessShared03
import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.ArensFort
public import TopologyByExample.Spaces.CocountableReals
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CofiniteReal
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.EitherOr
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.KhalimskyLine
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpcArensFort
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.TwoLimitSequence
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ClosedRayTopologies
import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
import TopologyByExample.Theorems.DiscreteNaturalsPower
import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
import TopologyByExample.Theorems.DomainTheorySeedValues
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.HomeomorphismGroupExamples
import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
import TopologyByExample.Theorems.LowerSetTopology
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RayExtensions
import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SeparationQuotient
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SeqCompactProduct
import TopologyByExample.Theorems.SequentialInverseLimit
import TopologyByExample.Theorems.SigmaDiscreteBase
import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.SlitCompletion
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
public import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated witness proof shard 02 for explicit study spaces.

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
namespace TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
open TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses.Core
private noncomputable abbrev sp0 := (TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp1 := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp2 := TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp3 := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp4 := (TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp5 := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp6 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))
private noncomputable abbrev sp7 := TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))
private noncomputable abbrev sp8 := (WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp9 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp10 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp11 := TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp12 := (TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp13 := TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))
private noncomputable abbrev sp14 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))
private noncomputable abbrev sp15 := (WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp16 := (WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp17 := (TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp18 := TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))
private noncomputable abbrev sp19 := TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))
private noncomputable abbrev sp20 := (TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp21 := TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))
private noncomputable abbrev sp22 := (TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))
private noncomputable abbrev sp23 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))
private noncomputable abbrev sp24 := (TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp25 := (TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp26 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp27 := (ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp28 := TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp29 := (TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp30 := (TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp31 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)
private noncomputable abbrev sp32 := (TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp33 := (OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)
private noncomputable abbrev sp34 := (TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)
private noncomputable abbrev sp35 := (WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp36 := TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))
private noncomputable abbrev sp37 := TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)
private noncomputable abbrev sp38 := (TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)
private noncomputable abbrev sp39 := TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)
private noncomputable abbrev sp40 := (CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp41 := (CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp42 := (CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))
private noncomputable abbrev sp43 := (WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp44 := (CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp45 := (TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))
private noncomputable abbrev sp46 := (TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)
private noncomputable abbrev sp47 := (TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)
private noncomputable abbrev sp48 := (WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp49 := (CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp50 := (CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp51 := (CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp52 := TopologyByExample.ClosedExtension (CofiniteTopology ℕ)
private noncomputable abbrev sp53 := (ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp54 := TopologyByExample.OpenExtension (CofiniteTopology ℕ)
private noncomputable abbrev sp55 := TopologyByExample.OpenExtension (CofiniteTopology ℝ)
private noncomputable abbrev sp56 := (TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))
private noncomputable abbrev sp57 := (ℕ) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp58 := TopologyByExample.OpenExtension (OnePoint (ℕ))
private noncomputable abbrev sp59 := (CofiniteTopology ℕ) × (CofiniteTopology ℝ)
private noncomputable abbrev sp60 := (ℕ) ⊕ (TopologyByExample.TwoLimitSequence)
private noncomputable abbrev sp61 := TopologyByExample.CocountableTopology ℝ
private noncomputable abbrev sp62 := (CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))
private noncomputable abbrev sp63 := (CofiniteTopology ℕ) ⊕ (ℕ)
private theorem fact0 : TopologyByExample.TDSpace (sp50) :=
  propLogic1 _ _ _ Shared03.fact59 Shared02.fact179 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1 : TopologyByExample.TDSpace (sp29) :=
  propLogic58 _ _ _ Shared03.fact276 fact0 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact2 : ¬(T1Space (sp50)) :=
  have h8 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h9 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h8
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h9
  have h10 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h8
    let h_uncountable := h9
    exact (inferInstance))
  let : Infinite ℝ := h10
  have _h7 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h8
    let h_uncountable := h9
    let h_infinite := h10
    exact (inferInstance))
  have _h11 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic54 _ _ _ Shared02.fact180 («conditional_rule.product-t1» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact3 : ¬(T1Space (sp29)) :=
  propLogic59 _ _ _ fact2 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact4 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have h17 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h18 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h17
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h18
  have h19 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h17
    let h_uncountable := h18
    exact (inferInstance))
  let : Infinite ℝ := h19
  have _h16 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h17
    let h_uncountable := h18
    let h_infinite := h19
    exact (inferInstance))
  have _h20 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic56 _ _ _ Shared03.fact58 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact5 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic59 _ _ _ fact4 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact6 : ¬(T2Space (sp50)) :=
  have h26 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h27 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h26
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h27
  have h28 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h26
    let h_uncountable := h27
    exact (inferInstance))
  let : Infinite ℝ := h28
  have _h25 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h26
    let h_uncountable := h27
    let h_infinite := h28
    exact (inferInstance))
  have _h29 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact62 («conditional_rule.product-t2» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact7 : ¬(T2Space (sp29)) :=
  propLogic59 _ _ _ fact6 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact8 : ¬(TopologyByExample.DSpace (sp50)) :=
  have h35 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h36 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h35
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h36
  have h37 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h35
    let h_uncountable := h36
    exact (inferInstance))
  let : Infinite ℝ := h37
  have _h34 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h35
    let h_uncountable := h36
    let h_infinite := h37
    exact (inferInstance))
  have _h38 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic54 _ _ _ Shared02.fact170 («conditional_rule.product-d-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact9 : ¬(TopologyByExample.DSpace (sp29)) :=
  propLogic59 _ _ _ fact8 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact10 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  have h44 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h45 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h44
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h45
  have h46 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h44
    let h_uncountable := h45
    exact (inferInstance))
  let : Infinite ℝ := h46
  have _h43 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h44
    let h_uncountable := h45
    let h_infinite := h46
    exact (inferInstance))
  have _h47 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic51 _ _ _ _ _ Shared03.fact42 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact11 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic59 _ _ _ fact10 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact12 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  have h53 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h54 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h53
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h54
  have h55 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h53
    let h_uncountable := h54
    exact (inferInstance))
  let : Infinite ℝ := h55
  have _h52 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h53
    let h_uncountable := h54
    let h_infinite := h55
    exact (inferInstance))
  have _h56 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact43 («conditional_rule.product-sober» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact13 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic59 _ _ _ fact12 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact14 : ¬(AlexandrovDiscrete (sp50)) :=
  have h62 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h63 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h62
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h63
  have h64 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h62
    let h_uncountable := h63
    exact (inferInstance))
  let : Infinite ℝ := h64
  have _h61 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h62
    let h_uncountable := h63
    let h_infinite := h64
    exact (inferInstance))
  have _h65 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact39 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact15 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic59 _ _ _ fact14 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact16 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  have h71 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h72 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h71
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h72
  have h73 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h71
    let h_uncountable := h72
    exact (inferInstance))
  let : Infinite ℝ := h73
  have _h70 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h71
    let h_uncountable := h72
    let h_infinite := h73
    exact (inferInstance))
  have _h74 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic51 _ _ _ _ _ Shared03.fact60 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact17 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic59 _ _ _ fact16 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact18 : ¬(TopologyByExample.BSpace (sp50)) :=
  have h80 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h81 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h80
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h81
  have h82 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h80
    let h_uncountable := h81
    exact (inferInstance))
  let : Infinite ℝ := h82
  have _h79 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h80
    let h_uncountable := h81
    let h_infinite := h82
    exact (inferInstance))
  have _h83 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact45 («conditional_rule.product-b-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact19 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic59 _ _ _ fact18 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact20 : ¬(TopologyByExample.CSpace (sp50)) :=
  have h89 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h90 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h89
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h90
  have h91 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h89
    let h_uncountable := h90
    exact (inferInstance))
  let : Infinite ℝ := h91
  have _h88 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h89
    let h_uncountable := h90
    let h_infinite := h91
    exact (inferInstance))
  have _h92 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact44 («conditional_rule.product-c-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact21 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic59 _ _ _ fact20 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact22 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic1 _ _ _ Shared03.fact52 Shared02.fact168 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact23 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic58 _ _ _ Shared03.fact283 fact22 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact24 : CompactSpace (sp50) :=
  propLogic1 _ _ _ Shared03.fact49 Shared02.fact165 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact25 : CompactSpace (sp29) :=
  propLogic58 _ _ _ Shared03.fact279 fact24 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact26 : LocallyCompactSpace (sp50) :=
  propLogic1 _ _ _ Shared03.fact51 Shared02.fact167 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact27 : LocallyCompactSpace (sp29) :=
  propLogic58 _ _ _ Shared03.fact282 fact26 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact28 : ¬(PrespectralSpace (sp29)) :=
  propLogic60 _ _ _ Shared03.fact270 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact29 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic60 _ _ _ Shared03.fact278 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact30 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic60 _ _ _ Shared03.fact290 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact31 : ¬(ZeroDimensionalSpace (sp50)) :=
  have h116 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h117 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h116
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h117
  have h118 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h116
    let h_uncountable := h117
    exact (inferInstance))
  let : Infinite ℝ := h118
  have _h115 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h116
    let h_uncountable := h117
    let h_infinite := h118
    exact (inferInstance))
  have _h119 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact64 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact32 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic59 _ _ _ fact31 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact33 : ¬(Finite (sp50)) :=
  have h125 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h126 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h125
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h126
  have h127 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h125
    let h_uncountable := h126
    exact (inferInstance))
  let : Infinite ℝ := h127
  have _h124 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h125
    let h_uncountable := h126
    let h_infinite := h127
    exact (inferInstance))
  have _h128 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact57 («conditional_rule.product-finite» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact34 : ¬(Finite (sp29)) :=
  propLogic59 _ _ _ fact33 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact35 : ¬(Countable (sp50)) :=
  have h134 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h135 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h134
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h135
  have h136 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h134
    let h_uncountable := h135
    exact (inferInstance))
  let : Infinite ℝ := h136
  have _h133 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h134
    let h_uncountable := h135
    let h_infinite := h136
    exact (inferInstance))
  have _h137 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact55 («conditional_rule.product-countable» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact36 : ¬(Countable (sp29)) :=
  propLogic59 _ _ _ fact35 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact37 : ¬(FirstCountableTopology (sp50)) :=
  have _h142 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic48 _ _ Shared03.fact38 («conditional_rule.product-first-countable-first-factor» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact38 : ¬(FirstCountableTopology (sp29)) :=
  propLogic59 _ _ _ fact37 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact39 : ¬(SecondCountableTopology (sp50)) :=
  have _h147 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic48 _ _ Shared03.fact56 («conditional_rule.product-second-countable-first-factor» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact40 : ¬(SecondCountableTopology (sp29)) :=
  propLogic59 _ _ _ fact39 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact41 : ¬(BaireSpace (sp50)) :=
  have h153 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h154 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h153
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h154
  have h155 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h153
    let h_uncountable := h154
    exact (inferInstance))
  let : Infinite ℝ := h155
  have _h152 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h153
    let h_uncountable := h154
    let h_infinite := h155
    exact (inferInstance))
  have _h156 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic62 _ _ _ _ _ _ _ Shared02.fact161 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact42 : ¬(BaireSpace (sp29)) :=
  propLogic59 _ _ _ fact41 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact43 : T0Space (sp50) :=
  propLogic1 _ _ _ Shared03.fact61 Shared02.fact176 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact44 : T0Space (sp29) :=
  propLogic58 _ _ _ Shared03.fact293 fact43 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact45 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic80 _ _ _ Shared02.fact57 Shared01.fact199 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
private theorem fact46 : TopologyByExample.TDSpace (sp9) :=
  propLogic58 _ _ _ fact45 fact0 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact47 : ¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic81 _ _ _ Shared02.fact51 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
private theorem fact48 : ¬(T1Space (sp9)) :=
  propLogic60 _ _ _ fact47 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact49 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic81 _ _ _ Shared02.fact53 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
private theorem fact50 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic60 _ _ _ fact49 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact51 : ¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic81 _ _ _ Shared02.fact58 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
private theorem fact52 : ¬(T2Space (sp9)) :=
  propLogic60 _ _ _ fact51 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact53 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic59 _ _ _ fact8 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact54 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic59 _ _ _ fact10 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact55 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic59 _ _ _ fact12 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact56 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic59 _ _ _ fact14 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact57 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic59 _ _ _ fact16 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact58 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic59 _ _ _ fact18 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact59 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic59 _ _ _ fact20 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact60 : TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic80 _ _ _ Shared02.fact43 Shared01.fact187 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
private theorem fact61 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic58 _ _ _ fact60 fact22 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact62 : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic80 _ _ _ Shared02.fact37 Shared01.fact181 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
private theorem fact63 : CompactSpace (sp9) :=
  propLogic58 _ _ _ fact62 fact24 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact64 : LocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic80 _ _ _ Shared02.fact42 Shared01.fact186 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
private theorem fact65 : LocallyCompactSpace (sp9) :=
  propLogic58 _ _ _ fact64 fact26 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact66 : PrespectralSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic80 _ _ _ Shared02.fact38 Shared01.fact183 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
private theorem fact67 : PrespectralSpace (sp50) :=
  propLogic1 _ _ _ Shared03.fact50 Shared02.fact166 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact68 : PrespectralSpace (sp9) :=
  propLogic58 _ _ _ fact66 fact67 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact69 : TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := TopologyByExample.DomainTheorySeedValues.eitherOr_coherentSpace
private theorem fact70 : TopologicalSpace.NoetherianSpace (sp50) :=
  propLogic1 _ _ _ Shared03.fact47 Shared02.fact163 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact71 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic4 _ _ fact70 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (sp50)))
private theorem fact72 : TopologyByExample.CoherentSpace (sp9) :=
  propLogic58 _ _ _ fact69 fact71 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact73 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) := TopologyByExample.DomainTheorySeedValues.eitherOr_not_noetherianSpace
private theorem fact74 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic60 _ _ _ fact73 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact75 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic81 _ _ _ Shared02.fact60 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
private theorem fact76 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic60 _ _ _ fact75 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact77 : ¬(Finite (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic5 _ _ fact73 (fun _ ↦ «conditional_rule.finite-implies-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact78 : ¬(Finite (sp9)) :=
  propLogic60 _ _ _ fact77 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact79 : ¬(Countable (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic81 _ _ _ Shared02.fact44 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
private theorem fact80 : ¬(Countable (sp9)) :=
  propLogic60 _ _ _ fact79 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact81 : ¬(FirstCountableTopology (sp9)) :=
  propLogic59 _ _ _ fact37 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact82 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic81 _ _ _ Shared02.fact55 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
private theorem fact83 : ¬(SecondCountableTopology (sp9)) :=
  propLogic60 _ _ _ fact82 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact84 : ¬(BaireSpace (sp9)) :=
  propLogic59 _ _ _ fact41 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact85 : T0Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic80 _ _ _ Shared02.fact48 Shared01.fact196 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
private theorem fact86 : T0Space (sp9) :=
  propLogic58 _ _ _ fact85 fact43 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact87 : TopologyByExample.TDSpace (sp59) :=
  propLogic1 _ _ _ Shared01.fact114 Shared03.fact59 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact88 : TopologyByExample.TDSpace (sp36) :=
  propLogic40 _ _ fact87 («conditional_rule.open-extension-t-d» (X := (sp59)))
private theorem fact89 : ¬(T1Space (sp36)) :=
  have h250 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h250
  have h249 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h250
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h249
  have h252 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h253 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h252
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h253
  have h254 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h252
    let h_uncountable := h253
    exact (inferInstance))
  let : Infinite ℝ := h254
  have h251 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h252
    let h_uncountable := h253
    let h_infinite := h254
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℝ) := h251
  have _h248 : Nonempty (sp59) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (sp59)))
private theorem fact90 : ¬(TopologyByExample.KCSpace (sp36)) :=
  have h259 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h259
  have h258 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h259
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h258
  have h261 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h262 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h261
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h262
  have h263 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h261
    let h_uncountable := h262
    exact (inferInstance))
  let : Infinite ℝ := h263
  have h260 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h261
    let h_uncountable := h262
    let h_infinite := h263
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℝ) := h260
  have _h257 : Nonempty (sp59) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (sp59)))
private theorem fact91 : ¬(T2Space (sp36)) :=
  have h268 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h268
  have h267 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h268
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h267
  have h270 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h271 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h270
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h271
  have h272 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h270
    let h_uncountable := h271
    exact (inferInstance))
  let : Infinite ℝ := h272
  have h269 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h270
    let h_uncountable := h271
    let h_infinite := h272
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℝ) := h269
  have _h266 : Nonempty (sp59) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (sp59)))
private theorem fact92 : TopologyByExample.DSpace (sp59) :=
  propLogic1 _ _ _ Shared01.fact86 Shared03.fact41 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact93 : TopologyByExample.DSpace (sp36) :=
  propLogic40 _ _ fact92 («conditional_rule.open-extension-d-space» (X := (sp59)))
private theorem fact94 : ¬(TopologyByExample.WellFilteredSpace (sp59)) :=
  have h281 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h281
  have _h280 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h281
    exact (inferInstance))
  have h283 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h284 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h283
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h284
  have h285 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h283
    let h_uncountable := h284
    exact (inferInstance))
  let : Infinite ℝ := h285
  have _h282 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h283
    let h_uncountable := h284
    let h_infinite := h285
    exact (inferInstance))
  propLogic51 _ _ _ _ _ Shared01.fact87 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact95 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic43 _ _ fact94 («conditional_rule.open-extension-well-filtered» (X := (sp59)))
private theorem fact96 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  have h291 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h291
  have _h290 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h291
    exact (inferInstance))
  have h293 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h294 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h293
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h294
  have h295 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h293
    let h_uncountable := h294
    exact (inferInstance))
  let : Infinite ℝ := h295
  have _h292 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h293
    let h_uncountable := h294
    let h_infinite := h295
    exact (inferInstance))
  propLogic52 _ _ _ Shared01.fact88 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact97 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic43 _ _ fact96 («conditional_rule.open-extension-sober» (X := (sp59)))
private theorem fact98 : ¬(AlexandrovDiscrete (sp59)) :=
  have h301 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h301
  have _h300 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h301
    exact (inferInstance))
  have h303 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h304 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h303
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h304
  have h305 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h303
    let h_uncountable := h304
    exact (inferInstance))
  let : Infinite ℝ := h305
  have _h302 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h303
    let h_uncountable := h304
    let h_infinite := h305
    exact (inferInstance))
  propLogic52 _ _ _ Shared01.fact84 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact99 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic43 _ _ fact98 («conditional_rule.open-extension-alexandrov» (X := (sp59)))
private theorem fact100 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  have h311 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h311
  have _h310 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h311
    exact (inferInstance))
  have h313 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h314 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h313
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h314
  have h315 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h313
    let h_uncountable := h314
    exact (inferInstance))
  let : Infinite ℝ := h315
  have _h312 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h313
    let h_uncountable := h314
    let h_infinite := h315
    exact (inferInstance))
  propLogic51 _ _ _ _ _ Shared01.fact115 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact101 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic43 _ _ fact100 («conditional_rule.open-extension-scott» (X := (sp59)))
private theorem fact102 : ¬(TopologyByExample.BSpace (sp59)) :=
  have h321 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h321
  have _h320 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h321
    exact (inferInstance))
  have h323 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h324 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h323
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h324
  have h325 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h323
    let h_uncountable := h324
    exact (inferInstance))
  let : Infinite ℝ := h325
  have _h322 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h323
    let h_uncountable := h324
    let h_infinite := h325
    exact (inferInstance))
  propLogic52 _ _ _ Shared01.fact90 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact103 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic43 _ _ fact102 («conditional_rule.open-extension-b-space» (X := (sp59)))
private theorem fact104 : ¬(TopologyByExample.CSpace (sp59)) :=
  have h331 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h331
  have _h330 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h331
    exact (inferInstance))
  have h333 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h334 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h333
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h334
  have h335 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h333
    let h_uncountable := h334
    exact (inferInstance))
  let : Infinite ℝ := h335
  have _h332 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h333
    let h_uncountable := h334
    let h_infinite := h335
    exact (inferInstance))
  propLogic52 _ _ _ Shared01.fact89 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact105 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic43 _ _ fact104 («conditional_rule.open-extension-c-space» (X := (sp59)))
private theorem fact106 : TopologyByExample.CoreCompactSpace (sp59) :=
  propLogic1 _ _ _ Shared01.fact105 Shared03.fact52 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact107 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic40 _ _ fact106 («conditional_rule.open-extension-core-compact» (X := (sp59)))
private theorem fact108 : CompactSpace (sp36) :=
  propLogic45 _ («conditional_rule.open-extension-compact» (X := (sp59)))
private theorem fact109 : LocallyCompactSpace (sp59) :=
  propLogic1 _ _ _ Shared01.fact104 Shared03.fact51 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact110 : LocallyCompactSpace (sp36) :=
  propLogic40 _ _ fact109 («conditional_rule.open-extension-locally-compact» (X := (sp59)))
private theorem fact111 : PrespectralSpace (sp59) :=
  propLogic1 _ _ _ Shared01.fact98 Shared03.fact50 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact112 : PrespectralSpace (sp36) :=
  propLogic40 _ _ fact111 («conditional_rule.open-extension-compact-open-basis» (X := (sp59)))
private theorem fact113 : TopologicalSpace.NoetherianSpace (sp59) :=
  propLogic1 _ _ _ Shared01.fact95 Shared03.fact47 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact114 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic4 _ _ fact113 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (sp59)))
private theorem fact115 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic40 _ _ fact114 («conditional_rule.open-extension-coherent» (X := (sp59)))
private theorem fact116 : TopologicalSpace.NoetherianSpace (sp36) :=
  propLogic40 _ _ fact113 («conditional_rule.open-extension-noetherian» (X := (sp59)))
private theorem fact117 : ¬(ZeroDimensionalSpace (sp36)) :=
  have h363 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h363
  have h362 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h363
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h362
  have h365 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h366 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h365
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h366
  have h367 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h365
    let h_uncountable := h366
    exact (inferInstance))
  let : Infinite ℝ := h367
  have h364 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h365
    let h_uncountable := h366
    let h_infinite := h367
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℝ) := h364
  have _h361 : Nonempty (sp59) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp59)))
private theorem fact118 : ¬(Finite (sp59)) :=
  have h372 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h372
  have _h371 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h372
    exact (inferInstance))
  have h374 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h375 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h374
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h375
  have h376 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h374
    let h_uncountable := h375
    exact (inferInstance))
  let : Infinite ℝ := h376
  have _h373 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h374
    let h_uncountable := h375
    let h_infinite := h376
    exact (inferInstance))
  propLogic52 _ _ _ Shared01.fact110 («conditional_rule.product-finite» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact119 : ¬(Finite (sp36)) :=
  propLogic43 _ _ fact118 («conditional_rule.open-extension-finite» (X := (sp59)))
private theorem fact120 : ¬(Countable (sp59)) :=
  have h382 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h382
  have _h381 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h382
    exact (inferInstance))
  have h384 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h385 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h384
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h385
  have h386 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h384
    let h_uncountable := h385
    exact (inferInstance))
  let : Infinite ℝ := h386
  have _h383 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h384
    let h_uncountable := h385
    let h_infinite := h386
    exact (inferInstance))
  propLogic54 _ _ _ Shared03.fact55 («conditional_rule.product-countable» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact121 : ¬(Countable (sp36)) :=
  propLogic43 _ _ fact120 («conditional_rule.open-extension-countable» (X := (sp59)))
private theorem fact122 : ¬(FirstCountableTopology (sp59)) :=
  have h392 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h392
  have _h391 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h392
    exact (inferInstance))
  propLogic48 _ _ Shared03.fact38 («conditional_rule.product-first-countable-second-factor» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact123 : ¬(FirstCountableTopology (sp36)) :=
  propLogic43 _ _ fact122 («conditional_rule.open-extension-first-countable» (X := (sp59)))
private theorem fact124 : ¬(SecondCountableTopology (sp59)) :=
  have h398 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h398
  have _h397 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h398
    exact (inferInstance))
  propLogic48 _ _ Shared03.fact56 («conditional_rule.product-second-countable-second-factor» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact125 : ¬(SecondCountableTopology (sp36)) :=
  propLogic43 _ _ fact124 («conditional_rule.open-extension-second-countable» (X := (sp59)))
private theorem fact126 : ¬(BaireSpace (sp59)) :=
  have h404 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h404
  have _h403 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h404
    exact (inferInstance))
  have h406 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h407 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h406
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h407
  have h408 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h406
    let h_uncountable := h407
    exact (inferInstance))
  let : Infinite ℝ := h408
  have _h405 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h406
    let h_uncountable := h407
    let h_infinite := h408
    exact (inferInstance))
  propLogic55 _ _ _ _ _ _ _ Shared01.fact94 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact127 : ¬(BaireSpace (sp36)) :=
  propLogic43 _ _ fact126 («conditional_rule.open-extension-baire» (X := (sp59)))
private theorem fact128 : T0Space (sp59) :=
  propLogic1 _ _ _ Shared01.fact116 Shared03.fact61 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact129 : T0Space (sp36) :=
  propLogic40 _ _ fact128 («conditional_rule.open-extension-t0» (X := (sp59)))
private theorem fact130 : T1Space (sp59) :=
  propLogic1 _ _ _ Shared01.fact85 Shared03.fact40 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact131 : ¬(TopologyByExample.KCSpace (sp59)) :=
  have h419 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h419
  have _h418 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h419
    exact (inferInstance))
  have h421 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h422 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h421
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h422
  have h423 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h421
    let h_uncountable := h422
    exact (inferInstance))
  let : Infinite ℝ := h423
  have _h420 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h421
    let h_uncountable := h422
    let h_infinite := h423
    exact (inferInstance))
  propLogic56 _ _ _ Shared01.fact113 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact132 : ¬(T2Space (sp59)) :=
  have h427 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h427
  have _h426 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h427
    exact (inferInstance))
  have h429 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h430 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h429
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h430
  have h431 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h429
    let h_uncountable := h430
    exact (inferInstance))
  let : Infinite ℝ := h431
  have _h428 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h429
    let h_uncountable := h430
    let h_infinite := h431
    exact (inferInstance))
  propLogic52 _ _ _ Shared01.fact117 («conditional_rule.product-t2» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact133 : CompactSpace (sp59) :=
  propLogic1 _ _ _ Shared01.fact97 Shared03.fact49 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact134 : ¬(ZeroDimensionalSpace (sp59)) :=
  have h437 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h437
  have _h436 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h437
    exact (inferInstance))
  have h439 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h440 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h439
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h440
  have h441 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h439
    let h_uncountable := h440
    exact (inferInstance))
  let : Infinite ℝ := h441
  have _h438 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h439
    let h_uncountable := h440
    let h_infinite := h441
    exact (inferInstance))
  propLogic52 _ _ _ Shared01.fact119 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact135 : TopologyByExample.TDSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic22 _ _ _ Shared02.fact263 Shared01.fact21 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact136 : TopologyByExample.TDSpace (sp27) :=
  propLogic58 _ _ _ Shared01.fact143 fact135 («conditional_rule.sum-t-d» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact137 : T1Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic22 _ _ _ Shared02.fact259 Shared01.fact12 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact138 : T1Space (sp27) :=
  propLogic58 _ _ _ Shared01.fact135 fact137 («conditional_rule.sum-t1» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact139 : ¬(TopologyByExample.KCSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h453 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h454 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic50 _ _ _ Shared01.fact16 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact140 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic59 _ _ _ fact139 («conditional_rule.sum-kc-space» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact141 : ¬(T2Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h459 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h460 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic44 _ _ _ Shared01.fact23 («conditional_rule.product-t2» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact142 : ¬(T2Space (sp27)) :=
  propLogic59 _ _ _ fact141 («conditional_rule.sum-t2» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact143 : TopologyByExample.DSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic22 _ _ _ Shared02.fact275 Shared01.fact13 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact144 : TopologyByExample.DSpace (sp27) :=
  propLogic58 _ _ _ Shared01.fact136 fact143 («conditional_rule.sum-d-space» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact145 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h469 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h470 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic42 _ _ _ _ _ Shared01.fact15 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact146 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic59 _ _ _ fact145 («conditional_rule.sum-well-filtered» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact147 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h475 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h476 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic44 _ _ _ Shared01.fact20 («conditional_rule.product-sober» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact148 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic59 _ _ _ fact147 («conditional_rule.sum-sober» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact149 : ¬(AlexandrovDiscrete ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h481 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h482 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic44 _ _ _ Shared01.fact1 («conditional_rule.product-alexandrov» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact150 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic59 _ _ _ fact149 («conditional_rule.sum-alexandrov» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact151 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h487 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h488 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic42 _ _ _ _ _ Shared01.fact18 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact152 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic59 _ _ _ fact151 («conditional_rule.sum-scott» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact153 : ¬(TopologyByExample.BSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h493 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h494 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic44 _ _ _ Shared01.fact3 («conditional_rule.product-b-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact154 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic59 _ _ _ fact153 («conditional_rule.sum-b-space» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact155 : ¬(TopologyByExample.CSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h499 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h500 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic44 _ _ _ Shared01.fact2 («conditional_rule.product-c-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact156 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic59 _ _ _ fact155 («conditional_rule.sum-c-space» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact157 : TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic22 _ _ _ Shared02.fact272 Shared01.fact10 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact158 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic58 _ _ _ Shared01.fact131 fact157 («conditional_rule.sum-core-compact» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact159 : ¬(CompactSpace (sp27)) :=
  propLogic60 _ _ _ Shared01.fact127 («conditional_rule.sum-compact» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact160 : LocallyCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic22 _ _ _ Shared02.fact271 Shared01.fact9 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact161 : LocallyCompactSpace (sp27) :=
  propLogic58 _ _ _ Shared01.fact129 fact160 («conditional_rule.sum-locally-compact» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact162 : PrespectralSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic22 _ _ _ Shared02.fact270 Shared01.fact8 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact163 : PrespectralSpace (sp27) :=
  propLogic58 _ _ _ Shared01.fact130 fact162 («conditional_rule.sum-compact-open-basis» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact164 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h519 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h520 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic47 _ _ _ _ _ Shared02.fact268 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact165 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic59 _ _ _ fact164 («conditional_rule.sum-coherent» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact166 : ¬(TopologicalSpace.NoetherianSpace ℕ) :=
  propLogic10 _ _ Shared01.fact127 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (ℕ)))
private theorem fact167 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic60 _ _ _ fact166 («conditional_rule.sum-noetherian» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact168 : ¬(ZeroDimensionalSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h529 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h530 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic44 _ _ _ Shared01.fact25 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact169 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic59 _ _ _ fact168 («conditional_rule.sum-zero-dimensional» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact170 : ¬(Finite (sp27)) :=
  propLogic60 _ _ _ Shared01.fact126 («conditional_rule.sum-finite» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact171 : Countable ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic22 _ _ _ Shared02.fact274 Shared01.fact11 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact172 : Countable (sp27) :=
  propLogic58 _ _ _ Shared01.fact132 fact171 («conditional_rule.sum-countable» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact173 : ¬(FirstCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h541 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  propLogic48 _ _ Shared01.fact0 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact174 : ¬(FirstCountableTopology (sp27)) :=
  propLogic59 _ _ _ fact173 («conditional_rule.sum-first-countable» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact175 : ¬(SecondCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h546 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  propLogic48 _ _ Shared01.fact19 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact176 : ¬(SecondCountableTopology (sp27)) :=
  propLogic59 _ _ _ fact175 («conditional_rule.sum-second-countable» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact177 : ¬(BaireSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h551 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h552 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic49 _ _ _ _ _ _ _ Shared01.fact4 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact178 : ¬(BaireSpace (sp27)) :=
  propLogic59 _ _ _ fact177 («conditional_rule.sum-baire» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact179 : T0Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic22 _ _ _ Shared02.fact281 Shared01.fact22 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact180 : T0Space (sp27) :=
  propLogic58 _ _ _ Shared01.fact142 fact179 («conditional_rule.sum-t0» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact181 : TopologyByExample.TDSpace (sp53) :=
  propLogic57 _ _ _ Shared01.fact143 Shared01.fact21 («conditional_rule.sum-t-d» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact182 : T1Space (sp53) :=
  propLogic57 _ _ _ Shared01.fact135 Shared01.fact12 («conditional_rule.sum-t1» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact183 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic44 _ _ _ Shared01.fact16 («conditional_rule.sum-kc-space» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact184 : ¬(T2Space (sp53)) :=
  propLogic44 _ _ _ Shared01.fact23 («conditional_rule.sum-t2» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact185 : TopologyByExample.DSpace (sp53) :=
  propLogic57 _ _ _ Shared01.fact136 Shared01.fact13 («conditional_rule.sum-d-space» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact186 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic44 _ _ _ Shared01.fact15 («conditional_rule.sum-well-filtered» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact187 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic44 _ _ _ Shared01.fact20 («conditional_rule.sum-sober» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact188 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic44 _ _ _ Shared01.fact1 («conditional_rule.sum-alexandrov» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact189 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic44 _ _ _ Shared01.fact18 («conditional_rule.sum-scott» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact190 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic44 _ _ _ Shared01.fact3 («conditional_rule.sum-b-space» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact191 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic44 _ _ _ Shared01.fact2 («conditional_rule.sum-c-space» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact192 : TopologyByExample.CoreCompactSpace (sp53) :=
  propLogic57 _ _ _ Shared01.fact131 Shared01.fact10 («conditional_rule.sum-core-compact» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact193 : ¬(CompactSpace (sp53)) :=
  propLogic46 _ _ _ Shared01.fact127 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact194 : LocallyCompactSpace (sp53) :=
  propLogic57 _ _ _ Shared01.fact129 Shared01.fact9 («conditional_rule.sum-locally-compact» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact195 : PrespectralSpace (sp53) :=
  propLogic57 _ _ _ Shared01.fact130 Shared01.fact8 («conditional_rule.sum-compact-open-basis» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact196 : TopologyByExample.KCSpace ℕ :=
  propLogic4 _ _ Shared01.fact134 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℕ)))
private theorem fact197 : TopologyByExample.CoherentSpace ℕ :=
  propLogic4 _ _ fact196 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℕ)))
private theorem fact198 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic57 _ _ _ fact197 Shared01.fact6 («conditional_rule.sum-coherent» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact199 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic46 _ _ _ fact166 («conditional_rule.sum-noetherian» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact200 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic44 _ _ _ Shared01.fact25 («conditional_rule.sum-zero-dimensional» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact201 : ¬(Finite (sp53)) :=
  propLogic44 _ _ _ Shared01.fact14 («conditional_rule.sum-finite» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact202 : Countable (sp53) :=
  propLogic57 _ _ _ Shared01.fact132 Shared01.fact11 («conditional_rule.sum-countable» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact203 : ¬(FirstCountableTopology (sp53)) :=
  propLogic44 _ _ _ Shared01.fact0 («conditional_rule.sum-first-countable» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact204 : ¬(SecondCountableTopology (sp53)) :=
  propLogic44 _ _ _ Shared01.fact19 («conditional_rule.sum-second-countable» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact205 : ¬(BaireSpace (sp53)) :=
  propLogic44 _ _ _ Shared01.fact4 («conditional_rule.sum-baire» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact206 : T0Space (sp53) :=
  propLogic57 _ _ _ Shared01.fact142 Shared01.fact22 («conditional_rule.sum-t0» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact207 : T1Space (OnePoint (ℕ)) :=
  propLogic70 _ _ Shared01.fact135 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
private theorem fact208 : TopologyByExample.TDSpace (OnePoint (ℕ)) :=
  propLogic4 _ _ fact207 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (OnePoint (ℕ))))
private theorem fact209 : TopologyByExample.TDSpace (sp45) :=
  propLogic57 _ _ _ Shared01.fact21 fact208 («conditional_rule.sum-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact210 : T1Space (sp45) :=
  propLogic57 _ _ _ Shared01.fact12 fact207 («conditional_rule.sum-t1» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact211 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic46 _ _ _ Shared01.fact16 («conditional_rule.sum-kc-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact212 : ¬(T2Space (sp45)) :=
  propLogic46 _ _ _ Shared01.fact23 («conditional_rule.sum-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact213 : TopologyByExample.DSpace (OnePoint (ℕ)) :=
  propLogic4 _ _ fact207 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (OnePoint (ℕ))))
private theorem fact214 : TopologyByExample.DSpace (sp45) :=
  propLogic57 _ _ _ Shared01.fact13 fact213 («conditional_rule.sum-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact215 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic46 _ _ _ Shared01.fact15 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact216 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic46 _ _ _ Shared01.fact20 («conditional_rule.sum-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact217 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic46 _ _ _ Shared01.fact1 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact218 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic46 _ _ _ Shared01.fact18 («conditional_rule.sum-scott» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact219 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic46 _ _ _ Shared01.fact3 («conditional_rule.sum-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact220 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic46 _ _ _ Shared01.fact2 («conditional_rule.sum-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact221 : WeaklyLocallyCompactSpace ℕ :=
  propLogic0 _ _ Shared01.fact120 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
private theorem fact222 : RegularSpace (OnePoint (ℕ)) :=
  propLogic82 _ _ _ _ Shared01.fact134 fact221 («conditional_rule.one-point-compactification-regular-iff» (X := (ℕ)))
private theorem fact223 : CompactSpace (OnePoint (ℕ)) :=
  propLogic45 _ («conditional_rule.one-point-compactification-compact» (X := (ℕ)))
private theorem fact224 : WeaklyLocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic0 _ _ fact223 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint (ℕ))))
private theorem fact225 : LocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic1 _ _ _ fact222 fact224 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (OnePoint (ℕ))))
private theorem fact226 : TopologyByExample.CoreCompactSpace (OnePoint (ℕ)) :=
  propLogic4 _ _ fact225 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (OnePoint (ℕ))))
private theorem fact227 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic57 _ _ _ Shared01.fact10 fact226 («conditional_rule.sum-core-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact228 : CompactSpace (sp45) :=
  propLogic57 _ _ _ Shared01.fact7 fact223 («conditional_rule.sum-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact229 : LocallyCompactSpace (sp45) :=
  propLogic57 _ _ _ Shared01.fact9 fact225 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact230 : ZeroDimensionalSpace (OnePoint (ℕ)) :=
  propLogic83 _ _ _ Shared01.fact122 fact221 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (ℕ)))
private theorem fact231 : PrespectralSpace (OnePoint (ℕ)) :=
  propLogic22 _ _ _ fact230 fact225 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (OnePoint (ℕ))))
private theorem fact232 : PrespectralSpace (sp45) :=
  propLogic57 _ _ _ Shared01.fact8 fact231 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact233 : TopologyByExample.CoherentSpace (OnePoint (ℕ)) :=
  propLogic84 _ _ _ _ _ _ _ _ _ _ Shared01.fact134 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℕ)))
private theorem fact234 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic57 _ _ _ Shared01.fact6 fact233 («conditional_rule.sum-coherent» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact235 : TopologyByExample.KCSpace (OnePoint (ℕ)) :=
  propLogic85 _ _ _ _ _ _ _ _ _ _ Shared01.fact134 Shared01.fact137 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℕ)))
private theorem fact236 : ¬(Finite (OnePoint (ℕ))) :=
  propLogic69 _ _ Shared01.fact126 («conditional_rule.one-point-compactification-finite» (X := (ℕ)))
private theorem fact237 : ¬(TopologicalSpace.NoetherianSpace (OnePoint (ℕ))) :=
  propLogic15 _ _ _ fact235 fact236 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (OnePoint (ℕ))))
private theorem fact238 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic44 _ _ _ fact237 («conditional_rule.sum-noetherian» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact239 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic46 _ _ _ Shared01.fact25 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact240 : ¬(Finite (sp45)) :=
  propLogic46 _ _ _ Shared01.fact14 («conditional_rule.sum-finite» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact241 : Countable (OnePoint (ℕ)) :=
  propLogic70 _ _ Shared01.fact132 («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
private theorem fact242 : Countable (sp45) :=
  propLogic57 _ _ _ Shared01.fact11 fact241 («conditional_rule.sum-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact243 : ¬(FirstCountableTopology (sp45)) :=
  propLogic46 _ _ _ Shared01.fact0 («conditional_rule.sum-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact244 : ¬(SecondCountableTopology (sp45)) :=
  propLogic46 _ _ _ Shared01.fact19 («conditional_rule.sum-second-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact245 : ¬(BaireSpace (sp45)) :=
  propLogic46 _ _ _ Shared01.fact4 («conditional_rule.sum-baire» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact246 : T0Space (OnePoint (ℕ)) :=
  propLogic70 _ _ Shared01.fact142 («conditional_rule.one-point-compactification-t0» (X := (ℕ)))
private theorem fact247 : T0Space (sp45) :=
  propLogic57 _ _ _ Shared01.fact22 fact246 («conditional_rule.sum-t0» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact248 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic60 _ _ _ Shared03.fact170 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact249 : ¬(T1Space (sp0)) :=
  propLogic60 _ _ _ Shared03.fact190 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact250 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic60 _ _ _ Shared03.fact188 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact251 : ¬(T2Space (sp0)) :=
  propLogic60 _ _ _ Shared03.fact191 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact252 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have h705 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h706 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h705
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h706
  have _h704 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h705
    let h_nonempty := h706
    exact (inferInstance))
  have _h707 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic52 _ _ _ Shared00.fact37 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact253 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic44 _ _ _ fact252 («conditional_rule.sum-d-space» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact254 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic59 _ _ _ fact253 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact255 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have h715 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h716 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h715
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h716
  have _h714 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h715
    let h_nonempty := h716
    exact (inferInstance))
  have _h717 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic51 _ _ _ _ _ Shared00.fact42 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact256 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic44 _ _ _ fact255 («conditional_rule.sum-well-filtered» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact257 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic59 _ _ _ fact256 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact258 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have h725 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h726 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h725
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h726
  have _h724 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h725
    let h_nonempty := h726
    exact (inferInstance))
  have _h727 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic52 _ _ _ Shared00.fact44 («conditional_rule.product-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact259 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic44 _ _ _ fact258 («conditional_rule.sum-sober» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact260 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic59 _ _ _ fact259 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact261 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic60 _ _ _ Shared03.fact171 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact262 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have h737 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h738 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h737
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h738
  have _h736 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h737
    let h_nonempty := h738
    exact (inferInstance))
  have _h739 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic51 _ _ _ _ _ Shared00.fact39 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact263 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic44 _ _ _ fact262 («conditional_rule.sum-scott» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact264 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic59 _ _ _ fact263 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact265 : TopologyByExample.BSpace (sp47) :=
  propLogic1 _ _ _ Shared03.fact216 Shared02.fact4 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact266 : TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic1 _ _ _ Shared00.fact20 Shared02.fact160 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact267 : TopologyByExample.BSpace (sp5) :=
  propLogic57 _ _ _ fact265 fact266 («conditional_rule.sum-b-space» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact268 : TopologyByExample.BSpace (sp0) :=
  propLogic58 _ _ _ Shared03.fact172 fact267 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact269 : TopologyByExample.CSpace (sp47) :=
  propLogic1 _ _ _ Shared03.fact219 Shared02.fact7 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact270 : TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic1 _ _ _ Shared00.fact22 Shared02.fact162 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact271 : TopologyByExample.CSpace (sp5) :=
  propLogic57 _ _ _ fact269 fact270 («conditional_rule.sum-c-space» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact272 : TopologyByExample.CSpace (sp0) :=
  propLogic58 _ _ _ Shared03.fact173 fact271 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact273 : TopologyByExample.CoreCompactSpace (sp47) :=
  propLogic1 _ _ _ Shared03.fact225 Shared02.fact18 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact274 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic1 _ _ _ Shared00.fact35 Shared02.fact168 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact275 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic57 _ _ _ fact273 fact274 («conditional_rule.sum-core-compact» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact276 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic58 _ _ _ Shared03.fact183 fact275 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact277 : ¬(CompactSpace (sp47)) :=
  have _h770 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have h772 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h772
  have h773 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h772
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h773
  have _h771 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h772
    let h_infinite := h773
    exact (inferInstance))
  propLogic54 _ _ _ Shared02.fact13 («conditional_rule.product-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact278 : ¬(CompactSpace (sp5)) :=
  propLogic46 _ _ _ fact277 («conditional_rule.sum-compact» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact279 : ¬(CompactSpace (sp0)) :=
  propLogic59 _ _ _ fact278 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact280 : LocallyCompactSpace (sp47) :=
  propLogic1 _ _ _ Shared03.fact224 Shared02.fact17 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact281 : LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic1 _ _ _ Shared00.fact34 Shared02.fact167 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact282 : LocallyCompactSpace (sp5) :=
  propLogic57 _ _ _ fact280 fact281 («conditional_rule.sum-locally-compact» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact283 : LocallyCompactSpace (sp0) :=
  propLogic58 _ _ _ Shared03.fact174 fact282 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact284 : PrespectralSpace (sp47) :=
  propLogic1 _ _ _ Shared03.fact222 Shared02.fact14 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact285 : PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic1 _ _ _ Shared00.fact26 Shared02.fact166 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact286 : PrespectralSpace (sp5) :=
  propLogic57 _ _ _ fact284 fact285 («conditional_rule.sum-compact-open-basis» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact287 : PrespectralSpace (sp0) :=
  propLogic58 _ _ _ Shared03.fact182 fact286 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact288 : ¬(TopologyByExample.CoherentSpace (sp47)) :=
  have _h796 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have h798 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h798
  have h799 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h798
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h799
  have _h797 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h798
    let h_infinite := h799
    exact (inferInstance))
  propLogic64 _ _ _ _ _ Shared03.fact220 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact289 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic46 _ _ _ fact288 («conditional_rule.sum-coherent» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact290 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic59 _ _ _ fact289 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact291 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  have _h806 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have h808 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h808
  have h809 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h808
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h809
  have _h807 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h808
    let h_infinite := h809
    exact (inferInstance))
  propLogic54 _ _ _ Shared02.fact23 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact292 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic46 _ _ _ fact291 («conditional_rule.sum-noetherian» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact293 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic59 _ _ _ fact292 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact294 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic60 _ _ _ Shared03.fact193 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact295 : ¬(Finite (sp0)) :=
  propLogic60 _ _ _ Shared03.fact185 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact296 : ¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have h821 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h822 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h821
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h822
  have _h820 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h821
    let h_nonempty := h822
    exact (inferInstance))
  have _h823 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic52 _ _ _ Shared00.fact36 («conditional_rule.product-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact297 : ¬(Countable (sp5)) :=
  propLogic44 _ _ _ fact296 («conditional_rule.sum-countable» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact298 : ¬(Countable (sp0)) :=
  propLogic59 _ _ _ fact297 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact299 : FirstCountableTopology (sp47) :=
  propLogic1 _ _ _ Shared03.fact229 Shared02.fact22 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact300 : FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic1 _ _ _ Shared00.fact41 Shared02.fact172 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact301 : FirstCountableTopology (sp5) :=
  propLogic57 _ _ _ fact299 fact300 («conditional_rule.sum-first-countable» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact302 : FirstCountableTopology (sp0) :=
  propLogic58 _ _ _ Shared03.fact187 fact301 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact303 : ¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have _h838 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic48 _ _ Shared00.fact31 («conditional_rule.product-second-countable-first-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact304 : ¬(SecondCountableTopology (sp5)) :=
  propLogic44 _ _ _ fact303 («conditional_rule.sum-second-countable» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact305 : ¬(SecondCountableTopology (sp0)) :=
  propLogic59 _ _ _ fact304 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact306 : ¬(BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have h846 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h847 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h846
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h847
  have _h845 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h846
    let h_nonempty := h847
    exact (inferInstance))
  have _h848 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic62 _ _ _ _ _ _ _ Shared02.fact161 («conditional_rule.product-baire-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact307 : ¬(BaireSpace (sp5)) :=
  propLogic44 _ _ _ fact306 («conditional_rule.sum-baire» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact308 : ¬(BaireSpace (sp0)) :=
  propLogic59 _ _ _ fact307 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact309 : T0Space (sp47) :=
  propLogic1 _ _ _ Shared03.fact239 Shared02.fact28 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact310 : T0Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic1 _ _ _ Shared00.fact38 Shared02.fact176 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact311 : T0Space (sp5) :=
  propLogic57 _ _ _ fact309 fact310 («conditional_rule.sum-t0» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact312 : T0Space (sp0) :=
  propLogic58 _ _ _ Shared03.fact169 fact311 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact313 : TopologyByExample.TDSpace (sp47) :=
  propLogic1 _ _ _ Shared03.fact240 Shared02.fact29 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact314 : TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic1 _ _ _ Shared00.fact45 Shared02.fact179 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact315 : TopologyByExample.TDSpace (sp5) :=
  propLogic57 _ _ _ fact313 fact314 («conditional_rule.sum-t-d» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact316 : ¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have h869 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h870 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h869
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h870
  have _h868 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h869
    let h_nonempty := h870
    exact (inferInstance))
  have _h871 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic52 _ _ _ Shared00.fact46 («conditional_rule.product-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact317 : ¬(T1Space (sp5)) :=
  propLogic44 _ _ _ fact316 («conditional_rule.sum-t1» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact318 : ¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have h877 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h878 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h877
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h878
  have _h876 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h877
    let h_nonempty := h878
    exact (inferInstance))
  have _h879 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic56 _ _ _ Shared00.fact43 («conditional_rule.product-kc-space-factors» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact319 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic44 _ _ _ fact318 («conditional_rule.sum-kc-space» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact320 : ¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have h885 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h886 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h885
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h886
  have _h884 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h885
    let h_nonempty := h886
    exact (inferInstance))
  have _h887 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic52 _ _ _ Shared00.fact47 («conditional_rule.product-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact321 : ¬(T2Space (sp5)) :=
  propLogic44 _ _ _ fact320 («conditional_rule.sum-t2» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact322 : AlexandrovDiscrete (sp47) :=
  propLogic1 _ _ _ Shared03.fact215 Shared02.fact3 (fun _ _ ↦ «conditional_rule.product-alexandrov.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact323 : AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic1 _ _ _ Shared00.fact19 Shared02.fact159 (fun _ _ ↦ «conditional_rule.product-alexandrov.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact324 : AlexandrovDiscrete (sp5) :=
  propLogic57 _ _ _ fact322 fact323 («conditional_rule.sum-alexandrov» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact325 : ¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have h899 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h900 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h899
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h900
  have _h898 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h899
    let h_nonempty := h900
    exact (inferInstance))
  have _h901 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic52 _ _ _ Shared00.fact48 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact326 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic44 _ _ _ fact325 («conditional_rule.sum-zero-dimensional» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact327 : ¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have h907 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h908 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h907
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h908
  have _h906 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h907
    let h_nonempty := h908
    exact (inferInstance))
  have _h909 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic52 _ _ _ Shared00.fact40 («conditional_rule.product-finite» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact328 : ¬(Finite (sp5)) :=
  propLogic44 _ _ _ fact327 («conditional_rule.sum-finite» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact329 : ¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  have _h914 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h915 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic44 _ _ _ Shared03.fact170 («conditional_rule.product-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact330 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic46 _ _ _ fact329 («conditional_rule.sum-t-d» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact331 : ¬(T1Space (sp1)) :=
  propLogic44 _ _ _ fact316 («conditional_rule.sum-t1» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact332 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic44 _ _ _ fact318 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact333 : ¬(T2Space (sp1)) :=
  propLogic44 _ _ _ fact320 («conditional_rule.sum-t2» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact334 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic44 _ _ _ fact252 («conditional_rule.sum-d-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact335 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic44 _ _ _ fact255 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact336 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic44 _ _ _ fact258 («conditional_rule.sum-sober» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact337 : ¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  have _h932 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h933 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic44 _ _ _ Shared03.fact171 («conditional_rule.product-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact338 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic46 _ _ _ fact337 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact339 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic44 _ _ _ fact262 («conditional_rule.sum-scott» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact340 : TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic22 _ _ _ Shared03.fact216 Shared03.fact172 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact341 : TopologyByExample.BSpace (sp1) :=
  propLogic57 _ _ _ fact340 fact266 («conditional_rule.sum-b-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact342 : TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic22 _ _ _ Shared03.fact219 Shared03.fact173 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact343 : TopologyByExample.CSpace (sp1) :=
  propLogic57 _ _ _ fact342 fact270 («conditional_rule.sum-c-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact344 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic22 _ _ _ Shared03.fact225 Shared03.fact183 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact345 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic57 _ _ _ fact344 fact274 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact346 : CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic22 _ _ _ Shared03.fact221 Shared03.fact181 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact347 : CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic1 _ _ _ Shared00.fact25 Shared02.fact165 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact348 : CompactSpace (sp1) :=
  propLogic57 _ _ _ fact346 fact347 («conditional_rule.sum-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact349 : LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic22 _ _ _ Shared03.fact224 Shared03.fact174 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact350 : LocallyCompactSpace (sp1) :=
  propLogic57 _ _ _ fact349 fact281 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact351 : PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic22 _ _ _ Shared03.fact222 Shared03.fact182 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact352 : PrespectralSpace (sp1) :=
  propLogic57 _ _ _ fact351 fact285 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact353 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  have _h966 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h967 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic47 _ _ _ _ _ Shared03.fact220 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact354 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic46 _ _ _ fact353 («conditional_rule.sum-coherent» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact355 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  have _h972 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h973 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic46 _ _ _ Shared03.fact233 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact356 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic46 _ _ _ fact355 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact357 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic44 _ _ _ fact325 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact358 : ¬(Finite (sp1)) :=
  propLogic44 _ _ _ fact327 («conditional_rule.sum-finite» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact359 : ¬(Countable (sp1)) :=
  propLogic44 _ _ _ fact296 («conditional_rule.sum-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact360 : FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic22 _ _ _ Shared03.fact229 Shared03.fact187 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact361 : FirstCountableTopology (sp1) :=
  propLogic57 _ _ _ fact360 fact300 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact362 : ¬(SecondCountableTopology (sp1)) :=
  propLogic44 _ _ _ fact303 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact363 : ¬(BaireSpace (sp1)) :=
  propLogic44 _ _ _ fact306 («conditional_rule.sum-baire» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact364 : T0Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic22 _ _ _ Shared03.fact239 Shared03.fact169 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact365 : T0Space (sp1) :=
  propLogic57 _ _ _ fact364 fact310 («conditional_rule.sum-t0» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact366 : TopologyByExample.TDSpace (sp12) :=
  propLogic58 _ _ _ Shared03.fact240 fact314 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact367 : ¬(T1Space (sp12)) :=
  propLogic60 _ _ _ Shared03.fact241 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact368 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic60 _ _ _ Shared03.fact231 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact369 : ¬(T2Space (sp12)) :=
  propLogic60 _ _ _ Shared03.fact242 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact370 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic59 _ _ _ fact252 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact371 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic59 _ _ _ fact255 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact372 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic59 _ _ _ fact258 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact373 : AlexandrovDiscrete (sp12) :=
  propLogic58 _ _ _ Shared03.fact215 fact323 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact374 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic59 _ _ _ fact262 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact375 : TopologyByExample.BSpace (sp12) :=
  propLogic58 _ _ _ Shared03.fact216 fact266 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact376 : TopologyByExample.CSpace (sp12) :=
  propLogic58 _ _ _ Shared03.fact219 fact270 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact377 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic58 _ _ _ Shared03.fact225 fact274 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact378 : CompactSpace (sp12) :=
  propLogic58 _ _ _ Shared03.fact221 fact347 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact379 : LocallyCompactSpace (sp12) :=
  propLogic58 _ _ _ Shared03.fact224 fact281 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact380 : PrespectralSpace (sp12) :=
  propLogic58 _ _ _ Shared03.fact222 fact285 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact381 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic60 _ _ _ Shared03.fact220 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact382 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic60 _ _ _ Shared03.fact233 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact383 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic60 _ _ _ Shared03.fact244 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact384 : ¬(Finite (sp12)) :=
  propLogic60 _ _ _ Shared03.fact228 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact385 : ¬(Countable (sp12)) :=
  propLogic59 _ _ _ fact296 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact386 : FirstCountableTopology (sp12) :=
  propLogic58 _ _ _ Shared03.fact229 fact300 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact387 : ¬(SecondCountableTopology (sp12)) :=
  propLogic59 _ _ _ fact303 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact388 : ¬(BaireSpace (sp12)) :=
  propLogic59 _ _ _ fact306 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact389 : T0Space (sp12) :=
  propLogic58 _ _ _ Shared03.fact239 fact310 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact390 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic46 _ _ _ Shared02.fact227 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact391 : ¬(T1Space (sp32)) :=
  propLogic44 _ _ _ Shared00.fact46 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact392 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic44 _ _ _ Shared00.fact43 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact393 : ¬(T2Space (sp32)) :=
  propLogic44 _ _ _ Shared00.fact47 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact394 : ¬(TopologyByExample.DSpace (sp32)) :=
  propLogic44 _ _ _ Shared00.fact37 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact395 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic44 _ _ _ Shared00.fact42 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact396 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic44 _ _ _ Shared00.fact44 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact397 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic46 _ _ _ Shared02.fact210 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact398 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic44 _ _ _ Shared00.fact39 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact399 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic46 _ _ _ Shared02.fact212 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact400 : TopologyByExample.CSpace (sp32) :=
  propLogic57 _ _ _ Shared02.fact214 Shared00.fact22 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact401 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic57 _ _ _ Shared02.fact218 Shared00.fact35 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact402 : ¬(CompactSpace (sp32)) :=
  propLogic46 _ _ _ Shared02.fact216 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact403 : LocallyCompactSpace (sp32) :=
  propLogic57 _ _ _ Shared02.fact217 Shared00.fact34 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact404 : ¬(PrespectralSpace (sp32)) :=
  propLogic46 _ _ _ Shared02.fact211 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact405 : TopologyByExample.CoherentSpace (sp32) :=
  propLogic57 _ _ _ Shared02.fact215 Shared00.fact24 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact406 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic46 _ _ _ Shared02.fact224 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact407 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic44 _ _ _ Shared00.fact48 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact408 : ¬(Finite (sp32)) :=
  propLogic44 _ _ _ Shared00.fact40 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact409 : ¬(Countable (sp32)) :=
  propLogic44 _ _ _ Shared00.fact36 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact410 : FirstCountableTopology (sp32) :=
  propLogic57 _ _ _ Shared02.fact221 Shared00.fact41 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact411 : ¬(SecondCountableTopology (sp32)) :=
  propLogic44 _ _ _ Shared00.fact31 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact412 : ¬(BaireSpace (sp32)) :=
  propLogic46 _ _ _ Shared02.fact213 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact413 : T0Space (sp32) :=
  propLogic57 _ _ _ Shared02.fact207 Shared00.fact38 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact414 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic43 _ _ fact390 («conditional_rule.open-extension-t-d» (X := (sp32)))
private theorem fact415 : ¬(T1Space (sp14)) :=
  have h1094 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h1094
  have _h1093 : Nonempty (sp32) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (sp32)))
private theorem fact416 : ¬(TopologyByExample.KCSpace (sp14)) :=
  have h1098 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h1098
  have _h1097 : Nonempty (sp32) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (sp32)))
private theorem fact417 : ¬(T2Space (sp14)) :=
  have h1102 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h1102
  have _h1101 : Nonempty (sp32) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (sp32)))
private theorem fact418 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic43 _ _ fact394 («conditional_rule.open-extension-d-space» (X := (sp32)))
private theorem fact419 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic43 _ _ fact395 («conditional_rule.open-extension-well-filtered» (X := (sp32)))
private theorem fact420 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic43 _ _ fact396 («conditional_rule.open-extension-sober» (X := (sp32)))
private theorem fact421 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic43 _ _ fact397 («conditional_rule.open-extension-alexandrov» (X := (sp32)))
private theorem fact422 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic43 _ _ fact398 («conditional_rule.open-extension-scott» (X := (sp32)))
private theorem fact423 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic43 _ _ fact399 («conditional_rule.open-extension-b-space» (X := (sp32)))
private theorem fact424 : TopologyByExample.CSpace (sp14) :=
  propLogic40 _ _ fact400 («conditional_rule.open-extension-c-space» (X := (sp32)))
private theorem fact425 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic40 _ _ fact401 («conditional_rule.open-extension-core-compact» (X := (sp32)))
private theorem fact426 : CompactSpace (sp14) :=
  propLogic45 _ («conditional_rule.open-extension-compact» (X := (sp32)))
private theorem fact427 : LocallyCompactSpace (sp14) :=
  propLogic40 _ _ fact403 («conditional_rule.open-extension-locally-compact» (X := (sp32)))
private theorem fact428 : ¬(PrespectralSpace (sp14)) :=
  propLogic43 _ _ fact404 («conditional_rule.open-extension-compact-open-basis» (X := (sp32)))
private theorem fact429 : TopologyByExample.CoherentSpace (sp14) :=
  propLogic40 _ _ fact405 («conditional_rule.open-extension-coherent» (X := (sp32)))
private theorem fact430 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic43 _ _ fact406 («conditional_rule.open-extension-noetherian» (X := (sp32)))
private theorem fact431 : ¬(ZeroDimensionalSpace (sp14)) :=
  have h1132 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h1132
  have _h1131 : Nonempty (sp32) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp32)))
private theorem fact432 : ¬(Finite (sp14)) :=
  propLogic43 _ _ fact408 («conditional_rule.open-extension-finite» (X := (sp32)))
private theorem fact433 : ¬(Countable (sp14)) :=
  propLogic43 _ _ fact409 («conditional_rule.open-extension-countable» (X := (sp32)))
private theorem fact434 : FirstCountableTopology (sp14) :=
  propLogic40 _ _ fact410 («conditional_rule.open-extension-first-countable» (X := (sp32)))
private theorem fact435 : ¬(SecondCountableTopology (sp14)) :=
  propLogic43 _ _ fact411 («conditional_rule.open-extension-second-countable» (X := (sp32)))
private theorem fact436 : ¬(BaireSpace (sp14)) :=
  propLogic43 _ _ fact412 («conditional_rule.open-extension-baire» (X := (sp32)))
private theorem fact437 : T0Space (sp14) :=
  propLogic40 _ _ fact413 («conditional_rule.open-extension-t0» (X := (sp32)))
private theorem fact438 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic46 _ _ _ Shared03.fact170 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact439 : ¬(T1Space (sp4)) :=
  propLogic46 _ _ _ Shared03.fact190 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact440 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic46 _ _ _ Shared03.fact188 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact441 : ¬(T2Space (sp4)) :=
  propLogic46 _ _ _ Shared03.fact191 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact442 : ¬(TopologyByExample.DSpace (sp16)) :=
  propLogic59 _ _ _ fact252 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact443 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic44 _ _ _ fact442 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact444 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic59 _ _ _ fact255 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact445 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic44 _ _ _ fact444 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact446 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic59 _ _ _ fact258 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact447 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic44 _ _ _ fact446 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact448 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic46 _ _ _ Shared03.fact171 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact449 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic59 _ _ _ fact262 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact450 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic44 _ _ _ fact449 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact451 : TopologyByExample.BSpace (sp16) :=
  propLogic58 _ _ _ Shared02.fact4 fact266 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact452 : TopologyByExample.BSpace (sp4) :=
  propLogic57 _ _ _ Shared03.fact172 fact451 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact453 : TopologyByExample.CSpace (sp16) :=
  propLogic58 _ _ _ Shared02.fact7 fact270 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact454 : TopologyByExample.CSpace (sp4) :=
  propLogic57 _ _ _ Shared03.fact173 fact453 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact455 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic58 _ _ _ Shared02.fact18 fact274 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact456 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic57 _ _ _ Shared03.fact183 fact455 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact457 : ¬(CompactSpace (sp16)) :=
  propLogic60 _ _ _ Shared02.fact13 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact458 : ¬(CompactSpace (sp4)) :=
  propLogic44 _ _ _ fact457 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact459 : LocallyCompactSpace (sp16) :=
  propLogic58 _ _ _ Shared02.fact17 fact281 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact460 : LocallyCompactSpace (sp4) :=
  propLogic57 _ _ _ Shared03.fact174 fact459 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact461 : PrespectralSpace (sp16) :=
  propLogic58 _ _ _ Shared02.fact14 fact285 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact462 : PrespectralSpace (sp4) :=
  propLogic57 _ _ _ Shared03.fact182 fact461 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact463 : TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic1 _ _ _ Shared00.fact23 Shared02.fact163 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact464 : TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic4 _ _ fact463 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact465 : TopologyByExample.CoherentSpace (sp16) :=
  propLogic58 _ _ _ Shared02.fact11 fact464 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact466 : TopologyByExample.CoherentSpace (sp4) :=
  propLogic57 _ _ _ Shared03.fact180 fact465 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact467 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic60 _ _ _ Shared02.fact23 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact468 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic44 _ _ _ fact467 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact469 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic46 _ _ _ Shared03.fact193 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact470 : ¬(Finite (sp4)) :=
  propLogic46 _ _ _ Shared03.fact185 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact471 : ¬(Countable (sp16)) :=
  propLogic60 _ _ _ Shared02.fact19 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact472 : ¬(Countable (sp4)) :=
  propLogic44 _ _ _ fact471 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact473 : FirstCountableTopology (sp16) :=
  propLogic58 _ _ _ Shared02.fact22 fact300 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact474 : FirstCountableTopology (sp4) :=
  propLogic57 _ _ _ Shared03.fact187 fact473 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact475 : ¬(SecondCountableTopology (sp16)) :=
  propLogic60 _ _ _ Shared02.fact26 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact476 : ¬(SecondCountableTopology (sp4)) :=
  propLogic44 _ _ _ fact475 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact477 : ¬(BaireSpace (sp16)) :=
  propLogic59 _ _ _ fact306 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact478 : ¬(BaireSpace (sp4)) :=
  propLogic44 _ _ _ fact477 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact479 : T0Space (sp16) :=
  propLogic58 _ _ _ Shared02.fact28 fact310 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact480 : T0Space (sp4) :=
  propLogic57 _ _ _ Shared03.fact169 fact479 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact481 : TopologyByExample.TDSpace (sp16) :=
  propLogic58 _ _ _ Shared02.fact29 fact314 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact482 : ¬(T1Space (sp16)) :=
  propLogic59 _ _ _ fact316 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact483 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic59 _ _ _ fact318 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact484 : ¬(T2Space (sp16)) :=
  propLogic59 _ _ _ fact320 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact485 : AlexandrovDiscrete (sp16) :=
  propLogic58 _ _ _ Shared02.fact3 fact323 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact486 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic59 _ _ _ fact325 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact487 : ¬(Finite (sp16)) :=
  propLogic60 _ _ _ Shared02.fact12 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact488 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic46 _ _ _ Shared03.fact170 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact489 : ¬(T1Space (sp25)) :=
  propLogic46 _ _ _ Shared03.fact190 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact490 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic46 _ _ _ Shared03.fact188 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact491 : ¬(T2Space (sp25)) :=
  propLogic46 _ _ _ Shared03.fact191 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact492 : ¬(TopologyByExample.DSpace (sp48)) :=
  propLogic44 _ _ _ Shared02.fact170 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact493 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic44 _ _ _ fact492 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact494 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic44 _ _ _ Shared02.fact177 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact495 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic44 _ _ _ fact494 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact496 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic44 _ _ _ Shared02.fact178 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact497 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic44 _ _ _ fact496 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact498 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic46 _ _ _ Shared03.fact171 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact499 : TopologyByExample.ScottTopologySpace (sp48) :=
  propLogic57 _ _ _ Shared02.fact25 Shared02.fact174 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact500 : TopologyByExample.ScottTopologySpace (sp25) :=
  propLogic57 _ _ _ Shared03.fact189 fact499 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact501 : TopologyByExample.BSpace (sp48) :=
  propLogic57 _ _ _ Shared02.fact4 Shared02.fact160 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact502 : TopologyByExample.BSpace (sp25) :=
  propLogic57 _ _ _ Shared03.fact172 fact501 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact503 : TopologyByExample.CSpace (sp48) :=
  propLogic57 _ _ _ Shared02.fact7 Shared02.fact162 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact504 : TopologyByExample.CSpace (sp25) :=
  propLogic57 _ _ _ Shared03.fact173 fact503 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact505 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic57 _ _ _ Shared02.fact18 Shared02.fact168 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact506 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic57 _ _ _ Shared03.fact183 fact505 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact507 : ¬(CompactSpace (sp48)) :=
  propLogic46 _ _ _ Shared02.fact13 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact508 : ¬(CompactSpace (sp25)) :=
  propLogic44 _ _ _ fact507 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact509 : LocallyCompactSpace (sp48) :=
  propLogic57 _ _ _ Shared02.fact17 Shared02.fact167 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact510 : LocallyCompactSpace (sp25) :=
  propLogic57 _ _ _ Shared03.fact174 fact509 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact511 : PrespectralSpace (sp48) :=
  propLogic57 _ _ _ Shared02.fact14 Shared02.fact166 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact512 : PrespectralSpace (sp25) :=
  propLogic57 _ _ _ Shared03.fact182 fact511 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact513 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic57 _ _ _ Shared02.fact11 Shared02.fact164 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact514 : TopologyByExample.CoherentSpace (sp25) :=
  propLogic57 _ _ _ Shared03.fact180 fact513 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact515 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic46 _ _ _ Shared02.fact23 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact516 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic44 _ _ _ fact515 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact517 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic46 _ _ _ Shared03.fact193 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact518 : ¬(Finite (sp25)) :=
  propLogic46 _ _ _ Shared03.fact185 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact519 : ¬(Countable (sp48)) :=
  propLogic46 _ _ _ Shared02.fact19 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact520 : ¬(Countable (sp25)) :=
  propLogic44 _ _ _ fact519 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact521 : FirstCountableTopology (sp48) :=
  propLogic57 _ _ _ Shared02.fact22 Shared02.fact172 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact522 : FirstCountableTopology (sp25) :=
  propLogic57 _ _ _ Shared03.fact187 fact521 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact523 : ¬(SecondCountableTopology (sp48)) :=
  propLogic46 _ _ _ Shared02.fact26 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact524 : ¬(SecondCountableTopology (sp25)) :=
  propLogic44 _ _ _ fact523 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact525 : ¬(BaireSpace (sp48)) :=
  propLogic44 _ _ _ Shared02.fact161 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact526 : ¬(BaireSpace (sp25)) :=
  propLogic44 _ _ _ fact525 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact527 : T0Space (sp48) :=
  propLogic57 _ _ _ Shared02.fact28 Shared02.fact176 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact528 : T0Space (sp25) :=
  propLogic57 _ _ _ Shared03.fact169 fact527 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact529 : TopologyByExample.TDSpace (sp48) :=
  propLogic57 _ _ _ Shared02.fact29 Shared02.fact179 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact530 : ¬(T1Space (sp48)) :=
  propLogic44 _ _ _ Shared02.fact180 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact531 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic44 _ _ _ Shared02.fact173 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact532 : ¬(T2Space (sp48)) :=
  propLogic44 _ _ _ Shared02.fact181 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact533 : AlexandrovDiscrete (sp48) :=
  propLogic57 _ _ _ Shared02.fact3 Shared02.fact159 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact534 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic44 _ _ _ Shared02.fact183 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact535 : ¬(Finite (sp48)) :=
  propLogic46 _ _ _ Shared02.fact12 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact536 : TopologyByExample.TDSpace (sp57) :=
  propLogic22 _ _ _ Shared01.fact143 Shared03.fact35 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact537 : TopologyByExample.TDSpace (sp40) :=
  propLogic57 _ _ _ Shared01.fact114 fact536 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact538 : T1Space (sp57) :=
  propLogic22 _ _ _ Shared01.fact135 Shared03.fact13 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact539 : T1Space (sp40) :=
  propLogic57 _ _ _ Shared01.fact85 fact538 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact540 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic46 _ _ _ Shared01.fact113 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact541 : ¬(T2Space (sp40)) :=
  propLogic46 _ _ _ Shared01.fact117 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact542 : TopologyByExample.DSpace (sp57) :=
  propLogic22 _ _ _ Shared01.fact136 Shared03.fact28 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact543 : TopologyByExample.DSpace (sp40) :=
  propLogic57 _ _ _ Shared01.fact86 fact542 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact544 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic46 _ _ _ Shared01.fact87 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact545 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic46 _ _ _ Shared01.fact88 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact546 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic46 _ _ _ Shared01.fact84 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact547 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic46 _ _ _ Shared01.fact115 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact548 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic46 _ _ _ Shared01.fact90 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact549 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic46 _ _ _ Shared01.fact89 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact550 : TopologyByExample.CoreCompactSpace (sp57) :=
  propLogic22 _ _ _ Shared01.fact131 Shared03.fact26 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact551 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic57 _ _ _ Shared01.fact105 fact550 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact552 : ¬(CompactSpace (sp57)) :=
  have h1377 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1377
  have _h1376 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1377
    exact (inferInstance))
  have _h1378 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic46 _ _ _ Shared01.fact127 («conditional_rule.product-compact» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact553 : ¬(CompactSpace (sp40)) :=
  propLogic44 _ _ _ fact552 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact554 : LocallyCompactSpace (sp57) :=
  propLogic22 _ _ _ Shared01.fact129 Shared03.fact20 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact555 : LocallyCompactSpace (sp40) :=
  propLogic57 _ _ _ Shared01.fact104 fact554 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact556 : PrespectralSpace (sp57) :=
  propLogic22 _ _ _ Shared01.fact130 Shared03.fact19 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact557 : PrespectralSpace (sp40) :=
  propLogic57 _ _ _ Shared01.fact98 fact556 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact558 : ¬(TopologyByExample.CoherentSpace (sp57)) :=
  have h1392 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1392
  have _h1391 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1392
    exact (inferInstance))
  have _h1393 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic76 _ _ _ _ _ Shared03.fact24 («conditional_rule.product-coherent-transfers» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact559 : ¬(TopologyByExample.CoherentSpace (sp40)) :=
  propLogic44 _ _ _ fact558 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact560 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  have h1399 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1399
  have _h1398 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1399
    exact (inferInstance))
  have _h1400 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic44 _ _ _ Shared03.fact33 («conditional_rule.product-noetherian» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact561 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic44 _ _ _ fact560 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact562 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic46 _ _ _ Shared01.fact119 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact563 : ¬(Finite (sp40)) :=
  propLogic46 _ _ _ Shared01.fact110 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact564 : ¬(Countable (sp57)) :=
  have h1410 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1410
  have _h1409 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1410
    exact (inferInstance))
  have _h1411 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic44 _ _ _ Shared03.fact27 («conditional_rule.product-countable» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact565 : ¬(Countable (sp40)) :=
  propLogic44 _ _ _ fact564 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact566 : FirstCountableTopology (sp57) :=
  propLogic22 _ _ _ Shared01.fact137 Shared03.fact31 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact567 : FirstCountableTopology (sp40) :=
  propLogic57 _ _ _ Shared01.fact112 fact566 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact568 : SecondCountableTopology (sp57) :=
  propLogic22 _ _ _ Shared01.fact140 Shared03.fact30 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact569 : SecondCountableTopology (sp40) :=
  propLogic57 _ _ _ Shared01.fact111 fact568 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact570 : ¬(BaireSpace (sp40)) :=
  propLogic46 _ _ _ Shared01.fact94 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact571 : T0Space (sp57) :=
  propLogic22 _ _ _ Shared01.fact142 Shared03.fact36 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact572 : T0Space (sp40) :=
  propLogic57 _ _ _ Shared01.fact116 fact571 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact573 : TopologyByExample.TDSpace (sp60) :=
  propLogic57 _ _ _ Shared01.fact143 Shared02.fact263 («conditional_rule.sum-t-d» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact574 : TopologyByExample.TDSpace (sp42) :=
  propLogic57 _ _ _ Shared01.fact114 fact573 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact575 : T1Space (sp60) :=
  propLogic57 _ _ _ Shared01.fact135 Shared02.fact259 («conditional_rule.sum-t1» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact576 : T1Space (sp42) :=
  propLogic57 _ _ _ Shared01.fact85 fact575 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact577 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic46 _ _ _ Shared01.fact113 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact578 : ¬(T2Space (sp42)) :=
  propLogic46 _ _ _ Shared01.fact117 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact579 : TopologyByExample.DSpace (sp60) :=
  propLogic57 _ _ _ Shared01.fact136 Shared02.fact275 («conditional_rule.sum-d-space» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact580 : TopologyByExample.DSpace (sp42) :=
  propLogic57 _ _ _ Shared01.fact86 fact579 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact581 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic46 _ _ _ Shared01.fact87 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact582 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic46 _ _ _ Shared01.fact88 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact583 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic46 _ _ _ Shared01.fact84 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact584 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic46 _ _ _ Shared01.fact115 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact585 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic46 _ _ _ Shared01.fact90 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact586 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic46 _ _ _ Shared01.fact89 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact587 : TopologyByExample.CoreCompactSpace (sp60) :=
  propLogic57 _ _ _ Shared01.fact131 Shared02.fact272 («conditional_rule.sum-core-compact» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact588 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic57 _ _ _ Shared01.fact105 fact587 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact589 : ¬(CompactSpace (sp60)) :=
  propLogic46 _ _ _ Shared01.fact127 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact590 : ¬(CompactSpace (sp42)) :=
  propLogic44 _ _ _ fact589 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact591 : LocallyCompactSpace (sp60) :=
  propLogic57 _ _ _ Shared01.fact129 Shared02.fact271 («conditional_rule.sum-locally-compact» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact592 : LocallyCompactSpace (sp42) :=
  propLogic57 _ _ _ Shared01.fact104 fact591 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact593 : PrespectralSpace (sp60) :=
  propLogic57 _ _ _ Shared01.fact130 Shared02.fact270 («conditional_rule.sum-compact-open-basis» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact594 : PrespectralSpace (sp42) :=
  propLogic57 _ _ _ Shared01.fact98 fact593 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact595 : ¬(TopologyByExample.CoherentSpace (sp60)) :=
  propLogic44 _ _ _ Shared02.fact268 («conditional_rule.sum-coherent» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact596 : ¬(TopologyByExample.CoherentSpace (sp42)) :=
  propLogic44 _ _ _ fact595 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact597 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic46 _ _ _ fact166 («conditional_rule.sum-noetherian» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact598 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic44 _ _ _ fact597 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact599 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic46 _ _ _ Shared01.fact119 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact600 : ¬(Finite (sp42)) :=
  propLogic46 _ _ _ Shared01.fact110 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact601 : Countable (sp60) :=
  propLogic57 _ _ _ Shared01.fact132 Shared02.fact274 («conditional_rule.sum-countable» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact602 : Countable (sp42) :=
  propLogic57 _ _ _ Shared01.fact91 fact601 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact603 : FirstCountableTopology (sp60) :=
  propLogic57 _ _ _ Shared01.fact137 Shared02.fact276 («conditional_rule.sum-first-countable» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact604 : FirstCountableTopology (sp42) :=
  propLogic57 _ _ _ Shared01.fact112 fact603 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact605 : SecondCountableTopology (sp60) :=
  propLogic57 _ _ _ Shared01.fact140 Shared02.fact273 («conditional_rule.sum-second-countable» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact606 : SecondCountableTopology (sp42) :=
  propLogic57 _ _ _ Shared01.fact111 fact605 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact607 : ¬(BaireSpace (sp42)) :=
  propLogic46 _ _ _ Shared01.fact94 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact608 : T0Space (sp60) :=
  propLogic57 _ _ _ Shared01.fact142 Shared02.fact281 («conditional_rule.sum-t0» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact609 : T0Space (sp42) :=
  propLogic57 _ _ _ Shared01.fact116 fact608 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact610 : TopologyByExample.TDSpace (sp63) :=
  propLogic61 _ _ _ Shared01.fact114 Shared01.fact143 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact611 : T1Space (sp63) :=
  propLogic61 _ _ _ Shared01.fact85 Shared01.fact135 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact612 : ¬(TopologyByExample.KCSpace (sp63)) :=
  propLogic52 _ _ _ Shared01.fact113 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact613 : ¬(T2Space (sp63)) :=
  propLogic52 _ _ _ Shared01.fact117 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact614 : TopologyByExample.DSpace (sp63) :=
  propLogic61 _ _ _ Shared01.fact86 Shared01.fact136 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact615 : ¬(TopologyByExample.WellFilteredSpace (sp63)) :=
  propLogic52 _ _ _ Shared01.fact87 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact616 : ¬(TopologyByExample.SoberSpace (sp63)) :=
  propLogic52 _ _ _ Shared01.fact88 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact617 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic52 _ _ _ Shared01.fact84 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact618 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic52 _ _ _ Shared01.fact115 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact619 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic52 _ _ _ Shared01.fact90 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact620 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic52 _ _ _ Shared01.fact89 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact621 : TopologyByExample.CoreCompactSpace (sp63) :=
  propLogic61 _ _ _ Shared01.fact105 Shared01.fact131 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact622 : ¬(CompactSpace (sp63)) :=
  propLogic54 _ _ _ Shared01.fact127 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact623 : LocallyCompactSpace (sp63) :=
  propLogic61 _ _ _ Shared01.fact104 Shared01.fact129 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact624 : PrespectralSpace (sp63) :=
  propLogic61 _ _ _ Shared01.fact98 Shared01.fact130 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact625 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic61 _ _ _ Shared01.fact96 fact197 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact626 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic54 _ _ _ fact166 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact627 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic52 _ _ _ Shared01.fact119 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact628 : ¬(Finite (sp63)) :=
  propLogic52 _ _ _ Shared01.fact110 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact629 : Countable (sp63) :=
  propLogic61 _ _ _ Shared01.fact91 Shared01.fact132 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact630 : FirstCountableTopology (sp63) :=
  propLogic61 _ _ _ Shared01.fact112 Shared01.fact137 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact631 : SecondCountableTopology (sp63) :=
  propLogic61 _ _ _ Shared01.fact111 Shared01.fact140 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact632 : ¬(BaireSpace (sp63)) :=
  propLogic52 _ _ _ Shared01.fact94 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact633 : T0Space (sp63) :=
  propLogic61 _ _ _ Shared01.fact116 Shared01.fact142 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact634 : TopologyByExample.TDSpace (sp62) :=
  propLogic61 _ _ _ Shared01.fact114 fact208 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact635 : T1Space (sp62) :=
  propLogic61 _ _ _ Shared01.fact85 fact207 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact636 : ¬(TopologyByExample.KCSpace (sp62)) :=
  propLogic52 _ _ _ Shared01.fact113 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact637 : ¬(T2Space (sp62)) :=
  propLogic52 _ _ _ Shared01.fact117 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact638 : TopologyByExample.DSpace (sp62) :=
  propLogic61 _ _ _ Shared01.fact86 fact213 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact639 : ¬(TopologyByExample.WellFilteredSpace (sp62)) :=
  propLogic52 _ _ _ Shared01.fact87 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact640 : ¬(TopologyByExample.SoberSpace (sp62)) :=
  propLogic52 _ _ _ Shared01.fact88 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact641 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic52 _ _ _ Shared01.fact84 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact642 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic52 _ _ _ Shared01.fact115 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact643 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic52 _ _ _ Shared01.fact90 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact644 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic52 _ _ _ Shared01.fact89 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact645 : TopologyByExample.CoreCompactSpace (sp62) :=
  propLogic61 _ _ _ Shared01.fact105 fact226 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact646 : CompactSpace (sp62) :=
  propLogic61 _ _ _ Shared01.fact97 fact223 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact647 : LocallyCompactSpace (sp62) :=
  propLogic61 _ _ _ Shared01.fact104 fact225 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact648 : PrespectralSpace (sp62) :=
  propLogic61 _ _ _ Shared01.fact98 fact231 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact649 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic61 _ _ _ Shared01.fact96 fact233 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact650 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic54 _ _ _ fact237 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact651 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic52 _ _ _ Shared01.fact119 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact652 : ¬(Finite (sp62)) :=
  propLogic52 _ _ _ Shared01.fact110 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact653 : Countable (sp62) :=
  propLogic61 _ _ _ Shared01.fact91 fact241 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact654 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1593 : (((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder))) := by
      clear * - 
      let X : Type _ := ℕ
      exact («conditional_rule.one-point-compactification-countable-discrete-linearly-orderable» (X := X) : ((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder)))
    have h1592 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := propLogic86 (Countable ℕ) (DiscreteTopology ℕ) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) Shared01.fact132 Shared01.fact120 h1593
    exact h1592
private theorem fact655 : ∀ S : Set (Set ℕ), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic4 _ _ Shared01.fact139 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (ℕ)))
private theorem fact656 : ∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic70 _ _ fact655 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact657 : FirstCountableTopology (OnePoint (ℕ)) := by
  first
  | infer_instance
  |
    have h1598 : (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) → (∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology (OnePoint (ℕ))) := by
      clear * - 
      let X : Type _ := OnePoint (ℕ)
      intro h1 h2
      first
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology (OnePoint (ℕ)))
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology (OnePoint (ℕ)))
    have h1591 : FirstCountableTopology (OnePoint (ℕ)) := propLogic9 (∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology (OnePoint (ℕ))) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) fact654 fact656 h1598
    exact h1591
private theorem fact658 : FirstCountableTopology (sp62) :=
  propLogic61 _ _ _ Shared01.fact112 fact657 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact659 : SecondCountableTopology (OnePoint (ℕ)) :=
  propLogic17 _ _ _ fact241 fact657 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (OnePoint (ℕ))))
private theorem fact660 : SecondCountableTopology (sp62) :=
  propLogic61 _ _ _ Shared01.fact111 fact659 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact661 : ¬(BaireSpace (sp62)) :=
  propLogic52 _ _ _ Shared01.fact94 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact662 : T0Space (sp62) :=
  propLogic61 _ _ _ Shared01.fact116 fact246 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact663 : ¬(TopologyByExample.TDSpace (sp49)) :=
  have h1610 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1610
  have _h1609 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1610
    exact (inferInstance))
  have _h1611 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact170 («conditional_rule.product-t-d» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact664 : ¬(T1Space (sp49)) :=
  have h1615 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1615
  have _h1614 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1615
    exact (inferInstance))
  have _h1616 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact190 («conditional_rule.product-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact665 : ¬(TopologyByExample.KCSpace (sp49)) :=
  have h1620 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1620
  have _h1619 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1620
    exact (inferInstance))
  have _h1621 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic56 _ _ _ Shared01.fact113 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact666 : ¬(T2Space (sp49)) :=
  have h1625 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1625
  have _h1624 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1625
    exact (inferInstance))
  have _h1626 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic52 _ _ _ Shared01.fact117 («conditional_rule.product-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact667 : TopologyByExample.DSpace (sp49) :=
  propLogic1 _ _ _ Shared01.fact86 Shared03.fact175 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact668 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  have h1632 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1632
  have _h1631 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1632
    exact (inferInstance))
  have _h1633 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic51 _ _ _ _ _ Shared01.fact87 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact669 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  have h1637 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1637
  have _h1636 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1637
    exact (inferInstance))
  have _h1638 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic52 _ _ _ Shared01.fact88 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact670 : ¬(AlexandrovDiscrete (sp49)) :=
  have h1642 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1642
  have _h1641 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1642
    exact (inferInstance))
  have _h1643 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic52 _ _ _ Shared01.fact84 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact671 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  have h1647 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1647
  have _h1646 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1647
    exact (inferInstance))
  have _h1648 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic51 _ _ _ _ _ Shared01.fact115 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact672 : ¬(TopologyByExample.BSpace (sp49)) :=
  have h1652 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1652
  have _h1651 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1652
    exact (inferInstance))
  have _h1653 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic52 _ _ _ Shared01.fact90 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact673 : ¬(TopologyByExample.CSpace (sp49)) :=
  have h1657 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1657
  have _h1656 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1657
    exact (inferInstance))
  have _h1658 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic52 _ _ _ Shared01.fact89 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact674 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic1 _ _ _ Shared01.fact105 Shared03.fact183 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact675 : CompactSpace (sp49) :=
  propLogic1 _ _ _ Shared01.fact97 Shared03.fact181 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact676 : LocallyCompactSpace (sp49) :=
  propLogic1 _ _ _ Shared01.fact104 Shared03.fact174 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact677 : PrespectralSpace (sp49) :=
  propLogic1 _ _ _ Shared01.fact98 Shared03.fact182 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact678 : TopologicalSpace.NoetherianSpace (sp49) :=
  propLogic1 _ _ _ Shared01.fact95 Shared03.fact179 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact679 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic4 _ _ fact678 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (sp49)))
private theorem fact680 : ¬(ZeroDimensionalSpace (sp49)) :=
  have h1674 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1674
  have _h1673 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1674
    exact (inferInstance))
  have _h1675 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic52 _ _ _ Shared01.fact119 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact681 : ¬(Finite (sp49)) :=
  have h1679 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1679
  have _h1678 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1679
    exact (inferInstance))
  have _h1680 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic52 _ _ _ Shared01.fact110 («conditional_rule.product-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact682 : Countable (sp49) :=
  propLogic1 _ _ _ Shared01.fact91 Shared03.fact184 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact683 : FirstCountableTopology (sp49) :=
  propLogic1 _ _ _ Shared01.fact112 Shared03.fact187 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact684 : SecondCountableTopology (sp49) :=
  propLogic1 _ _ _ Shared01.fact111 Shared03.fact186 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact685 : ¬(BaireSpace (sp49)) :=
  have h1690 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1690
  have _h1689 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1690
    exact (inferInstance))
  have _h1691 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic55 _ _ _ _ _ _ _ Shared01.fact94 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact686 : T0Space (sp49) :=
  propLogic1 _ _ _ Shared01.fact116 Shared03.fact169 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact687 : TopologyByExample.TDSpace (sp54) :=
  propLogic40 _ _ Shared01.fact114 («conditional_rule.open-extension-t-d» (X := (CofiniteTopology ℕ)))
private theorem fact688 : ¬(T1Space (sp54)) :=
  have h1699 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1699
  have _h1698 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1699
    exact (inferInstance))
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (CofiniteTopology ℕ)))
private theorem fact689 : ¬(TopologyByExample.KCSpace (sp54)) :=
  have h1703 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1703
  have _h1702 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1703
    exact (inferInstance))
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (CofiniteTopology ℕ)))
private theorem fact690 : ¬(T2Space (sp54)) :=
  have h1707 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1707
  have _h1706 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1707
    exact (inferInstance))
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (CofiniteTopology ℕ)))
private theorem fact691 : TopologyByExample.DSpace (sp54) :=
  propLogic40 _ _ Shared01.fact86 («conditional_rule.open-extension-d-space» (X := (CofiniteTopology ℕ)))
private theorem fact692 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic43 _ _ Shared01.fact87 («conditional_rule.open-extension-well-filtered» (X := (CofiniteTopology ℕ)))
private theorem fact693 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic43 _ _ Shared01.fact88 («conditional_rule.open-extension-sober» (X := (CofiniteTopology ℕ)))
private theorem fact694 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic43 _ _ Shared01.fact84 («conditional_rule.open-extension-alexandrov» (X := (CofiniteTopology ℕ)))
private theorem fact695 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic43 _ _ Shared01.fact115 («conditional_rule.open-extension-scott» (X := (CofiniteTopology ℕ)))
private theorem fact696 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic43 _ _ Shared01.fact90 («conditional_rule.open-extension-b-space» (X := (CofiniteTopology ℕ)))
private theorem fact697 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic43 _ _ Shared01.fact89 («conditional_rule.open-extension-c-space» (X := (CofiniteTopology ℕ)))
private theorem fact698 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic40 _ _ Shared01.fact105 («conditional_rule.open-extension-core-compact» (X := (CofiniteTopology ℕ)))
private theorem fact699 : CompactSpace (sp54) :=
  propLogic45 _ («conditional_rule.open-extension-compact» (X := (CofiniteTopology ℕ)))
private theorem fact700 : LocallyCompactSpace (sp54) :=
  propLogic40 _ _ Shared01.fact104 («conditional_rule.open-extension-locally-compact» (X := (CofiniteTopology ℕ)))
private theorem fact701 : PrespectralSpace (sp54) :=
  propLogic40 _ _ Shared01.fact98 («conditional_rule.open-extension-compact-open-basis» (X := (CofiniteTopology ℕ)))
private theorem fact702 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic40 _ _ Shared01.fact96 («conditional_rule.open-extension-coherent» (X := (CofiniteTopology ℕ)))
private theorem fact703 : TopologicalSpace.NoetherianSpace (sp54) :=
  propLogic40 _ _ Shared01.fact95 («conditional_rule.open-extension-noetherian» (X := (CofiniteTopology ℕ)))
private theorem fact704 : ¬(ZeroDimensionalSpace (sp54)) :=
  have h1737 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1737
  have _h1736 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1737
    exact (inferInstance))
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (CofiniteTopology ℕ)))
private theorem fact705 : ¬(Finite (sp54)) :=
  propLogic43 _ _ Shared01.fact110 («conditional_rule.open-extension-finite» (X := (CofiniteTopology ℕ)))
private theorem fact706 : Countable (sp54) :=
  propLogic40 _ _ Shared01.fact91 («conditional_rule.open-extension-countable» (X := (CofiniteTopology ℕ)))
private theorem fact707 : FirstCountableTopology (sp54) :=
  propLogic40 _ _ Shared01.fact112 («conditional_rule.open-extension-first-countable» (X := (CofiniteTopology ℕ)))
private theorem fact708 : SecondCountableTopology (sp54) :=
  propLogic40 _ _ Shared01.fact111 («conditional_rule.open-extension-second-countable» (X := (CofiniteTopology ℕ)))
private theorem fact709 : ¬(BaireSpace (sp54)) :=
  propLogic43 _ _ Shared01.fact94 («conditional_rule.open-extension-baire» (X := (CofiniteTopology ℕ)))
private theorem fact710 : T0Space (sp54) :=
  propLogic40 _ _ Shared01.fact116 («conditional_rule.open-extension-t0» (X := (CofiniteTopology ℕ)))
private theorem fact711 : ¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) :=
  have _h1753 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1754 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic44 _ _ _ Shared03.fact265 («conditional_rule.product-t-d» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact712 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic44 _ _ _ fact711 («conditional_rule.sum-t-d» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact713 : ¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) :=
  have _h1759 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1760 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic44 _ _ _ Shared03.fact266 («conditional_rule.product-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact714 : ¬(T1Space (sp17)) :=
  propLogic44 _ _ _ fact713 («conditional_rule.sum-t1» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact715 : ¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) :=
  have _h1765 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1766 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic50 _ _ _ Shared03.fact262 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact716 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic44 _ _ _ fact715 («conditional_rule.sum-kc-space» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact717 : ¬(TopologyByExample.SoberSpace (sp61)) := TopologyByExample.DomainTheorySeedValues.cocountableReal_not_soberSpace
private theorem fact718 : ¬(T2Space (sp61)) :=
  propLogic10 _ _ fact717 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (sp61)))
private theorem fact719 : ¬(T2Space (sp17)) :=
  propLogic46 _ _ _ fact718 («conditional_rule.sum-t2» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact720 : T1Space (sp61) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.t1Space))
private theorem fact721 : TopologyByExample.DSpace (sp61) :=
  propLogic4 _ _ fact720 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp61)))
private theorem fact722 : TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) :=
  propLogic22 _ _ _ Shared03.fact286 Shared03.fact260 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact723 : TopologyByExample.DSpace (sp17) :=
  propLogic57 _ _ _ fact721 fact722 («conditional_rule.sum-d-space» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact724 : TopologyByExample.AnticompactSpace (sp61) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.anticompactSpace))
private theorem fact725 : TopologyByExample.KCSpace (sp61) :=
  propLogic11 _ _ _ fact724 fact720 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-space» (X := (sp61)))
private theorem fact726 : TopologyByExample.WellFilteredSpace (sp61) :=
  propLogic0 _ _ fact725 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp61)))
private theorem fact727 : TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) :=
  propLogic22 _ _ _ Shared03.fact292 Shared03.fact258 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact728 : TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) :=
  propLogic0 _ _ fact727 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact729 : TopologyByExample.WellFilteredSpace (sp17) :=
  propLogic57 _ _ _ fact726 fact728 («conditional_rule.sum-well-filtered» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact730 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic46 _ _ _ fact717 («conditional_rule.sum-sober» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact731 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp61)) := TopologyByExample.HomeoGroups.cocountableReal_not_compactOpenHomeoGroup
private theorem fact732 : ¬(DiscreteTopology (sp61)) :=
  propLogic10 _ _ fact731 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (sp61)))
private theorem fact733 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic7 _ _ _ fact720 fact732 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (sp61)))
private theorem fact734 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic46 _ _ _ fact733 («conditional_rule.sum-alexandrov» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact735 : TopologyByExample.TDSpace (sp61) :=
  propLogic4 _ _ fact720 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp61)))
private theorem fact736 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic12 _ _ _ fact735 fact733 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (sp61)))
private theorem fact737 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic46 _ _ _ fact736 («conditional_rule.sum-scott» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact738 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic16 _ _ _ fact721 fact717 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (sp61)))
private theorem fact739 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic5 _ _ fact738 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (sp61)))
private theorem fact740 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic46 _ _ _ fact739 («conditional_rule.sum-b-space» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact741 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic46 _ _ _ fact738 («conditional_rule.sum-c-space» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact742 : T0Space (sp61) :=
  propLogic4 _ _ fact720 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (sp61)))
private theorem fact743 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  propLogic87 _ _ _ _ fact742 fact726 fact717 (fun _ _ _ ↦ «conditional_rule.well-filtered-core-compact-t0-implies-sober» (X := (sp61)))
private theorem fact744 : ¬(TopologyByExample.CoreCompactSpace (sp17)) :=
  propLogic46 _ _ _ fact743 («conditional_rule.sum-core-compact» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact745 : ¬(TopologicalSpace.SeparableSpace (sp61)) :=
  have h1824 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h1824
  (by
    let X := ℝ
    let h_uncountable := h1824
    exact (TopologyByExample.CocountableTopology.not_separableSpace))
private theorem fact746 : ¬(Countable (sp61)) :=
  propLogic5 _ _ fact745 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp61)))
private theorem fact747 : ¬(SigmaCompactSpace (sp61)) :=
  propLogic18 _ _ _ fact724 fact746 (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (sp61)))
private theorem fact748 : ¬(CompactSpace (sp61)) :=
  propLogic5 _ _ fact747 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (sp61)))
private theorem fact749 : ¬(CompactSpace (sp17)) :=
  propLogic46 _ _ _ fact748 («conditional_rule.sum-compact» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact750 : ¬(WeaklyLocallyCompactSpace (sp61)) :=
  propLogic88 _ _ _ _ fact724 fact720 fact732 (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (sp61)))
private theorem fact751 : ¬(LocallyCompactSpace (sp61)) :=
  propLogic5 _ _ fact750 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp61)))
private theorem fact752 : ¬(LocallyCompactSpace (sp17)) :=
  propLogic46 _ _ _ fact751 («conditional_rule.sum-locally-compact» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact753 : ¬(PrespectralSpace (sp61)) :=
  propLogic5 _ _ fact751 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (sp61)))
private theorem fact754 : ¬(PrespectralSpace (sp17)) :=
  propLogic46 _ _ _ fact753 («conditional_rule.sum-compact-open-basis» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact755 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) :=
  have _h1841 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1842 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic47 _ _ _ _ _ Shared03.fact278 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact756 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic44 _ _ _ fact755 («conditional_rule.sum-coherent» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact757 : ¬(SecondCountableTopology (sp61)) :=
  propLogic5 _ _ fact745 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (sp61)))
private theorem fact758 : ¬(Finite (sp61)) :=
  propLogic5 _ _ fact757 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp61)))
private theorem fact759 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic15 _ _ _ fact725 fact758 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (sp61)))
private theorem fact760 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic46 _ _ _ fact759 («conditional_rule.sum-noetherian» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact761 : ¬(TotallySeparatedSpace (sp61)) :=
  propLogic10 _ _ fact718 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (sp61)))
private theorem fact762 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic19 _ _ _ fact742 fact761 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (sp61)))
private theorem fact763 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic46 _ _ _ fact762 («conditional_rule.sum-zero-dimensional» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact764 : ¬(Finite (sp17)) :=
  propLogic46 _ _ _ fact758 («conditional_rule.sum-finite» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact765 : ¬(Countable (sp17)) :=
  propLogic46 _ _ _ fact746 («conditional_rule.sum-countable» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact766 : TopologyByExample.SequentiallyDiscreteSpace (sp61) :=
  propLogic11 _ _ _ fact724 fact720 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (sp61)))
private theorem fact767 : ¬(FrechetUrysohnSpace (sp61)) :=
  propLogic12 _ _ _ fact766 fact732 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (sp61)))
private theorem fact768 : ¬(FirstCountableTopology (sp61)) :=
  propLogic5 _ _ fact767 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (sp61)))
private theorem fact769 : ¬(FirstCountableTopology (sp17)) :=
  propLogic46 _ _ _ fact768 («conditional_rule.sum-first-countable» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact770 : ¬(SecondCountableTopology (sp17)) :=
  propLogic46 _ _ _ fact757 («conditional_rule.sum-second-countable» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact771 : BaireSpace (sp61) := TopologyByExample.DomainTheorySeedValues.cocountableReal_baireSpace
private theorem fact772 : BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) :=
  have _h1875 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1876 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic68 _ _ _ _ _ _ _ Shared03.fact274 Shared03.fact254 Shared03.fact259 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact773 : BaireSpace (sp17) :=
  propLogic57 _ _ _ fact771 fact772 («conditional_rule.sum-baire» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact774 : T0Space ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) :=
  propLogic22 _ _ _ Shared03.fact293 Shared03.fact257 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact775 : T0Space (sp17) :=
  propLogic57 _ _ _ fact742 fact774 («conditional_rule.sum-t0» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact776 : TopologyByExample.TDSpace (sp38) :=
  propLogic57 _ _ _ Shared03.fact276 fact735 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := (sp61)))
private theorem fact777 : TopologyByExample.TDSpace (sp19) :=
  propLogic40 _ _ fact776 («conditional_rule.closed-extension-t-d» (X := (sp38)))
private theorem fact778 : ¬(T1Space (sp19)) :=
  have h1889 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h1889
  have _h1888 : Nonempty (sp38) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp38)))
private theorem fact779 : ¬(TopologyByExample.KCSpace (sp19)) :=
  have h1893 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h1893
  have _h1892 : Nonempty (sp38) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp38)))
private theorem fact780 : ¬(T2Space (sp19)) :=
  have h1897 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h1897
  have _h1896 : Nonempty (sp38) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp38)))
private theorem fact781 : TopologyByExample.DSpace (sp38) :=
  propLogic57 _ _ _ Shared03.fact286 fact721 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := (sp61)))
private theorem fact782 : TopologyByExample.DSpace (sp19) :=
  propLogic40 _ _ fact781 («conditional_rule.closed-extension-d-space» (X := (sp38)))
private theorem fact783 : TopologyByExample.WellFilteredSpace (sp38) :=
  propLogic57 _ _ _ Shared03.fact295 fact726 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (sp61)))
private theorem fact784 : TopologyByExample.WellFilteredSpace (sp19) :=
  propLogic40 _ _ fact783 («conditional_rule.closed-extension-well-filtered» (X := (sp38)))
private theorem fact785 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic44 _ _ _ fact717 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (sp61)))
private theorem fact786 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic43 _ _ fact785 («conditional_rule.closed-extension-sober» (X := (sp38)))
private theorem fact787 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic44 _ _ _ fact733 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (sp61)))
private theorem fact788 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic65 _ _ fact787 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp38)))
private theorem fact789 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic44 _ _ _ fact736 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (sp61)))
private theorem fact790 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic66 _ _ _ fact789 («conditional_rule.closed-extension-scott» (X := (sp38)))
private theorem fact791 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic44 _ _ _ fact739 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (sp61)))
private theorem fact792 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic43 _ _ fact791 («conditional_rule.closed-extension-b-space» (X := (sp38)))
private theorem fact793 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic44 _ _ _ fact738 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (sp61)))
private theorem fact794 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic43 _ _ fact793 («conditional_rule.closed-extension-c-space» (X := (sp38)))
private theorem fact795 : ¬(TopologyByExample.CoreCompactSpace (sp38)) :=
  propLogic44 _ _ _ fact743 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := (sp61)))
private theorem fact796 : ¬(TopologyByExample.CoreCompactSpace (sp19)) :=
  propLogic43 _ _ fact795 («conditional_rule.closed-extension-core-compact» (X := (sp38)))
private theorem fact797 : ¬(CompactSpace (sp38)) :=
  propLogic44 _ _ _ fact748 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (sp61)))
private theorem fact798 : ¬(CompactSpace (sp19)) :=
  propLogic43 _ _ fact797 («conditional_rule.closed-extension-compact» (X := (sp38)))
private theorem fact799 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic44 _ _ _ fact751 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (sp61)))
private theorem fact800 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic43 _ _ fact799 («conditional_rule.closed-extension-locally-compact» (X := (sp38)))
private theorem fact801 : ¬(PrespectralSpace (sp38)) :=
  propLogic44 _ _ _ fact753 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (sp61)))
private theorem fact802 : ¬(PrespectralSpace (sp19)) :=
  propLogic43 _ _ fact801 («conditional_rule.closed-extension-compact-open-basis» (X := (sp38)))
private theorem fact803 : ¬(TopologyByExample.CoherentSpace (sp38)) :=
  propLogic46 _ _ _ Shared03.fact278 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (sp61)))
private theorem fact804 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic43 _ _ fact803 («conditional_rule.closed-extension-coherent» (X := (sp38)))
private theorem fact805 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic44 _ _ _ fact759 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (sp61)))
private theorem fact806 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic43 _ _ fact805 («conditional_rule.closed-extension-noetherian» (X := (sp38)))
private theorem fact807 : ¬(ZeroDimensionalSpace (sp19)) :=
  have h1953 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h1953
  have _h1952 : Nonempty (sp38) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp38)))
private theorem fact808 : ¬(Finite (sp38)) :=
  propLogic44 _ _ _ fact758 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (sp61)))
private theorem fact809 : ¬(Finite (sp19)) :=
  propLogic43 _ _ fact808 («conditional_rule.closed-extension-finite» (X := (sp38)))
private theorem fact810 : ¬(Countable (sp38)) :=
  propLogic44 _ _ _ fact746 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := (sp61)))
private theorem fact811 : ¬(Countable (sp19)) :=
  propLogic43 _ _ fact810 («conditional_rule.closed-extension-countable» (X := (sp38)))
private theorem fact812 : ¬(FirstCountableTopology (sp38)) :=
  propLogic44 _ _ _ fact768 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (sp61)))
private theorem fact813 : ¬(FirstCountableTopology (sp19)) :=
  propLogic43 _ _ fact812 («conditional_rule.closed-extension-first-countable» (X := (sp38)))
private theorem fact814 : ¬(SecondCountableTopology (sp38)) :=
  propLogic44 _ _ _ fact757 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (sp61)))
private theorem fact815 : ¬(SecondCountableTopology (sp19)) :=
  propLogic43 _ _ fact814 («conditional_rule.closed-extension-second-countable» (X := (sp38)))
private theorem fact816 : BaireSpace (sp19) :=
  propLogic45 _ («conditional_rule.closed-extension-baire» (X := (sp38)))
private theorem fact817 : T0Space (sp38) :=
  propLogic57 _ _ _ Shared03.fact293 fact742 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := (sp61)))
private theorem fact818 : T0Space (sp19) :=
  propLogic40 _ _ fact817 («conditional_rule.closed-extension-t0» (X := (sp38)))
private theorem fact819 : T1Space (sp38) :=
  propLogic57 _ _ _ Shared03.fact275 fact720 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (sp61)))
private theorem fact820 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic46 _ _ _ Shared03.fact289 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (sp61)))
private theorem fact821 : ¬(T2Space (sp38)) :=
  propLogic44 _ _ _ fact718 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (sp61)))
private theorem fact822 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic44 _ _ _ fact762 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (sp61)))
private theorem fact823 : BaireSpace (sp38) :=
  propLogic57 _ _ _ Shared03.fact274 fact771 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (sp61)))
private theorem fact824 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic43 _ _ fact712 («conditional_rule.open-extension-t-d» (X := (sp17)))
private theorem fact825 : ¬(T1Space (sp7)) :=
  have h1992 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h1992
  have h1991 : Nonempty (sp61) := (by
    let X := ℝ
    let h_uncountable := h1992
    exact (TopologyByExample.CocountableTopology.nonempty))
  let : Nonempty (sp61) := h1991
  have _h1990 : Nonempty (sp17) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (sp17)))
private theorem fact826 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have h1997 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h1997
  have h1996 : Nonempty (sp61) := (by
    let X := ℝ
    let h_uncountable := h1997
    exact (TopologyByExample.CocountableTopology.nonempty))
  let : Nonempty (sp61) := h1996
  have _h1995 : Nonempty (sp17) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (sp17)))
private theorem fact827 : ¬(T2Space (sp7)) :=
  have h2002 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h2002
  have h2001 : Nonempty (sp61) := (by
    let X := ℝ
    let h_uncountable := h2002
    exact (TopologyByExample.CocountableTopology.nonempty))
  let : Nonempty (sp61) := h2001
  have _h2000 : Nonempty (sp17) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (sp17)))
private theorem fact828 : TopologyByExample.DSpace (sp7) :=
  propLogic40 _ _ fact723 («conditional_rule.open-extension-d-space» (X := (sp17)))
private theorem fact829 : TopologyByExample.WellFilteredSpace (sp7) :=
  propLogic40 _ _ fact729 («conditional_rule.open-extension-well-filtered» (X := (sp17)))
private theorem fact830 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic43 _ _ fact730 («conditional_rule.open-extension-sober» (X := (sp17)))
private theorem fact831 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic43 _ _ fact734 («conditional_rule.open-extension-alexandrov» (X := (sp17)))
private theorem fact832 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic43 _ _ fact737 («conditional_rule.open-extension-scott» (X := (sp17)))
private theorem fact833 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic43 _ _ fact740 («conditional_rule.open-extension-b-space» (X := (sp17)))
private theorem fact834 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic43 _ _ fact741 («conditional_rule.open-extension-c-space» (X := (sp17)))
private theorem fact835 : ¬(TopologyByExample.CoreCompactSpace (sp7)) :=
  propLogic43 _ _ fact744 («conditional_rule.open-extension-core-compact» (X := (sp17)))
private theorem fact836 : CompactSpace (sp7) :=
  propLogic45 _ («conditional_rule.open-extension-compact» (X := (sp17)))
private theorem fact837 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic43 _ _ fact752 («conditional_rule.open-extension-locally-compact» (X := (sp17)))
private theorem fact838 : ¬(PrespectralSpace (sp7)) :=
  propLogic43 _ _ fact754 («conditional_rule.open-extension-compact-open-basis» (X := (sp17)))
private theorem fact839 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic43 _ _ fact756 («conditional_rule.open-extension-coherent» (X := (sp17)))
private theorem fact840 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic43 _ _ fact760 («conditional_rule.open-extension-noetherian» (X := (sp17)))
private theorem fact841 : ¬(ZeroDimensionalSpace (sp7)) :=
  have h2033 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h2033
  have h2032 : Nonempty (sp61) := (by
    let X := ℝ
    let h_uncountable := h2033
    exact (TopologyByExample.CocountableTopology.nonempty))
  let : Nonempty (sp61) := h2032
  have _h2031 : Nonempty (sp17) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp17)))
private theorem fact842 : ¬(Finite (sp7)) :=
  propLogic43 _ _ fact764 («conditional_rule.open-extension-finite» (X := (sp17)))
private theorem fact843 : ¬(Countable (sp7)) :=
  propLogic43 _ _ fact765 («conditional_rule.open-extension-countable» (X := (sp17)))
private theorem fact844 : ¬(FirstCountableTopology (sp7)) :=
  propLogic43 _ _ fact769 («conditional_rule.open-extension-first-countable» (X := (sp17)))
private theorem fact845 : ¬(SecondCountableTopology (sp7)) :=
  propLogic43 _ _ fact770 («conditional_rule.open-extension-second-countable» (X := (sp17)))
private theorem fact846 : BaireSpace (sp7) :=
  propLogic40 _ _ fact773 («conditional_rule.open-extension-baire» (X := (sp17)))
private theorem fact847 : T0Space (sp7) :=
  propLogic40 _ _ fact775 («conditional_rule.open-extension-t0» (X := (sp17)))
private theorem fact848 : TopologyByExample.TDSpace (sp21) :=
  propLogic40 _ _ fact776 («conditional_rule.open-extension-t-d» (X := (sp38)))
private theorem fact849 : ¬(T1Space (sp21)) :=
  have h2051 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h2051
  have _h2050 : Nonempty (sp38) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (sp38)))
private theorem fact850 : ¬(TopologyByExample.KCSpace (sp21)) :=
  have h2055 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h2055
  have _h2054 : Nonempty (sp38) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (sp38)))
private theorem fact851 : ¬(T2Space (sp21)) :=
  have h2059 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h2059
  have _h2058 : Nonempty (sp38) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (sp38)))
private theorem fact852 : TopologyByExample.DSpace (sp21) :=
  propLogic40 _ _ fact781 («conditional_rule.open-extension-d-space» (X := (sp38)))
private theorem fact853 : TopologyByExample.WellFilteredSpace (sp21) :=
  propLogic40 _ _ fact783 («conditional_rule.open-extension-well-filtered» (X := (sp38)))
private theorem fact854 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic43 _ _ fact785 («conditional_rule.open-extension-sober» (X := (sp38)))
private theorem fact855 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic43 _ _ fact787 («conditional_rule.open-extension-alexandrov» (X := (sp38)))
private theorem fact856 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic43 _ _ fact789 («conditional_rule.open-extension-scott» (X := (sp38)))
private theorem fact857 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic43 _ _ fact791 («conditional_rule.open-extension-b-space» (X := (sp38)))
private theorem fact858 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic43 _ _ fact793 («conditional_rule.open-extension-c-space» (X := (sp38)))
private theorem fact859 : ¬(TopologyByExample.CoreCompactSpace (sp21)) :=
  propLogic43 _ _ fact795 («conditional_rule.open-extension-core-compact» (X := (sp38)))
private theorem fact860 : CompactSpace (sp21) :=
  propLogic45 _ («conditional_rule.open-extension-compact» (X := (sp38)))
private theorem fact861 : ¬(LocallyCompactSpace (sp21)) :=
  propLogic43 _ _ fact799 («conditional_rule.open-extension-locally-compact» (X := (sp38)))
private theorem fact862 : ¬(PrespectralSpace (sp21)) :=
  propLogic43 _ _ fact801 («conditional_rule.open-extension-compact-open-basis» (X := (sp38)))
private theorem fact863 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic43 _ _ fact803 («conditional_rule.open-extension-coherent» (X := (sp38)))
private theorem fact864 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic43 _ _ fact805 («conditional_rule.open-extension-noetherian» (X := (sp38)))
private theorem fact865 : ¬(ZeroDimensionalSpace (sp21)) :=
  have h2089 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h2089
  have _h2088 : Nonempty (sp38) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp38)))
private theorem fact866 : ¬(Finite (sp21)) :=
  propLogic43 _ _ fact808 («conditional_rule.open-extension-finite» (X := (sp38)))
private theorem fact867 : ¬(Countable (sp21)) :=
  propLogic43 _ _ fact810 («conditional_rule.open-extension-countable» (X := (sp38)))
private theorem fact868 : ¬(FirstCountableTopology (sp21)) :=
  propLogic43 _ _ fact812 («conditional_rule.open-extension-first-countable» (X := (sp38)))
private theorem fact869 : ¬(SecondCountableTopology (sp21)) :=
  propLogic43 _ _ fact814 («conditional_rule.open-extension-second-countable» (X := (sp38)))
private theorem fact870 : BaireSpace (sp21) :=
  propLogic40 _ _ fact823 («conditional_rule.open-extension-baire» (X := (sp38)))
private theorem fact871 : T0Space (sp21) :=
  propLogic40 _ _ fact817 («conditional_rule.open-extension-t0» (X := (sp38)))
private theorem fact872 : TopologyByExample.TDSpace (sp11) :=
  propLogic40 _ _ fact1 («conditional_rule.closed-extension-t-d» (X := (sp29)))
private theorem fact873 : ¬(T1Space (sp11)) :=
  have h2107 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h2107
  have _h2106 : Nonempty (sp29) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp29)))
private theorem fact874 : ¬(TopologyByExample.KCSpace (sp11)) :=
  have h2111 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h2111
  have _h2110 : Nonempty (sp29) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp29)))
private theorem fact875 : ¬(T2Space (sp11)) :=
  have h2115 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h2115
  have _h2114 : Nonempty (sp29) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp29)))
private theorem fact876 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic43 _ _ fact9 («conditional_rule.closed-extension-d-space» (X := (sp29)))
private theorem fact877 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic43 _ _ fact11 («conditional_rule.closed-extension-well-filtered» (X := (sp29)))
private theorem fact878 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic43 _ _ fact13 («conditional_rule.closed-extension-sober» (X := (sp29)))
private theorem fact879 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic65 _ _ fact15 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp29)))
private theorem fact880 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic66 _ _ _ fact17 («conditional_rule.closed-extension-scott» (X := (sp29)))
private theorem fact881 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic43 _ _ fact19 («conditional_rule.closed-extension-b-space» (X := (sp29)))
private theorem fact882 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic43 _ _ fact21 («conditional_rule.closed-extension-c-space» (X := (sp29)))
private theorem fact883 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic40 _ _ fact23 («conditional_rule.closed-extension-core-compact» (X := (sp29)))
private theorem fact884 : CompactSpace (sp11) :=
  propLogic40 _ _ fact25 («conditional_rule.closed-extension-compact» (X := (sp29)))
private theorem fact885 : LocallyCompactSpace (sp11) :=
  propLogic40 _ _ fact27 («conditional_rule.closed-extension-locally-compact» (X := (sp29)))
private theorem fact886 : ¬(PrespectralSpace (sp11)) :=
  propLogic43 _ _ fact28 («conditional_rule.closed-extension-compact-open-basis» (X := (sp29)))
private theorem fact887 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic43 _ _ fact29 («conditional_rule.closed-extension-coherent» (X := (sp29)))
private theorem fact888 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic43 _ _ fact30 («conditional_rule.closed-extension-noetherian» (X := (sp29)))
private theorem fact889 : ¬(ZeroDimensionalSpace (sp11)) :=
  have h2145 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h2145
  have _h2144 : Nonempty (sp29) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp29)))
private theorem fact890 : ¬(Finite (sp11)) :=
  propLogic43 _ _ fact34 («conditional_rule.closed-extension-finite» (X := (sp29)))
private theorem fact891 : ¬(Countable (sp11)) :=
  propLogic43 _ _ fact36 («conditional_rule.closed-extension-countable» (X := (sp29)))
private theorem fact892 : ¬(FirstCountableTopology (sp11)) :=
  propLogic43 _ _ fact38 («conditional_rule.closed-extension-first-countable» (X := (sp29)))
private theorem fact893 : ¬(SecondCountableTopology (sp11)) :=
  propLogic43 _ _ fact40 («conditional_rule.closed-extension-second-countable» (X := (sp29)))
private theorem fact894 : BaireSpace (sp11) :=
  propLogic45 _ («conditional_rule.closed-extension-baire» (X := (sp29)))
private theorem fact895 : T0Space (sp11) :=
  propLogic40 _ _ fact44 («conditional_rule.closed-extension-t0» (X := (sp29)))
private theorem fact896 : ¬(TopologyByExample.TDSpace (sp51)) :=
  have h2162 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2163 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2162
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2163
  have h2164 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2162
    let h_uncountable := h2163
    exact (inferInstance))
  let : Infinite ℝ := h2164
  have _h2161 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2162
    let h_uncountable := h2163
    let h_infinite := h2164
    exact (inferInstance))
  have _h2165 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact265 («conditional_rule.product-t-d» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact897 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic59 _ _ _ fact896 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact898 : ¬(T1Space (sp51)) :=
  have h2171 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2172 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2171
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2172
  have h2173 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2171
    let h_uncountable := h2172
    exact (inferInstance))
  let : Infinite ℝ := h2173
  have _h2170 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2171
    let h_uncountable := h2172
    let h_infinite := h2173
    exact (inferInstance))
  have _h2174 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact266 («conditional_rule.product-t1» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact899 : ¬(T1Space (sp30)) :=
  propLogic59 _ _ _ fact898 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact900 : ¬(TopologyByExample.KCSpace (sp51)) :=
  have h2180 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2181 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2180
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2181
  have h2182 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2180
    let h_uncountable := h2181
    exact (inferInstance))
  let : Infinite ℝ := h2182
  have _h2179 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2180
    let h_uncountable := h2181
    let h_infinite := h2182
    exact (inferInstance))
  have _h2183 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic56 _ _ _ Shared03.fact58 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact901 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic59 _ _ _ fact900 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact902 : ¬(T2Space (sp51)) :=
  have h2189 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2190 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2189
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2190
  have h2191 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2189
    let h_uncountable := h2190
    exact (inferInstance))
  let : Infinite ℝ := h2191
  have _h2188 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2189
    let h_uncountable := h2190
    let h_infinite := h2191
    exact (inferInstance))
  have _h2192 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact62 («conditional_rule.product-t2» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact903 : ¬(T2Space (sp30)) :=
  propLogic59 _ _ _ fact902 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact904 : TopologyByExample.DSpace (sp51) :=
  propLogic1 _ _ _ Shared03.fact41 Shared03.fact260 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact905 : TopologyByExample.DSpace (sp30) :=
  propLogic58 _ _ _ Shared03.fact286 fact904 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact906 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  have h2202 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2203 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2202
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2203
  have h2204 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2202
    let h_uncountable := h2203
    exact (inferInstance))
  let : Infinite ℝ := h2204
  have _h2201 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2202
    let h_uncountable := h2203
    let h_infinite := h2204
    exact (inferInstance))
  have _h2205 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic51 _ _ _ _ _ Shared03.fact42 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact907 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic59 _ _ _ fact906 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact908 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  have h2211 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2212 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2211
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2212
  have h2213 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2211
    let h_uncountable := h2212
    exact (inferInstance))
  let : Infinite ℝ := h2213
  have _h2210 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2211
    let h_uncountable := h2212
    let h_infinite := h2213
    exact (inferInstance))
  have _h2214 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact43 («conditional_rule.product-sober» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact909 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic59 _ _ _ fact908 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact910 : ¬(AlexandrovDiscrete (sp51)) :=
  have h2220 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2221 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2220
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2221
  have h2222 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2220
    let h_uncountable := h2221
    exact (inferInstance))
  let : Infinite ℝ := h2222
  have _h2219 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2220
    let h_uncountable := h2221
    let h_infinite := h2222
    exact (inferInstance))
  have _h2223 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact39 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact911 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic59 _ _ _ fact910 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact912 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  have h2229 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2230 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2229
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2230
  have h2231 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2229
    let h_uncountable := h2230
    exact (inferInstance))
  let : Infinite ℝ := h2231
  have _h2228 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2229
    let h_uncountable := h2230
    let h_infinite := h2231
    exact (inferInstance))
  have _h2232 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic51 _ _ _ _ _ Shared03.fact60 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact913 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic59 _ _ _ fact912 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact914 : ¬(TopologyByExample.BSpace (sp51)) :=
  have h2238 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2239 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2238
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2239
  have h2240 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2238
    let h_uncountable := h2239
    exact (inferInstance))
  let : Infinite ℝ := h2240
  have _h2237 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2238
    let h_uncountable := h2239
    let h_infinite := h2240
    exact (inferInstance))
  have _h2241 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact45 («conditional_rule.product-b-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact915 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic59 _ _ _ fact914 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact916 : ¬(TopologyByExample.CSpace (sp51)) :=
  have h2247 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2248 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2247
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2248
  have h2249 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2247
    let h_uncountable := h2248
    exact (inferInstance))
  let : Infinite ℝ := h2249
  have _h2246 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2247
    let h_uncountable := h2248
    let h_infinite := h2249
    exact (inferInstance))
  have _h2250 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact44 («conditional_rule.product-c-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact917 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic59 _ _ _ fact916 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact918 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic1 _ _ _ Shared03.fact52 Shared03.fact255 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact919 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic58 _ _ _ Shared03.fact283 fact918 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact920 : CompactSpace (sp51) :=
  propLogic1 _ _ _ Shared03.fact49 Shared03.fact252 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact921 : CompactSpace (sp30) :=
  propLogic58 _ _ _ Shared03.fact279 fact920 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact922 : LocallyCompactSpace (sp51) :=
  propLogic1 _ _ _ Shared03.fact51 Shared03.fact254 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact923 : LocallyCompactSpace (sp30) :=
  propLogic58 _ _ _ Shared03.fact282 fact922 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact924 : ¬(PrespectralSpace (sp30)) :=
  propLogic60 _ _ _ Shared03.fact270 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact925 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic60 _ _ _ Shared03.fact278 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact926 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic60 _ _ _ Shared03.fact290 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact927 : ¬(ZeroDimensionalSpace (sp51)) :=
  have h2274 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2275 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2274
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2275
  have h2276 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2274
    let h_uncountable := h2275
    exact (inferInstance))
  let : Infinite ℝ := h2276
  have _h2273 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2274
    let h_uncountable := h2275
    let h_infinite := h2276
    exact (inferInstance))
  have _h2277 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact64 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact928 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic59 _ _ _ fact927 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact929 : ¬(Finite (sp51)) :=
  have h2283 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2284 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2283
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2284
  have h2285 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2283
    let h_uncountable := h2284
    exact (inferInstance))
  let : Infinite ℝ := h2285
  have _h2282 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2283
    let h_uncountable := h2284
    let h_infinite := h2285
    exact (inferInstance))
  have _h2286 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact57 («conditional_rule.product-finite» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact930 : ¬(Finite (sp30)) :=
  propLogic59 _ _ _ fact929 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact931 : ¬(Countable (sp51)) :=
  have h2292 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2293 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2292
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2293
  have h2294 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2292
    let h_uncountable := h2293
    exact (inferInstance))
  let : Infinite ℝ := h2294
  have _h2291 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2292
    let h_uncountable := h2293
    let h_infinite := h2294
    exact (inferInstance))
  have _h2295 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact55 («conditional_rule.product-countable» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact932 : ¬(Countable (sp30)) :=
  propLogic59 _ _ _ fact931 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact933 : ¬(FirstCountableTopology (sp51)) :=
  have _h2300 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic48 _ _ Shared03.fact38 («conditional_rule.product-first-countable-first-factor» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact934 : ¬(FirstCountableTopology (sp30)) :=
  propLogic59 _ _ _ fact933 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact935 : ¬(SecondCountableTopology (sp51)) :=
  have _h2305 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic48 _ _ Shared03.fact56 («conditional_rule.product-second-countable-first-factor» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact936 : ¬(SecondCountableTopology (sp30)) :=
  propLogic59 _ _ _ fact935 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact937 : BaireSpace (sp51) :=
  have h2311 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2312 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2311
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2312
  have h2313 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2311
    let h_uncountable := h2312
    exact (inferInstance))
  let : Infinite ℝ := h2313
  have _h2310 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2311
    let h_uncountable := h2312
    let h_infinite := h2313
    exact (inferInstance))
  have _h2314 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic67 _ _ _ _ _ _ _ Shared03.fact46 Shared03.fact254 Shared03.fact259 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact938 : BaireSpace (sp30) :=
  propLogic58 _ _ _ Shared03.fact274 fact937 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact939 : T0Space (sp51) :=
  propLogic1 _ _ _ Shared03.fact61 Shared03.fact257 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact940 : T0Space (sp30) :=
  propLogic58 _ _ _ Shared03.fact293 fact939 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact941 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic60 _ _ _ Shared03.fact265 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact942 : ¬(T1Space (sp24)) :=
  propLogic60 _ _ _ Shared03.fact266 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact943 : ¬(TopologyByExample.KCSpace (sp44)) :=
  have h2328 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2329 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2328
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2329
  have h2330 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2328
    let h_uncountable := h2329
    exact (inferInstance))
  let : Infinite ℝ := h2330
  have _h2327 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2328
    let h_uncountable := h2329
    let h_infinite := h2330
    exact (inferInstance))
  have _h2331 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic63 _ _ _ Shared03.fact32 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact944 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic59 _ _ _ fact943 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact945 : ¬(T2Space (sp44)) :=
  have h2337 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2338 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2337
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2338
  have h2339 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2337
    let h_uncountable := h2338
    exact (inferInstance))
  let : Infinite ℝ := h2339
  have _h2336 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2337
    let h_uncountable := h2338
    let h_infinite := h2339
    exact (inferInstance))
  have _h2340 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact37 («conditional_rule.product-t2» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact946 : ¬(T2Space (sp24)) :=
  propLogic59 _ _ _ fact945 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact947 : TopologyByExample.DSpace (sp44) :=
  propLogic1 _ _ _ Shared03.fact41 Shared03.fact28 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact948 : TopologyByExample.DSpace (sp24) :=
  propLogic58 _ _ _ Shared03.fact260 fact947 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact949 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  have h2350 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2351 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2350
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2351
  have h2352 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2350
    let h_uncountable := h2351
    exact (inferInstance))
  let : Infinite ℝ := h2352
  have _h2349 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2350
    let h_uncountable := h2351
    let h_infinite := h2352
    exact (inferInstance))
  have _h2353 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic51 _ _ _ _ _ Shared03.fact42 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact950 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic59 _ _ _ fact949 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact951 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  have h2359 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2360 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2359
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2360
  have h2361 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2359
    let h_uncountable := h2360
    exact (inferInstance))
  let : Infinite ℝ := h2361
  have _h2358 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2359
    let h_uncountable := h2360
    let h_infinite := h2361
    exact (inferInstance))
  have _h2362 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact43 («conditional_rule.product-sober» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact952 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic59 _ _ _ fact951 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact953 : ¬(AlexandrovDiscrete (sp44)) :=
  have h2368 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2369 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2368
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2369
  have h2370 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2368
    let h_uncountable := h2369
    exact (inferInstance))
  let : Infinite ℝ := h2370
  have _h2367 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2368
    let h_uncountable := h2369
    let h_infinite := h2370
    exact (inferInstance))
  have _h2371 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact16 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact954 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic59 _ _ _ fact953 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact955 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  have h2377 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2378 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2377
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2378
  have h2379 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2377
    let h_uncountable := h2378
    exact (inferInstance))
  let : Infinite ℝ := h2379
  have _h2376 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2377
    let h_uncountable := h2378
    let h_infinite := h2379
    exact (inferInstance))
  have _h2380 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic79 _ _ _ _ _ Shared03.fact34 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact956 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic59 _ _ _ fact955 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact957 : ¬(TopologyByExample.BSpace (sp44)) :=
  have h2386 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2387 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2386
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2387
  have h2388 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2386
    let h_uncountable := h2387
    exact (inferInstance))
  let : Infinite ℝ := h2388
  have _h2385 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2386
    let h_uncountable := h2387
    let h_infinite := h2388
    exact (inferInstance))
  have _h2389 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact18 («conditional_rule.product-b-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact958 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic59 _ _ _ fact957 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact959 : ¬(TopologyByExample.CSpace (sp44)) :=
  have h2395 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2396 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2395
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2396
  have h2397 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2395
    let h_uncountable := h2396
    exact (inferInstance))
  let : Infinite ℝ := h2397
  have _h2394 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2395
    let h_uncountable := h2396
    let h_infinite := h2397
    exact (inferInstance))
  have _h2398 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact17 («conditional_rule.product-c-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact960 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic59 _ _ _ fact959 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact961 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic1 _ _ _ Shared03.fact52 Shared03.fact26 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact962 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic58 _ _ _ Shared03.fact255 fact961 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact963 : CompactSpace (sp44) :=
  propLogic1 _ _ _ Shared03.fact49 Shared03.fact25 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact964 : CompactSpace (sp24) :=
  propLogic58 _ _ _ Shared03.fact252 fact963 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact965 : LocallyCompactSpace (sp44) :=
  propLogic1 _ _ _ Shared03.fact51 Shared03.fact20 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact966 : LocallyCompactSpace (sp24) :=
  propLogic58 _ _ _ Shared03.fact254 fact965 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact967 : PrespectralSpace (sp44) :=
  propLogic1 _ _ _ Shared03.fact50 Shared03.fact19 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact968 : PrespectralSpace (sp24) :=
  propLogic58 _ _ _ Shared03.fact253 fact967 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact969 : ¬(TopologyByExample.CoherentSpace (sp44)) :=
  have h2420 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2421 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2420
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2421
  have h2422 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2420
    let h_uncountable := h2421
    exact (inferInstance))
  let : Infinite ℝ := h2422
  have _h2419 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2420
    let h_uncountable := h2421
    let h_infinite := h2422
    exact (inferInstance))
  have _h2423 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic53 _ _ _ _ _ Shared03.fact24 («conditional_rule.product-coherent-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact970 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic59 _ _ _ fact969 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact971 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  have h2429 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2430 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2429
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2430
  have h2431 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2429
    let h_uncountable := h2430
    exact (inferInstance))
  let : Infinite ℝ := h2431
  have _h2428 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2429
    let h_uncountable := h2430
    let h_infinite := h2431
    exact (inferInstance))
  have _h2432 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact33 («conditional_rule.product-noetherian» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact972 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic59 _ _ _ fact971 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact973 : ¬(ZeroDimensionalSpace (sp44)) :=
  have h2438 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2439 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2438
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2439
  have h2440 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2438
    let h_uncountable := h2439
    exact (inferInstance))
  let : Infinite ℝ := h2440
  have _h2437 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2438
    let h_uncountable := h2439
    let h_infinite := h2440
    exact (inferInstance))
  have _h2441 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact14 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact974 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic59 _ _ _ fact973 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact975 : ¬(Finite (sp44)) :=
  have h2447 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2448 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2447
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2448
  have h2449 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2447
    let h_uncountable := h2448
    exact (inferInstance))
  let : Infinite ℝ := h2449
  have _h2446 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2447
    let h_uncountable := h2448
    let h_infinite := h2449
    exact (inferInstance))
  have _h2450 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact29 («conditional_rule.product-finite» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact976 : ¬(Finite (sp24)) :=
  propLogic59 _ _ _ fact975 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact977 : ¬(Countable (sp44)) :=
  have h2456 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2457 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2456
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2457
  have h2458 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2456
    let h_uncountable := h2457
    exact (inferInstance))
  let : Infinite ℝ := h2458
  have _h2455 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2456
    let h_uncountable := h2457
    let h_infinite := h2458
    exact (inferInstance))
  have _h2459 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact27 («conditional_rule.product-countable» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact978 : ¬(Countable (sp24)) :=
  propLogic59 _ _ _ fact977 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact979 : ¬(FirstCountableTopology (sp44)) :=
  have _h2464 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic48 _ _ Shared03.fact38 («conditional_rule.product-first-countable-first-factor» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact980 : ¬(FirstCountableTopology (sp24)) :=
  propLogic59 _ _ _ fact979 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact981 : ¬(SecondCountableTopology (sp44)) :=
  have _h2469 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic48 _ _ Shared03.fact56 («conditional_rule.product-second-countable-first-factor» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact982 : ¬(SecondCountableTopology (sp24)) :=
  propLogic59 _ _ _ fact981 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact983 : BaireSpace (sp44) :=
  have h2475 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2476 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2475
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2476
  have h2477 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2475
    let h_uncountable := h2476
    exact (inferInstance))
  let : Infinite ℝ := h2477
  have _h2474 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2475
    let h_uncountable := h2476
    let h_infinite := h2477
    exact (inferInstance))
  have _h2478 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic67 _ _ _ _ _ _ _ Shared03.fact46 Shared03.fact20 Shared03.fact22 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact984 : BaireSpace (sp24) :=
  propLogic58 _ _ _ Shared03.fact249 fact983 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact985 : T0Space (sp44) :=
  propLogic1 _ _ _ Shared03.fact61 Shared03.fact36 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact986 : T0Space (sp24) :=
  propLogic58 _ _ _ Shared03.fact257 fact985 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact987 : TopologyByExample.TDSpace (sp41) :=
  propLogic1 _ _ _ Shared03.fact59 Shared02.fact201 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact988 : ¬(T1Space (sp41)) :=
  have h2489 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2490 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2489
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2490
  have h2491 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2489
    let h_uncountable := h2490
    exact (inferInstance))
  let : Infinite ℝ := h2491
  have _h2488 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2489
    let h_uncountable := h2490
    let h_infinite := h2491
    exact (inferInstance))
  have _h2492 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic54 _ _ _ Shared02.fact202 («conditional_rule.product-t1» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact989 : ¬(TopologyByExample.KCSpace (sp41)) :=
  have h2496 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2497 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2496
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2497
  have h2498 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2496
    let h_uncountable := h2497
    exact (inferInstance))
  let : Infinite ℝ := h2498
  have _h2495 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2496
    let h_uncountable := h2497
    let h_infinite := h2498
    exact (inferInstance))
  have _h2499 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic56 _ _ _ Shared03.fact58 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact990 : ¬(T2Space (sp41)) :=
  have h2503 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2504 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2503
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2504
  have h2505 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2503
    let h_uncountable := h2504
    exact (inferInstance))
  let : Infinite ℝ := h2505
  have _h2502 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2503
    let h_uncountable := h2504
    let h_infinite := h2505
    exact (inferInstance))
  have _h2506 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact62 («conditional_rule.product-t2» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact991 : TopologyByExample.DSpace (sp41) :=
  propLogic1 _ _ _ Shared03.fact41 Shared02.fact193 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact992 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  have h2512 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2513 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2512
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2513
  have h2514 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2512
    let h_uncountable := h2513
    exact (inferInstance))
  let : Infinite ℝ := h2514
  have _h2511 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2512
    let h_uncountable := h2513
    let h_infinite := h2514
    exact (inferInstance))
  have _h2515 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic51 _ _ _ _ _ Shared03.fact42 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact993 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  have h2519 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2520 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2519
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2520
  have h2521 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2519
    let h_uncountable := h2520
    exact (inferInstance))
  let : Infinite ℝ := h2521
  have _h2518 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2519
    let h_uncountable := h2520
    let h_infinite := h2521
    exact (inferInstance))
  have _h2522 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact43 («conditional_rule.product-sober» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact994 : ¬(AlexandrovDiscrete (sp41)) :=
  have h2526 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2527 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2526
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2527
  have h2528 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2526
    let h_uncountable := h2527
    exact (inferInstance))
  let : Infinite ℝ := h2528
  have _h2525 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2526
    let h_uncountable := h2527
    let h_infinite := h2528
    exact (inferInstance))
  have _h2529 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact39 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact995 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  have h2533 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2534 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2533
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2534
  have h2535 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2533
    let h_uncountable := h2534
    exact (inferInstance))
  let : Infinite ℝ := h2535
  have _h2532 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2533
    let h_uncountable := h2534
    let h_infinite := h2535
    exact (inferInstance))
  have _h2536 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic51 _ _ _ _ _ Shared03.fact60 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact996 : ¬(TopologyByExample.BSpace (sp41)) :=
  have h2540 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2541 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2540
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2541
  have h2542 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2540
    let h_uncountable := h2541
    exact (inferInstance))
  let : Infinite ℝ := h2542
  have _h2539 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2540
    let h_uncountable := h2541
    let h_infinite := h2542
    exact (inferInstance))
  have _h2543 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact45 («conditional_rule.product-b-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact997 : ¬(TopologyByExample.CSpace (sp41)) :=
  have h2547 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2548 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2547
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2548
  have h2549 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2547
    let h_uncountable := h2548
    exact (inferInstance))
  let : Infinite ℝ := h2549
  have _h2546 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2547
    let h_uncountable := h2548
    let h_infinite := h2549
    exact (inferInstance))
  have _h2550 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact44 («conditional_rule.product-c-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact998 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic1 _ _ _ Shared03.fact52 Shared02.fact191 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact999 : CompactSpace (sp41) :=
  propLogic1 _ _ _ Shared03.fact49 Shared02.fact188 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1000 : LocallyCompactSpace (sp41) :=
  propLogic1 _ _ _ Shared03.fact51 Shared02.fact190 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1001 : PrespectralSpace (sp41) :=
  propLogic1 _ _ _ Shared03.fact50 Shared02.fact189 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1002 : ¬(TopologyByExample.CoherentSpace (sp41)) :=
  have h2562 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2563 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2562
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2563
  have h2564 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2562
    let h_uncountable := h2563
    exact (inferInstance))
  let : Infinite ℝ := h2564
  have _h2561 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2562
    let h_uncountable := h2563
    let h_infinite := h2564
    exact (inferInstance))
  have _h2565 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic53 _ _ _ _ _ Shared02.fact187 («conditional_rule.product-coherent-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1003 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  have h2569 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2570 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2569
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2570
  have h2571 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2569
    let h_uncountable := h2570
    exact (inferInstance))
  let : Infinite ℝ := h2571
  have _h2568 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2569
    let h_uncountable := h2570
    let h_infinite := h2571
    exact (inferInstance))
  have _h2572 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic54 _ _ _ Shared02.fact197 («conditional_rule.product-noetherian» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1004 : ¬(ZeroDimensionalSpace (sp41)) :=
  have h2576 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2577 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2576
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2577
  have h2578 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2576
    let h_uncountable := h2577
    exact (inferInstance))
  let : Infinite ℝ := h2578
  have _h2575 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2576
    let h_uncountable := h2577
    let h_infinite := h2578
    exact (inferInstance))
  have _h2579 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact64 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1005 : ¬(Finite (sp41)) :=
  have h2583 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2584 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2583
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2584
  have h2585 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2583
    let h_uncountable := h2584
    exact (inferInstance))
  let : Infinite ℝ := h2585
  have _h2582 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2583
    let h_uncountable := h2584
    let h_infinite := h2585
    exact (inferInstance))
  have _h2586 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact57 («conditional_rule.product-finite» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1006 : ¬(Countable (sp41)) :=
  have h2590 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2591 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2590
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2591
  have h2592 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2590
    let h_uncountable := h2591
    exact (inferInstance))
  let : Infinite ℝ := h2592
  have _h2589 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2590
    let h_uncountable := h2591
    let h_infinite := h2592
    exact (inferInstance))
  have _h2593 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact55 («conditional_rule.product-countable» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1007 : ¬(FirstCountableTopology (sp41)) :=
  have _h2596 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic48 _ _ Shared03.fact38 («conditional_rule.product-first-countable-first-factor» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1008 : ¬(SecondCountableTopology (sp41)) :=
  have _h2599 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic48 _ _ Shared03.fact56 («conditional_rule.product-second-countable-first-factor» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1009 : BaireSpace (sp41) :=
  have h2603 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2604 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2603
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2604
  have h2605 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2603
    let h_uncountable := h2604
    exact (inferInstance))
  let : Infinite ℝ := h2605
  have _h2602 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2603
    let h_uncountable := h2604
    let h_infinite := h2605
    exact (inferInstance))
  have _h2606 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic67 _ _ _ _ _ _ _ Shared03.fact46 Shared02.fact190 Shared02.fact205 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1010 : T0Space (sp41) :=
  propLogic1 _ _ _ Shared03.fact61 Shared02.fact200 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1011 : TopologyByExample.TDSpace (sp44) :=
  propLogic1 _ _ _ Shared03.fact59 Shared03.fact35 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1012 : T1Space (sp44) :=
  propLogic1 _ _ _ Shared03.fact40 Shared03.fact13 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1013 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic46 _ _ _ Shared03.fact265 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp61)))
private theorem fact1014 : ¬(T1Space (sp34)) :=
  propLogic46 _ _ _ Shared03.fact266 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp61)))
private theorem fact1015 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic46 _ _ _ Shared03.fact262 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp61)))
private theorem fact1016 : ¬(T2Space (sp34)) :=
  propLogic44 _ _ _ fact718 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp61)))
private theorem fact1017 : TopologyByExample.DSpace (sp34) :=
  propLogic57 _ _ _ Shared03.fact260 fact721 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp61)))
private theorem fact1018 : TopologyByExample.WellFilteredSpace (sp34) :=
  propLogic57 _ _ _ Shared03.fact259 fact726 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp61)))
private theorem fact1019 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic44 _ _ _ fact717 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp61)))
private theorem fact1020 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic44 _ _ _ fact733 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp61)))
private theorem fact1021 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic44 _ _ _ fact736 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp61)))
private theorem fact1022 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic44 _ _ _ fact739 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp61)))
private theorem fact1023 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic44 _ _ _ fact738 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp61)))
private theorem fact1024 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic44 _ _ _ fact743 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp61)))
private theorem fact1025 : ¬(CompactSpace (sp34)) :=
  propLogic44 _ _ _ fact748 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp61)))
private theorem fact1026 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic44 _ _ _ fact751 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp61)))
private theorem fact1027 : ¬(PrespectralSpace (sp34)) :=
  propLogic44 _ _ _ fact753 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp61)))
private theorem fact1028 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic4 _ _ fact725 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp61)))
private theorem fact1029 : TopologyByExample.CoherentSpace (sp34) :=
  propLogic57 _ _ _ Shared03.fact251 fact1028 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp61)))
private theorem fact1030 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic44 _ _ _ fact759 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp61)))
private theorem fact1031 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic44 _ _ _ fact762 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp61)))
private theorem fact1032 : ¬(Finite (sp34)) :=
  propLogic44 _ _ _ fact758 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp61)))
private theorem fact1033 : ¬(Countable (sp34)) :=
  propLogic44 _ _ _ fact746 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp61)))
private theorem fact1034 : ¬(FirstCountableTopology (sp34)) :=
  propLogic44 _ _ _ fact768 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp61)))
private theorem fact1035 : ¬(SecondCountableTopology (sp34)) :=
  propLogic44 _ _ _ fact757 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp61)))
private theorem fact1036 : BaireSpace (sp34) :=
  propLogic57 _ _ _ Shared03.fact249 fact771 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp61)))
private theorem fact1037 : T0Space (sp34) :=
  propLogic57 _ _ _ Shared03.fact257 fact742 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp61)))
private theorem fact1038 : TopologyByExample.TDSpace (sp37) :=
  propLogic70 _ _ fact735 («conditional_rule.closed-extension-t-d» (X := (sp61)))
private theorem fact1039 : ¬(T1Space (sp37)) :=
  have h2668 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h2668
  have _h2667 : Nonempty (sp61) := (by
    let X := ℝ
    let h_uncountable := h2668
    exact (TopologyByExample.CocountableTopology.nonempty))
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp61)))
private theorem fact1040 : ¬(TopologyByExample.KCSpace (sp37)) :=
  have h2672 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h2672
  have _h2671 : Nonempty (sp61) := (by
    let X := ℝ
    let h_uncountable := h2672
    exact (TopologyByExample.CocountableTopology.nonempty))
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp61)))
private theorem fact1041 : ¬(T2Space (sp37)) :=
  have h2676 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h2676
  have _h2675 : Nonempty (sp61) := (by
    let X := ℝ
    let h_uncountable := h2676
    exact (TopologyByExample.CocountableTopology.nonempty))
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp61)))
private theorem fact1042 : TopologyByExample.DSpace (sp37) :=
  propLogic70 _ _ fact721 («conditional_rule.closed-extension-d-space» (X := (sp61)))
private theorem fact1043 : TopologyByExample.WellFilteredSpace (sp37) :=
  propLogic70 _ _ fact726 («conditional_rule.closed-extension-well-filtered» (X := (sp61)))
private theorem fact1044 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic69 _ _ fact717 («conditional_rule.closed-extension-sober» (X := (sp61)))
private theorem fact1045 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic48 _ _ fact733 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp61)))
private theorem fact1046 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic71 _ _ _ fact736 («conditional_rule.closed-extension-scott» (X := (sp61)))
private theorem fact1047 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic69 _ _ fact739 («conditional_rule.closed-extension-b-space» (X := (sp61)))
private theorem fact1048 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic69 _ _ fact738 («conditional_rule.closed-extension-c-space» (X := (sp61)))
private theorem fact1049 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic69 _ _ fact743 («conditional_rule.closed-extension-core-compact» (X := (sp61)))
private theorem fact1050 : ¬(CompactSpace (sp37)) :=
  propLogic69 _ _ fact748 («conditional_rule.closed-extension-compact» (X := (sp61)))
private theorem fact1051 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic69 _ _ fact751 («conditional_rule.closed-extension-locally-compact» (X := (sp61)))
private theorem fact1052 : ¬(PrespectralSpace (sp37)) :=
  propLogic69 _ _ fact753 («conditional_rule.closed-extension-compact-open-basis» (X := (sp61)))
private theorem fact1053 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic70 _ _ fact1028 («conditional_rule.closed-extension-coherent» (X := (sp61)))
private theorem fact1054 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic69 _ _ fact759 («conditional_rule.closed-extension-noetherian» (X := (sp61)))
private theorem fact1055 : ¬(ZeroDimensionalSpace (sp37)) :=
  have h2706 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h2706
  have _h2705 : Nonempty (sp61) := (by
    let X := ℝ
    let h_uncountable := h2706
    exact (TopologyByExample.CocountableTopology.nonempty))
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp61)))
private theorem fact1056 : ¬(Finite (sp37)) :=
  propLogic69 _ _ fact758 («conditional_rule.closed-extension-finite» (X := (sp61)))
private theorem fact1057 : ¬(Countable (sp37)) :=
  propLogic69 _ _ fact746 («conditional_rule.closed-extension-countable» (X := (sp61)))
private theorem fact1058 : ¬(FirstCountableTopology (sp37)) :=
  propLogic69 _ _ fact768 («conditional_rule.closed-extension-first-countable» (X := (sp61)))
private theorem fact1059 : ¬(SecondCountableTopology (sp37)) :=
  propLogic69 _ _ fact757 («conditional_rule.closed-extension-second-countable» (X := (sp61)))
private theorem fact1060 : BaireSpace (sp37) :=
  propLogic45 _ («conditional_rule.closed-extension-baire» (X := (sp61)))
private theorem fact1061 : T0Space (sp37) :=
  propLogic70 _ _ fact742 («conditional_rule.closed-extension-t0» (X := (sp61)))
private theorem fact1062 : T1Space (OnePoint TopologyByExample.ArensFort) :=
  propLogic70 _ _ Shared03.fact11 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.ArensFort)))
private theorem fact1063 : TopologyByExample.TDSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic4 _ _ fact1062 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (OnePoint TopologyByExample.ArensFort)))
private theorem fact1064 : TopologyByExample.TDSpace (sp33) :=
  propLogic61 _ _ _ fact1063 fact735 («conditional_rule.sum-t-d» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp61)))
private theorem fact1065 : T1Space (sp33) :=
  propLogic61 _ _ _ fact1062 fact720 («conditional_rule.sum-t1» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp61)))
private theorem fact1066 : ¬(TopologyByExample.KCSpace (OnePoint TopologyByExample.ArensFort)) := TopologyByExample.DomainTheorySeedValues.opcArensFort_not_kcSpace
private theorem fact1067 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic52 _ _ _ fact1066 («conditional_rule.sum-kc-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp61)))
private theorem fact1068 : ¬(T2Space (sp33)) :=
  propLogic54 _ _ _ fact718 («conditional_rule.sum-t2» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp61)))
private theorem fact1069 : TopologyByExample.DSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic4 _ _ fact1062 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (OnePoint TopologyByExample.ArensFort)))
private theorem fact1070 : TopologyByExample.DSpace (sp33) :=
  propLogic61 _ _ _ fact1069 fact721 («conditional_rule.sum-d-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp61)))
private theorem fact1071 : TopologyByExample.WellFilteredSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic89 _ _ _ _ _ _ _ _ _ _ Shared03.fact10 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ArensFort)))
private theorem fact1072 : TopologyByExample.WellFilteredSpace (sp33) :=
  propLogic61 _ _ _ fact1071 fact726 («conditional_rule.sum-well-filtered» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp61)))
private theorem fact1073 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic54 _ _ _ fact717 («conditional_rule.sum-sober» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp61)))
private theorem fact1074 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic54 _ _ _ fact733 («conditional_rule.sum-alexandrov» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp61)))
private theorem fact1075 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic54 _ _ _ fact736 («conditional_rule.sum-scott» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp61)))
private theorem fact1076 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic54 _ _ _ fact739 («conditional_rule.sum-b-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp61)))
private theorem fact1077 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic54 _ _ _ fact738 («conditional_rule.sum-c-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp61)))
private theorem fact1078 : ¬(TopologyByExample.CoreCompactSpace (sp33)) :=
  propLogic54 _ _ _ fact743 («conditional_rule.sum-core-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp61)))
private theorem fact1079 : ¬(CompactSpace (sp33)) :=
  propLogic54 _ _ _ fact748 («conditional_rule.sum-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp61)))
private theorem fact1080 : ¬(LocallyCompactSpace (sp33)) :=
  propLogic54 _ _ _ fact751 («conditional_rule.sum-locally-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp61)))
private theorem fact1081 : ¬(PrespectralSpace (sp33)) :=
  propLogic54 _ _ _ fact753 («conditional_rule.sum-compact-open-basis» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp61)))
private theorem fact1082 : TopologyByExample.CoherentSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic84 _ _ _ _ _ _ _ _ _ _ Shared03.fact10 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ArensFort)))
private theorem fact1083 : TopologyByExample.CoherentSpace (sp33) :=
  propLogic61 _ _ _ fact1082 fact1028 («conditional_rule.sum-coherent» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp61)))
private theorem fact1084 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic54 _ _ _ fact759 («conditional_rule.sum-noetherian» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp61)))
private theorem fact1085 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic54 _ _ _ fact762 («conditional_rule.sum-zero-dimensional» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp61)))
private theorem fact1086 : ¬(Finite (sp33)) :=
  propLogic54 _ _ _ fact758 («conditional_rule.sum-finite» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp61)))
private theorem fact1087 : ¬(Countable (sp33)) :=
  propLogic54 _ _ _ fact746 («conditional_rule.sum-countable» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp61)))
private theorem fact1088 : ¬(FirstCountableTopology (sp33)) :=
  propLogic54 _ _ _ fact768 («conditional_rule.sum-first-countable» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp61)))
private theorem fact1089 : ¬(SecondCountableTopology (sp33)) :=
  propLogic54 _ _ _ fact757 («conditional_rule.sum-second-countable» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp61)))
private theorem fact1090 : TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic70 _ _ Shared03.fact7 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.ArensFort)))
private theorem fact1091 : BaireSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic4 _ _ fact1090 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (OnePoint TopologyByExample.ArensFort)))
private theorem fact1092 : BaireSpace (sp33) :=
  propLogic61 _ _ _ fact1091 fact771 («conditional_rule.sum-baire» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp61)))
private theorem fact1093 : T0Space (OnePoint TopologyByExample.ArensFort) :=
  propLogic70 _ _ Shared03.fact9 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.ArensFort)))
private theorem fact1094 : T0Space (sp33) :=
  propLogic61 _ _ _ fact1093 fact742 («conditional_rule.sum-t0» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp61)))
private theorem fact1095 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic43 _ _ fact1013 («conditional_rule.open-extension-t-d» (X := (sp34)))
private theorem fact1096 : ¬(T1Space (sp18)) :=
  have h2788 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  let : Nonempty TopologyByExample.SpecRealSpace := h2788
  have _h2787 : Nonempty (sp34) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (sp34)))
private theorem fact1097 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have h2792 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  let : Nonempty TopologyByExample.SpecRealSpace := h2792
  have _h2791 : Nonempty (sp34) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (sp34)))
private theorem fact1098 : ¬(T2Space (sp18)) :=
  have h2796 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  let : Nonempty TopologyByExample.SpecRealSpace := h2796
  have _h2795 : Nonempty (sp34) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (sp34)))
private theorem fact1099 : TopologyByExample.DSpace (sp18) :=
  propLogic40 _ _ fact1017 («conditional_rule.open-extension-d-space» (X := (sp34)))
private theorem fact1100 : TopologyByExample.WellFilteredSpace (sp18) :=
  propLogic40 _ _ fact1018 («conditional_rule.open-extension-well-filtered» (X := (sp34)))
private theorem fact1101 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic43 _ _ fact1019 («conditional_rule.open-extension-sober» (X := (sp34)))
private theorem fact1102 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic43 _ _ fact1020 («conditional_rule.open-extension-alexandrov» (X := (sp34)))
private theorem fact1103 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic43 _ _ fact1021 («conditional_rule.open-extension-scott» (X := (sp34)))
private theorem fact1104 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic43 _ _ fact1022 («conditional_rule.open-extension-b-space» (X := (sp34)))
private theorem fact1105 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic43 _ _ fact1023 («conditional_rule.open-extension-c-space» (X := (sp34)))
private theorem fact1106 : ¬(TopologyByExample.CoreCompactSpace (sp18)) :=
  propLogic43 _ _ fact1024 («conditional_rule.open-extension-core-compact» (X := (sp34)))
private theorem fact1107 : CompactSpace (sp18) :=
  propLogic45 _ («conditional_rule.open-extension-compact» (X := (sp34)))
private theorem fact1108 : ¬(LocallyCompactSpace (sp18)) :=
  propLogic43 _ _ fact1026 («conditional_rule.open-extension-locally-compact» (X := (sp34)))
private theorem fact1109 : ¬(PrespectralSpace (sp18)) :=
  propLogic43 _ _ fact1027 («conditional_rule.open-extension-compact-open-basis» (X := (sp34)))
private theorem fact1110 : TopologyByExample.CoherentSpace (sp18) :=
  propLogic40 _ _ fact1029 («conditional_rule.open-extension-coherent» (X := (sp34)))
private theorem fact1111 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic43 _ _ fact1030 («conditional_rule.open-extension-noetherian» (X := (sp34)))
private theorem fact1112 : ¬(ZeroDimensionalSpace (sp18)) :=
  have h2826 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  let : Nonempty TopologyByExample.SpecRealSpace := h2826
  have _h2825 : Nonempty (sp34) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp34)))
private theorem fact1113 : ¬(Finite (sp18)) :=
  propLogic43 _ _ fact1032 («conditional_rule.open-extension-finite» (X := (sp34)))
private theorem fact1114 : ¬(Countable (sp18)) :=
  propLogic43 _ _ fact1033 («conditional_rule.open-extension-countable» (X := (sp34)))
private theorem fact1115 : ¬(FirstCountableTopology (sp18)) :=
  propLogic43 _ _ fact1034 («conditional_rule.open-extension-first-countable» (X := (sp34)))
private theorem fact1116 : ¬(SecondCountableTopology (sp18)) :=
  propLogic43 _ _ fact1035 («conditional_rule.open-extension-second-countable» (X := (sp34)))
private theorem fact1117 : BaireSpace (sp18) :=
  propLogic40 _ _ fact1036 («conditional_rule.open-extension-baire» (X := (sp34)))
private theorem fact1118 : T0Space (sp18) :=
  propLogic40 _ _ fact1037 («conditional_rule.open-extension-t0» (X := (sp34)))
private theorem fact1119 : TopologyByExample.TDSpace (sp39) :=
  propLogic40 _ _ fact735 («conditional_rule.open-extension-t-d» (X := (sp61)))
private theorem fact1120 : ¬(T1Space (sp39)) :=
  have h2844 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h2844
  have _h2843 : Nonempty (sp61) := (by
    let X := ℝ
    let h_uncountable := h2844
    exact (TopologyByExample.CocountableTopology.nonempty))
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (sp61)))
private theorem fact1121 : ¬(TopologyByExample.KCSpace (sp39)) :=
  have h2848 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h2848
  have _h2847 : Nonempty (sp61) := (by
    let X := ℝ
    let h_uncountable := h2848
    exact (TopologyByExample.CocountableTopology.nonempty))
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (sp61)))
private theorem fact1122 : ¬(T2Space (sp39)) :=
  have h2852 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h2852
  have _h2851 : Nonempty (sp61) := (by
    let X := ℝ
    let h_uncountable := h2852
    exact (TopologyByExample.CocountableTopology.nonempty))
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (sp61)))
private theorem fact1123 : TopologyByExample.DSpace (sp39) :=
  propLogic40 _ _ fact721 («conditional_rule.open-extension-d-space» (X := (sp61)))
private theorem fact1124 : TopologyByExample.WellFilteredSpace (sp39) :=
  propLogic40 _ _ fact726 («conditional_rule.open-extension-well-filtered» (X := (sp61)))
private theorem fact1125 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic43 _ _ fact717 («conditional_rule.open-extension-sober» (X := (sp61)))
private theorem fact1126 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic43 _ _ fact733 («conditional_rule.open-extension-alexandrov» (X := (sp61)))
private theorem fact1127 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic43 _ _ fact736 («conditional_rule.open-extension-scott» (X := (sp61)))
private theorem fact1128 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic43 _ _ fact739 («conditional_rule.open-extension-b-space» (X := (sp61)))
private theorem fact1129 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic43 _ _ fact738 («conditional_rule.open-extension-c-space» (X := (sp61)))
private theorem fact1130 : ¬(TopologyByExample.CoreCompactSpace (sp39)) :=
  propLogic43 _ _ fact743 («conditional_rule.open-extension-core-compact» (X := (sp61)))
private theorem fact1131 : CompactSpace (sp39) :=
  propLogic45 _ («conditional_rule.open-extension-compact» (X := (sp61)))
private theorem fact1132 : ¬(LocallyCompactSpace (sp39)) :=
  propLogic43 _ _ fact751 («conditional_rule.open-extension-locally-compact» (X := (sp61)))
private theorem fact1133 : ¬(PrespectralSpace (sp39)) :=
  propLogic43 _ _ fact753 («conditional_rule.open-extension-compact-open-basis» (X := (sp61)))
private theorem fact1134 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic40 _ _ fact1028 («conditional_rule.open-extension-coherent» (X := (sp61)))
private theorem fact1135 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic43 _ _ fact759 («conditional_rule.open-extension-noetherian» (X := (sp61)))
private theorem fact1136 : ¬(ZeroDimensionalSpace (sp39)) :=
  have h2882 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h2882
  have _h2881 : Nonempty (sp61) := (by
    let X := ℝ
    let h_uncountable := h2882
    exact (TopologyByExample.CocountableTopology.nonempty))
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp61)))
private theorem fact1137 : ¬(Finite (sp39)) :=
  propLogic43 _ _ fact758 («conditional_rule.open-extension-finite» (X := (sp61)))
private theorem fact1138 : ¬(Countable (sp39)) :=
  propLogic43 _ _ fact746 («conditional_rule.open-extension-countable» (X := (sp61)))
private theorem fact1139 : ¬(FirstCountableTopology (sp39)) :=
  propLogic43 _ _ fact768 («conditional_rule.open-extension-first-countable» (X := (sp61)))
private theorem fact1140 : ¬(SecondCountableTopology (sp39)) :=
  propLogic43 _ _ fact757 («conditional_rule.open-extension-second-countable» (X := (sp61)))
private theorem fact1141 : BaireSpace (sp39) :=
  propLogic40 _ _ fact771 («conditional_rule.open-extension-baire» (X := (sp61)))
private theorem fact1142 : T0Space (sp39) :=
  propLogic40 _ _ fact742 («conditional_rule.open-extension-t0» (X := (sp61)))
private theorem fact1143 : TopologyByExample.TDSpace (sp2) :=
  propLogic40 _ _ fact46 («conditional_rule.closed-extension-t-d» (X := (sp9)))
private theorem fact1144 : ¬(T1Space (sp2)) :=
  have h2901 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := h2901
  have h2900 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := inferInstance
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := h2900
  have _h2899 : Nonempty (sp9) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp9)))
private theorem fact1145 : ¬(TopologyByExample.KCSpace (sp2)) :=
  have h2906 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := h2906
  have h2905 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := inferInstance
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := h2905
  have _h2904 : Nonempty (sp9) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp9)))
private theorem fact1146 : ¬(T2Space (sp2)) :=
  have h2911 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := h2911
  have h2910 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := inferInstance
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := h2910
  have _h2909 : Nonempty (sp9) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp9)))
private theorem fact1147 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic43 _ _ fact53 («conditional_rule.closed-extension-d-space» (X := (sp9)))
private theorem fact1148 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic43 _ _ fact54 («conditional_rule.closed-extension-well-filtered» (X := (sp9)))
private theorem fact1149 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic43 _ _ fact55 («conditional_rule.closed-extension-sober» (X := (sp9)))
private theorem fact1150 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic65 _ _ fact56 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp9)))
private theorem fact1151 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic66 _ _ _ fact57 («conditional_rule.closed-extension-scott» (X := (sp9)))
private theorem fact1152 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic43 _ _ fact58 («conditional_rule.closed-extension-b-space» (X := (sp9)))
private theorem fact1153 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic43 _ _ fact59 («conditional_rule.closed-extension-c-space» (X := (sp9)))
private theorem fact1154 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic40 _ _ fact61 («conditional_rule.closed-extension-core-compact» (X := (sp9)))
private theorem fact1155 : CompactSpace (sp2) :=
  propLogic40 _ _ fact63 («conditional_rule.closed-extension-compact» (X := (sp9)))
private theorem fact1156 : LocallyCompactSpace (sp2) :=
  propLogic40 _ _ fact65 («conditional_rule.closed-extension-locally-compact» (X := (sp9)))
private theorem fact1157 : PrespectralSpace (sp2) :=
  propLogic40 _ _ fact68 («conditional_rule.closed-extension-compact-open-basis» (X := (sp9)))
private theorem fact1158 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic40 _ _ fact72 («conditional_rule.closed-extension-coherent» (X := (sp9)))
private theorem fact1159 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic43 _ _ fact74 («conditional_rule.closed-extension-noetherian» (X := (sp9)))
private theorem fact1160 : ¬(ZeroDimensionalSpace (sp2)) :=
  have h2942 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := h2942
  have h2941 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := inferInstance
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := h2941
  have _h2940 : Nonempty (sp9) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp9)))
private theorem fact1161 : ¬(Finite (sp2)) :=
  propLogic43 _ _ fact78 («conditional_rule.closed-extension-finite» (X := (sp9)))
private theorem fact1162 : ¬(Countable (sp2)) :=
  propLogic43 _ _ fact80 («conditional_rule.closed-extension-countable» (X := (sp9)))
private theorem fact1163 : ¬(FirstCountableTopology (sp2)) :=
  propLogic43 _ _ fact81 («conditional_rule.closed-extension-first-countable» (X := (sp9)))
private theorem fact1164 : ¬(SecondCountableTopology (sp2)) :=
  propLogic43 _ _ fact83 («conditional_rule.closed-extension-second-countable» (X := (sp9)))
private theorem fact1165 : BaireSpace (sp2) :=
  propLogic45 _ («conditional_rule.closed-extension-baire» (X := (sp9)))
private theorem fact1166 : T0Space (sp2) :=
  propLogic40 _ _ fact86 («conditional_rule.closed-extension-t0» (X := (sp9)))
private theorem fact1167 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic59 _ _ _ fact896 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp51)))
private theorem fact1168 : ¬(T1Space (sp10)) :=
  propLogic60 _ _ _ fact47 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp51)))
private theorem fact1169 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic60 _ _ _ fact49 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp51)))
private theorem fact1170 : ¬(T2Space (sp10)) :=
  propLogic60 _ _ _ fact51 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp51)))
private theorem fact1171 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := TopologyByExample.DomainTheorySeedValues.eitherOr_dSpace
private theorem fact1172 : TopologyByExample.DSpace (sp10) :=
  propLogic58 _ _ _ fact1171 fact904 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp51)))
private theorem fact1173 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic59 _ _ _ fact906 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp51)))
private theorem fact1174 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic59 _ _ _ fact908 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp51)))
private theorem fact1175 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic59 _ _ _ fact910 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp51)))
private theorem fact1176 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic59 _ _ _ fact912 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp51)))
private theorem fact1177 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic59 _ _ _ fact914 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp51)))
private theorem fact1178 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic59 _ _ _ fact916 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp51)))
private theorem fact1179 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic58 _ _ _ fact60 fact918 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp51)))
private theorem fact1180 : CompactSpace (sp10) :=
  propLogic58 _ _ _ fact62 fact920 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp51)))
private theorem fact1181 : LocallyCompactSpace (sp10) :=
  propLogic58 _ _ _ fact64 fact922 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp51)))
private theorem fact1182 : PrespectralSpace (sp51) :=
  propLogic1 _ _ _ Shared03.fact50 Shared03.fact253 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1183 : PrespectralSpace (sp10) :=
  propLogic58 _ _ _ fact66 fact1182 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp51)))
private theorem fact1184 : TopologicalSpace.NoetherianSpace (sp51) :=
  propLogic1 _ _ _ Shared03.fact47 Shared03.fact250 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1185 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic4 _ _ fact1184 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (sp51)))
private theorem fact1186 : TopologyByExample.CoherentSpace (sp10) :=
  propLogic58 _ _ _ fact69 fact1185 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp51)))
private theorem fact1187 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic60 _ _ _ fact73 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp51)))
private theorem fact1188 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic60 _ _ _ fact75 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp51)))
private theorem fact1189 : ¬(Finite (sp10)) :=
  propLogic60 _ _ _ fact77 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp51)))
private theorem fact1190 : ¬(Countable (sp10)) :=
  propLogic60 _ _ _ fact79 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp51)))
private theorem fact1191 : ¬(FirstCountableTopology (sp10)) :=
  propLogic59 _ _ _ fact933 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp51)))
private theorem fact1192 : ¬(SecondCountableTopology (sp10)) :=
  propLogic60 _ _ _ fact82 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp51)))
private theorem fact1193 : BaireSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic80 _ _ _ Shared02.fact35 Shared01.fact179 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
private theorem fact1194 : BaireSpace (sp10) :=
  propLogic58 _ _ _ fact1193 fact937 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp51)))
private theorem fact1195 : T0Space (sp10) :=
  propLogic58 _ _ _ fact85 fact939 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp51)))
private theorem fact1196 : TopologyByExample.TDSpace (sp31) :=
  propLogic57 _ _ _ fact45 Shared03.fact59 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact1197 : ¬(T1Space (sp31)) :=
  propLogic46 _ _ _ fact47 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact1198 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic44 _ _ _ Shared03.fact58 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact1199 : ¬(T2Space (sp31)) :=
  propLogic44 _ _ _ Shared03.fact62 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact1200 : TopologyByExample.DSpace (sp31) :=
  propLogic57 _ _ _ fact1171 Shared03.fact41 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact1201 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic44 _ _ _ Shared03.fact42 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact1202 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic44 _ _ _ Shared03.fact43 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact1203 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic44 _ _ _ Shared03.fact39 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact1204 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic44 _ _ _ Shared03.fact60 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact1205 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic44 _ _ _ Shared03.fact45 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact1206 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic44 _ _ _ Shared03.fact44 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact1207 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic57 _ _ _ fact60 Shared03.fact52 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact1208 : CompactSpace (sp31) :=
  propLogic57 _ _ _ fact62 Shared03.fact49 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact1209 : LocallyCompactSpace (sp31) :=
  propLogic57 _ _ _ fact64 Shared03.fact51 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact1210 : PrespectralSpace (sp31) :=
  propLogic57 _ _ _ fact66 Shared03.fact50 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact1211 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic57 _ _ _ fact69 Shared03.fact48 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact1212 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic46 _ _ _ fact73 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact1213 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic44 _ _ _ Shared03.fact64 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact1214 : ¬(Finite (sp31)) :=
  propLogic44 _ _ _ Shared03.fact57 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact1215 : ¬(Countable (sp31)) :=
  propLogic44 _ _ _ Shared03.fact55 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact1216 : ¬(FirstCountableTopology (sp31)) :=
  propLogic44 _ _ _ Shared03.fact38 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact1217 : ¬(SecondCountableTopology (sp31)) :=
  propLogic44 _ _ _ Shared03.fact56 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact1218 : BaireSpace (sp31) :=
  propLogic57 _ _ _ fact1193 Shared03.fact46 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact1219 : T0Space (sp31) :=
  propLogic57 _ _ _ fact85 Shared03.fact61 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact1220 : TopologyByExample.TDSpace (sp28) :=
  propLogic40 _ _ fact0 («conditional_rule.closed-extension-t-d» (X := (sp50)))
private theorem fact1221 : ¬(T1Space (sp28)) :=
  have h3065 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h3066 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h3065
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h3066
  have h3067 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h3065
    let h_uncountable := h3066
    exact (inferInstance))
  let : Infinite ℝ := h3067
  have h3064 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h3065
    let h_uncountable := h3066
    let h_infinite := h3067
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℝ) := h3064
  have h3068 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  let : Nonempty TopologyByExample.NatUpperSpace := h3068
  have _h3063 : Nonempty (sp50) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp50)))
private theorem fact1222 : ¬(TopologyByExample.KCSpace (sp28)) :=
  have h3073 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h3074 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h3073
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h3074
  have h3075 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h3073
    let h_uncountable := h3074
    exact (inferInstance))
  let : Infinite ℝ := h3075
  have h3072 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h3073
    let h_uncountable := h3074
    let h_infinite := h3075
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℝ) := h3072
  have h3076 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  let : Nonempty TopologyByExample.NatUpperSpace := h3076
  have _h3071 : Nonempty (sp50) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp50)))
private theorem fact1223 : ¬(T2Space (sp28)) :=
  have h3081 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h3082 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h3081
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h3082
  have h3083 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h3081
    let h_uncountable := h3082
    exact (inferInstance))
  let : Infinite ℝ := h3083
  have h3080 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h3081
    let h_uncountable := h3082
    let h_infinite := h3083
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℝ) := h3080
  have h3084 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  let : Nonempty TopologyByExample.NatUpperSpace := h3084
  have _h3079 : Nonempty (sp50) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp50)))
private theorem fact1224 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic43 _ _ fact8 («conditional_rule.closed-extension-d-space» (X := (sp50)))
private theorem fact1225 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic43 _ _ fact10 («conditional_rule.closed-extension-well-filtered» (X := (sp50)))
private theorem fact1226 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic43 _ _ fact12 («conditional_rule.closed-extension-sober» (X := (sp50)))
private theorem fact1227 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic65 _ _ fact14 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp50)))
private theorem fact1228 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic66 _ _ _ fact16 («conditional_rule.closed-extension-scott» (X := (sp50)))
private theorem fact1229 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic43 _ _ fact18 («conditional_rule.closed-extension-b-space» (X := (sp50)))
private theorem fact1230 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic43 _ _ fact20 («conditional_rule.closed-extension-c-space» (X := (sp50)))
private theorem fact1231 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic40 _ _ fact22 («conditional_rule.closed-extension-core-compact» (X := (sp50)))
private theorem fact1232 : CompactSpace (sp28) :=
  propLogic40 _ _ fact24 («conditional_rule.closed-extension-compact» (X := (sp50)))
private theorem fact1233 : LocallyCompactSpace (sp28) :=
  propLogic40 _ _ fact26 («conditional_rule.closed-extension-locally-compact» (X := (sp50)))
private theorem fact1234 : PrespectralSpace (sp28) :=
  propLogic40 _ _ fact67 («conditional_rule.closed-extension-compact-open-basis» (X := (sp50)))
private theorem fact1235 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic40 _ _ fact71 («conditional_rule.closed-extension-coherent» (X := (sp50)))
private theorem fact1236 : TopologicalSpace.NoetherianSpace (sp28) :=
  propLogic40 _ _ fact70 («conditional_rule.closed-extension-noetherian» (X := (sp50)))
private theorem fact1237 : ¬(ZeroDimensionalSpace (sp28)) :=
  have h3115 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h3116 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h3115
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h3116
  have h3117 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h3115
    let h_uncountable := h3116
    exact (inferInstance))
  let : Infinite ℝ := h3117
  have h3114 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h3115
    let h_uncountable := h3116
    let h_infinite := h3117
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℝ) := h3114
  have h3118 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  let : Nonempty TopologyByExample.NatUpperSpace := h3118
  have _h3113 : Nonempty (sp50) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp50)))
private theorem fact1238 : ¬(Finite (sp28)) :=
  propLogic43 _ _ fact33 («conditional_rule.closed-extension-finite» (X := (sp50)))
private theorem fact1239 : ¬(Countable (sp28)) :=
  propLogic43 _ _ fact35 («conditional_rule.closed-extension-countable» (X := (sp50)))
private theorem fact1240 : ¬(FirstCountableTopology (sp28)) :=
  propLogic43 _ _ fact37 («conditional_rule.closed-extension-first-countable» (X := (sp50)))
private theorem fact1241 : ¬(SecondCountableTopology (sp28)) :=
  propLogic43 _ _ fact39 («conditional_rule.closed-extension-second-countable» (X := (sp50)))
private theorem fact1242 : BaireSpace (sp28) :=
  propLogic45 _ («conditional_rule.closed-extension-baire» (X := (sp50)))
private theorem fact1243 : T0Space (sp28) :=
  propLogic40 _ _ fact43 («conditional_rule.closed-extension-t0» (X := (sp50)))
private theorem fact1244 : TopologyByExample.TDSpace (sp55) :=
  propLogic40 _ _ Shared03.fact59 («conditional_rule.open-extension-t-d» (X := (CofiniteTopology ℝ)))
private theorem fact1245 : ¬(T1Space (sp55)) :=
  have h3136 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h3137 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h3136
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h3137
  have h3138 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h3136
    let h_uncountable := h3137
    exact (inferInstance))
  let : Infinite ℝ := h3138
  have _h3135 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h3136
    let h_uncountable := h3137
    let h_infinite := h3138
    exact (inferInstance))
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (CofiniteTopology ℝ)))
private theorem fact1246 : ¬(TopologyByExample.KCSpace (sp55)) :=
  have h3142 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h3143 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h3142
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h3143
  have h3144 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h3142
    let h_uncountable := h3143
    exact (inferInstance))
  let : Infinite ℝ := h3144
  have _h3141 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h3142
    let h_uncountable := h3143
    let h_infinite := h3144
    exact (inferInstance))
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (CofiniteTopology ℝ)))
private theorem fact1247 : ¬(T2Space (sp55)) :=
  have h3148 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h3149 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h3148
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h3149
  have h3150 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h3148
    let h_uncountable := h3149
    exact (inferInstance))
  let : Infinite ℝ := h3150
  have _h3147 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h3148
    let h_uncountable := h3149
    let h_infinite := h3150
    exact (inferInstance))
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (CofiniteTopology ℝ)))
private theorem fact1248 : TopologyByExample.DSpace (sp55) :=
  propLogic40 _ _ Shared03.fact41 («conditional_rule.open-extension-d-space» (X := (CofiniteTopology ℝ)))
private theorem fact1249 : ¬(TopologyByExample.WellFilteredSpace (sp55)) :=
  propLogic43 _ _ Shared03.fact42 («conditional_rule.open-extension-well-filtered» (X := (CofiniteTopology ℝ)))
private theorem fact1250 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic43 _ _ Shared03.fact43 («conditional_rule.open-extension-sober» (X := (CofiniteTopology ℝ)))
private theorem fact1251 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic43 _ _ Shared03.fact39 («conditional_rule.open-extension-alexandrov» (X := (CofiniteTopology ℝ)))
private theorem fact1252 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic43 _ _ Shared03.fact60 («conditional_rule.open-extension-scott» (X := (CofiniteTopology ℝ)))
private theorem fact1253 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic43 _ _ Shared03.fact45 («conditional_rule.open-extension-b-space» (X := (CofiniteTopology ℝ)))
private theorem fact1254 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic43 _ _ Shared03.fact44 («conditional_rule.open-extension-c-space» (X := (CofiniteTopology ℝ)))
private theorem fact1255 : TopologyByExample.CoreCompactSpace (sp55) :=
  propLogic40 _ _ Shared03.fact52 («conditional_rule.open-extension-core-compact» (X := (CofiniteTopology ℝ)))
private theorem fact1256 : CompactSpace (sp55) :=
  propLogic45 _ («conditional_rule.open-extension-compact» (X := (CofiniteTopology ℝ)))
private theorem fact1257 : LocallyCompactSpace (sp55) :=
  propLogic40 _ _ Shared03.fact51 («conditional_rule.open-extension-locally-compact» (X := (CofiniteTopology ℝ)))
private theorem fact1258 : PrespectralSpace (sp55) :=
  propLogic40 _ _ Shared03.fact50 («conditional_rule.open-extension-compact-open-basis» (X := (CofiniteTopology ℝ)))
private theorem fact1259 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic40 _ _ Shared03.fact48 («conditional_rule.open-extension-coherent» (X := (CofiniteTopology ℝ)))
private theorem fact1260 : TopologicalSpace.NoetherianSpace (sp55) :=
  propLogic40 _ _ Shared03.fact47 («conditional_rule.open-extension-noetherian» (X := (CofiniteTopology ℝ)))
private theorem fact1261 : ¬(ZeroDimensionalSpace (sp55)) :=
  have h3180 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h3181 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h3180
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h3181
  have h3182 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h3180
    let h_uncountable := h3181
    exact (inferInstance))
  let : Infinite ℝ := h3182
  have _h3179 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h3180
    let h_uncountable := h3181
    let h_infinite := h3182
    exact (inferInstance))
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (CofiniteTopology ℝ)))
private theorem fact1262 : ¬(Finite (sp55)) :=
  propLogic43 _ _ Shared03.fact57 («conditional_rule.open-extension-finite» (X := (CofiniteTopology ℝ)))
private theorem fact1263 : ¬(Countable (sp55)) :=
  propLogic43 _ _ Shared03.fact55 («conditional_rule.open-extension-countable» (X := (CofiniteTopology ℝ)))
private theorem fact1264 : ¬(FirstCountableTopology (sp55)) :=
  propLogic43 _ _ Shared03.fact38 («conditional_rule.open-extension-first-countable» (X := (CofiniteTopology ℝ)))
private theorem fact1265 : ¬(SecondCountableTopology (sp55)) :=
  propLogic43 _ _ Shared03.fact56 («conditional_rule.open-extension-second-countable» (X := (CofiniteTopology ℝ)))
private theorem fact1266 : BaireSpace (sp55) :=
  propLogic40 _ _ Shared03.fact46 («conditional_rule.open-extension-baire» (X := (CofiniteTopology ℝ)))
private theorem fact1267 : T0Space (sp55) :=
  propLogic40 _ _ Shared03.fact61 («conditional_rule.open-extension-t0» (X := (CofiniteTopology ℝ)))
private theorem fact1268 : ¬(TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have h3199 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3200 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3199
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3200
  have _h3198 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3199
    let h_nonempty := h3200
    exact (inferInstance))
  have _h3201 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact170 («conditional_rule.product-t-d» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1269 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic44 _ _ _ fact1268 («conditional_rule.sum-t-d» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1270 : ¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have h3207 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3208 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3207
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3208
  have _h3206 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3207
    let h_nonempty := h3208
    exact (inferInstance))
  have _h3209 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic52 _ _ _ Shared00.fact46 («conditional_rule.product-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1271 : ¬(T1Space (sp3)) :=
  propLogic44 _ _ _ fact1270 («conditional_rule.sum-t1» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1272 : ¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have h3215 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3216 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3215
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3216
  have _h3214 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3215
    let h_nonempty := h3216
    exact (inferInstance))
  have _h3217 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic56 _ _ _ Shared00.fact43 («conditional_rule.product-kc-space-factors» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1273 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic44 _ _ _ fact1272 («conditional_rule.sum-kc-space» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1274 : ¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have h3223 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3224 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3223
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3224
  have _h3222 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3223
    let h_nonempty := h3224
    exact (inferInstance))
  have _h3225 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic52 _ _ _ Shared00.fact47 («conditional_rule.product-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1275 : ¬(T2Space (sp3)) :=
  propLogic44 _ _ _ fact1274 («conditional_rule.sum-t2» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1276 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have h3231 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3232 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3231
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3232
  have _h3230 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3231
    let h_nonempty := h3232
    exact (inferInstance))
  have _h3233 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic52 _ _ _ Shared00.fact37 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1277 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic44 _ _ _ fact1276 («conditional_rule.sum-d-space» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1278 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have h3239 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3240 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3239
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3240
  have _h3238 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3239
    let h_nonempty := h3240
    exact (inferInstance))
  have _h3241 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic51 _ _ _ _ _ Shared00.fact42 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1279 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic44 _ _ _ fact1278 («conditional_rule.sum-well-filtered» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1280 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have h3247 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3248 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3247
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3248
  have _h3246 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3247
    let h_nonempty := h3248
    exact (inferInstance))
  have _h3249 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic52 _ _ _ Shared00.fact44 («conditional_rule.product-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1281 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic44 _ _ _ fact1280 («conditional_rule.sum-sober» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1282 : ¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have h3255 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3256 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3255
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3256
  have _h3254 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3255
    let h_nonempty := h3256
    exact (inferInstance))
  have _h3257 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact171 («conditional_rule.product-alexandrov» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1283 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic44 _ _ _ fact1282 («conditional_rule.sum-alexandrov» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1284 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have h3263 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3264 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3263
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3264
  have _h3262 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3263
    let h_nonempty := h3264
    exact (inferInstance))
  have _h3265 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic51 _ _ _ _ _ Shared00.fact39 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1285 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic44 _ _ _ fact1284 («conditional_rule.sum-scott» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1286 : TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic1 _ _ _ Shared00.fact20 Shared03.fact172 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1287 : TopologyByExample.BSpace (sp3) :=
  propLogic57 _ _ _ fact265 fact1286 («conditional_rule.sum-b-space» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1288 : TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic1 _ _ _ Shared00.fact22 Shared03.fact173 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1289 : TopologyByExample.CSpace (sp3) :=
  propLogic57 _ _ _ fact269 fact1288 («conditional_rule.sum-c-space» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1290 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic1 _ _ _ Shared00.fact35 Shared03.fact183 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1291 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic57 _ _ _ fact273 fact1290 («conditional_rule.sum-core-compact» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1292 : ¬(CompactSpace (sp3)) :=
  propLogic46 _ _ _ fact277 («conditional_rule.sum-compact» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1293 : LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic1 _ _ _ Shared00.fact34 Shared03.fact174 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1294 : LocallyCompactSpace (sp3) :=
  propLogic57 _ _ _ fact280 fact1293 («conditional_rule.sum-locally-compact» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1295 : PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic1 _ _ _ Shared00.fact26 Shared03.fact182 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1296 : PrespectralSpace (sp3) :=
  propLogic57 _ _ _ fact284 fact1295 («conditional_rule.sum-compact-open-basis» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1297 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic46 _ _ _ fact288 («conditional_rule.sum-coherent» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1298 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic46 _ _ _ fact291 («conditional_rule.sum-noetherian» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1299 : ¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have h3297 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3298 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3297
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3298
  have _h3296 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3297
    let h_nonempty := h3298
    exact (inferInstance))
  have _h3299 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic52 _ _ _ Shared00.fact48 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1300 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic44 _ _ _ fact1299 («conditional_rule.sum-zero-dimensional» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1301 : ¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have h3305 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3306 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3305
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3306
  have _h3304 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3305
    let h_nonempty := h3306
    exact (inferInstance))
  have _h3307 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic52 _ _ _ Shared00.fact40 («conditional_rule.product-finite» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1302 : ¬(Finite (sp3)) :=
  propLogic44 _ _ _ fact1301 («conditional_rule.sum-finite» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1303 : ¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have h3313 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3314 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3313
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3314
  have _h3312 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3313
    let h_nonempty := h3314
    exact (inferInstance))
  have _h3315 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic52 _ _ _ Shared00.fact36 («conditional_rule.product-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1304 : ¬(Countable (sp3)) :=
  propLogic44 _ _ _ fact1303 («conditional_rule.sum-countable» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1305 : FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic1 _ _ _ Shared00.fact41 Shared03.fact187 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1306 : FirstCountableTopology (sp3) :=
  propLogic57 _ _ _ fact299 fact1305 («conditional_rule.sum-first-countable» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1307 : ¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have _h3324 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic48 _ _ Shared00.fact31 («conditional_rule.product-second-countable-first-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1308 : ¬(SecondCountableTopology (sp3)) :=
  propLogic44 _ _ _ fact1307 («conditional_rule.sum-second-countable» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1309 : BaireSpace (sp47) :=
  have _h3329 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have h3331 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h3331
  have h3332 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3331
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h3332
  have _h3330 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3331
    let h_infinite := h3332
    exact (inferInstance))
  propLogic67 _ _ _ _ _ _ _ Shared03.fact218 Shared02.fact17 Shared02.fact30 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1310 : BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  have h3336 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3337 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3336
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3337
  have _h3335 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3336
    let h_nonempty := h3337
    exact (inferInstance))
  have _h3338 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic67 _ _ _ _ _ _ _ Shared00.fact21 Shared03.fact174 Shared03.fact177 («conditional_rule.product-baire-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1311 : BaireSpace (sp3) :=
  propLogic57 _ _ _ fact1309 fact1310 («conditional_rule.sum-baire» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1312 : T0Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic1 _ _ _ Shared00.fact38 Shared03.fact169 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1313 : T0Space (sp3) :=
  propLogic57 _ _ _ fact309 fact1312 («conditional_rule.sum-t0» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1314 : TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic1 _ _ _ Shared00.fact45 Shared02.fact201 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1315 : TopologyByExample.TDSpace (sp8) :=
  propLogic58 _ _ _ Shared02.fact29 fact1314 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1316 : ¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have h3352 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3353 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3352
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3353
  have _h3351 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3352
    let h_nonempty := h3353
    exact (inferInstance))
  have _h3354 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic52 _ _ _ Shared00.fact46 («conditional_rule.product-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1317 : ¬(T1Space (sp8)) :=
  propLogic59 _ _ _ fact1316 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1318 : ¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have h3360 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3361 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3360
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3361
  have _h3359 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3360
    let h_nonempty := h3361
    exact (inferInstance))
  have _h3362 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic56 _ _ _ Shared00.fact43 («conditional_rule.product-kc-space-factors» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1319 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic59 _ _ _ fact1318 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1320 : ¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have h3368 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3369 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3368
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3369
  have _h3367 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3368
    let h_nonempty := h3369
    exact (inferInstance))
  have _h3370 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic52 _ _ _ Shared00.fact47 («conditional_rule.product-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1321 : ¬(T2Space (sp8)) :=
  propLogic59 _ _ _ fact1320 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1322 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have h3376 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3377 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3376
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3377
  have _h3375 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3376
    let h_nonempty := h3377
    exact (inferInstance))
  have _h3378 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic52 _ _ _ Shared00.fact37 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1323 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic59 _ _ _ fact1322 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1324 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have h3384 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3385 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3384
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3385
  have _h3383 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3384
    let h_nonempty := h3385
    exact (inferInstance))
  have _h3386 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic51 _ _ _ _ _ Shared00.fact42 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1325 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic59 _ _ _ fact1324 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1326 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have h3392 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3393 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3392
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3393
  have _h3391 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3392
    let h_nonempty := h3393
    exact (inferInstance))
  have _h3394 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic52 _ _ _ Shared00.fact44 («conditional_rule.product-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1327 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic59 _ _ _ fact1326 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1328 : AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic1 _ _ _ Shared00.fact19 Shared02.fact184 (fun _ _ ↦ «conditional_rule.product-alexandrov.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1329 : AlexandrovDiscrete (sp8) :=
  propLogic58 _ _ _ Shared02.fact3 fact1328 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1330 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have h3404 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3405 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3404
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3405
  have _h3403 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3404
    let h_nonempty := h3405
    exact (inferInstance))
  have _h3406 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic51 _ _ _ _ _ Shared00.fact39 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1331 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic59 _ _ _ fact1330 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1332 : TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic1 _ _ _ Shared00.fact20 Shared02.fact185 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1333 : TopologyByExample.BSpace (sp8) :=
  propLogic58 _ _ _ Shared02.fact4 fact1332 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1334 : TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic1 _ _ _ Shared00.fact22 Shared02.fact186 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1335 : TopologyByExample.CSpace (sp8) :=
  propLogic58 _ _ _ Shared02.fact7 fact1334 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1336 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic1 _ _ _ Shared00.fact35 Shared02.fact191 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1337 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic58 _ _ _ Shared02.fact18 fact1336 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1338 : ¬(CompactSpace (sp8)) :=
  propLogic60 _ _ _ Shared02.fact13 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1339 : LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic1 _ _ _ Shared00.fact34 Shared02.fact190 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1340 : LocallyCompactSpace (sp8) :=
  propLogic58 _ _ _ Shared02.fact17 fact1339 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1341 : PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic1 _ _ _ Shared00.fact26 Shared02.fact189 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1342 : PrespectralSpace (sp8) :=
  propLogic58 _ _ _ Shared02.fact14 fact1341 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1343 : ¬(TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have h3434 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3435 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3434
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3435
  have _h3433 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3434
    let h_nonempty := h3435
    exact (inferInstance))
  have _h3436 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic53 _ _ _ _ _ Shared02.fact187 («conditional_rule.product-coherent-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1344 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic59 _ _ _ fact1343 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1345 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic60 _ _ _ Shared02.fact23 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1346 : ¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have h3444 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3445 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3444
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3445
  have _h3443 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3444
    let h_nonempty := h3445
    exact (inferInstance))
  have _h3446 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic52 _ _ _ Shared00.fact48 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1347 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic59 _ _ _ fact1346 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1348 : ¬(Finite (sp8)) :=
  propLogic60 _ _ _ Shared02.fact12 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1349 : ¬(Countable (sp8)) :=
  propLogic60 _ _ _ Shared02.fact19 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1350 : FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic1 _ _ _ Shared00.fact41 Shared02.fact195 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1351 : FirstCountableTopology (sp8) :=
  propLogic58 _ _ _ Shared02.fact22 fact1350 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1352 : ¬(SecondCountableTopology (sp8)) :=
  propLogic60 _ _ _ Shared02.fact26 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1353 : BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  have h3462 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3463 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3462
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3463
  have _h3461 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3462
    let h_nonempty := h3463
    exact (inferInstance))
  have _h3464 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic67 _ _ _ _ _ _ _ Shared00.fact21 Shared02.fact190 Shared02.fact205 («conditional_rule.product-baire-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1354 : BaireSpace (sp8) :=
  propLogic58 _ _ _ Shared02.fact6 fact1353 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1355 : T0Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic1 _ _ _ Shared00.fact38 Shared02.fact200 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1356 : T0Space (sp8) :=
  propLogic58 _ _ _ Shared02.fact28 fact1355 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1357 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic46 _ _ _ Shared03.fact170 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact1358 : ¬(T1Space (sp6)) :=
  propLogic46 _ _ _ Shared03.fact190 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact1359 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic46 _ _ _ Shared03.fact188 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact1360 : ¬(T2Space (sp6)) :=
  propLogic46 _ _ _ Shared03.fact191 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact1361 : ¬(TopologyByExample.DSpace (sp22)) :=
  propLogic46 _ _ _ Shared01.fact214 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact1362 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic44 _ _ _ fact1361 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact1363 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic46 _ _ _ Shared01.fact221 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact1364 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic44 _ _ _ fact1363 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact1365 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic46 _ _ _ Shared01.fact222 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact1366 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic44 _ _ _ fact1365 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact1367 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic46 _ _ _ Shared03.fact171 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact1368 : TopologyByExample.DSpace (sp47) :=
  propLogic1 _ _ _ Shared03.fact227 Shared02.fact21 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1369 : TopologyByExample.ScottTopologySpace (sp47) :=
  propLogic17 _ _ _ fact269 fact1368 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (sp47)))
private theorem fact1370 : TopologyByExample.ScottTopologySpace (sp22) :=
  propLogic57 _ _ _ Shared01.fact218 fact1369 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact1371 : TopologyByExample.ScottTopologySpace (sp6) :=
  propLogic57 _ _ _ Shared03.fact189 fact1370 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact1372 : TopologyByExample.BSpace (sp22) :=
  propLogic57 _ _ _ Shared01.fact204 fact265 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact1373 : TopologyByExample.BSpace (sp6) :=
  propLogic57 _ _ _ Shared03.fact172 fact1372 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact1374 : TopologyByExample.CSpace (sp22) :=
  propLogic57 _ _ _ Shared01.fact206 fact269 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact1375 : TopologyByExample.CSpace (sp6) :=
  propLogic57 _ _ _ Shared03.fact173 fact1374 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact1376 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic57 _ _ _ Shared01.fact212 fact273 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact1377 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic57 _ _ _ Shared03.fact183 fact1376 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact1378 : ¬(CompactSpace (sp22)) :=
  propLogic44 _ _ _ fact277 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact1379 : ¬(CompactSpace (sp6)) :=
  propLogic44 _ _ _ fact1378 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact1380 : LocallyCompactSpace (sp22) :=
  propLogic57 _ _ _ Shared01.fact211 fact280 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact1381 : LocallyCompactSpace (sp6) :=
  propLogic57 _ _ _ Shared03.fact174 fact1380 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact1382 : PrespectralSpace (sp22) :=
  propLogic57 _ _ _ Shared01.fact210 fact284 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact1383 : PrespectralSpace (sp6) :=
  propLogic57 _ _ _ Shared03.fact182 fact1382 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact1384 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic44 _ _ _ fact288 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact1385 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic44 _ _ _ fact1384 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact1386 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic44 _ _ _ fact291 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact1387 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic44 _ _ _ fact1386 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact1388 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic46 _ _ _ Shared03.fact193 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact1389 : ¬(Finite (sp6)) :=
  propLogic46 _ _ _ Shared03.fact185 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact1390 : ¬(Countable (sp47)) :=
  have _h3540 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have h3542 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h3542
  have h3543 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3542
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h3543
  have _h3541 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3542
    let h_infinite := h3543
    exact (inferInstance))
  propLogic54 _ _ _ Shared02.fact19 («conditional_rule.product-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1391 : ¬(Countable (sp22)) :=
  propLogic44 _ _ _ fact1390 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact1392 : ¬(Countable (sp6)) :=
  propLogic44 _ _ _ fact1391 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact1393 : FirstCountableTopology (sp22) :=
  propLogic57 _ _ _ Shared01.fact216 fact299 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact1394 : FirstCountableTopology (sp6) :=
  propLogic57 _ _ _ Shared03.fact187 fact1393 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact1395 : ¬(SecondCountableTopology (sp47)) :=
  have _h3554 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  propLogic48 _ _ Shared02.fact26 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1396 : ¬(SecondCountableTopology (sp22)) :=
  propLogic44 _ _ _ fact1395 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact1397 : ¬(SecondCountableTopology (sp6)) :=
  propLogic44 _ _ _ fact1396 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact1398 : BaireSpace (sp22) :=
  propLogic57 _ _ _ Shared01.fact205 fact1309 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact1399 : BaireSpace (sp6) :=
  propLogic57 _ _ _ Shared03.fact178 fact1398 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact1400 : T0Space (sp22) :=
  propLogic57 _ _ _ Shared01.fact220 fact309 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact1401 : T0Space (sp6) :=
  propLogic57 _ _ _ Shared03.fact169 fact1400 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact1402 : TopologyByExample.TDSpace (sp22) :=
  propLogic57 _ _ _ Shared01.fact223 fact313 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact1403 : ¬(T1Space (sp22)) :=
  propLogic46 _ _ _ Shared01.fact224 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact1404 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic46 _ _ _ Shared01.fact217 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact1405 : ¬(T2Space (sp22)) :=
  propLogic46 _ _ _ Shared01.fact225 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact1406 : AlexandrovDiscrete (sp22) :=
  propLogic57 _ _ _ Shared01.fact203 fact322 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact1407 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic46 _ _ _ Shared01.fact227 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact1408 : ¬(Finite (sp22)) :=
  propLogic46 _ _ _ Shared01.fact215 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact1409 : ¬(T1Space (sp47)) :=
  have _h3581 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have h3583 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h3583
  have h3584 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3583
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h3584
  have _h3582 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3583
    let h_infinite := h3584
    exact (inferInstance))
  propLogic52 _ _ _ Shared03.fact241 («conditional_rule.product-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1410 : ¬(TopologyByExample.KCSpace (sp47)) :=
  have _h3587 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have h3589 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h3589
  have h3590 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3589
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h3590
  have _h3588 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3589
    let h_infinite := h3590
    exact (inferInstance))
  propLogic56 _ _ _ Shared03.fact231 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1411 : ¬(T2Space (sp47)) :=
  have _h3593 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have h3595 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h3595
  have h3596 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3595
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h3596
  have _h3594 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3595
    let h_infinite := h3596
    exact (inferInstance))
  propLogic52 _ _ _ Shared03.fact242 («conditional_rule.product-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1412 : TopologyByExample.SoberSpace (sp47) :=
  propLogic1 _ _ _ Shared03.fact238 Shared02.fact27 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1413 : TopologyByExample.WellFilteredSpace (sp47) :=
  propLogic0 _ _ fact1412 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp47)))
private theorem fact1414 : ¬(ZeroDimensionalSpace (sp47)) :=
  have _h3603 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have h3605 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h3605
  have h3606 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3605
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h3606
  have _h3604 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3605
    let h_infinite := h3606
    exact (inferInstance))
  propLogic52 _ _ _ Shared03.fact244 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1415 : ¬(Finite (sp47)) :=
  have _h3609 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have h3611 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h3611
  have h3612 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3611
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h3612
  have _h3610 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3611
    let h_infinite := h3612
    exact (inferInstance))
  propLogic54 _ _ _ Shared02.fact12 («conditional_rule.product-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1416 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic43 _ _ fact390 («conditional_rule.closed-extension-t-d» (X := (sp32)))
private theorem fact1417 : ¬(T1Space (sp13)) :=
  have h3618 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h3618
  have _h3617 : Nonempty (sp32) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp32)))
private theorem fact1418 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have h3622 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h3622
  have _h3621 : Nonempty (sp32) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp32)))
private theorem fact1419 : ¬(T2Space (sp13)) :=
  have h3626 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h3626
  have _h3625 : Nonempty (sp32) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp32)))
private theorem fact1420 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic43 _ _ fact394 («conditional_rule.closed-extension-d-space» (X := (sp32)))
private theorem fact1421 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic43 _ _ fact395 («conditional_rule.closed-extension-well-filtered» (X := (sp32)))
private theorem fact1422 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic43 _ _ fact396 («conditional_rule.closed-extension-sober» (X := (sp32)))
private theorem fact1423 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic65 _ _ fact397 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp32)))
private theorem fact1424 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic66 _ _ _ fact398 («conditional_rule.closed-extension-scott» (X := (sp32)))
private theorem fact1425 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic43 _ _ fact399 («conditional_rule.closed-extension-b-space» (X := (sp32)))
private theorem fact1426 : TopologyByExample.CSpace (sp13) :=
  propLogic40 _ _ fact400 («conditional_rule.closed-extension-c-space» (X := (sp32)))
private theorem fact1427 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic40 _ _ fact401 («conditional_rule.closed-extension-core-compact» (X := (sp32)))
private theorem fact1428 : ¬(CompactSpace (sp13)) :=
  propLogic43 _ _ fact402 («conditional_rule.closed-extension-compact» (X := (sp32)))
private theorem fact1429 : LocallyCompactSpace (sp13) :=
  propLogic40 _ _ fact403 («conditional_rule.closed-extension-locally-compact» (X := (sp32)))
private theorem fact1430 : ¬(PrespectralSpace (sp13)) :=
  propLogic43 _ _ fact404 («conditional_rule.closed-extension-compact-open-basis» (X := (sp32)))
private theorem fact1431 : TopologyByExample.CoherentSpace (sp13) :=
  propLogic40 _ _ fact405 («conditional_rule.closed-extension-coherent» (X := (sp32)))
private theorem fact1432 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic43 _ _ fact406 («conditional_rule.closed-extension-noetherian» (X := (sp32)))
private theorem fact1433 : ¬(ZeroDimensionalSpace (sp13)) :=
  have h3656 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h3656
  have _h3655 : Nonempty (sp32) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp32)))
private theorem fact1434 : ¬(Finite (sp13)) :=
  propLogic43 _ _ fact408 («conditional_rule.closed-extension-finite» (X := (sp32)))
private theorem fact1435 : ¬(Countable (sp13)) :=
  propLogic43 _ _ fact409 («conditional_rule.closed-extension-countable» (X := (sp32)))
private theorem fact1436 : FirstCountableTopology (sp13) :=
  propLogic40 _ _ fact410 («conditional_rule.closed-extension-first-countable» (X := (sp32)))
private theorem fact1437 : ¬(SecondCountableTopology (sp13)) :=
  propLogic43 _ _ fact411 («conditional_rule.closed-extension-second-countable» (X := (sp32)))
private theorem fact1438 : BaireSpace (sp13) :=
  propLogic45 _ («conditional_rule.closed-extension-baire» (X := (sp32)))
private theorem fact1439 : T0Space (sp13) :=
  propLogic40 _ _ fact413 («conditional_rule.closed-extension-t0» (X := (sp32)))
private theorem fact1440 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic59 _ _ _ fact1268 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1441 : ¬(T1Space (sp15)) :=
  propLogic59 _ _ _ fact1270 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1442 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic59 _ _ _ fact1272 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1443 : ¬(T2Space (sp15)) :=
  propLogic59 _ _ _ fact1274 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1444 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic59 _ _ _ fact1276 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1445 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic59 _ _ _ fact1278 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1446 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic59 _ _ _ fact1280 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1447 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic59 _ _ _ fact1282 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1448 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic59 _ _ _ fact1284 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1449 : TopologyByExample.BSpace (sp15) :=
  propLogic58 _ _ _ Shared02.fact4 fact1286 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1450 : TopologyByExample.CSpace (sp15) :=
  propLogic58 _ _ _ Shared02.fact7 fact1288 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1451 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic58 _ _ _ Shared02.fact18 fact1290 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1452 : ¬(CompactSpace (sp15)) :=
  propLogic60 _ _ _ Shared02.fact13 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1453 : LocallyCompactSpace (sp15) :=
  propLogic58 _ _ _ Shared02.fact17 fact1293 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1454 : PrespectralSpace (sp15) :=
  propLogic58 _ _ _ Shared02.fact14 fact1295 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1455 : TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic1 _ _ _ Shared00.fact23 Shared03.fact179 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1456 : TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic4 _ _ fact1455 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1457 : TopologyByExample.CoherentSpace (sp15) :=
  propLogic58 _ _ _ Shared02.fact11 fact1456 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1458 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic60 _ _ _ Shared02.fact23 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1459 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic59 _ _ _ fact1299 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1460 : ¬(Finite (sp15)) :=
  propLogic60 _ _ _ Shared02.fact12 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1461 : ¬(Countable (sp15)) :=
  propLogic60 _ _ _ Shared02.fact19 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1462 : FirstCountableTopology (sp15) :=
  propLogic58 _ _ _ Shared02.fact22 fact1305 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1463 : ¬(SecondCountableTopology (sp15)) :=
  propLogic60 _ _ _ Shared02.fact26 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1464 : BaireSpace (sp15) :=
  propLogic58 _ _ _ Shared02.fact6 fact1310 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1465 : T0Space (sp15) :=
  propLogic58 _ _ _ Shared02.fact28 fact1312 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1466 : TopologyByExample.TDSpace (sp35) :=
  propLogic57 _ _ _ Shared02.fact29 Shared00.fact45 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1467 : ¬(T1Space (sp35)) :=
  propLogic44 _ _ _ Shared00.fact46 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1468 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic44 _ _ _ Shared00.fact43 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1469 : ¬(T2Space (sp35)) :=
  propLogic44 _ _ _ Shared00.fact47 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1470 : ¬(TopologyByExample.DSpace (sp35)) :=
  propLogic44 _ _ _ Shared00.fact37 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1471 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic44 _ _ _ Shared00.fact42 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1472 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic44 _ _ _ Shared00.fact44 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1473 : AlexandrovDiscrete (sp35) :=
  propLogic57 _ _ _ Shared02.fact3 Shared00.fact19 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1474 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic44 _ _ _ Shared00.fact39 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1475 : TopologyByExample.BSpace (sp35) :=
  propLogic57 _ _ _ Shared02.fact4 Shared00.fact20 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1476 : TopologyByExample.CSpace (sp35) :=
  propLogic57 _ _ _ Shared02.fact7 Shared00.fact22 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1477 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic57 _ _ _ Shared02.fact18 Shared00.fact35 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1478 : ¬(CompactSpace (sp35)) :=
  propLogic46 _ _ _ Shared02.fact13 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1479 : LocallyCompactSpace (sp35) :=
  propLogic57 _ _ _ Shared02.fact17 Shared00.fact34 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1480 : PrespectralSpace (sp35) :=
  propLogic57 _ _ _ Shared02.fact14 Shared00.fact26 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1481 : TopologyByExample.CoherentSpace (sp35) :=
  propLogic57 _ _ _ Shared02.fact11 Shared00.fact24 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1482 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic46 _ _ _ Shared02.fact23 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1483 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic44 _ _ _ Shared00.fact48 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1484 : ¬(Finite (sp35)) :=
  propLogic44 _ _ _ Shared00.fact40 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1485 : ¬(Countable (sp35)) :=
  propLogic44 _ _ _ Shared00.fact36 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1486 : FirstCountableTopology (sp35) :=
  propLogic57 _ _ _ Shared02.fact22 Shared00.fact41 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1487 : ¬(SecondCountableTopology (sp35)) :=
  propLogic44 _ _ _ Shared00.fact31 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1488 : BaireSpace (sp35) :=
  propLogic57 _ _ _ Shared02.fact6 Shared00.fact21 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1489 : T0Space (sp35) :=
  propLogic57 _ _ _ Shared02.fact28 Shared00.fact38 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1490 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic46 _ _ _ Shared03.fact170 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1491 : ¬(T1Space (sp20)) :=
  propLogic46 _ _ _ Shared03.fact190 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1492 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic46 _ _ _ Shared03.fact188 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1493 : ¬(T2Space (sp20)) :=
  propLogic46 _ _ _ Shared03.fact191 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1494 : ¬(TopologyByExample.DSpace (sp43)) :=
  propLogic44 _ _ _ Shared01.fact214 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1495 : ¬(TopologyByExample.DSpace (sp20)) :=
  propLogic44 _ _ _ fact1494 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1496 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic44 _ _ _ Shared01.fact221 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1497 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic44 _ _ _ fact1496 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1498 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic44 _ _ _ Shared01.fact222 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1499 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic44 _ _ _ fact1498 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1500 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic46 _ _ _ Shared03.fact171 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1501 : TopologyByExample.ScottTopologySpace (sp43) :=
  propLogic57 _ _ _ Shared02.fact25 Shared01.fact218 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1502 : TopologyByExample.ScottTopologySpace (sp20) :=
  propLogic57 _ _ _ Shared03.fact189 fact1501 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1503 : TopologyByExample.BSpace (sp43) :=
  propLogic57 _ _ _ Shared02.fact4 Shared01.fact204 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1504 : TopologyByExample.BSpace (sp20) :=
  propLogic57 _ _ _ Shared03.fact172 fact1503 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1505 : TopologyByExample.CSpace (sp43) :=
  propLogic57 _ _ _ Shared02.fact7 Shared01.fact206 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1506 : TopologyByExample.CSpace (sp20) :=
  propLogic57 _ _ _ Shared03.fact173 fact1505 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1507 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic57 _ _ _ Shared02.fact18 Shared01.fact212 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1508 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic57 _ _ _ Shared03.fact183 fact1507 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1509 : ¬(CompactSpace (sp43)) :=
  propLogic46 _ _ _ Shared02.fact13 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1510 : ¬(CompactSpace (sp20)) :=
  propLogic44 _ _ _ fact1509 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1511 : LocallyCompactSpace (sp43) :=
  propLogic57 _ _ _ Shared02.fact17 Shared01.fact211 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1512 : LocallyCompactSpace (sp20) :=
  propLogic57 _ _ _ Shared03.fact174 fact1511 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1513 : PrespectralSpace (sp43) :=
  propLogic57 _ _ _ Shared02.fact14 Shared01.fact210 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1514 : PrespectralSpace (sp20) :=
  propLogic57 _ _ _ Shared03.fact182 fact1513 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1515 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic57 _ _ _ Shared02.fact11 Shared01.fact208 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1516 : TopologyByExample.CoherentSpace (sp20) :=
  propLogic57 _ _ _ Shared03.fact180 fact1515 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1517 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic46 _ _ _ Shared02.fact23 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1518 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic44 _ _ _ fact1517 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1519 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic46 _ _ _ Shared03.fact193 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1520 : ¬(Finite (sp20)) :=
  propLogic46 _ _ _ Shared03.fact185 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1521 : ¬(Countable (sp43)) :=
  propLogic46 _ _ _ Shared02.fact19 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1522 : ¬(Countable (sp20)) :=
  propLogic44 _ _ _ fact1521 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1523 : FirstCountableTopology (sp43) :=
  propLogic57 _ _ _ Shared02.fact22 Shared01.fact216 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1524 : FirstCountableTopology (sp20) :=
  propLogic57 _ _ _ Shared03.fact187 fact1523 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1525 : ¬(SecondCountableTopology (sp43)) :=
  propLogic46 _ _ _ Shared02.fact26 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1526 : ¬(SecondCountableTopology (sp20)) :=
  propLogic44 _ _ _ fact1525 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1527 : BaireSpace (sp43) :=
  propLogic57 _ _ _ Shared02.fact6 Shared01.fact205 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1528 : BaireSpace (sp20) :=
  propLogic57 _ _ _ Shared03.fact178 fact1527 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1529 : T0Space (sp43) :=
  propLogic57 _ _ _ Shared02.fact28 Shared01.fact220 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1530 : T0Space (sp20) :=
  propLogic57 _ _ _ Shared03.fact169 fact1529 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1531 : ¬(TopologyByExample.TDSpace (sp46)) :=
  propLogic52 _ _ _ Shared03.fact170 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1532 : ¬(T1Space (sp46)) :=
  propLogic52 _ _ _ Shared03.fact190 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1533 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic52 _ _ _ Shared03.fact188 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1534 : ¬(T2Space (sp46)) :=
  propLogic52 _ _ _ Shared03.fact191 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1535 : TopologyByExample.DSpace (sp46) :=
  propLogic61 _ _ _ Shared03.fact175 Shared02.fact21 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1536 : TopologyByExample.WellFilteredSpace (sp46) :=
  propLogic61 _ _ _ Shared03.fact177 Shared02.fact30 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1537 : TopologyByExample.SoberSpace (sp46) :=
  propLogic61 _ _ _ Shared03.fact176 Shared02.fact27 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1538 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic52 _ _ _ Shared03.fact171 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1539 : TopologyByExample.ScottTopologySpace (sp46) :=
  propLogic61 _ _ _ Shared03.fact189 Shared02.fact25 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1540 : TopologyByExample.BSpace (sp46) :=
  propLogic61 _ _ _ Shared03.fact172 Shared02.fact4 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1541 : TopologyByExample.CSpace (sp46) :=
  propLogic61 _ _ _ Shared03.fact173 Shared02.fact7 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1542 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic61 _ _ _ Shared03.fact183 Shared02.fact18 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1543 : ¬(CompactSpace (sp46)) :=
  propLogic54 _ _ _ Shared02.fact13 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1544 : LocallyCompactSpace (sp46) :=
  propLogic61 _ _ _ Shared03.fact174 Shared02.fact17 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1545 : PrespectralSpace (sp46) :=
  propLogic61 _ _ _ Shared03.fact182 Shared02.fact14 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1546 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic61 _ _ _ Shared03.fact180 Shared02.fact11 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1547 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic54 _ _ _ Shared02.fact23 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1548 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic52 _ _ _ Shared03.fact193 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1549 : ¬(Finite (sp46)) :=
  propLogic54 _ _ _ Shared02.fact12 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1550 : ¬(Countable (sp46)) :=
  propLogic54 _ _ _ Shared02.fact19 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1551 : FirstCountableTopology (sp46) :=
  propLogic61 _ _ _ Shared03.fact187 Shared02.fact22 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1552 : ¬(SecondCountableTopology (sp46)) :=
  propLogic54 _ _ _ Shared02.fact26 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1553 : BaireSpace (sp46) :=
  propLogic61 _ _ _ Shared03.fact178 Shared02.fact6 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1554 : T0Space (sp46) :=
  propLogic61 _ _ _ Shared03.fact169 Shared02.fact28 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1555 : TopologyByExample.TDSpace (sp43) :=
  propLogic57 _ _ _ Shared02.fact29 Shared01.fact223 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1556 : ¬(T1Space (sp43)) :=
  propLogic44 _ _ _ Shared01.fact224 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1557 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic44 _ _ _ Shared01.fact217 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1558 : ¬(T2Space (sp43)) :=
  propLogic44 _ _ _ Shared01.fact225 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1559 : AlexandrovDiscrete (sp43) :=
  propLogic57 _ _ _ Shared02.fact3 Shared01.fact203 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1560 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic44 _ _ _ Shared01.fact227 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1561 : ¬(Finite (sp43)) :=
  propLogic46 _ _ _ Shared02.fact12 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1562 : ¬(TopologyByExample.KCSpace (sp57)) :=
  have h3916 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3916
  have _h3915 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h3916
    exact (inferInstance))
  have _h3917 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic50 _ _ _ Shared03.fact32 («conditional_rule.product-kc-space-factors» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1563 : ¬(T2Space (sp57)) :=
  have h3921 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3921
  have _h3920 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h3921
    exact (inferInstance))
  have _h3922 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic44 _ _ _ Shared03.fact37 («conditional_rule.product-t2» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1564 : TopologyByExample.SoberSpace (sp57) :=
  propLogic22 _ _ _ Shared01.fact141 Shared03.fact21 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1565 : TopologyByExample.WellFilteredSpace (sp57) :=
  propLogic0 _ _ fact1564 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp57)))
private theorem fact1566 : ¬(AlexandrovDiscrete (sp57)) :=
  have h3930 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3930
  have _h3929 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h3930
    exact (inferInstance))
  have _h3931 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic44 _ _ _ Shared03.fact16 («conditional_rule.product-alexandrov» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1567 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  have h3935 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3935
  have _h3934 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h3935
    exact (inferInstance))
  have _h3936 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic42 _ _ _ _ _ Shared03.fact34 («conditional_rule.product-scott-transfers» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1568 : ¬(TopologyByExample.BSpace (sp57)) :=
  have h3940 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3940
  have _h3939 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h3940
    exact (inferInstance))
  have _h3941 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic44 _ _ _ Shared03.fact18 («conditional_rule.product-b-space» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1569 : ¬(TopologyByExample.CSpace (sp57)) :=
  have h3945 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3945
  have _h3944 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h3945
    exact (inferInstance))
  have _h3946 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic44 _ _ _ Shared03.fact17 («conditional_rule.product-c-space» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1570 : ¬(ZeroDimensionalSpace (sp57)) :=
  have h3950 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3950
  have _h3949 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h3950
    exact (inferInstance))
  have _h3951 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic44 _ _ _ Shared03.fact14 («conditional_rule.product-zero-dimensional» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1571 : ¬(Finite (sp57)) :=
  have h3955 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3955
  have _h3954 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h3955
    exact (inferInstance))
  have _h3956 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic44 _ _ _ Shared03.fact29 («conditional_rule.product-finite» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1572 : BaireSpace (sp57) :=
  have h3960 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3960
  have _h3959 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h3960
    exact (inferInstance))
  have _h3961 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic68 _ _ _ _ _ _ _ Shared01.fact125 Shared03.fact20 Shared03.fact22 («conditional_rule.product-baire-transfers» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1573 : TopologyByExample.TDSpace (sp23) :=
  propLogic40 _ _ fact574 («conditional_rule.closed-extension-t-d» (X := (sp42)))
private theorem fact1574 : ¬(T1Space (sp23)) :=
  have h3968 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3968
  have h3967 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3968
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h3967
  have _h3966 : Nonempty (sp42) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp42)))
private theorem fact1575 : ¬(TopologyByExample.KCSpace (sp23)) :=
  have h3973 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3973
  have h3972 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3973
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h3972
  have _h3971 : Nonempty (sp42) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp42)))
private theorem fact1576 : ¬(T2Space (sp23)) :=
  have h3978 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3978
  have h3977 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3978
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h3977
  have _h3976 : Nonempty (sp42) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp42)))
private theorem fact1577 : TopologyByExample.DSpace (sp23) :=
  propLogic40 _ _ fact580 («conditional_rule.closed-extension-d-space» (X := (sp42)))
private theorem fact1578 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic43 _ _ fact581 («conditional_rule.closed-extension-well-filtered» (X := (sp42)))
private theorem fact1579 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic43 _ _ fact582 («conditional_rule.closed-extension-sober» (X := (sp42)))
private theorem fact1580 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic65 _ _ fact583 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp42)))
private theorem fact1581 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic66 _ _ _ fact584 («conditional_rule.closed-extension-scott» (X := (sp42)))
private theorem fact1582 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic43 _ _ fact585 («conditional_rule.closed-extension-b-space» (X := (sp42)))
private theorem fact1583 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic43 _ _ fact586 («conditional_rule.closed-extension-c-space» (X := (sp42)))
private theorem fact1584 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic40 _ _ fact588 («conditional_rule.closed-extension-core-compact» (X := (sp42)))
private theorem fact1585 : ¬(CompactSpace (sp23)) :=
  propLogic43 _ _ fact590 («conditional_rule.closed-extension-compact» (X := (sp42)))
private theorem fact1586 : LocallyCompactSpace (sp23) :=
  propLogic40 _ _ fact592 («conditional_rule.closed-extension-locally-compact» (X := (sp42)))
private theorem fact1587 : PrespectralSpace (sp23) :=
  propLogic40 _ _ fact594 («conditional_rule.closed-extension-compact-open-basis» (X := (sp42)))
private theorem fact1588 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic43 _ _ fact596 («conditional_rule.closed-extension-coherent» (X := (sp42)))
private theorem fact1589 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic43 _ _ fact598 («conditional_rule.closed-extension-noetherian» (X := (sp42)))
private theorem fact1590 : ¬(ZeroDimensionalSpace (sp23)) :=
  have h4009 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h4009
  have h4008 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h4009
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h4008
  have _h4007 : Nonempty (sp42) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp42)))
private theorem fact1591 : ¬(Finite (sp23)) :=
  propLogic43 _ _ fact600 («conditional_rule.closed-extension-finite» (X := (sp42)))
private theorem fact1592 : Countable (sp23) :=
  propLogic40 _ _ fact602 («conditional_rule.closed-extension-countable» (X := (sp42)))
private theorem fact1593 : FirstCountableTopology (sp23) :=
  propLogic40 _ _ fact604 («conditional_rule.closed-extension-first-countable» (X := (sp42)))
private theorem fact1594 : SecondCountableTopology (sp23) :=
  propLogic40 _ _ fact606 («conditional_rule.closed-extension-second-countable» (X := (sp42)))
private theorem fact1595 : BaireSpace (sp23) :=
  propLogic45 _ («conditional_rule.closed-extension-baire» (X := (sp42)))
private theorem fact1596 : T0Space (sp23) :=
  propLogic40 _ _ fact609 («conditional_rule.closed-extension-t0» (X := (sp42)))
private theorem fact1597 : ¬(TopologyByExample.KCSpace (sp60)) :=
  propLogic44 _ _ _ Shared02.fact277 («conditional_rule.sum-kc-space» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1598 : ¬(T2Space (sp60)) :=
  propLogic44 _ _ _ Shared02.fact282 («conditional_rule.sum-t2» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1599 : TopologyByExample.WellFilteredSpace ℕ :=
  propLogic0 _ _ fact196 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (ℕ)))
private theorem fact1600 : TopologyByExample.WellFilteredSpace (sp60) :=
  propLogic57 _ _ _ fact1599 Shared02.fact284 («conditional_rule.sum-well-filtered» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1601 : TopologyByExample.SoberSpace (sp60) :=
  propLogic57 _ _ _ Shared01.fact141 Shared02.fact280 («conditional_rule.sum-sober» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1602 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic44 _ _ _ Shared02.fact262 («conditional_rule.sum-alexandrov» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1603 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic44 _ _ _ Shared02.fact279 («conditional_rule.sum-scott» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1604 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic44 _ _ _ Shared02.fact265 («conditional_rule.sum-b-space» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1605 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic44 _ _ _ Shared02.fact264 («conditional_rule.sum-c-space» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1606 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic44 _ _ _ Shared02.fact285 («conditional_rule.sum-zero-dimensional» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1607 : ¬(Finite (sp60)) :=
  propLogic46 _ _ _ Shared01.fact126 («conditional_rule.sum-finite» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1608 : BaireSpace (sp60) :=
  propLogic57 _ _ _ Shared01.fact125 Shared02.fact267 («conditional_rule.sum-baire» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1609 : TopologyByExample.TDSpace (sp56) :=
  propLogic57 _ _ _ Shared03.fact96 fact208 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1610 : ¬(T1Space (sp56)) :=
  propLogic46 _ _ _ Shared03.fact98 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1611 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic46 _ _ _ Shared03.fact86 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1612 : ¬(T2Space (sp56)) :=
  propLogic46 _ _ _ Shared03.fact99 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1613 : TopologyByExample.DSpace (sp56) :=
  propLogic57 _ _ _ Shared03.fact80 fact213 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1614 : TopologyByExample.WellFilteredSpace (OnePoint (ℕ)) :=
  propLogic89 _ _ _ _ _ _ _ _ _ _ Shared01.fact134 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℕ)))
private theorem fact1615 : TopologyByExample.WellFilteredSpace (sp56) :=
  propLogic57 _ _ _ Shared03.fact100 fact1614 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1616 : TopologyByExample.SoberSpace (OnePoint (ℕ)) :=
  propLogic90 _ _ _ _ _ _ _ _ _ _ Shared01.fact134 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℕ)))
private theorem fact1617 : TopologyByExample.SoberSpace (sp56) :=
  propLogic57 _ _ _ Shared03.fact93 fact1616 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1618 : ¬(DiscreteTopology (OnePoint (ℕ))) :=
  propLogic65 _ _ Shared01.fact127 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
private theorem fact1619 : ¬(AlexandrovDiscrete (OnePoint (ℕ))) :=
  propLogic7 _ _ _ fact207 fact1618 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact1620 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic44 _ _ _ fact1619 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1621 : ¬(TopologyByExample.ScottTopologySpace (OnePoint (ℕ))) :=
  propLogic12 _ _ _ fact208 fact1619 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (OnePoint (ℕ))))
private theorem fact1622 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic44 _ _ _ fact1621 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1623 : ¬(TopologyByExample.CSpace (OnePoint (ℕ))) :=
  propLogic12 _ _ _ fact208 fact1619 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (OnePoint (ℕ))))
private theorem fact1624 : ¬(TopologyByExample.BSpace (OnePoint (ℕ))) :=
  propLogic5 _ _ fact1623 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (OnePoint (ℕ))))
private theorem fact1625 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic44 _ _ _ fact1624 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1626 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic44 _ _ _ fact1623 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1627 : TopologyByExample.CoreCompactSpace (sp56) :=
  propLogic57 _ _ _ Shared03.fact78 fact226 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1628 : ¬(CompactSpace (sp56)) :=
  propLogic46 _ _ _ Shared03.fact74 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1629 : LocallyCompactSpace (sp56) :=
  propLogic57 _ _ _ Shared03.fact77 fact225 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1630 : PrespectralSpace (sp56) :=
  propLogic57 _ _ _ Shared03.fact75 fact231 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1631 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic57 _ _ _ Shared03.fact71 fact233 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1632 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic46 _ _ _ Shared03.fact87 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1633 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic46 _ _ _ Shared03.fact85 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1634 : ¬(Finite (sp56)) :=
  propLogic46 _ _ _ Shared03.fact81 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1635 : Countable (sp56) :=
  propLogic57 _ _ _ Shared03.fact79 fact241 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1636 : FirstCountableTopology (sp56) :=
  propLogic57 _ _ _ Shared03.fact82 fact657 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1637 : SecondCountableTopology (sp56) :=
  propLogic57 _ _ _ Shared03.fact92 fact659 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1638 : TopologyByExample.ScatteredSpace (OnePoint (ℕ)) :=
  propLogic70 _ _ Shared01.fact138 («conditional_rule.one-point-compactification-scattered» (X := (ℕ)))
private theorem fact1639 : BaireSpace (OnePoint (ℕ)) :=
  propLogic4 _ _ fact1638 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (OnePoint (ℕ))))
private theorem fact1640 : BaireSpace (sp56) :=
  propLogic57 _ _ _ Shared03.fact68 fact1639 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1641 : T0Space (sp56) :=
  propLogic57 _ _ _ Shared03.fact95 fact246 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1642 : TopologyByExample.TDSpace (sp58) :=
  propLogic40 _ _ fact208 («conditional_rule.open-extension-t-d» (X := (OnePoint (ℕ))))
private theorem fact1643 : PreconnectedSpace (sp58) :=
  propLogic45 _ («conditional_rule.open-extension-connected» (X := (OnePoint (ℕ))))
private theorem fact1644 : TopologyByExample.ScatteredSpace (sp58) :=
  propLogic40 _ _ fact1638 («conditional_rule.open-extension-scattered» (X := (OnePoint (ℕ))))
private theorem fact1645 : TotallyDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic17 _ _ _ fact1638 fact207 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (ℕ))))
private theorem fact1646 : TopologyByExample.HasDispersionPoint (sp58) :=
  propLogic91 _ _ fact1645 («conditional_rule.open-extension-dispersion-point» (X := (OnePoint (ℕ))))
private theorem fact1647 : TopologyByExample.HasIsolatedPoint (sp58) :=
  propLogic92 _ _ _ fact1644 fact1646 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-dispersion-point» (X := (sp58)) (h2 := h2))
private theorem fact1648 : ¬(Finite (sp58)) :=
  propLogic43 _ _ fact236 («conditional_rule.open-extension-finite» (X := (OnePoint (ℕ))))
private theorem fact1649 : ¬(Subsingleton (sp58)) :=
  propLogic10 _ _ fact1648 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (sp58)))
private theorem fact1650 : ¬(T1Space (sp58)) :=
  propLogic25 _ _ _ _ fact1643 fact1647 fact1649 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp58)))
private theorem fact1651 : PrespectralSpace (sp58) :=
  propLogic40 _ _ fact231 («conditional_rule.open-extension-compact-open-basis» (X := (OnePoint (ℕ))))
private theorem fact1652 : T2Space (OnePoint (ℕ)) :=
  propLogic93 _ _ _ Shared01.fact134 fact221 («conditional_rule.one-point-compactification-t2» (X := (ℕ)))
private theorem fact1653 : ¬(TopologyByExample.LocallyArcConnectedSpace (OnePoint (ℕ))) :=
  propLogic36 _ _ _ fact1638 fact1618 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact1654 : ¬(LocallyPathConnectedSpace (OnePoint (ℕ))) :=
  propLogic12 _ _ _ fact1652 fact1653 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (OnePoint (ℕ))))
private theorem fact1655 : ¬(LocallyPathConnectedSpace (sp58)) :=
  propLogic43 _ _ fact1654 («conditional_rule.open-extension-locally-path-connected» (X := (OnePoint (ℕ))))
private theorem fact1656 : ¬(IndiscreteTopology (sp58)) :=
  propLogic5 _ _ fact1655 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (sp58)))
private theorem fact1657 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic18 _ _ _ fact1643 fact1656 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp58)))
private theorem fact1658 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic2 _ _ _ fact1651 fact1657 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (sp58)))
private theorem fact1659 : CompactSpace (sp58) :=
  propLogic45 _ («conditional_rule.open-extension-compact» (X := (OnePoint (ℕ))))
private theorem fact1660 : Countable (sp58) :=
  propLogic40 _ _ fact241 («conditional_rule.open-extension-countable» (X := (OnePoint (ℕ))))
private theorem fact1661 : ¬(LocallyConnectedSpace (OnePoint (ℕ))) :=
  propLogic36 _ _ _ fact1645 fact1618 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact1662 : ¬(LocallyConnectedSpace (sp58)) :=
  propLogic43 _ _ fact1661 («conditional_rule.open-extension-locally-connected» (X := (OnePoint (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact1663 : ¬(∃ o : LinearOrder (sp58), @OrderTopology (sp58) _ o.toPreorder) := by
  have h4157 : (∃ o : LinearOrder (sp58), @OrderTopology (sp58) _ o.toPreorder) → (PreconnectedSpace (sp58)) → (LocallyConnectedSpace (sp58)) := by
    clear * - 
    let X : Type _ := sp58
    intro h1 h2
    let : PreconnectedSpace (sp58) := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace (sp58))
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace (sp58))
  have h4152 : ¬(∃ o : LinearOrder (sp58), @OrderTopology (sp58) _ o.toPreorder) := propLogic2 (PreconnectedSpace (sp58)) (∃ o : LinearOrder (sp58), @OrderTopology (sp58) _ o.toPreorder) (LocallyConnectedSpace (sp58)) fact1643 fact1662 h4157
  exact h4152
private theorem fact1664 : ¬(T2Space (sp58)) :=
  propLogic25 _ _ _ _ fact1659 fact1660 fact1663 (fun _ _ _ ↦ «conditional_rule.mazurkiewicz-sierpinski-countable-compact-t2-linearly-orderable» (X := (sp58)))
private theorem fact1665 : TopologyByExample.DSpace (sp58) :=
  propLogic40 _ _ fact213 («conditional_rule.open-extension-d-space» (X := (OnePoint (ℕ))))
private theorem fact1666 : TopologyByExample.WellFilteredSpace (sp58) :=
  propLogic40 _ _ fact1614 («conditional_rule.open-extension-well-filtered» (X := (OnePoint (ℕ))))
private theorem fact1667 : TopologyByExample.SoberSpace (sp58) :=
  propLogic40 _ _ fact1616 («conditional_rule.open-extension-sober» (X := (OnePoint (ℕ))))
private theorem fact1668 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic43 _ _ fact1619 («conditional_rule.open-extension-alexandrov» (X := (OnePoint (ℕ))))
private theorem fact1669 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic43 _ _ fact1621 («conditional_rule.open-extension-scott» (X := (OnePoint (ℕ))))
private theorem fact1670 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic43 _ _ fact1624 («conditional_rule.open-extension-b-space» (X := (OnePoint (ℕ))))
private theorem fact1671 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic43 _ _ fact1623 («conditional_rule.open-extension-c-space» (X := (OnePoint (ℕ))))
private theorem fact1672 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic40 _ _ fact226 («conditional_rule.open-extension-core-compact» (X := (OnePoint (ℕ))))
private theorem fact1673 : LocallyCompactSpace (sp58) :=
  propLogic40 _ _ fact225 («conditional_rule.open-extension-locally-compact» (X := (OnePoint (ℕ))))
private theorem fact1674 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic40 _ _ fact233 («conditional_rule.open-extension-coherent» (X := (OnePoint (ℕ))))
private theorem fact1675 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic43 _ _ fact237 («conditional_rule.open-extension-noetherian» (X := (OnePoint (ℕ))))
private theorem fact1676 : FirstCountableTopology (sp58) :=
  propLogic40 _ _ fact657 («conditional_rule.open-extension-first-countable» (X := (OnePoint (ℕ))))
private theorem fact1677 : SecondCountableTopology (sp58) :=
  propLogic40 _ _ fact659 («conditional_rule.open-extension-second-countable» (X := (OnePoint (ℕ))))
private theorem fact1678 : BaireSpace (sp58) :=
  propLogic40 _ _ fact1639 («conditional_rule.open-extension-baire» (X := (OnePoint (ℕ))))
private theorem fact1679 : T0Space (sp58) :=
  propLogic40 _ _ fact246 («conditional_rule.open-extension-t0» (X := (OnePoint (ℕ))))
private theorem fact1680 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic43 _ _ fact663 («conditional_rule.closed-extension-t-d» (X := (sp49)))
private theorem fact1681 : ¬(T1Space (sp26)) :=
  have h4194 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h4194
  have h4193 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h4194
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h4193
  have h4195 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h4195
  have _h4192 : Nonempty (sp49) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp49)))
private theorem fact1682 : ¬(TopologyByExample.KCSpace (sp26)) :=
  have h4200 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h4200
  have h4199 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h4200
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h4199
  have h4201 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h4201
  have _h4198 : Nonempty (sp49) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp49)))
private theorem fact1683 : ¬(T2Space (sp26)) :=
  have h4206 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h4206
  have h4205 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h4206
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h4205
  have h4207 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h4207
  have _h4204 : Nonempty (sp49) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp49)))
private theorem fact1684 : TopologyByExample.DSpace (sp26) :=
  propLogic40 _ _ fact667 («conditional_rule.closed-extension-d-space» (X := (sp49)))
private theorem fact1685 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic43 _ _ fact668 («conditional_rule.closed-extension-well-filtered» (X := (sp49)))
private theorem fact1686 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic43 _ _ fact669 («conditional_rule.closed-extension-sober» (X := (sp49)))
private theorem fact1687 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic65 _ _ fact670 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp49)))
private theorem fact1688 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic66 _ _ _ fact671 («conditional_rule.closed-extension-scott» (X := (sp49)))
private theorem fact1689 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic43 _ _ fact672 («conditional_rule.closed-extension-b-space» (X := (sp49)))
private theorem fact1690 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic43 _ _ fact673 («conditional_rule.closed-extension-c-space» (X := (sp49)))
private theorem fact1691 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic40 _ _ fact674 («conditional_rule.closed-extension-core-compact» (X := (sp49)))
private theorem fact1692 : CompactSpace (sp26) :=
  propLogic40 _ _ fact675 («conditional_rule.closed-extension-compact» (X := (sp49)))
private theorem fact1693 : LocallyCompactSpace (sp26) :=
  propLogic40 _ _ fact676 («conditional_rule.closed-extension-locally-compact» (X := (sp49)))
private theorem fact1694 : PrespectralSpace (sp26) :=
  propLogic40 _ _ fact677 («conditional_rule.closed-extension-compact-open-basis» (X := (sp49)))
private theorem fact1695 : TopologyByExample.CoherentSpace (sp26) :=
  propLogic40 _ _ fact679 («conditional_rule.closed-extension-coherent» (X := (sp49)))
private theorem fact1696 : TopologicalSpace.NoetherianSpace (sp26) :=
  propLogic40 _ _ fact678 («conditional_rule.closed-extension-noetherian» (X := (sp49)))
private theorem fact1697 : ¬(ZeroDimensionalSpace (sp26)) :=
  have h4238 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h4238
  have h4237 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h4238
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h4237
  have h4239 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h4239
  have _h4236 : Nonempty (sp49) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp49)))
private theorem fact1698 : ¬(Finite (sp26)) :=
  propLogic43 _ _ fact681 («conditional_rule.closed-extension-finite» (X := (sp49)))
private theorem fact1699 : Countable (sp26) :=
  propLogic40 _ _ fact682 («conditional_rule.closed-extension-countable» (X := (sp49)))
private theorem fact1700 : FirstCountableTopology (sp26) :=
  propLogic40 _ _ fact683 («conditional_rule.closed-extension-first-countable» (X := (sp49)))
private theorem fact1701 : SecondCountableTopology (sp26) :=
  propLogic40 _ _ fact684 («conditional_rule.closed-extension-second-countable» (X := (sp49)))
private theorem fact1702 : BaireSpace (sp26) :=
  propLogic45 _ («conditional_rule.closed-extension-baire» (X := (sp49)))
private theorem fact1703 : T0Space (sp26) :=
  propLogic40 _ _ fact686 («conditional_rule.closed-extension-t0» (X := (sp49)))
private theorem fact1704 : TopologyByExample.TDSpace (sp52) :=
  propLogic40 _ _ Shared01.fact114 («conditional_rule.closed-extension-t-d» (X := (CofiniteTopology ℕ)))
private theorem fact1705 : ¬(T1Space (sp52)) :=
  have h4257 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h4257
  have _h4256 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h4257
    exact (inferInstance))
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (CofiniteTopology ℕ)))
private theorem fact1706 : ¬(TopologyByExample.KCSpace (sp52)) :=
  have h4261 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h4261
  have _h4260 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h4261
    exact (inferInstance))
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (CofiniteTopology ℕ)))
private theorem fact1707 : ¬(T2Space (sp52)) :=
  have h4265 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h4265
  have _h4264 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h4265
    exact (inferInstance))
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (CofiniteTopology ℕ)))
private theorem fact1708 : TopologyByExample.DSpace (sp52) :=
  propLogic40 _ _ Shared01.fact86 («conditional_rule.closed-extension-d-space» (X := (CofiniteTopology ℕ)))
private theorem fact1709 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic43 _ _ Shared01.fact87 («conditional_rule.closed-extension-well-filtered» (X := (CofiniteTopology ℕ)))
private theorem fact1710 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic43 _ _ Shared01.fact88 («conditional_rule.closed-extension-sober» (X := (CofiniteTopology ℕ)))
private theorem fact1711 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic65 _ _ Shared01.fact84 («conditional_rule.closed-extension-alexandrov-reflection» (X := (CofiniteTopology ℕ)))
private theorem fact1712 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic66 _ _ _ Shared01.fact115 («conditional_rule.closed-extension-scott» (X := (CofiniteTopology ℕ)))
private theorem fact1713 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic43 _ _ Shared01.fact90 («conditional_rule.closed-extension-b-space» (X := (CofiniteTopology ℕ)))
private theorem fact1714 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic43 _ _ Shared01.fact89 («conditional_rule.closed-extension-c-space» (X := (CofiniteTopology ℕ)))
private theorem fact1715 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic40 _ _ Shared01.fact105 («conditional_rule.closed-extension-core-compact» (X := (CofiniteTopology ℕ)))
private theorem fact1716 : CompactSpace (sp52) :=
  propLogic40 _ _ Shared01.fact97 («conditional_rule.closed-extension-compact» (X := (CofiniteTopology ℕ)))
private theorem fact1717 : LocallyCompactSpace (sp52) :=
  propLogic40 _ _ Shared01.fact104 («conditional_rule.closed-extension-locally-compact» (X := (CofiniteTopology ℕ)))
private theorem fact1718 : PrespectralSpace (sp52) :=
  propLogic40 _ _ Shared01.fact98 («conditional_rule.closed-extension-compact-open-basis» (X := (CofiniteTopology ℕ)))
private theorem fact1719 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic40 _ _ Shared01.fact96 («conditional_rule.closed-extension-coherent» (X := (CofiniteTopology ℕ)))
private theorem fact1720 : TopologicalSpace.NoetherianSpace (sp52) :=
  propLogic40 _ _ Shared01.fact95 («conditional_rule.closed-extension-noetherian» (X := (CofiniteTopology ℕ)))
private theorem fact1721 : ¬(ZeroDimensionalSpace (sp52)) :=
  have h4295 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h4295
  have _h4294 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h4295
    exact (inferInstance))
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (CofiniteTopology ℕ)))
private theorem fact1722 : ¬(Finite (sp52)) :=
  propLogic43 _ _ Shared01.fact110 («conditional_rule.closed-extension-finite» (X := (CofiniteTopology ℕ)))
private theorem fact1723 : Countable (sp52) :=
  propLogic40 _ _ Shared01.fact91 («conditional_rule.closed-extension-countable» (X := (CofiniteTopology ℕ)))
private theorem fact1724 : FirstCountableTopology (sp52) :=
  propLogic40 _ _ Shared01.fact112 («conditional_rule.closed-extension-first-countable» (X := (CofiniteTopology ℕ)))
private theorem fact1725 : SecondCountableTopology (sp52) :=
  propLogic40 _ _ Shared01.fact111 («conditional_rule.closed-extension-second-countable» (X := (CofiniteTopology ℕ)))
private theorem fact1726 : BaireSpace (sp52) :=
  propLogic45 _ («conditional_rule.closed-extension-baire» (X := (CofiniteTopology ℕ)))
private theorem fact1727 : T0Space (sp52) :=
  propLogic40 _ _ Shared01.fact116 («conditional_rule.closed-extension-t0» (X := (CofiniteTopology ℕ)))
private theorem fact1728 : TopologyByExample.TDSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic57 _ _ _ Shared01.fact143 fact208 («conditional_rule.sum-t-d» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1729 : T1Space ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic57 _ _ _ Shared01.fact135 fact207 («conditional_rule.sum-t1» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1730 : TopologyByExample.KCSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic57 _ _ _ fact196 fact235 («conditional_rule.sum-kc-space» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1731 : T2Space ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic57 _ _ _ Shared01.fact134 fact1652 («conditional_rule.sum-t2» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1732 : TopologyByExample.DSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic57 _ _ _ Shared01.fact136 fact213 («conditional_rule.sum-d-space» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1733 : TopologyByExample.WellFilteredSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic57 _ _ _ fact1599 fact1614 («conditional_rule.sum-well-filtered» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1734 : TopologyByExample.SoberSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic57 _ _ _ Shared01.fact141 fact1616 («conditional_rule.sum-sober» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1735 : ¬(AlexandrovDiscrete ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic44 _ _ _ fact1619 («conditional_rule.sum-alexandrov» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1736 : ¬(TopologyByExample.ScottTopologySpace ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic44 _ _ _ fact1621 («conditional_rule.sum-scott» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1737 : ¬(TopologyByExample.BSpace ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic44 _ _ _ fact1624 («conditional_rule.sum-b-space» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1738 : ¬(TopologyByExample.CSpace ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic44 _ _ _ fact1623 («conditional_rule.sum-c-space» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1739 : TopologyByExample.CoreCompactSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic57 _ _ _ Shared01.fact131 fact226 («conditional_rule.sum-core-compact» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1740 : ¬(CompactSpace ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic46 _ _ _ Shared01.fact127 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1741 : LocallyCompactSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic57 _ _ _ Shared01.fact129 fact225 («conditional_rule.sum-locally-compact» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1742 : PrespectralSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic57 _ _ _ Shared01.fact130 fact231 («conditional_rule.sum-compact-open-basis» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1743 : TopologyByExample.CoherentSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic57 _ _ _ fact197 fact233 («conditional_rule.sum-coherent» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1744 : ¬(TopologicalSpace.NoetherianSpace ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic46 _ _ _ fact166 («conditional_rule.sum-noetherian» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1745 : ZeroDimensionalSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic57 _ _ _ Shared01.fact122 fact230 («conditional_rule.sum-zero-dimensional» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1746 : ¬(Finite ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic46 _ _ _ Shared01.fact126 («conditional_rule.sum-finite» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1747 : Countable ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic57 _ _ _ Shared01.fact132 fact241 («conditional_rule.sum-countable» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1748 : FirstCountableTopology ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic57 _ _ _ Shared01.fact137 fact657 («conditional_rule.sum-first-countable» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1749 : SecondCountableTopology ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic57 _ _ _ Shared01.fact140 fact659 («conditional_rule.sum-second-countable» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1750 : BaireSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic57 _ _ _ Shared01.fact125 fact1639 («conditional_rule.sum-baire» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1751 : T0Space ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic57 _ _ _ Shared01.fact142 fact246 («conditional_rule.sum-t0» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1752 : TopologyByExample.BSpace ℕ :=
  propLogic0 _ _ Shared01.fact123 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (ℕ)))
private theorem fact1753 : TopologyByExample.CSpace ℕ :=
  propLogic0 _ _ fact1752 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (ℕ)))
private theorem fact1754 : TopologyByExample.ScottTopologySpace ℕ :=
  propLogic17 _ _ _ fact1753 Shared01.fact136 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (ℕ)))
-- 10000000000111000000000: sum(telophase, product(cofinite-reals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness36 : (TopologyByExample.TDSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1, fact3, fact5, fact7, fact9, fact11, fact13, fact15, fact17, fact19, fact21, fact23, fact25, fact27, fact28, fact29, fact30, fact32, fact34, fact36, fact38, fact40, fact42⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises36 : Core.studyRow ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (14337 : Nat).testBit i.val) :=
  Core.mk_realises 14337 (dec_true fact1) (dec_false fact3) (dec_false fact5) (dec_false fact7) (dec_false fact9) (dec_false fact11) (dec_false fact13) (dec_false fact15) (dec_false fact17) (dec_false fact19) (dec_false fact21) (dec_true fact23) (dec_true fact25) (dec_true fact27) (dec_false fact28) (dec_false fact29) (dec_false fact30) (dec_false fact32) (dec_false fact34) (dec_false fact36) (dec_false fact38) (dec_false fact40) (dec_false fact42)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow36 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (14337 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact44, realises36⟩
-- 10000000000111110000000: sum(either-or, product(cofinite-reals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness115 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact46, fact48, fact50, fact52, fact53, fact54, fact55, fact56, fact57, fact58, fact59, fact61, fact63, fact65, fact68, fact72, fact74, fact76, fact78, fact80, fact81, fact83, fact84⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises115 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (63489 : Nat).testBit i.val) :=
  Core.mk_realises 63489 (dec_true fact46) (dec_false fact48) (dec_false fact50) (dec_false fact52) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_true fact61) (dec_true fact63) (dec_true fact65) (dec_true fact68) (dec_true fact72) (dec_false fact74) (dec_false fact76) (dec_false fact78) (dec_false fact80) (dec_false fact81) (dec_false fact83) (dec_false fact84)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow115 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (63489 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact86, realises115⟩
-- 10000000000111111000000: product(cofinite-reals, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness123 : (TopologyByExample.TDSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ∧ (TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) := ⟨fact0, fact2, fact4, fact6, fact8, fact10, fact12, fact14, fact16, fact18, fact20, fact22, fact24, fact26, fact67, fact71, fact70, fact31, fact33, fact35, fact37, fact39, fact41⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises123 : Core.studyRow ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (129025 : Nat).testBit i.val) :=
  Core.mk_realises 129025 (dec_true fact0) (dec_false fact2) (dec_false fact4) (dec_false fact6) (dec_false fact8) (dec_false fact10) (dec_false fact12) (dec_false fact14) (dec_false fact16) (dec_false fact18) (dec_false fact20) (dec_true fact22) (dec_true fact24) (dec_true fact26) (dec_true fact67) (dec_true fact71) (dec_true fact70) (dec_false fact31) (dec_false fact33) (dec_false fact35) (dec_false fact37) (dec_false fact39) (dec_false fact41)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow123 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (129025 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)), inferInstance, fact43, realises123⟩
-- 10001000000111111000000: open-extension(product(cofinite-naturals, cofinite-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness125 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) := ⟨fact88, fact89, fact90, fact91, fact93, fact95, fact97, fact99, fact101, fact103, fact105, fact107, fact108, fact110, fact112, fact115, fact116, fact117, fact119, fact121, fact123, fact125, fact127⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises125 : Core.studyRow (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))) = (fun i ↦ (129041 : Nat).testBit i.val) :=
  Core.mk_realises 129041 (dec_true fact88) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_true fact93) (dec_false fact95) (dec_false fact97) (dec_false fact99) (dec_false fact101) (dec_false fact103) (dec_false fact105) (dec_true fact107) (dec_true fact108) (dec_true fact110) (dec_true fact112) (dec_true fact115) (dec_true fact116) (dec_false fact117) (dec_false fact119) (dec_false fact121) (dec_false fact123) (dec_false fact125) (dec_false fact127)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow125 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (129041 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))), inferInstance, fact129, realises125⟩
-- 11001000000111111000000: product(cofinite-naturals, cofinite-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness126 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))) ∧ (T1Space ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))) ∧ (CompactSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))) ∧ (TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(Finite ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(Countable ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) := ⟨fact87, fact130, fact131, fact132, fact92, fact94, fact96, fact98, fact100, fact102, fact104, fact106, fact133, fact109, fact111, fact114, fact113, fact134, fact118, fact120, fact122, fact124, fact126⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises126 : Core.studyRow ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)) = (fun i ↦ (129043 : Nat).testBit i.val) :=
  Core.mk_realises 129043 (dec_true fact87) (dec_true fact130) (dec_false fact131) (dec_false fact132) (dec_true fact92) (dec_false fact94) (dec_false fact96) (dec_false fact98) (dec_false fact100) (dec_false fact102) (dec_false fact104) (dec_true fact106) (dec_true fact133) (dec_true fact109) (dec_true fact111) (dec_true fact114) (dec_true fact113) (dec_false fact134) (dec_false fact118) (dec_false fact120) (dec_false fact122) (dec_false fact124) (dec_false fact126)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow126 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (129043 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) × (CofiniteTopology ℝ)), inferInstance, fact128, realises126⟩
-- 11001000000101100001000: sum(discrete-naturals, product(two-limit-sequence, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness160 : (TopologyByExample.TDSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (T1Space ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (PrespectralSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CoherentSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact136, fact138, fact140, fact142, fact144, fact146, fact148, fact150, fact152, fact154, fact156, fact158, fact159, fact161, fact163, fact165, fact167, fact169, fact170, fact172, fact174, fact176, fact178⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises160 : Core.studyRow ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (550931 : Nat).testBit i.val) :=
  Core.mk_realises 550931 (dec_true fact136) (dec_true fact138) (dec_false fact140) (dec_false fact142) (dec_true fact144) (dec_false fact146) (dec_false fact148) (dec_false fact150) (dec_false fact152) (dec_false fact154) (dec_false fact156) (dec_true fact158) (dec_false fact159) (dec_true fact161) (dec_true fact163) (dec_false fact165) (dec_false fact167) (dec_false fact169) (dec_false fact170) (dec_true fact172) (dec_false fact174) (dec_false fact176) (dec_false fact178)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow160 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (550931 : Nat).testBit i.val) :=
  ⟨((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact180, realises160⟩
-- 11001000000101110001000: sum(discrete-naturals, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness199 : (TopologyByExample.TDSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (T1Space ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.KCSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(CompactSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (PrespectralSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (TopologyByExample.CoherentSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (Countable ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(FirstCountableTopology ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises199 : Core.studyRow ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (583699 : Nat).testBit i.val) :=
  Core.mk_realises 583699 (dec_true fact181) (dec_true fact182) (dec_false fact183) (dec_false fact184) (dec_true fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_true fact192) (dec_false fact193) (dec_true fact194) (dec_true fact195) (dec_true fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_true fact202) (dec_false fact203) (dec_false fact204) (dec_false fact205)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow199 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (583699 : Nat).testBit i.val) :=
  ⟨((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact206, realises199⟩
-- 11001000000111110001000: sum(almost-disjoint-noetherian-nat, one-point-compactification(discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness204 : (TopologyByExample.TDSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ)))) ∧ (T1Space ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (¬(T2Space ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ)))) ∧ (CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ)))) ∧ (PrespectralSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (¬(Finite ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (Countable ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) := ⟨fact209, fact210, fact211, fact212, fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact227, fact228, fact229, fact232, fact234, fact238, fact239, fact240, fact242, fact243, fact244, fact245⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises204 : Core.studyRow ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))) = (fun i ↦ (587795 : Nat).testBit i.val) :=
  Core.mk_realises 587795 (dec_true fact209) (dec_true fact210) (dec_false fact211) (dec_false fact212) (dec_true fact214) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_false fact220) (dec_true fact227) (dec_true fact228) (dec_true fact229) (dec_true fact232) (dec_true fact234) (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_true fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow204 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (587795 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))), inferInstance, fact247, realises204⟩
-- 00000000011101100000100: sum(nat-top-scott, sum(product(poset-two-zeros, discrete-reals), product(closed-ray-omega-one, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness249 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact248, fact249, fact250, fact251, fact254, fact257, fact260, fact261, fact264, fact268, fact272, fact276, fact279, fact283, fact287, fact290, fact293, fact294, fact295, fact298, fact302, fact305, fact308⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises249 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (1076736 : Nat).testBit i.val) :=
  Core.mk_realises 1076736 (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact254) (dec_false fact257) (dec_false fact260) (dec_false fact261) (dec_false fact264) (dec_true fact268) (dec_true fact272) (dec_true fact276) (dec_false fact279) (dec_true fact283) (dec_true fact287) (dec_false fact290) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_false fact298) (dec_true fact302) (dec_false fact305) (dec_false fact308)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow249 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1076736 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact312, realises249⟩
-- 10000001011101100000100: sum(product(poset-two-zeros, discrete-reals), product(closed-ray-omega-one, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness250 : (TopologyByExample.TDSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (AlexandrovDiscrete (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) := ⟨fact315, fact317, fact319, fact321, fact253, fact256, fact259, fact324, fact263, fact267, fact271, fact275, fact278, fact282, fact286, fact289, fact292, fact326, fact328, fact297, fact301, fact304, fact307⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises250 : Core.studyRow (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1076865 : Nat).testBit i.val) :=
  Core.mk_realises 1076865 (dec_true fact315) (dec_false fact317) (dec_false fact319) (dec_false fact321) (dec_false fact253) (dec_false fact256) (dec_false fact259) (dec_true fact324) (dec_false fact263) (dec_true fact267) (dec_true fact271) (dec_true fact275) (dec_false fact278) (dec_true fact282) (dec_true fact286) (dec_false fact289) (dec_false fact292) (dec_false fact326) (dec_false fact328) (dec_false fact297) (dec_true fact301) (dec_false fact304) (dec_false fact307)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow250 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1076865 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))), inferInstance, fact311, realises250⟩
-- 00000000011111100000100: sum(product(poset-two-zeros, nat-top-scott), product(closed-ray-omega-one, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness259 : (¬(TopologyByExample.TDSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) := ⟨fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact338, fact339, fact341, fact343, fact345, fact348, fact350, fact352, fact354, fact356, fact357, fact358, fact359, fact361, fact362, fact363⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises259 : Core.studyRow (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1080832 : Nat).testBit i.val) :=
  Core.mk_realises 1080832 (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_false fact334) (dec_false fact335) (dec_false fact336) (dec_false fact338) (dec_false fact339) (dec_true fact341) (dec_true fact343) (dec_true fact345) (dec_true fact348) (dec_true fact350) (dec_true fact352) (dec_false fact354) (dec_false fact356) (dec_false fact357) (dec_false fact358) (dec_false fact359) (dec_true fact361) (dec_false fact362) (dec_false fact363)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow259 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1080832 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))), inferInstance, fact365, realises259⟩
-- 10000001011111100000100: sum(poset-two-zeros, product(closed-ray-omega-one, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness260 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) := ⟨fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact385, fact386, fact387, fact388⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises260 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1080961 : Nat).testBit i.val) :=
  Core.mk_realises 1080961 (dec_true fact366) (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_true fact373) (dec_false fact374) (dec_true fact375) (dec_true fact376) (dec_true fact377) (dec_true fact378) (dec_true fact379) (dec_true fact380) (dec_false fact381) (dec_false fact382) (dec_false fact383) (dec_false fact384) (dec_false fact385) (dec_true fact386) (dec_false fact387) (dec_false fact388)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow260 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1080961 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))), inferInstance, fact389, realises260⟩
-- 00000000001101010000100: sum(real-scott, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness285 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) := ⟨fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact412⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises285 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (1092608 : Nat).testBit i.val) :=
  Core.mk_realises 1092608 (dec_false fact390) (dec_false fact391) (dec_false fact392) (dec_false fact393) (dec_false fact394) (dec_false fact395) (dec_false fact396) (dec_false fact397) (dec_false fact398) (dec_false fact399) (dec_true fact400) (dec_true fact401) (dec_false fact402) (dec_true fact403) (dec_false fact404) (dec_true fact405) (dec_false fact406) (dec_false fact407) (dec_false fact408) (dec_false fact409) (dec_true fact410) (dec_false fact411) (dec_false fact412)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow285 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1092608 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact413, realises285⟩
-- 00000000001111010000100: open-extension(sum(real-scott, closed-ray-omega-one))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness293 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) := ⟨fact414, fact415, fact416, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises293 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) = (fun i ↦ (1096704 : Nat).testBit i.val) :=
  Core.mk_realises 1096704 (dec_false fact414) (dec_false fact415) (dec_false fact416) (dec_false fact417) (dec_false fact418) (dec_false fact419) (dec_false fact420) (dec_false fact421) (dec_false fact422) (dec_false fact423) (dec_true fact424) (dec_true fact425) (dec_true fact426) (dec_true fact427) (dec_false fact428) (dec_true fact429) (dec_false fact430) (dec_false fact431) (dec_false fact432) (dec_false fact433) (dec_true fact434) (dec_false fact435) (dec_false fact436)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow293 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1096704 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))), inferInstance, fact437, realises293⟩
-- 00000000011101110000100: sum(nat-top-scott, sum(discrete-reals, product(closed-ray-omega-one, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness301 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact438, fact439, fact440, fact441, fact443, fact445, fact447, fact448, fact450, fact452, fact454, fact456, fact458, fact460, fact462, fact466, fact468, fact469, fact470, fact472, fact474, fact476, fact478⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises301 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (1109504 : Nat).testBit i.val) :=
  Core.mk_realises 1109504 (dec_false fact438) (dec_false fact439) (dec_false fact440) (dec_false fact441) (dec_false fact443) (dec_false fact445) (dec_false fact447) (dec_false fact448) (dec_false fact450) (dec_true fact452) (dec_true fact454) (dec_true fact456) (dec_false fact458) (dec_true fact460) (dec_true fact462) (dec_true fact466) (dec_false fact468) (dec_false fact469) (dec_false fact470) (dec_false fact472) (dec_true fact474) (dec_false fact476) (dec_false fact478)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow301 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1109504 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact480, realises301⟩
-- 10000001011101110000100: sum(discrete-reals, product(closed-ray-omega-one, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness302 : (TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) := ⟨fact481, fact482, fact483, fact484, fact442, fact444, fact446, fact485, fact449, fact451, fact453, fact455, fact457, fact459, fact461, fact465, fact467, fact486, fact487, fact471, fact473, fact475, fact477⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises302 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1109633 : Nat).testBit i.val) :=
  Core.mk_realises 1109633 (dec_true fact481) (dec_false fact482) (dec_false fact483) (dec_false fact484) (dec_false fact442) (dec_false fact444) (dec_false fact446) (dec_true fact485) (dec_false fact449) (dec_true fact451) (dec_true fact453) (dec_true fact455) (dec_false fact457) (dec_true fact459) (dec_true fact461) (dec_true fact465) (dec_false fact467) (dec_false fact486) (dec_false fact487) (dec_false fact471) (dec_true fact473) (dec_false fact475) (dec_false fact477)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow302 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1109633 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))), inferInstance, fact479, realises302⟩
-- 00000000111101110000100: sum(nat-top-scott, sum(discrete-reals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness303 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact488, fact489, fact490, fact491, fact493, fact495, fact497, fact498, fact500, fact502, fact504, fact506, fact508, fact510, fact512, fact514, fact516, fact517, fact518, fact520, fact522, fact524, fact526⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises303 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1109760 : Nat).testBit i.val) :=
  Core.mk_realises 1109760 (dec_false fact488) (dec_false fact489) (dec_false fact490) (dec_false fact491) (dec_false fact493) (dec_false fact495) (dec_false fact497) (dec_false fact498) (dec_true fact500) (dec_true fact502) (dec_true fact504) (dec_true fact506) (dec_false fact508) (dec_true fact510) (dec_true fact512) (dec_true fact514) (dec_false fact516) (dec_false fact517) (dec_false fact518) (dec_false fact520) (dec_true fact522) (dec_false fact524) (dec_false fact526)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow303 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1109760 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact528, realises303⟩
-- 10000001111101110000100: sum(discrete-reals, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness304 : (TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact529, fact530, fact531, fact532, fact492, fact494, fact496, fact533, fact499, fact501, fact503, fact505, fact507, fact509, fact511, fact513, fact515, fact534, fact535, fact519, fact521, fact523, fact525⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises304 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (1109889 : Nat).testBit i.val) :=
  Core.mk_realises 1109889 (dec_true fact529) (dec_false fact530) (dec_false fact531) (dec_false fact532) (dec_false fact492) (dec_false fact494) (dec_false fact496) (dec_true fact533) (dec_true fact499) (dec_true fact501) (dec_true fact503) (dec_true fact505) (dec_false fact507) (dec_true fact509) (dec_true fact511) (dec_true fact513) (dec_false fact515) (dec_false fact534) (dec_false fact535) (dec_false fact519) (dec_true fact521) (dec_false fact523) (dec_false fact525)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow304 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1109889 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact527, realises304⟩
-- 11001000000101100000110: sum(cofinite-naturals, product(discrete-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness359 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact537, fact539, fact540, fact541, fact543, fact544, fact545, fact546, fact547, fact548, fact549, fact551, fact553, fact555, fact557, fact559, fact561, fact562, fact563, fact565, fact567, fact569, fact570⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises359 : Core.studyRow ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3172371 : Nat).testBit i.val) :=
  Core.mk_realises 3172371 (dec_true fact537) (dec_true fact539) (dec_false fact540) (dec_false fact541) (dec_true fact543) (dec_false fact544) (dec_false fact545) (dec_false fact546) (dec_false fact547) (dec_false fact548) (dec_false fact549) (dec_true fact551) (dec_false fact553) (dec_true fact555) (dec_true fact557) (dec_false fact559) (dec_false fact561) (dec_false fact562) (dec_false fact563) (dec_false fact565) (dec_true fact567) (dec_true fact569) (dec_false fact570)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow359 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172371 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact572, realises359⟩
-- 11001000000101100001110: sum(cofinite-naturals, sum(discrete-naturals, two-limit-sequence))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness438 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (Countable ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) := ⟨fact574, fact576, fact577, fact578, fact580, fact581, fact582, fact583, fact584, fact585, fact586, fact588, fact590, fact592, fact594, fact596, fact598, fact599, fact600, fact602, fact604, fact606, fact607⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises438 : Core.studyRow ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) = (fun i ↦ (3696659 : Nat).testBit i.val) :=
  Core.mk_realises 3696659 (dec_true fact574) (dec_true fact576) (dec_false fact577) (dec_false fact578) (dec_true fact580) (dec_false fact581) (dec_false fact582) (dec_false fact583) (dec_false fact584) (dec_false fact585) (dec_false fact586) (dec_true fact588) (dec_false fact590) (dec_true fact592) (dec_true fact594) (dec_false fact596) (dec_false fact598) (dec_false fact599) (dec_false fact600) (dec_true fact602) (dec_true fact604) (dec_true fact606) (dec_false fact607)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow438 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3696659 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))), inferInstance, fact609, realises438⟩
-- 11001000000101110001110: sum(cofinite-naturals, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness472 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (Countable ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) := ⟨fact610, fact611, fact612, fact613, fact614, fact615, fact616, fact617, fact618, fact619, fact620, fact621, fact622, fact623, fact624, fact625, fact626, fact627, fact628, fact629, fact630, fact631, fact632⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises472 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (ℕ)) = (fun i ↦ (3729427 : Nat).testBit i.val) :=
  Core.mk_realises 3729427 (dec_true fact610) (dec_true fact611) (dec_false fact612) (dec_false fact613) (dec_true fact614) (dec_false fact615) (dec_false fact616) (dec_false fact617) (dec_false fact618) (dec_false fact619) (dec_false fact620) (dec_true fact621) (dec_false fact622) (dec_true fact623) (dec_true fact624) (dec_true fact625) (dec_false fact626) (dec_false fact627) (dec_false fact628) (dec_true fact629) (dec_true fact630) (dec_true fact631) (dec_false fact632)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow472 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729427 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (ℕ)), inferInstance, fact633, realises472⟩
-- 11001000000111110001110: sum(cofinite-naturals, one-point-compactification(discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness482 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (Countable ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) := ⟨fact634, fact635, fact636, fact637, fact638, fact639, fact640, fact641, fact642, fact643, fact644, fact645, fact646, fact647, fact648, fact649, fact650, fact651, fact652, fact653, fact658, fact660, fact661⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises482 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))) = (fun i ↦ (3733523 : Nat).testBit i.val) :=
  Core.mk_realises 3733523 (dec_true fact634) (dec_true fact635) (dec_false fact636) (dec_false fact637) (dec_true fact638) (dec_false fact639) (dec_false fact640) (dec_false fact641) (dec_false fact642) (dec_false fact643) (dec_false fact644) (dec_true fact645) (dec_true fact646) (dec_true fact647) (dec_true fact648) (dec_true fact649) (dec_false fact650) (dec_false fact651) (dec_false fact652) (dec_true fact653) (dec_true fact658) (dec_true fact660) (dec_false fact661)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow482 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3733523 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))), inferInstance, fact662, realises482⟩
-- 00001000000111111001110: product(cofinite-naturals, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness490 : (¬(TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact663, fact664, fact665, fact666, fact667, fact668, fact669, fact670, fact671, fact672, fact673, fact674, fact675, fact676, fact677, fact679, fact678, fact680, fact681, fact682, fact683, fact684, fact685⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises490 : Core.studyRow ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (3799056 : Nat).testBit i.val) :=
  Core.mk_realises 3799056 (dec_false fact663) (dec_false fact664) (dec_false fact665) (dec_false fact666) (dec_true fact667) (dec_false fact668) (dec_false fact669) (dec_false fact670) (dec_false fact671) (dec_false fact672) (dec_false fact673) (dec_true fact674) (dec_true fact675) (dec_true fact676) (dec_true fact677) (dec_true fact679) (dec_true fact678) (dec_false fact680) (dec_false fact681) (dec_true fact682) (dec_true fact683) (dec_true fact684) (dec_false fact685)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow490 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3799056 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)), inferInstance, fact686, realises490⟩
-- 10001000000111111001110: open-extension(cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness491 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (CompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (Countable (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) := ⟨fact687, fact688, fact689, fact690, fact691, fact692, fact693, fact694, fact695, fact696, fact697, fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises491 : Core.studyRow (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) = (fun i ↦ (3799057 : Nat).testBit i.val) :=
  Core.mk_realises 3799057 (dec_true fact687) (dec_false fact688) (dec_false fact689) (dec_false fact690) (dec_true fact691) (dec_false fact692) (dec_false fact693) (dec_false fact694) (dec_false fact695) (dec_false fact696) (dec_false fact697) (dec_true fact698) (dec_true fact699) (dec_true fact700) (dec_true fact701) (dec_true fact702) (dec_true fact703) (dec_false fact704) (dec_false fact705) (dec_true fact706) (dec_true fact707) (dec_true fact708) (dec_false fact709)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow491 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3799057 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (CofiniteTopology ℕ)), inferInstance, fact710, realises491⟩
-- 11001000000111111001110: cofinite-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness492 : (TopologyByExample.TDSpace (CofiniteTopology ℕ)) ∧ (T1Space (CofiniteTopology ℕ)) ∧ (¬(TopologyByExample.KCSpace (CofiniteTopology ℕ))) ∧ (¬(T2Space (CofiniteTopology ℕ))) ∧ (TopologyByExample.DSpace (CofiniteTopology ℕ)) ∧ (¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.SoberSpace (CofiniteTopology ℕ))) ∧ (¬(AlexandrovDiscrete (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.ScottTopologySpace (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.BSpace (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.CSpace (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoreCompactSpace (CofiniteTopology ℕ)) ∧ (CompactSpace (CofiniteTopology ℕ)) ∧ (LocallyCompactSpace (CofiniteTopology ℕ)) ∧ (PrespectralSpace (CofiniteTopology ℕ)) ∧ (TopologyByExample.CoherentSpace (CofiniteTopology ℕ)) ∧ (TopologicalSpace.NoetherianSpace (CofiniteTopology ℕ)) ∧ (¬(ZeroDimensionalSpace (CofiniteTopology ℕ))) ∧ (¬(Finite (CofiniteTopology ℕ))) ∧ (Countable (CofiniteTopology ℕ)) ∧ (FirstCountableTopology (CofiniteTopology ℕ)) ∧ (SecondCountableTopology (CofiniteTopology ℕ)) ∧ (¬(BaireSpace (CofiniteTopology ℕ))) := ⟨Shared01.fact114, Shared01.fact85, Shared01.fact113, Shared01.fact117, Shared01.fact86, Shared01.fact87, Shared01.fact88, Shared01.fact84, Shared01.fact115, Shared01.fact90, Shared01.fact89, Shared01.fact105, Shared01.fact97, Shared01.fact104, Shared01.fact98, Shared01.fact96, Shared01.fact95, Shared01.fact119, Shared01.fact110, Shared01.fact91, Shared01.fact112, Shared01.fact111, Shared01.fact94⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises492 : Core.studyRow (CofiniteTopology ℕ) = (fun i ↦ (3799059 : Nat).testBit i.val) :=
  Core.mk_realises 3799059 (dec_true Shared01.fact114) (dec_true Shared01.fact85) (dec_false Shared01.fact113) (dec_false Shared01.fact117) (dec_true Shared01.fact86) (dec_false Shared01.fact87) (dec_false Shared01.fact88) (dec_false Shared01.fact84) (dec_false Shared01.fact115) (dec_false Shared01.fact90) (dec_false Shared01.fact89) (dec_true Shared01.fact105) (dec_true Shared01.fact97) (dec_true Shared01.fact104) (dec_true Shared01.fact98) (dec_true Shared01.fact96) (dec_true Shared01.fact95) (dec_false Shared01.fact119) (dec_false Shared01.fact110) (dec_true Shared01.fact91) (dec_true Shared01.fact112) (dec_true Shared01.fact111) (dec_false Shared01.fact94)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow492 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3799059 : Nat).testBit i.val) :=
  ⟨(CofiniteTopology ℕ), inferInstance, Shared01.fact116, realises492⟩
-- 00001100000000000000001: sum(cocountable-reals, product(telophase, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness504 : (¬(TopologyByExample.TDSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) := ⟨fact712, fact714, fact716, fact719, fact723, fact729, fact730, fact734, fact737, fact740, fact741, fact744, fact749, fact752, fact754, fact756, fact760, fact763, fact764, fact765, fact769, fact770, fact773⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises504 : Core.studyRow ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4194352 : Nat).testBit i.val) :=
  Core.mk_realises 4194352 (dec_false fact712) (dec_false fact714) (dec_false fact716) (dec_false fact719) (dec_true fact723) (dec_true fact729) (dec_false fact730) (dec_false fact734) (dec_false fact737) (dec_false fact740) (dec_false fact741) (dec_false fact744) (dec_false fact749) (dec_false fact752) (dec_false fact754) (dec_false fact756) (dec_false fact760) (dec_false fact763) (dec_false fact764) (dec_false fact765) (dec_false fact769) (dec_false fact770) (dec_true fact773)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow504 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194352 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))), inferInstance, fact775, realises504⟩
-- 10001100000000000000001: closed-extension(sum(telophase, cocountable-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness505 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) := ⟨fact777, fact778, fact779, fact780, fact782, fact784, fact786, fact788, fact790, fact792, fact794, fact796, fact798, fact800, fact802, fact804, fact806, fact807, fact809, fact811, fact813, fact815, fact816⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises505 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))) = (fun i ↦ (4194353 : Nat).testBit i.val) :=
  Core.mk_realises 4194353 (dec_true fact777) (dec_false fact778) (dec_false fact779) (dec_false fact780) (dec_true fact782) (dec_true fact784) (dec_false fact786) (dec_false fact788) (dec_false fact790) (dec_false fact792) (dec_false fact794) (dec_false fact796) (dec_false fact798) (dec_false fact800) (dec_false fact802) (dec_false fact804) (dec_false fact806) (dec_false fact807) (dec_false fact809) (dec_false fact811) (dec_false fact813) (dec_false fact815) (dec_true fact816)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow505 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194353 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))), inferInstance, fact818, realises505⟩
-- 11001100000000000000001: sum(telophase, cocountable-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness506 : (TopologyByExample.TDSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (T1Space ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))) := ⟨fact776, fact819, fact820, fact821, fact781, fact783, fact785, fact787, fact789, fact791, fact793, fact795, fact797, fact799, fact801, fact803, fact805, fact822, fact808, fact810, fact812, fact814, fact823⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises506 : Core.studyRow ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)) = (fun i ↦ (4194355 : Nat).testBit i.val) :=
  Core.mk_realises 4194355 (dec_true fact776) (dec_true fact819) (dec_false fact820) (dec_false fact821) (dec_true fact781) (dec_true fact783) (dec_false fact785) (dec_false fact787) (dec_false fact789) (dec_false fact791) (dec_false fact793) (dec_false fact795) (dec_false fact797) (dec_false fact799) (dec_false fact801) (dec_false fact803) (dec_false fact805) (dec_false fact822) (dec_false fact808) (dec_false fact810) (dec_false fact812) (dec_false fact814) (dec_true fact823)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow506 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194355 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)), inferInstance, fact817, realises506⟩
-- 00001100000010000000001: open-extension(sum(cocountable-reals, product(telophase, spec-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness518 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) := ⟨fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises518 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) = (fun i ↦ (4198448 : Nat).testBit i.val) :=
  Core.mk_realises 4198448 (dec_false fact824) (dec_false fact825) (dec_false fact826) (dec_false fact827) (dec_true fact828) (dec_true fact829) (dec_false fact830) (dec_false fact831) (dec_false fact832) (dec_false fact833) (dec_false fact834) (dec_false fact835) (dec_true fact836) (dec_false fact837) (dec_false fact838) (dec_false fact839) (dec_false fact840) (dec_false fact841) (dec_false fact842) (dec_false fact843) (dec_false fact844) (dec_false fact845) (dec_true fact846)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow518 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198448 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))), inferInstance, fact847, realises518⟩
-- 10001100000010000000001: open-extension(sum(telophase, cocountable-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness519 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) := ⟨fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856, fact857, fact858, fact859, fact860, fact861, fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact870⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises519 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))) = (fun i ↦ (4198449 : Nat).testBit i.val) :=
  Core.mk_realises 4198449 (dec_true fact848) (dec_false fact849) (dec_false fact850) (dec_false fact851) (dec_true fact852) (dec_true fact853) (dec_false fact854) (dec_false fact855) (dec_false fact856) (dec_false fact857) (dec_false fact858) (dec_false fact859) (dec_true fact860) (dec_false fact861) (dec_false fact862) (dec_false fact863) (dec_false fact864) (dec_false fact865) (dec_false fact866) (dec_false fact867) (dec_false fact868) (dec_false fact869) (dec_true fact870)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow519 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198449 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))), inferInstance, fact871, realises519⟩
-- 10000000000111000000001: closed-extension(sum(telophase, product(cofinite-reals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness540 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises540 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4208641 : Nat).testBit i.val) :=
  Core.mk_realises 4208641 (dec_true fact872) (dec_false fact873) (dec_false fact874) (dec_false fact875) (dec_false fact876) (dec_false fact877) (dec_false fact878) (dec_false fact879) (dec_false fact880) (dec_false fact881) (dec_false fact882) (dec_true fact883) (dec_true fact884) (dec_true fact885) (dec_false fact886) (dec_false fact887) (dec_false fact888) (dec_false fact889) (dec_false fact890) (dec_false fact891) (dec_false fact892) (dec_false fact893) (dec_true fact894)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow540 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208641 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact895, realises540⟩
-- 00001000000111000000001: sum(telophase, product(cofinite-reals, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness541 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) := ⟨fact897, fact899, fact901, fact903, fact905, fact907, fact909, fact911, fact913, fact915, fact917, fact919, fact921, fact923, fact924, fact925, fact926, fact928, fact930, fact932, fact934, fact936, fact938⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises541 : Core.studyRow ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4208656 : Nat).testBit i.val) :=
  Core.mk_realises 4208656 (dec_false fact897) (dec_false fact899) (dec_false fact901) (dec_false fact903) (dec_true fact905) (dec_false fact907) (dec_false fact909) (dec_false fact911) (dec_false fact913) (dec_false fact915) (dec_false fact917) (dec_true fact919) (dec_true fact921) (dec_true fact923) (dec_false fact924) (dec_false fact925) (dec_false fact926) (dec_false fact928) (dec_false fact930) (dec_false fact932) (dec_false fact934) (dec_false fact936) (dec_true fact938)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow541 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208656 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))), inferInstance, fact940, realises541⟩
-- 00001000000111100000001: sum(spec-reals, product(cofinite-reals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness567 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact941, fact942, fact944, fact946, fact948, fact950, fact952, fact954, fact956, fact958, fact960, fact962, fact964, fact966, fact968, fact970, fact972, fact974, fact976, fact978, fact980, fact982, fact984⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises567 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4225040 : Nat).testBit i.val) :=
  Core.mk_realises 4225040 (dec_false fact941) (dec_false fact942) (dec_false fact944) (dec_false fact946) (dec_true fact948) (dec_false fact950) (dec_false fact952) (dec_false fact954) (dec_false fact956) (dec_false fact958) (dec_false fact960) (dec_true fact962) (dec_true fact964) (dec_true fact966) (dec_true fact968) (dec_false fact970) (dec_false fact972) (dec_false fact974) (dec_false fact976) (dec_false fact978) (dec_false fact980) (dec_false fact982) (dec_true fact984)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow567 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225040 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact986, realises567⟩
-- 10001000000111100000001: product(cofinite-reals, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness568 : (TopologyByExample.TDSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact987, fact988, fact989, fact990, fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises568 : Core.studyRow ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4225041 : Nat).testBit i.val) :=
  Core.mk_realises 4225041 (dec_true fact987) (dec_false fact988) (dec_false fact989) (dec_false fact990) (dec_true fact991) (dec_false fact992) (dec_false fact993) (dec_false fact994) (dec_false fact995) (dec_false fact996) (dec_false fact997) (dec_true fact998) (dec_true fact999) (dec_true fact1000) (dec_true fact1001) (dec_false fact1002) (dec_false fact1003) (dec_false fact1004) (dec_false fact1005) (dec_false fact1006) (dec_false fact1007) (dec_false fact1008) (dec_true fact1009)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow568 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225041 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1010, realises568⟩
-- 11001000000111100000001: product(cofinite-reals, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness569 : (TopologyByExample.TDSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1011, fact1012, fact943, fact945, fact947, fact949, fact951, fact953, fact955, fact957, fact959, fact961, fact963, fact965, fact967, fact969, fact971, fact973, fact975, fact977, fact979, fact981, fact983⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises569 : Core.studyRow ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (4225043 : Nat).testBit i.val) :=
  Core.mk_realises 4225043 (dec_true fact1011) (dec_true fact1012) (dec_false fact943) (dec_false fact945) (dec_true fact947) (dec_false fact949) (dec_false fact951) (dec_false fact953) (dec_false fact955) (dec_false fact957) (dec_false fact959) (dec_true fact961) (dec_true fact963) (dec_true fact965) (dec_true fact967) (dec_false fact969) (dec_false fact971) (dec_false fact973) (dec_false fact975) (dec_false fact977) (dec_false fact979) (dec_false fact981) (dec_true fact983)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow569 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225043 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact985, realises569⟩
-- 00001100000000010000001: sum(spec-reals, cocountable-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness583 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))) := ⟨fact1013, fact1014, fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises583 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)) = (fun i ↦ (4227120 : Nat).testBit i.val) :=
  Core.mk_realises 4227120 (dec_false fact1013) (dec_false fact1014) (dec_false fact1015) (dec_false fact1016) (dec_true fact1017) (dec_true fact1018) (dec_false fact1019) (dec_false fact1020) (dec_false fact1021) (dec_false fact1022) (dec_false fact1023) (dec_false fact1024) (dec_false fact1025) (dec_false fact1026) (dec_false fact1027) (dec_true fact1029) (dec_false fact1030) (dec_false fact1031) (dec_false fact1032) (dec_false fact1033) (dec_false fact1034) (dec_false fact1035) (dec_true fact1036)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow583 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227120 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)), inferInstance, fact1037, realises583⟩
-- 10001100000000010000001: closed-extension(cocountable-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness584 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ))) := ⟨fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises584 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)) = (fun i ↦ (4227121 : Nat).testBit i.val) :=
  Core.mk_realises 4227121 (dec_true fact1038) (dec_false fact1039) (dec_false fact1040) (dec_false fact1041) (dec_true fact1042) (dec_true fact1043) (dec_false fact1044) (dec_false fact1045) (dec_false fact1046) (dec_false fact1047) (dec_false fact1048) (dec_false fact1049) (dec_false fact1050) (dec_false fact1051) (dec_false fact1052) (dec_true fact1053) (dec_false fact1054) (dec_false fact1055) (dec_false fact1056) (dec_false fact1057) (dec_false fact1058) (dec_false fact1059) (dec_true fact1060)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow584 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227121 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)), inferInstance, fact1061, realises584⟩
-- 11001100000000010000001: sum(opc-arens-fort, cocountable-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness585 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Countable ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ))) := ⟨fact1064, fact1065, fact1067, fact1068, fact1070, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1083, fact1084, fact1085, fact1086, fact1087, fact1088, fact1089, fact1092⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises585 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)) = (fun i ↦ (4227123 : Nat).testBit i.val) :=
  Core.mk_realises 4227123 (dec_true fact1064) (dec_true fact1065) (dec_false fact1067) (dec_false fact1068) (dec_true fact1070) (dec_true fact1072) (dec_false fact1073) (dec_false fact1074) (dec_false fact1075) (dec_false fact1076) (dec_false fact1077) (dec_false fact1078) (dec_false fact1079) (dec_false fact1080) (dec_false fact1081) (dec_true fact1083) (dec_false fact1084) (dec_false fact1085) (dec_false fact1086) (dec_false fact1087) (dec_false fact1088) (dec_false fact1089) (dec_true fact1092)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow585 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227123 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)), inferInstance, fact1094, realises585⟩
-- 11101100000000010000001: cocountable-reals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness586 : (TopologyByExample.TDSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (T1Space (TopologyByExample.CocountableTopology ℝ)) ∧ (TopologyByExample.KCSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (¬(T2Space (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.DSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(CompactSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(LocallyCompactSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(PrespectralSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(Finite (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(Countable (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(FirstCountableTopology (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(SecondCountableTopology (TopologyByExample.CocountableTopology ℝ))) ∧ (BaireSpace (TopologyByExample.CocountableTopology ℝ)) := ⟨fact735, fact720, fact725, fact718, fact721, fact726, fact717, fact733, fact736, fact739, fact738, fact743, fact748, fact751, fact753, fact1028, fact759, fact762, fact758, fact746, fact768, fact757, fact771⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises586 : Core.studyRow (TopologyByExample.CocountableTopology ℝ) = (fun i ↦ (4227127 : Nat).testBit i.val) :=
  Core.mk_realises 4227127 (dec_true fact735) (dec_true fact720) (dec_true fact725) (dec_false fact718) (dec_true fact721) (dec_true fact726) (dec_false fact717) (dec_false fact733) (dec_false fact736) (dec_false fact739) (dec_false fact738) (dec_false fact743) (dec_false fact748) (dec_false fact751) (dec_false fact753) (dec_true fact1028) (dec_false fact759) (dec_false fact762) (dec_false fact758) (dec_false fact746) (dec_false fact768) (dec_false fact757) (dec_true fact771)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow586 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227127 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CocountableTopology ℝ), inferInstance, fact742, realises586⟩
-- 00001100000010010000001: open-extension(sum(spec-reals, cocountable-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness600 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) := ⟨fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises600 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))) = (fun i ↦ (4231216 : Nat).testBit i.val) :=
  Core.mk_realises 4231216 (dec_false fact1095) (dec_false fact1096) (dec_false fact1097) (dec_false fact1098) (dec_true fact1099) (dec_true fact1100) (dec_false fact1101) (dec_false fact1102) (dec_false fact1103) (dec_false fact1104) (dec_false fact1105) (dec_false fact1106) (dec_true fact1107) (dec_false fact1108) (dec_false fact1109) (dec_true fact1110) (dec_false fact1111) (dec_false fact1112) (dec_false fact1113) (dec_false fact1114) (dec_false fact1115) (dec_false fact1116) (dec_true fact1117)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow600 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231216 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))), inferInstance, fact1118, realises600⟩
-- 10001100000010010000001: open-extension(cocountable-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness601 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) := ⟨fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises601 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)) = (fun i ↦ (4231217 : Nat).testBit i.val) :=
  Core.mk_realises 4231217 (dec_true fact1119) (dec_false fact1120) (dec_false fact1121) (dec_false fact1122) (dec_true fact1123) (dec_true fact1124) (dec_false fact1125) (dec_false fact1126) (dec_false fact1127) (dec_false fact1128) (dec_false fact1129) (dec_false fact1130) (dec_true fact1131) (dec_false fact1132) (dec_false fact1133) (dec_true fact1134) (dec_false fact1135) (dec_false fact1136) (dec_false fact1137) (dec_false fact1138) (dec_false fact1139) (dec_false fact1140) (dec_true fact1141)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow601 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231217 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)), inferInstance, fact1142, realises601⟩
-- 10000000000111110000001: closed-extension(sum(either-or, product(cofinite-reals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness648 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises648 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4257793 : Nat).testBit i.val) :=
  Core.mk_realises 4257793 (dec_true fact1143) (dec_false fact1144) (dec_false fact1145) (dec_false fact1146) (dec_false fact1147) (dec_false fact1148) (dec_false fact1149) (dec_false fact1150) (dec_false fact1151) (dec_false fact1152) (dec_false fact1153) (dec_true fact1154) (dec_true fact1155) (dec_true fact1156) (dec_true fact1157) (dec_true fact1158) (dec_false fact1159) (dec_false fact1160) (dec_false fact1161) (dec_false fact1162) (dec_false fact1163) (dec_false fact1164) (dec_true fact1165)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow648 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4257793 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1166, realises648⟩
-- 00001000000111110000001: sum(either-or, product(cofinite-reals, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness649 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) := ⟨fact1167, fact1168, fact1169, fact1170, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1183, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1194⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises649 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4257808 : Nat).testBit i.val) :=
  Core.mk_realises 4257808 (dec_false fact1167) (dec_false fact1168) (dec_false fact1169) (dec_false fact1170) (dec_true fact1172) (dec_false fact1173) (dec_false fact1174) (dec_false fact1175) (dec_false fact1176) (dec_false fact1177) (dec_false fact1178) (dec_true fact1179) (dec_true fact1180) (dec_true fact1181) (dec_true fact1183) (dec_true fact1186) (dec_false fact1187) (dec_false fact1188) (dec_false fact1189) (dec_false fact1190) (dec_false fact1191) (dec_false fact1192) (dec_true fact1194)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow649 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4257808 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))), inferInstance, fact1195, realises649⟩
-- 10001000000111110000001: sum(either-or, cofinite-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness650 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) := ⟨fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises650 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)) = (fun i ↦ (4257809 : Nat).testBit i.val) :=
  Core.mk_realises 4257809 (dec_true fact1196) (dec_false fact1197) (dec_false fact1198) (dec_false fact1199) (dec_true fact1200) (dec_false fact1201) (dec_false fact1202) (dec_false fact1203) (dec_false fact1204) (dec_false fact1205) (dec_false fact1206) (dec_true fact1207) (dec_true fact1208) (dec_true fact1209) (dec_true fact1210) (dec_true fact1211) (dec_false fact1212) (dec_false fact1213) (dec_false fact1214) (dec_false fact1215) (dec_false fact1216) (dec_false fact1217) (dec_true fact1218)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow650 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4257809 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)), inferInstance, fact1219, realises650⟩
-- 10000000000111111000001: closed-extension(product(cofinite-reals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness660 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) := ⟨fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises660 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (4323329 : Nat).testBit i.val) :=
  Core.mk_realises 4323329 (dec_true fact1220) (dec_false fact1221) (dec_false fact1222) (dec_false fact1223) (dec_false fact1224) (dec_false fact1225) (dec_false fact1226) (dec_false fact1227) (dec_false fact1228) (dec_false fact1229) (dec_false fact1230) (dec_true fact1231) (dec_true fact1232) (dec_true fact1233) (dec_true fact1234) (dec_true fact1235) (dec_true fact1236) (dec_false fact1237) (dec_false fact1238) (dec_false fact1239) (dec_false fact1240) (dec_false fact1241) (dec_true fact1242)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow660 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4323329 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact1243, realises660⟩
-- 00001000000111111000001: product(cofinite-reals, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness661 : (¬(TopologyByExample.TDSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ∧ (TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) := ⟨fact896, fact898, fact900, fact902, fact904, fact906, fact908, fact910, fact912, fact914, fact916, fact918, fact920, fact922, fact1182, fact1185, fact1184, fact927, fact929, fact931, fact933, fact935, fact937⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises661 : Core.studyRow ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4323344 : Nat).testBit i.val) :=
  Core.mk_realises 4323344 (dec_false fact896) (dec_false fact898) (dec_false fact900) (dec_false fact902) (dec_true fact904) (dec_false fact906) (dec_false fact908) (dec_false fact910) (dec_false fact912) (dec_false fact914) (dec_false fact916) (dec_true fact918) (dec_true fact920) (dec_true fact922) (dec_true fact1182) (dec_true fact1185) (dec_true fact1184) (dec_false fact927) (dec_false fact929) (dec_false fact931) (dec_false fact933) (dec_false fact935) (dec_true fact937)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow661 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4323344 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)), inferInstance, fact939, realises661⟩
-- 10001000000111111000001: open-extension(cofinite-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness662 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) ∧ (CompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) := ⟨fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises662 : Core.studyRow (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) = (fun i ↦ (4323345 : Nat).testBit i.val) :=
  Core.mk_realises 4323345 (dec_true fact1244) (dec_false fact1245) (dec_false fact1246) (dec_false fact1247) (dec_true fact1248) (dec_false fact1249) (dec_false fact1250) (dec_false fact1251) (dec_false fact1252) (dec_false fact1253) (dec_false fact1254) (dec_true fact1255) (dec_true fact1256) (dec_true fact1257) (dec_true fact1258) (dec_true fact1259) (dec_true fact1260) (dec_false fact1261) (dec_false fact1262) (dec_false fact1263) (dec_false fact1264) (dec_false fact1265) (dec_true fact1266)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow662 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4323345 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (CofiniteTopology ℝ)), inferInstance, fact1267, realises662⟩
-- 11001000000111111000001: cofinite-reals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness663 : (TopologyByExample.TDSpace (CofiniteTopology ℝ)) ∧ (T1Space (CofiniteTopology ℝ)) ∧ (¬(TopologyByExample.KCSpace (CofiniteTopology ℝ))) ∧ (¬(T2Space (CofiniteTopology ℝ))) ∧ (TopologyByExample.DSpace (CofiniteTopology ℝ)) ∧ (¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.SoberSpace (CofiniteTopology ℝ))) ∧ (¬(AlexandrovDiscrete (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.ScottTopologySpace (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.BSpace (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.CSpace (CofiniteTopology ℝ))) ∧ (TopologyByExample.CoreCompactSpace (CofiniteTopology ℝ)) ∧ (CompactSpace (CofiniteTopology ℝ)) ∧ (LocallyCompactSpace (CofiniteTopology ℝ)) ∧ (PrespectralSpace (CofiniteTopology ℝ)) ∧ (TopologyByExample.CoherentSpace (CofiniteTopology ℝ)) ∧ (TopologicalSpace.NoetherianSpace (CofiniteTopology ℝ)) ∧ (¬(ZeroDimensionalSpace (CofiniteTopology ℝ))) ∧ (¬(Finite (CofiniteTopology ℝ))) ∧ (¬(Countable (CofiniteTopology ℝ))) ∧ (¬(FirstCountableTopology (CofiniteTopology ℝ))) ∧ (¬(SecondCountableTopology (CofiniteTopology ℝ))) ∧ (BaireSpace (CofiniteTopology ℝ)) := ⟨Shared03.fact59, Shared03.fact40, Shared03.fact58, Shared03.fact62, Shared03.fact41, Shared03.fact42, Shared03.fact43, Shared03.fact39, Shared03.fact60, Shared03.fact45, Shared03.fact44, Shared03.fact52, Shared03.fact49, Shared03.fact51, Shared03.fact50, Shared03.fact48, Shared03.fact47, Shared03.fact64, Shared03.fact57, Shared03.fact55, Shared03.fact38, Shared03.fact56, Shared03.fact46⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises663 : Core.studyRow (CofiniteTopology ℝ) = (fun i ↦ (4323347 : Nat).testBit i.val) :=
  Core.mk_realises 4323347 (dec_true Shared03.fact59) (dec_true Shared03.fact40) (dec_false Shared03.fact58) (dec_false Shared03.fact62) (dec_true Shared03.fact41) (dec_false Shared03.fact42) (dec_false Shared03.fact43) (dec_false Shared03.fact39) (dec_false Shared03.fact60) (dec_false Shared03.fact45) (dec_false Shared03.fact44) (dec_true Shared03.fact52) (dec_true Shared03.fact49) (dec_true Shared03.fact51) (dec_true Shared03.fact50) (dec_true Shared03.fact48) (dec_true Shared03.fact47) (dec_false Shared03.fact64) (dec_false Shared03.fact57) (dec_false Shared03.fact55) (dec_false Shared03.fact38) (dec_false Shared03.fact56) (dec_true Shared03.fact46)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow663 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4323347 : Nat).testBit i.val) :=
  ⟨(CofiniteTopology ℝ), inferInstance, Shared03.fact61, realises663⟩
-- 00000000011101100000101: sum(product(poset-two-zeros, discrete-reals), product(closed-ray-omega-one, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness789 : (¬(TopologyByExample.TDSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.BSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1269, fact1271, fact1273, fact1275, fact1277, fact1279, fact1281, fact1283, fact1285, fact1287, fact1289, fact1291, fact1292, fact1294, fact1296, fact1297, fact1298, fact1300, fact1302, fact1304, fact1306, fact1308, fact1311⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises789 : Core.studyRow (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5271040 : Nat).testBit i.val) :=
  Core.mk_realises 5271040 (dec_false fact1269) (dec_false fact1271) (dec_false fact1273) (dec_false fact1275) (dec_false fact1277) (dec_false fact1279) (dec_false fact1281) (dec_false fact1283) (dec_false fact1285) (dec_true fact1287) (dec_true fact1289) (dec_true fact1291) (dec_false fact1292) (dec_true fact1294) (dec_true fact1296) (dec_false fact1297) (dec_false fact1298) (dec_false fact1300) (dec_false fact1302) (dec_false fact1304) (dec_true fact1306) (dec_false fact1308) (dec_true fact1311)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow789 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5271040 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1313, realises789⟩
-- 10000001011101100000101: sum(discrete-reals, product(closed-ray-omega-one, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness790 : (TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1315, fact1317, fact1319, fact1321, fact1323, fact1325, fact1327, fact1329, fact1331, fact1333, fact1335, fact1337, fact1338, fact1340, fact1342, fact1344, fact1345, fact1347, fact1348, fact1349, fact1351, fact1352, fact1354⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises790 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (5271169 : Nat).testBit i.val) :=
  Core.mk_realises 5271169 (dec_true fact1315) (dec_false fact1317) (dec_false fact1319) (dec_false fact1321) (dec_false fact1323) (dec_false fact1325) (dec_false fact1327) (dec_true fact1329) (dec_false fact1331) (dec_true fact1333) (dec_true fact1335) (dec_true fact1337) (dec_false fact1338) (dec_true fact1340) (dec_true fact1342) (dec_false fact1344) (dec_false fact1345) (dec_false fact1347) (dec_false fact1348) (dec_false fact1349) (dec_true fact1351) (dec_false fact1352) (dec_true fact1354)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow790 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5271169 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1356, realises790⟩
-- 00000000111101100000101: sum(nat-top-scott, sum(nat-two-tops-alexandrov, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness791 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) := ⟨fact1357, fact1358, fact1359, fact1360, fact1362, fact1364, fact1366, fact1367, fact1371, fact1373, fact1375, fact1377, fact1379, fact1381, fact1383, fact1385, fact1387, fact1388, fact1389, fact1392, fact1394, fact1397, fact1399⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises791 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (5271296 : Nat).testBit i.val) :=
  Core.mk_realises 5271296 (dec_false fact1357) (dec_false fact1358) (dec_false fact1359) (dec_false fact1360) (dec_false fact1362) (dec_false fact1364) (dec_false fact1366) (dec_false fact1367) (dec_true fact1371) (dec_true fact1373) (dec_true fact1375) (dec_true fact1377) (dec_false fact1379) (dec_true fact1381) (dec_true fact1383) (dec_false fact1385) (dec_false fact1387) (dec_false fact1388) (dec_false fact1389) (dec_false fact1392) (dec_true fact1394) (dec_false fact1397) (dec_true fact1399)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow791 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5271296 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact1401, realises791⟩
-- 10000001111101100000101: sum(nat-two-tops-alexandrov, product(poset-two-zeros, discrete-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness793 : (TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) := ⟨fact1402, fact1403, fact1404, fact1405, fact1361, fact1363, fact1365, fact1406, fact1370, fact1372, fact1374, fact1376, fact1378, fact1380, fact1382, fact1384, fact1386, fact1407, fact1408, fact1391, fact1393, fact1396, fact1398⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises793 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) = (fun i ↦ (5271425 : Nat).testBit i.val) :=
  Core.mk_realises 5271425 (dec_true fact1402) (dec_false fact1403) (dec_false fact1404) (dec_false fact1405) (dec_false fact1361) (dec_false fact1363) (dec_false fact1365) (dec_true fact1406) (dec_true fact1370) (dec_true fact1372) (dec_true fact1374) (dec_true fact1376) (dec_false fact1378) (dec_true fact1380) (dec_true fact1382) (dec_false fact1384) (dec_false fact1386) (dec_false fact1407) (dec_false fact1408) (dec_false fact1391) (dec_true fact1393) (dec_false fact1396) (dec_true fact1398)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow793 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5271425 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))), inferInstance, fact1400, realises793⟩
-- 10001111111101100000101: product(poset-two-zeros, discrete-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness794 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (¬(CompactSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) := ⟨fact313, fact1409, fact1410, fact1411, fact1368, fact1413, fact1412, fact322, fact1369, fact265, fact269, fact273, fact277, fact280, fact284, fact288, fact291, fact1414, fact1415, fact1390, fact299, fact1395, fact1309⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises794 : Core.studyRow ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) = (fun i ↦ (5271537 : Nat).testBit i.val) :=
  Core.mk_realises 5271537 (dec_true fact313) (dec_false fact1409) (dec_false fact1410) (dec_false fact1411) (dec_true fact1368) (dec_true fact1413) (dec_true fact1412) (dec_true fact322) (dec_true fact1369) (dec_true fact265) (dec_true fact269) (dec_true fact273) (dec_false fact277) (dec_true fact280) (dec_true fact284) (dec_false fact288) (dec_false fact291) (dec_false fact1414) (dec_false fact1415) (dec_false fact1390) (dec_true fact299) (dec_false fact1395) (dec_true fact1309)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow794 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5271537 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)), inferInstance, fact309, realises794⟩
-- 00000000001101010000101: closed-extension(sum(real-scott, closed-ray-omega-one))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness834 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) := ⟨fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises834 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) = (fun i ↦ (5286912 : Nat).testBit i.val) :=
  Core.mk_realises 5286912 (dec_false fact1416) (dec_false fact1417) (dec_false fact1418) (dec_false fact1419) (dec_false fact1420) (dec_false fact1421) (dec_false fact1422) (dec_false fact1423) (dec_false fact1424) (dec_false fact1425) (dec_true fact1426) (dec_true fact1427) (dec_false fact1428) (dec_true fact1429) (dec_false fact1430) (dec_true fact1431) (dec_false fact1432) (dec_false fact1433) (dec_false fact1434) (dec_false fact1435) (dec_true fact1436) (dec_false fact1437) (dec_true fact1438)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow834 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286912 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))), inferInstance, fact1439, realises834⟩
-- 00000000011101110000101: sum(discrete-reals, product(closed-ray-omega-one, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness857 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises857 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5303808 : Nat).testBit i.val) :=
  Core.mk_realises 5303808 (dec_false fact1440) (dec_false fact1441) (dec_false fact1442) (dec_false fact1443) (dec_false fact1444) (dec_false fact1445) (dec_false fact1446) (dec_false fact1447) (dec_false fact1448) (dec_true fact1449) (dec_true fact1450) (dec_true fact1451) (dec_false fact1452) (dec_true fact1453) (dec_true fact1454) (dec_true fact1457) (dec_false fact1458) (dec_false fact1459) (dec_false fact1460) (dec_false fact1461) (dec_true fact1462) (dec_false fact1463) (dec_true fact1464)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow857 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5303808 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1465, realises857⟩
-- 10000001011101110000101: sum(discrete-reals, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness858 : (TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact1466, fact1467, fact1468, fact1469, fact1470, fact1471, fact1472, fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises858 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (5303937 : Nat).testBit i.val) :=
  Core.mk_realises 5303937 (dec_true fact1466) (dec_false fact1467) (dec_false fact1468) (dec_false fact1469) (dec_false fact1470) (dec_false fact1471) (dec_false fact1472) (dec_true fact1473) (dec_false fact1474) (dec_true fact1475) (dec_true fact1476) (dec_true fact1477) (dec_false fact1478) (dec_true fact1479) (dec_true fact1480) (dec_true fact1481) (dec_false fact1482) (dec_false fact1483) (dec_false fact1484) (dec_false fact1485) (dec_true fact1486) (dec_false fact1487) (dec_true fact1488)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow858 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5303937 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact1489, realises858⟩
-- 00000000111101110000101: sum(nat-top-scott, sum(discrete-reals, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness859 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1490, fact1491, fact1492, fact1493, fact1495, fact1497, fact1499, fact1500, fact1502, fact1504, fact1506, fact1508, fact1510, fact1512, fact1514, fact1516, fact1518, fact1519, fact1520, fact1522, fact1524, fact1526, fact1528⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises859 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (5304064 : Nat).testBit i.val) :=
  Core.mk_realises 5304064 (dec_false fact1490) (dec_false fact1491) (dec_false fact1492) (dec_false fact1493) (dec_false fact1495) (dec_false fact1497) (dec_false fact1499) (dec_false fact1500) (dec_true fact1502) (dec_true fact1504) (dec_true fact1506) (dec_true fact1508) (dec_false fact1510) (dec_true fact1512) (dec_true fact1514) (dec_true fact1516) (dec_false fact1518) (dec_false fact1519) (dec_false fact1520) (dec_false fact1522) (dec_true fact1524) (dec_false fact1526) (dec_true fact1528)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow859 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5304064 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1530, realises859⟩
-- 00001110111101110000101: sum(nat-top-scott, discrete-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness860 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) := ⟨fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548, fact1549, fact1550, fact1551, fact1552, fact1553⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises860 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)) = (fun i ↦ (5304176 : Nat).testBit i.val) :=
  Core.mk_realises 5304176 (dec_false fact1531) (dec_false fact1532) (dec_false fact1533) (dec_false fact1534) (dec_true fact1535) (dec_true fact1536) (dec_true fact1537) (dec_false fact1538) (dec_true fact1539) (dec_true fact1540) (dec_true fact1541) (dec_true fact1542) (dec_false fact1543) (dec_true fact1544) (dec_true fact1545) (dec_true fact1546) (dec_false fact1547) (dec_false fact1548) (dec_false fact1549) (dec_false fact1550) (dec_true fact1551) (dec_false fact1552) (dec_true fact1553)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow860 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5304176 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)), inferInstance, fact1554, realises860⟩
-- 10000001111101110000101: sum(discrete-reals, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness861 : (TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1555, fact1556, fact1557, fact1558, fact1494, fact1496, fact1498, fact1559, fact1501, fact1503, fact1505, fact1507, fact1509, fact1511, fact1513, fact1515, fact1517, fact1560, fact1561, fact1521, fact1523, fact1525, fact1527⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises861 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (5304193 : Nat).testBit i.val) :=
  Core.mk_realises 5304193 (dec_true fact1555) (dec_false fact1556) (dec_false fact1557) (dec_false fact1558) (dec_false fact1494) (dec_false fact1496) (dec_false fact1498) (dec_true fact1559) (dec_true fact1501) (dec_true fact1503) (dec_true fact1505) (dec_true fact1507) (dec_false fact1509) (dec_true fact1511) (dec_true fact1513) (dec_true fact1515) (dec_false fact1517) (dec_false fact1560) (dec_false fact1561) (dec_false fact1521) (dec_true fact1523) (dec_false fact1525) (dec_true fact1527)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow861 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5304193 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1529, realises861⟩
-- 11111111111101110100101: discrete-reals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness886 : (TopologyByExample.TDSpace (WithDiscreteTopology ℝ)) ∧ (T1Space (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.KCSpace (WithDiscreteTopology ℝ)) ∧ (T2Space (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.DSpace (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.WellFilteredSpace (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.SoberSpace (WithDiscreteTopology ℝ)) ∧ (AlexandrovDiscrete (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.ScottTopologySpace (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.BSpace (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.CSpace (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.CoreCompactSpace (WithDiscreteTopology ℝ)) ∧ (¬(CompactSpace (WithDiscreteTopology ℝ))) ∧ (LocallyCompactSpace (WithDiscreteTopology ℝ)) ∧ (PrespectralSpace (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.CoherentSpace (WithDiscreteTopology ℝ)) ∧ (¬(TopologicalSpace.NoetherianSpace (WithDiscreteTopology ℝ))) ∧ (ZeroDimensionalSpace (WithDiscreteTopology ℝ)) ∧ (¬(Finite (WithDiscreteTopology ℝ))) ∧ (¬(Countable (WithDiscreteTopology ℝ))) ∧ (FirstCountableTopology (WithDiscreteTopology ℝ)) ∧ (¬(SecondCountableTopology (WithDiscreteTopology ℝ))) ∧ (BaireSpace (WithDiscreteTopology ℝ)) := ⟨Shared02.fact29, Shared02.fact20, Shared02.fact10, Shared02.fact9, Shared02.fact21, Shared02.fact30, Shared02.fact27, Shared02.fact3, Shared02.fact25, Shared02.fact4, Shared02.fact7, Shared02.fact18, Shared02.fact13, Shared02.fact17, Shared02.fact14, Shared02.fact11, Shared02.fact23, Shared02.fact2, Shared02.fact12, Shared02.fact19, Shared02.fact22, Shared02.fact26, Shared02.fact6⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises886 : Core.studyRow (WithDiscreteTopology ℝ) = (fun i ↦ (5435391 : Nat).testBit i.val) :=
  Core.mk_realises 5435391 (dec_true Shared02.fact29) (dec_true Shared02.fact20) (dec_true Shared02.fact10) (dec_true Shared02.fact9) (dec_true Shared02.fact21) (dec_true Shared02.fact30) (dec_true Shared02.fact27) (dec_true Shared02.fact3) (dec_true Shared02.fact25) (dec_true Shared02.fact4) (dec_true Shared02.fact7) (dec_true Shared02.fact18) (dec_false Shared02.fact13) (dec_true Shared02.fact17) (dec_true Shared02.fact14) (dec_true Shared02.fact11) (dec_false Shared02.fact23) (dec_true Shared02.fact2) (dec_false Shared02.fact12) (dec_false Shared02.fact19) (dec_true Shared02.fact22) (dec_false Shared02.fact26) (dec_true Shared02.fact6)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow886 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5435391 : Nat).testBit i.val) :=
  ⟨(WithDiscreteTopology ℝ), inferInstance, Shared02.fact28, realises886⟩
-- 11001110000101100000111: product(discrete-naturals, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness933 : (TopologyByExample.TDSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(CompactSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (BaireSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact536, fact538, fact1562, fact1563, fact542, fact1565, fact1564, fact1566, fact1567, fact1568, fact1569, fact550, fact552, fact554, fact556, fact558, fact560, fact1570, fact1571, fact564, fact566, fact568, fact1572⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises933 : Core.studyRow ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (7366771 : Nat).testBit i.val) :=
  Core.mk_realises 7366771 (dec_true fact536) (dec_true fact538) (dec_false fact1562) (dec_false fact1563) (dec_true fact542) (dec_true fact1565) (dec_true fact1564) (dec_false fact1566) (dec_false fact1567) (dec_false fact1568) (dec_false fact1569) (dec_true fact550) (dec_false fact552) (dec_true fact554) (dec_true fact556) (dec_false fact558) (dec_false fact560) (dec_false fact1570) (dec_false fact1571) (dec_false fact564) (dec_true fact566) (dec_true fact568) (dec_true fact1572)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow933 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366771 : Nat).testBit i.val) :=
  ⟨((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact571, realises933⟩
-- 10001000000101100001111: closed-extension(sum(cofinite-naturals, sum(discrete-naturals, two-limit-sequence)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1031 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) := ⟨fact1573, fact1574, fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591, fact1592, fact1593, fact1594, fact1595⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1031 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) = (fun i ↦ (7890961 : Nat).testBit i.val) :=
  Core.mk_realises 7890961 (dec_true fact1573) (dec_false fact1574) (dec_false fact1575) (dec_false fact1576) (dec_true fact1577) (dec_false fact1578) (dec_false fact1579) (dec_false fact1580) (dec_false fact1581) (dec_false fact1582) (dec_false fact1583) (dec_true fact1584) (dec_false fact1585) (dec_true fact1586) (dec_true fact1587) (dec_false fact1588) (dec_false fact1589) (dec_false fact1590) (dec_false fact1591) (dec_true fact1592) (dec_true fact1593) (dec_true fact1594) (dec_true fact1595)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1031 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7890961 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))), inferInstance, fact1596, realises1031⟩
-- 11001110000101100001111: sum(discrete-naturals, two-limit-sequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1034 : (TopologyByExample.TDSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (T1Space ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.KCSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T2Space ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.DSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.WellFilteredSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.SoberSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(AlexandrovDiscrete ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.BSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.CoreCompactSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(CompactSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (LocallyCompactSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (PrespectralSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.CoherentSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(Finite ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (Countable ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (FirstCountableTopology ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (SecondCountableTopology ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (BaireSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) := ⟨fact573, fact575, fact1597, fact1598, fact579, fact1600, fact1601, fact1602, fact1603, fact1604, fact1605, fact587, fact589, fact591, fact593, fact595, fact597, fact1606, fact1607, fact601, fact603, fact605, fact1608⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1034 : Core.studyRow ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)) = (fun i ↦ (7891059 : Nat).testBit i.val) :=
  Core.mk_realises 7891059 (dec_true fact573) (dec_true fact575) (dec_false fact1597) (dec_false fact1598) (dec_true fact579) (dec_true fact1600) (dec_true fact1601) (dec_false fact1602) (dec_false fact1603) (dec_false fact1604) (dec_false fact1605) (dec_true fact587) (dec_false fact589) (dec_true fact591) (dec_true fact593) (dec_false fact595) (dec_false fact597) (dec_false fact1606) (dec_false fact1607) (dec_true fact601) (dec_true fact603) (dec_true fact605) (dec_true fact1608)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1034 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7891059 : Nat).testBit i.val) :=
  ⟨((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)), inferInstance, fact608, realises1034⟩
-- 10001110000101110001111: sum(khalimsky-line, one-point-compactification(discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1076 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) := ⟨fact1609, fact1610, fact1611, fact1612, fact1613, fact1615, fact1617, fact1620, fact1622, fact1625, fact1626, fact1627, fact1628, fact1629, fact1630, fact1631, fact1632, fact1633, fact1634, fact1635, fact1636, fact1637, fact1640⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1076 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))) = (fun i ↦ (7923825 : Nat).testBit i.val) :=
  Core.mk_realises 7923825 (dec_true fact1609) (dec_false fact1610) (dec_false fact1611) (dec_false fact1612) (dec_true fact1613) (dec_true fact1615) (dec_true fact1617) (dec_false fact1620) (dec_false fact1622) (dec_false fact1625) (dec_false fact1626) (dec_true fact1627) (dec_false fact1628) (dec_true fact1629) (dec_true fact1630) (dec_true fact1631) (dec_false fact1632) (dec_false fact1633) (dec_false fact1634) (dec_true fact1635) (dec_true fact1636) (dec_true fact1637) (dec_true fact1640)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1076 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923825 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))), inferInstance, fact1641, realises1076⟩
-- 10001110000111110001111: open-extension(one-point-compactification(discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1090 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (Countable (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) := ⟨fact1642, fact1650, fact1658, fact1664, fact1665, fact1666, fact1667, fact1668, fact1669, fact1670, fact1671, fact1672, fact1659, fact1673, fact1651, fact1674, fact1675, fact1657, fact1648, fact1660, fact1676, fact1677, fact1678⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1090 : Core.studyRow (TopologyByExample.OpenExtension (OnePoint (ℕ))) = (fun i ↦ (7927921 : Nat).testBit i.val) :=
  Core.mk_realises 7927921 (dec_true fact1642) (dec_false fact1650) (dec_false fact1658) (dec_false fact1664) (dec_true fact1665) (dec_true fact1666) (dec_true fact1667) (dec_false fact1668) (dec_false fact1669) (dec_false fact1670) (dec_false fact1671) (dec_true fact1672) (dec_true fact1659) (dec_true fact1673) (dec_true fact1651) (dec_true fact1674) (dec_false fact1675) (dec_false fact1657) (dec_false fact1648) (dec_true fact1660) (dec_true fact1676) (dec_true fact1677) (dec_true fact1678)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1090 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927921 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (OnePoint (ℕ))), inferInstance, fact1679, realises1090⟩
-- 00001000000111111001111: closed-extension(product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1101 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1680, fact1681, fact1682, fact1683, fact1684, fact1685, fact1686, fact1687, fact1688, fact1689, fact1690, fact1691, fact1692, fact1693, fact1694, fact1695, fact1696, fact1697, fact1698, fact1699, fact1700, fact1701, fact1702⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1101 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7993360 : Nat).testBit i.val) :=
  Core.mk_realises 7993360 (dec_false fact1680) (dec_false fact1681) (dec_false fact1682) (dec_false fact1683) (dec_true fact1684) (dec_false fact1685) (dec_false fact1686) (dec_false fact1687) (dec_false fact1688) (dec_false fact1689) (dec_false fact1690) (dec_true fact1691) (dec_true fact1692) (dec_true fact1693) (dec_true fact1694) (dec_true fact1695) (dec_true fact1696) (dec_false fact1697) (dec_false fact1698) (dec_true fact1699) (dec_true fact1700) (dec_true fact1701) (dec_true fact1702)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1101 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7993360 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1703, realises1101⟩
-- 10001000000111111001111: closed-extension(cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1102 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (Countable (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) := ⟨fact1704, fact1705, fact1706, fact1707, fact1708, fact1709, fact1710, fact1711, fact1712, fact1713, fact1714, fact1715, fact1716, fact1717, fact1718, fact1719, fact1720, fact1721, fact1722, fact1723, fact1724, fact1725, fact1726⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1102 : Core.studyRow (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)) = (fun i ↦ (7993361 : Nat).testBit i.val) :=
  Core.mk_realises 7993361 (dec_true fact1704) (dec_false fact1705) (dec_false fact1706) (dec_false fact1707) (dec_true fact1708) (dec_false fact1709) (dec_false fact1710) (dec_false fact1711) (dec_false fact1712) (dec_false fact1713) (dec_false fact1714) (dec_true fact1715) (dec_true fact1716) (dec_true fact1717) (dec_true fact1718) (dec_true fact1719) (dec_true fact1720) (dec_false fact1721) (dec_false fact1722) (dec_true fact1723) (dec_true fact1724) (dec_true fact1725) (dec_true fact1726)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1102 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7993361 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (CofiniteTopology ℕ)), inferInstance, fact1727, realises1102⟩
-- 11111110000101110101111: sum(discrete-naturals, one-point-compactification(discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1112 : (TopologyByExample.TDSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (T1Space ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.KCSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (T2Space ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.DSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.SoberSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (¬(AlexandrovDiscrete ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.BSpace ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.CSpace ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (¬(CompactSpace ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (LocallyCompactSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (PrespectralSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.CoherentSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (ZeroDimensionalSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (¬(Finite ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (Countable ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (FirstCountableTopology ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (SecondCountableTopology ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (BaireSpace ((ℕ) ⊕ (OnePoint (ℕ)))) := ⟨fact1728, fact1729, fact1730, fact1731, fact1732, fact1733, fact1734, fact1735, fact1736, fact1737, fact1738, fact1739, fact1740, fact1741, fact1742, fact1743, fact1744, fact1745, fact1746, fact1747, fact1748, fact1749, fact1750⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1112 : Core.studyRow ((ℕ) ⊕ (OnePoint (ℕ))) = (fun i ↦ (8054911 : Nat).testBit i.val) :=
  Core.mk_realises 8054911 (dec_true fact1728) (dec_true fact1729) (dec_true fact1730) (dec_true fact1731) (dec_true fact1732) (dec_true fact1733) (dec_true fact1734) (dec_false fact1735) (dec_false fact1736) (dec_false fact1737) (dec_false fact1738) (dec_true fact1739) (dec_false fact1740) (dec_true fact1741) (dec_true fact1742) (dec_true fact1743) (dec_false fact1744) (dec_true fact1745) (dec_false fact1746) (dec_true fact1747) (dec_true fact1748) (dec_true fact1749) (dec_true fact1750)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1112 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8054911 : Nat).testBit i.val) :=
  ⟨((ℕ) ⊕ (OnePoint (ℕ))), inferInstance, fact1751, realises1112⟩
-- 11111111111101110101111: discrete-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1113 : (TopologyByExample.TDSpace ℕ) ∧ (T1Space ℕ) ∧ (TopologyByExample.KCSpace ℕ) ∧ (T2Space ℕ) ∧ (TopologyByExample.DSpace ℕ) ∧ (TopologyByExample.WellFilteredSpace ℕ) ∧ (TopologyByExample.SoberSpace ℕ) ∧ (AlexandrovDiscrete ℕ) ∧ (TopologyByExample.ScottTopologySpace ℕ) ∧ (TopologyByExample.BSpace ℕ) ∧ (TopologyByExample.CSpace ℕ) ∧ (TopologyByExample.CoreCompactSpace ℕ) ∧ (¬(CompactSpace ℕ)) ∧ (LocallyCompactSpace ℕ) ∧ (PrespectralSpace ℕ) ∧ (TopologyByExample.CoherentSpace ℕ) ∧ (¬(TopologicalSpace.NoetherianSpace ℕ)) ∧ (ZeroDimensionalSpace ℕ) ∧ (¬(Finite ℕ)) ∧ (Countable ℕ) ∧ (FirstCountableTopology ℕ) ∧ (SecondCountableTopology ℕ) ∧ (BaireSpace ℕ) := ⟨Shared01.fact143, Shared01.fact135, fact196, Shared01.fact134, Shared01.fact136, fact1599, Shared01.fact141, Shared01.fact123, fact1754, fact1752, fact1753, Shared01.fact131, Shared01.fact127, Shared01.fact129, Shared01.fact130, fact197, fact166, Shared01.fact122, Shared01.fact126, Shared01.fact132, Shared01.fact137, Shared01.fact140, Shared01.fact125⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1113 : Core.studyRow (ℕ) = (fun i ↦ (8056831 : Nat).testBit i.val) :=
  Core.mk_realises 8056831 (dec_true Shared01.fact143) (dec_true Shared01.fact135) (dec_true fact196) (dec_true Shared01.fact134) (dec_true Shared01.fact136) (dec_true fact1599) (dec_true Shared01.fact141) (dec_true Shared01.fact123) (dec_true fact1754) (dec_true fact1752) (dec_true fact1753) (dec_true Shared01.fact131) (dec_false Shared01.fact127) (dec_true Shared01.fact129) (dec_true Shared01.fact130) (dec_true fact197) (dec_false fact166) (dec_true Shared01.fact122) (dec_false Shared01.fact126) (dec_true Shared01.fact132) (dec_true Shared01.fact137) (dec_true Shared01.fact140) (dec_true Shared01.fact125)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1113 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8056831 : Nat).testBit i.val) :=
  ⟨(ℕ), inferInstance, Shared01.fact142, realises1113⟩
-- 11111110000111110101111: one-point-compactification(discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1114 : (TopologyByExample.TDSpace (OnePoint (ℕ))) ∧ (T1Space (OnePoint (ℕ))) ∧ (TopologyByExample.KCSpace (OnePoint (ℕ))) ∧ (T2Space (OnePoint (ℕ))) ∧ (TopologyByExample.DSpace (OnePoint (ℕ))) ∧ (TopologyByExample.WellFilteredSpace (OnePoint (ℕ))) ∧ (TopologyByExample.SoberSpace (OnePoint (ℕ))) ∧ (¬(AlexandrovDiscrete (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.BSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.CSpace (OnePoint (ℕ)))) ∧ (TopologyByExample.CoreCompactSpace (OnePoint (ℕ))) ∧ (CompactSpace (OnePoint (ℕ))) ∧ (LocallyCompactSpace (OnePoint (ℕ))) ∧ (PrespectralSpace (OnePoint (ℕ))) ∧ (TopologyByExample.CoherentSpace (OnePoint (ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace (OnePoint (ℕ)))) ∧ (ZeroDimensionalSpace (OnePoint (ℕ))) ∧ (¬(Finite (OnePoint (ℕ)))) ∧ (Countable (OnePoint (ℕ))) ∧ (FirstCountableTopology (OnePoint (ℕ))) ∧ (SecondCountableTopology (OnePoint (ℕ))) ∧ (BaireSpace (OnePoint (ℕ))) := ⟨fact208, fact207, fact235, fact1652, fact213, fact1614, fact1616, fact1619, fact1621, fact1624, fact1623, fact226, fact223, fact225, fact231, fact233, fact237, fact230, fact236, fact241, fact657, fact659, fact1639⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1114 : Core.studyRow (OnePoint (ℕ)) = (fun i ↦ (8059007 : Nat).testBit i.val) :=
  Core.mk_realises 8059007 (dec_true fact208) (dec_true fact207) (dec_true fact235) (dec_true fact1652) (dec_true fact213) (dec_true fact1614) (dec_true fact1616) (dec_false fact1619) (dec_false fact1621) (dec_false fact1624) (dec_false fact1623) (dec_true fact226) (dec_true fact223) (dec_true fact225) (dec_true fact231) (dec_true fact233) (dec_false fact237) (dec_true fact230) (dec_false fact236) (dec_true fact241) (dec_true fact657) (dec_true fact659) (dec_true fact1639)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1114 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8059007 : Nat).testBit i.val) :=
  ⟨(OnePoint (ℕ)), inferInstance, fact246, realises1114⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
