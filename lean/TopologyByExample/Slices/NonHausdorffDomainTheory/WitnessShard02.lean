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
  propLogic1 _ _ _ Shared02.fact46 Shared03.fact178 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1 : TopologyByExample.TDSpace (sp29) :=
  propLogic55 _ _ _ Shared02.fact241 fact0 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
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
  propLogic51 _ _ _ Shared03.fact179 («conditional_rule.product-t1» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact3 : ¬(T1Space (sp29)) :=
  propLogic56 _ _ _ fact2 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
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
  propLogic53 _ _ _ Shared02.fact45 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact5 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic56 _ _ _ fact4 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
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
  propLogic49 _ _ _ Shared02.fact49 («conditional_rule.product-t2» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact7 : ¬(T2Space (sp29)) :=
  propLogic56 _ _ _ fact6 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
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
  propLogic51 _ _ _ Shared03.fact169 («conditional_rule.product-d-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact9 : ¬(TopologyByExample.DSpace (sp29)) :=
  propLogic56 _ _ _ fact8 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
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
  propLogic48 _ _ _ _ _ Shared02.fact29 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact11 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic56 _ _ _ fact10 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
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
  propLogic49 _ _ _ Shared02.fact30 («conditional_rule.product-sober» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact13 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic56 _ _ _ fact12 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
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
  propLogic49 _ _ _ Shared02.fact26 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact15 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic56 _ _ _ fact14 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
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
  propLogic48 _ _ _ _ _ Shared02.fact47 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact17 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic56 _ _ _ fact16 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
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
  propLogic49 _ _ _ Shared02.fact32 («conditional_rule.product-b-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact19 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic56 _ _ _ fact18 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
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
  propLogic49 _ _ _ Shared02.fact31 («conditional_rule.product-c-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact21 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic56 _ _ _ fact20 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact22 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic1 _ _ _ Shared02.fact39 Shared03.fact167 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact23 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic55 _ _ _ Shared02.fact248 fact22 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact24 : CompactSpace (sp50) :=
  propLogic1 _ _ _ Shared02.fact36 Shared03.fact164 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact25 : CompactSpace (sp29) :=
  propLogic55 _ _ _ Shared02.fact244 fact24 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact26 : LocallyCompactSpace (sp50) :=
  propLogic1 _ _ _ Shared02.fact38 Shared03.fact166 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact27 : LocallyCompactSpace (sp29) :=
  propLogic55 _ _ _ Shared02.fact247 fact26 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact28 : ¬(PrespectralSpace (sp29)) :=
  propLogic57 _ _ _ Shared02.fact235 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact29 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic57 _ _ _ Shared02.fact243 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact30 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic57 _ _ _ Shared02.fact255 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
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
  propLogic49 _ _ _ Shared02.fact51 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact32 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic56 _ _ _ fact31 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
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
  propLogic49 _ _ _ Shared02.fact44 («conditional_rule.product-finite» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact34 : ¬(Finite (sp29)) :=
  propLogic56 _ _ _ fact33 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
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
  propLogic49 _ _ _ Shared02.fact42 («conditional_rule.product-countable» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact36 : ¬(Countable (sp29)) :=
  propLogic56 _ _ _ fact35 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact37 : ¬(FirstCountableTopology (sp50)) :=
  have _h142 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic45 _ _ Shared02.fact25 («conditional_rule.product-first-countable-first-factor» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact38 : ¬(FirstCountableTopology (sp29)) :=
  propLogic56 _ _ _ fact37 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact39 : ¬(SecondCountableTopology (sp50)) :=
  have _h147 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic45 _ _ Shared02.fact43 («conditional_rule.product-second-countable-first-factor» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact40 : ¬(SecondCountableTopology (sp29)) :=
  propLogic56 _ _ _ fact39 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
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
  propLogic59 _ _ _ _ _ _ _ Shared03.fact160 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact42 : ¬(BaireSpace (sp29)) :=
  propLogic56 _ _ _ fact41 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact43 : T0Space (sp50) :=
  propLogic1 _ _ _ Shared02.fact48 Shared03.fact175 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact44 : T0Space (sp29) :=
  propLogic55 _ _ _ Shared02.fact258 fact43 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact45 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic77 _ _ _ Shared03.fact56 Shared01.fact188 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
private theorem fact46 : TopologyByExample.TDSpace (sp9) :=
  propLogic55 _ _ _ fact45 fact0 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact47 : ¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic78 _ _ _ Shared03.fact50 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
private theorem fact48 : ¬(T1Space (sp9)) :=
  propLogic57 _ _ _ fact47 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact49 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic78 _ _ _ Shared03.fact52 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
private theorem fact50 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic57 _ _ _ fact49 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact51 : ¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic78 _ _ _ Shared03.fact57 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
private theorem fact52 : ¬(T2Space (sp9)) :=
  propLogic57 _ _ _ fact51 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact53 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic56 _ _ _ fact8 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact54 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic56 _ _ _ fact10 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact55 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic56 _ _ _ fact12 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact56 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic56 _ _ _ fact14 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact57 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic56 _ _ _ fact16 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact58 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic56 _ _ _ fact18 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact59 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic56 _ _ _ fact20 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact60 : TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic77 _ _ _ Shared03.fact42 Shared01.fact176 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
private theorem fact61 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic55 _ _ _ fact60 fact22 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact62 : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic77 _ _ _ Shared03.fact36 Shared01.fact170 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
private theorem fact63 : CompactSpace (sp9) :=
  propLogic55 _ _ _ fact62 fact24 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact64 : LocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic77 _ _ _ Shared03.fact41 Shared01.fact175 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
private theorem fact65 : LocallyCompactSpace (sp9) :=
  propLogic55 _ _ _ fact64 fact26 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact66 : PrespectralSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic77 _ _ _ Shared03.fact37 Shared01.fact172 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
private theorem fact67 : PrespectralSpace (sp50) :=
  propLogic1 _ _ _ Shared02.fact37 Shared03.fact165 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact68 : PrespectralSpace (sp9) :=
  propLogic55 _ _ _ fact66 fact67 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact69 : TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := TopologyByExample.DomainTheorySeedValues.eitherOr_coherentSpace
private theorem fact70 : TopologicalSpace.NoetherianSpace (sp50) :=
  propLogic1 _ _ _ Shared02.fact34 Shared03.fact162 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact71 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic4 _ _ fact70 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (sp50)))
private theorem fact72 : TopologyByExample.CoherentSpace (sp9) :=
  propLogic55 _ _ _ fact69 fact71 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact73 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) := TopologyByExample.DomainTheorySeedValues.eitherOr_not_noetherianSpace
private theorem fact74 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic57 _ _ _ fact73 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact75 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic78 _ _ _ Shared03.fact59 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
private theorem fact76 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic57 _ _ _ fact75 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact77 : ¬(Finite (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic5 _ _ fact73 (fun _ ↦ «conditional_rule.finite-implies-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact78 : ¬(Finite (sp9)) :=
  propLogic57 _ _ _ fact77 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact79 : ¬(Countable (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic78 _ _ _ Shared03.fact43 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
private theorem fact80 : ¬(Countable (sp9)) :=
  propLogic57 _ _ _ fact79 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact81 : ¬(FirstCountableTopology (sp9)) :=
  propLogic56 _ _ _ fact37 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact82 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic78 _ _ _ Shared03.fact54 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
private theorem fact83 : ¬(SecondCountableTopology (sp9)) :=
  propLogic57 _ _ _ fact82 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact84 : ¬(BaireSpace (sp9)) :=
  propLogic56 _ _ _ fact41 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact85 : T0Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic77 _ _ _ Shared03.fact47 Shared01.fact185 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
private theorem fact86 : T0Space (sp9) :=
  propLogic55 _ _ _ fact85 fact43 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact87 : TopologyByExample.TDSpace (sp59) :=
  propLogic1 _ _ _ Shared01.fact95 Shared02.fact46 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact88 : TopologyByExample.TDSpace (sp36) :=
  propLogic37 _ _ fact87 («conditional_rule.open-extension-t-d» (X := (sp59)))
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
  propLogic38 _ («conditional_rule.open-extension-not-t1» (X := (sp59)))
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
  propLogic38 _ («conditional_rule.open-extension-not-kc-space» (X := (sp59)))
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
  propLogic38 _ («conditional_rule.open-extension-not-t2» (X := (sp59)))
private theorem fact92 : TopologyByExample.DSpace (sp59) :=
  propLogic1 _ _ _ Shared01.fact69 Shared02.fact28 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact93 : TopologyByExample.DSpace (sp36) :=
  propLogic37 _ _ fact92 («conditional_rule.open-extension-d-space» (X := (sp59)))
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
  propLogic48 _ _ _ _ _ Shared01.fact70 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact95 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic40 _ _ fact94 («conditional_rule.open-extension-well-filtered» (X := (sp59)))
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
  propLogic49 _ _ _ Shared01.fact71 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact97 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic40 _ _ fact96 («conditional_rule.open-extension-sober» (X := (sp59)))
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
  propLogic49 _ _ _ Shared01.fact67 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact99 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic40 _ _ fact98 («conditional_rule.open-extension-alexandrov» (X := (sp59)))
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
  propLogic48 _ _ _ _ _ Shared01.fact96 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact101 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic40 _ _ fact100 («conditional_rule.open-extension-scott» (X := (sp59)))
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
  propLogic49 _ _ _ Shared01.fact73 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact103 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic40 _ _ fact102 («conditional_rule.open-extension-b-space» (X := (sp59)))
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
  propLogic49 _ _ _ Shared01.fact72 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact105 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic40 _ _ fact104 («conditional_rule.open-extension-c-space» (X := (sp59)))
private theorem fact106 : TopologyByExample.CoreCompactSpace (sp59) :=
  propLogic1 _ _ _ Shared01.fact89 Shared02.fact39 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact107 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic37 _ _ fact106 («conditional_rule.open-extension-core-compact» (X := (sp59)))
private theorem fact108 : CompactSpace (sp36) :=
  propLogic42 _ («conditional_rule.open-extension-compact» (X := (sp59)))
private theorem fact109 : LocallyCompactSpace (sp59) :=
  propLogic1 _ _ _ Shared01.fact88 Shared02.fact38 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact110 : LocallyCompactSpace (sp36) :=
  propLogic37 _ _ fact109 («conditional_rule.open-extension-locally-compact» (X := (sp59)))
private theorem fact111 : PrespectralSpace (sp59) :=
  propLogic1 _ _ _ Shared01.fact82 Shared02.fact37 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact112 : PrespectralSpace (sp36) :=
  propLogic37 _ _ fact111 («conditional_rule.open-extension-compact-open-basis» (X := (sp59)))
private theorem fact113 : TopologicalSpace.NoetherianSpace (sp59) :=
  propLogic1 _ _ _ Shared01.fact79 Shared02.fact34 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact114 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic4 _ _ fact113 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (sp59)))
private theorem fact115 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic37 _ _ fact114 («conditional_rule.open-extension-coherent» (X := (sp59)))
private theorem fact116 : TopologicalSpace.NoetherianSpace (sp36) :=
  propLogic37 _ _ fact113 («conditional_rule.open-extension-noetherian» (X := (sp59)))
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
  propLogic38 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp59)))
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
  propLogic49 _ _ _ Shared01.fact91 («conditional_rule.product-finite» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact119 : ¬(Finite (sp36)) :=
  propLogic40 _ _ fact118 («conditional_rule.open-extension-finite» (X := (sp59)))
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
  propLogic51 _ _ _ Shared02.fact42 («conditional_rule.product-countable» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact121 : ¬(Countable (sp36)) :=
  propLogic40 _ _ fact120 («conditional_rule.open-extension-countable» (X := (sp59)))
private theorem fact122 : ¬(FirstCountableTopology (sp59)) :=
  have h392 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h392
  have _h391 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h392
    exact (inferInstance))
  propLogic45 _ _ Shared02.fact25 («conditional_rule.product-first-countable-second-factor» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact123 : ¬(FirstCountableTopology (sp36)) :=
  propLogic40 _ _ fact122 («conditional_rule.open-extension-first-countable» (X := (sp59)))
private theorem fact124 : ¬(SecondCountableTopology (sp59)) :=
  have h398 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h398
  have _h397 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h398
    exact (inferInstance))
  propLogic45 _ _ Shared02.fact43 («conditional_rule.product-second-countable-second-factor» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact125 : ¬(SecondCountableTopology (sp36)) :=
  propLogic40 _ _ fact124 («conditional_rule.open-extension-second-countable» (X := (sp59)))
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
  propLogic52 _ _ _ _ _ _ _ Shared01.fact77 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact127 : ¬(BaireSpace (sp36)) :=
  propLogic40 _ _ fact126 («conditional_rule.open-extension-baire» (X := (sp59)))
private theorem fact128 : T0Space (sp59) :=
  propLogic1 _ _ _ Shared01.fact90 Shared02.fact48 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact129 : T0Space (sp36) :=
  propLogic37 _ _ fact128 («conditional_rule.open-extension-t0» (X := (sp59)))
private theorem fact130 : T1Space (sp59) :=
  propLogic1 _ _ _ Shared01.fact68 Shared02.fact27 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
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
  propLogic53 _ _ _ Shared01.fact94 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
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
  propLogic49 _ _ _ Shared01.fact98 («conditional_rule.product-t2» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact133 : CompactSpace (sp59) :=
  propLogic1 _ _ _ Shared01.fact81 Shared02.fact36 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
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
  propLogic49 _ _ _ Shared01.fact101 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact135 : TopologyByExample.TDSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic26 _ _ _ Shared03.fact262 Shared01.fact21 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact136 : TopologyByExample.TDSpace (sp27) :=
  propLogic55 _ _ _ Shared02.fact75 fact135 («conditional_rule.sum-t-d» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact137 : T1Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic26 _ _ _ Shared03.fact258 Shared01.fact12 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact138 : T1Space (sp27) :=
  propLogic55 _ _ _ Shared02.fact67 fact137 («conditional_rule.sum-t1» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact139 : ¬(TopologyByExample.KCSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h453 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h454 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic47 _ _ _ Shared01.fact16 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact140 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic56 _ _ _ fact139 («conditional_rule.sum-kc-space» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact141 : ¬(T2Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h459 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h460 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic41 _ _ _ Shared01.fact23 («conditional_rule.product-t2» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact142 : ¬(T2Space (sp27)) :=
  propLogic56 _ _ _ fact141 («conditional_rule.sum-t2» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact143 : TopologyByExample.DSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic26 _ _ _ Shared03.fact274 Shared01.fact13 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact144 : TopologyByExample.DSpace (sp27) :=
  propLogic55 _ _ _ Shared02.fact68 fact143 («conditional_rule.sum-d-space» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact145 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h469 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h470 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic39 _ _ _ _ _ Shared01.fact15 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact146 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic56 _ _ _ fact145 («conditional_rule.sum-well-filtered» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact147 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h475 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h476 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic41 _ _ _ Shared01.fact20 («conditional_rule.product-sober» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact148 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic56 _ _ _ fact147 («conditional_rule.sum-sober» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact149 : ¬(AlexandrovDiscrete ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h481 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h482 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic41 _ _ _ Shared01.fact1 («conditional_rule.product-alexandrov» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact150 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic56 _ _ _ fact149 («conditional_rule.sum-alexandrov» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact151 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h487 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h488 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic39 _ _ _ _ _ Shared01.fact18 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact152 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic56 _ _ _ fact151 («conditional_rule.sum-scott» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact153 : ¬(TopologyByExample.BSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h493 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h494 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic41 _ _ _ Shared01.fact3 («conditional_rule.product-b-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact154 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic56 _ _ _ fact153 («conditional_rule.sum-b-space» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact155 : ¬(TopologyByExample.CSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h499 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h500 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic41 _ _ _ Shared01.fact2 («conditional_rule.product-c-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact156 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic56 _ _ _ fact155 («conditional_rule.sum-c-space» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact157 : TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic26 _ _ _ Shared03.fact271 Shared01.fact10 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact158 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic55 _ _ _ Shared02.fact63 fact157 («conditional_rule.sum-core-compact» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact159 : ¬(CompactSpace (sp27)) :=
  propLogic57 _ _ _ Shared02.fact59 («conditional_rule.sum-compact» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact160 : LocallyCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic26 _ _ _ Shared03.fact270 Shared01.fact9 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact161 : LocallyCompactSpace (sp27) :=
  propLogic55 _ _ _ Shared02.fact61 fact160 («conditional_rule.sum-locally-compact» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact162 : PrespectralSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic26 _ _ _ Shared03.fact269 Shared01.fact8 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact163 : PrespectralSpace (sp27) :=
  propLogic55 _ _ _ Shared02.fact62 fact162 («conditional_rule.sum-compact-open-basis» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact164 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h519 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h520 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic44 _ _ _ _ _ Shared03.fact267 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact165 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic56 _ _ _ fact164 («conditional_rule.sum-coherent» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact166 : ¬(TopologicalSpace.NoetherianSpace ℕ) :=
  propLogic2 _ _ Shared02.fact59 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (ℕ)))
private theorem fact167 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic57 _ _ _ fact166 («conditional_rule.sum-noetherian» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact168 : ¬(ZeroDimensionalSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h529 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h530 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic41 _ _ _ Shared01.fact25 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact169 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic56 _ _ _ fact168 («conditional_rule.sum-zero-dimensional» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact170 : ¬(Finite (sp27)) :=
  propLogic57 _ _ _ Shared02.fact58 («conditional_rule.sum-finite» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact171 : Countable ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic26 _ _ _ Shared03.fact273 Shared01.fact11 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact172 : Countable (sp27) :=
  propLogic55 _ _ _ Shared02.fact64 fact171 («conditional_rule.sum-countable» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact173 : ¬(FirstCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h541 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  propLogic45 _ _ Shared01.fact0 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact174 : ¬(FirstCountableTopology (sp27)) :=
  propLogic56 _ _ _ fact173 («conditional_rule.sum-first-countable» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact175 : ¬(SecondCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h546 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  propLogic45 _ _ Shared01.fact19 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact176 : ¬(SecondCountableTopology (sp27)) :=
  propLogic56 _ _ _ fact175 («conditional_rule.sum-second-countable» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact177 : ¬(BaireSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h551 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h552 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic46 _ _ _ _ _ _ _ Shared01.fact4 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact178 : ¬(BaireSpace (sp27)) :=
  propLogic56 _ _ _ fact177 («conditional_rule.sum-baire» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact179 : T0Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic26 _ _ _ Shared03.fact280 Shared01.fact22 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact180 : T0Space (sp27) :=
  propLogic55 _ _ _ Shared02.fact74 fact179 («conditional_rule.sum-t0» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact181 : TopologyByExample.TDSpace (sp53) :=
  propLogic54 _ _ _ Shared02.fact75 Shared01.fact21 («conditional_rule.sum-t-d» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact182 : T1Space (sp53) :=
  propLogic54 _ _ _ Shared02.fact67 Shared01.fact12 («conditional_rule.sum-t1» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact183 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic41 _ _ _ Shared01.fact16 («conditional_rule.sum-kc-space» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact184 : ¬(T2Space (sp53)) :=
  propLogic41 _ _ _ Shared01.fact23 («conditional_rule.sum-t2» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact185 : TopologyByExample.DSpace (sp53) :=
  propLogic54 _ _ _ Shared02.fact68 Shared01.fact13 («conditional_rule.sum-d-space» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact186 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic41 _ _ _ Shared01.fact15 («conditional_rule.sum-well-filtered» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact187 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic41 _ _ _ Shared01.fact20 («conditional_rule.sum-sober» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact188 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic41 _ _ _ Shared01.fact1 («conditional_rule.sum-alexandrov» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact189 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic41 _ _ _ Shared01.fact18 («conditional_rule.sum-scott» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact190 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic41 _ _ _ Shared01.fact3 («conditional_rule.sum-b-space» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact191 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic41 _ _ _ Shared01.fact2 («conditional_rule.sum-c-space» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact192 : TopologyByExample.CoreCompactSpace (sp53) :=
  propLogic54 _ _ _ Shared02.fact63 Shared01.fact10 («conditional_rule.sum-core-compact» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact193 : ¬(CompactSpace (sp53)) :=
  propLogic43 _ _ _ Shared02.fact59 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact194 : LocallyCompactSpace (sp53) :=
  propLogic54 _ _ _ Shared02.fact61 Shared01.fact9 («conditional_rule.sum-locally-compact» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact195 : PrespectralSpace (sp53) :=
  propLogic54 _ _ _ Shared02.fact62 Shared01.fact8 («conditional_rule.sum-compact-open-basis» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact196 : TopologyByExample.KCSpace ℕ :=
  propLogic4 _ _ Shared02.fact66 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℕ)))
private theorem fact197 : TopologyByExample.CoherentSpace ℕ :=
  propLogic4 _ _ fact196 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℕ)))
private theorem fact198 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic54 _ _ _ fact197 Shared01.fact6 («conditional_rule.sum-coherent» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact199 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic43 _ _ _ fact166 («conditional_rule.sum-noetherian» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact200 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic41 _ _ _ Shared01.fact25 («conditional_rule.sum-zero-dimensional» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact201 : ¬(Finite (sp53)) :=
  propLogic41 _ _ _ Shared01.fact14 («conditional_rule.sum-finite» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact202 : Countable (sp53) :=
  propLogic54 _ _ _ Shared02.fact64 Shared01.fact11 («conditional_rule.sum-countable» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact203 : ¬(FirstCountableTopology (sp53)) :=
  propLogic41 _ _ _ Shared01.fact0 («conditional_rule.sum-first-countable» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact204 : ¬(SecondCountableTopology (sp53)) :=
  propLogic41 _ _ _ Shared01.fact19 («conditional_rule.sum-second-countable» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact205 : ¬(BaireSpace (sp53)) :=
  propLogic41 _ _ _ Shared01.fact4 («conditional_rule.sum-baire» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact206 : T0Space (sp53) :=
  propLogic54 _ _ _ Shared02.fact74 Shared01.fact22 («conditional_rule.sum-t0» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact207 : T1Space (OnePoint (ℕ)) :=
  propLogic67 _ _ Shared02.fact67 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
private theorem fact208 : TopologyByExample.TDSpace (OnePoint (ℕ)) :=
  propLogic4 _ _ fact207 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (OnePoint (ℕ))))
private theorem fact209 : TopologyByExample.TDSpace (sp45) :=
  propLogic54 _ _ _ Shared01.fact21 fact208 («conditional_rule.sum-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact210 : T1Space (sp45) :=
  propLogic54 _ _ _ Shared01.fact12 fact207 («conditional_rule.sum-t1» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact211 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic43 _ _ _ Shared01.fact16 («conditional_rule.sum-kc-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact212 : ¬(T2Space (sp45)) :=
  propLogic43 _ _ _ Shared01.fact23 («conditional_rule.sum-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact213 : TopologyByExample.DSpace (OnePoint (ℕ)) :=
  propLogic4 _ _ fact207 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (OnePoint (ℕ))))
private theorem fact214 : TopologyByExample.DSpace (sp45) :=
  propLogic54 _ _ _ Shared01.fact13 fact213 («conditional_rule.sum-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact215 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic43 _ _ _ Shared01.fact15 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact216 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic43 _ _ _ Shared01.fact20 («conditional_rule.sum-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact217 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic43 _ _ _ Shared01.fact1 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact218 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic43 _ _ _ Shared01.fact18 («conditional_rule.sum-scott» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact219 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic43 _ _ _ Shared01.fact3 («conditional_rule.sum-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact220 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic43 _ _ _ Shared01.fact2 («conditional_rule.sum-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact221 : WeaklyLocallyCompactSpace ℕ :=
  propLogic0 _ _ Shared02.fact52 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
private theorem fact222 : RegularSpace (OnePoint (ℕ)) :=
  propLogic79 _ _ _ _ Shared02.fact66 fact221 («conditional_rule.one-point-compactification-regular-iff» (X := (ℕ)))
private theorem fact223 : CompactSpace (OnePoint (ℕ)) :=
  propLogic42 _ («conditional_rule.one-point-compactification-compact» (X := (ℕ)))
private theorem fact224 : WeaklyLocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic0 _ _ fact223 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint (ℕ))))
private theorem fact225 : LocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic1 _ _ _ fact222 fact224 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (OnePoint (ℕ))))
private theorem fact226 : TopologyByExample.CoreCompactSpace (OnePoint (ℕ)) :=
  propLogic4 _ _ fact225 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (OnePoint (ℕ))))
private theorem fact227 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic54 _ _ _ Shared01.fact10 fact226 («conditional_rule.sum-core-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact228 : CompactSpace (sp45) :=
  propLogic54 _ _ _ Shared01.fact7 fact223 («conditional_rule.sum-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact229 : LocallyCompactSpace (sp45) :=
  propLogic54 _ _ _ Shared01.fact9 fact225 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact230 : ZeroDimensionalSpace (OnePoint (ℕ)) :=
  propLogic80 _ _ _ Shared02.fact54 fact221 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (ℕ)))
private theorem fact231 : PrespectralSpace (OnePoint (ℕ)) :=
  propLogic26 _ _ _ fact230 fact225 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (OnePoint (ℕ))))
private theorem fact232 : PrespectralSpace (sp45) :=
  propLogic54 _ _ _ Shared01.fact8 fact231 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact233 : TopologyByExample.CoherentSpace (OnePoint (ℕ)) :=
  propLogic81 _ _ _ _ _ _ _ _ _ _ Shared02.fact66 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℕ)))
private theorem fact234 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic54 _ _ _ Shared01.fact6 fact233 («conditional_rule.sum-coherent» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact235 : TopologyByExample.KCSpace (OnePoint (ℕ)) :=
  propLogic82 _ _ _ _ _ _ _ _ _ _ Shared02.fact66 Shared02.fact69 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℕ)))
private theorem fact236 : ¬(Finite (OnePoint (ℕ))) :=
  propLogic66 _ _ Shared02.fact58 («conditional_rule.one-point-compactification-finite» (X := (ℕ)))
private theorem fact237 : ¬(TopologicalSpace.NoetherianSpace (OnePoint (ℕ))) :=
  propLogic14 _ _ _ fact235 fact236 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (OnePoint (ℕ))))
private theorem fact238 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic41 _ _ _ fact237 («conditional_rule.sum-noetherian» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact239 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic43 _ _ _ Shared01.fact25 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact240 : ¬(Finite (sp45)) :=
  propLogic43 _ _ _ Shared01.fact14 («conditional_rule.sum-finite» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact241 : Countable (OnePoint (ℕ)) :=
  propLogic67 _ _ Shared02.fact64 («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
private theorem fact242 : Countable (sp45) :=
  propLogic54 _ _ _ Shared01.fact11 fact241 («conditional_rule.sum-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact243 : ¬(FirstCountableTopology (sp45)) :=
  propLogic43 _ _ _ Shared01.fact0 («conditional_rule.sum-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact244 : ¬(SecondCountableTopology (sp45)) :=
  propLogic43 _ _ _ Shared01.fact19 («conditional_rule.sum-second-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact245 : ¬(BaireSpace (sp45)) :=
  propLogic43 _ _ _ Shared01.fact4 («conditional_rule.sum-baire» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact246 : T0Space (OnePoint (ℕ)) :=
  propLogic67 _ _ Shared02.fact74 («conditional_rule.one-point-compactification-t0» (X := (ℕ)))
private theorem fact247 : T0Space (sp45) :=
  propLogic54 _ _ _ Shared01.fact22 fact246 («conditional_rule.sum-t0» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact248 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic57 _ _ _ Shared01.fact193 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact249 : ¬(T1Space (sp0)) :=
  propLogic57 _ _ _ Shared01.fact213 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact250 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic57 _ _ _ Shared01.fact211 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact251 : ¬(T2Space (sp0)) :=
  propLogic57 _ _ _ Shared01.fact214 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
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
  propLogic49 _ _ _ Shared00.fact37 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact253 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic41 _ _ _ fact252 («conditional_rule.sum-d-space» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact254 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic56 _ _ _ fact253 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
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
  propLogic48 _ _ _ _ _ Shared00.fact42 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact256 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic41 _ _ _ fact255 («conditional_rule.sum-well-filtered» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact257 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic56 _ _ _ fact256 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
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
  propLogic49 _ _ _ Shared00.fact44 («conditional_rule.product-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact259 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic41 _ _ _ fact258 («conditional_rule.sum-sober» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact260 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic56 _ _ _ fact259 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact261 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic57 _ _ _ Shared01.fact194 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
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
  propLogic48 _ _ _ _ _ Shared00.fact39 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact263 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic41 _ _ _ fact262 («conditional_rule.sum-scott» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact264 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic56 _ _ _ fact263 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact265 : TopologyByExample.BSpace (sp47) :=
  propLogic1 _ _ _ Shared02.fact206 Shared01.fact106 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact266 : TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic1 _ _ _ Shared00.fact20 Shared03.fact159 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact267 : TopologyByExample.BSpace (sp5) :=
  propLogic54 _ _ _ fact265 fact266 («conditional_rule.sum-b-space» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact268 : TopologyByExample.BSpace (sp0) :=
  propLogic55 _ _ _ Shared01.fact195 fact267 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact269 : TopologyByExample.CSpace (sp47) :=
  propLogic1 _ _ _ Shared02.fact209 Shared01.fact109 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact270 : TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic1 _ _ _ Shared00.fact22 Shared03.fact161 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact271 : TopologyByExample.CSpace (sp5) :=
  propLogic54 _ _ _ fact269 fact270 («conditional_rule.sum-c-space» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact272 : TopologyByExample.CSpace (sp0) :=
  propLogic55 _ _ _ Shared01.fact196 fact271 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact273 : TopologyByExample.CoreCompactSpace (sp47) :=
  propLogic1 _ _ _ Shared02.fact215 Shared01.fact120 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact274 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic1 _ _ _ Shared00.fact35 Shared03.fact167 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact275 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic54 _ _ _ fact273 fact274 («conditional_rule.sum-core-compact» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact276 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic55 _ _ _ Shared01.fact206 fact275 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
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
  propLogic51 _ _ _ Shared01.fact115 («conditional_rule.product-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact278 : ¬(CompactSpace (sp5)) :=
  propLogic43 _ _ _ fact277 («conditional_rule.sum-compact» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact279 : ¬(CompactSpace (sp0)) :=
  propLogic56 _ _ _ fact278 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact280 : LocallyCompactSpace (sp47) :=
  propLogic1 _ _ _ Shared02.fact214 Shared01.fact119 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact281 : LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic1 _ _ _ Shared00.fact34 Shared03.fact166 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact282 : LocallyCompactSpace (sp5) :=
  propLogic54 _ _ _ fact280 fact281 («conditional_rule.sum-locally-compact» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact283 : LocallyCompactSpace (sp0) :=
  propLogic55 _ _ _ Shared01.fact197 fact282 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact284 : PrespectralSpace (sp47) :=
  propLogic1 _ _ _ Shared02.fact212 Shared01.fact116 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact285 : PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic1 _ _ _ Shared00.fact26 Shared03.fact165 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact286 : PrespectralSpace (sp5) :=
  propLogic54 _ _ _ fact284 fact285 («conditional_rule.sum-compact-open-basis» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact287 : PrespectralSpace (sp0) :=
  propLogic55 _ _ _ Shared01.fact205 fact286 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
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
  propLogic61 _ _ _ _ _ Shared02.fact210 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact289 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic43 _ _ _ fact288 («conditional_rule.sum-coherent» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact290 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic56 _ _ _ fact289 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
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
  propLogic51 _ _ _ Shared01.fact125 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact292 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic43 _ _ _ fact291 («conditional_rule.sum-noetherian» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact293 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic56 _ _ _ fact292 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact294 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic57 _ _ _ Shared01.fact216 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact295 : ¬(Finite (sp0)) :=
  propLogic57 _ _ _ Shared01.fact208 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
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
  propLogic49 _ _ _ Shared00.fact36 («conditional_rule.product-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact297 : ¬(Countable (sp5)) :=
  propLogic41 _ _ _ fact296 («conditional_rule.sum-countable» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact298 : ¬(Countable (sp0)) :=
  propLogic56 _ _ _ fact297 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact299 : FirstCountableTopology (sp47) :=
  propLogic1 _ _ _ Shared02.fact219 Shared01.fact124 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact300 : FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic1 _ _ _ Shared00.fact41 Shared03.fact171 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact301 : FirstCountableTopology (sp5) :=
  propLogic54 _ _ _ fact299 fact300 («conditional_rule.sum-first-countable» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact302 : FirstCountableTopology (sp0) :=
  propLogic55 _ _ _ Shared01.fact210 fact301 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact303 : ¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have _h838 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic45 _ _ Shared00.fact31 («conditional_rule.product-second-countable-first-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact304 : ¬(SecondCountableTopology (sp5)) :=
  propLogic41 _ _ _ fact303 («conditional_rule.sum-second-countable» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact305 : ¬(SecondCountableTopology (sp0)) :=
  propLogic56 _ _ _ fact304 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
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
  propLogic59 _ _ _ _ _ _ _ Shared03.fact160 («conditional_rule.product-baire-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact307 : ¬(BaireSpace (sp5)) :=
  propLogic41 _ _ _ fact306 («conditional_rule.sum-baire» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact308 : ¬(BaireSpace (sp0)) :=
  propLogic56 _ _ _ fact307 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact309 : T0Space (sp47) :=
  propLogic1 _ _ _ Shared02.fact229 Shared01.fact130 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact310 : T0Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic1 _ _ _ Shared00.fact38 Shared03.fact175 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact311 : T0Space (sp5) :=
  propLogic54 _ _ _ fact309 fact310 («conditional_rule.sum-t0» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact312 : T0Space (sp0) :=
  propLogic55 _ _ _ Shared01.fact192 fact311 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact313 : TopologyByExample.TDSpace (sp47) :=
  propLogic1 _ _ _ Shared02.fact230 Shared01.fact131 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact314 : TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic1 _ _ _ Shared00.fact45 Shared03.fact178 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact315 : TopologyByExample.TDSpace (sp5) :=
  propLogic54 _ _ _ fact313 fact314 («conditional_rule.sum-t-d» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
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
  propLogic49 _ _ _ Shared00.fact46 («conditional_rule.product-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact317 : ¬(T1Space (sp5)) :=
  propLogic41 _ _ _ fact316 («conditional_rule.sum-t1» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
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
  propLogic53 _ _ _ Shared00.fact43 («conditional_rule.product-kc-space-factors» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact319 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic41 _ _ _ fact318 («conditional_rule.sum-kc-space» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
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
  propLogic49 _ _ _ Shared00.fact47 («conditional_rule.product-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact321 : ¬(T2Space (sp5)) :=
  propLogic41 _ _ _ fact320 («conditional_rule.sum-t2» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact322 : AlexandrovDiscrete (sp47) :=
  propLogic1 _ _ _ Shared02.fact205 Shared01.fact105 (fun _ _ ↦ «conditional_rule.product-alexandrov.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact323 : AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic1 _ _ _ Shared00.fact19 Shared03.fact158 (fun _ _ ↦ «conditional_rule.product-alexandrov.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact324 : AlexandrovDiscrete (sp5) :=
  propLogic54 _ _ _ fact322 fact323 («conditional_rule.sum-alexandrov» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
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
  propLogic49 _ _ _ Shared00.fact48 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact326 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic41 _ _ _ fact325 («conditional_rule.sum-zero-dimensional» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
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
  propLogic49 _ _ _ Shared00.fact40 («conditional_rule.product-finite» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact328 : ¬(Finite (sp5)) :=
  propLogic41 _ _ _ fact327 («conditional_rule.sum-finite» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact329 : ¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  have _h914 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h915 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic41 _ _ _ Shared01.fact193 («conditional_rule.product-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact330 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic43 _ _ _ fact329 («conditional_rule.sum-t-d» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact331 : ¬(T1Space (sp1)) :=
  propLogic41 _ _ _ fact316 («conditional_rule.sum-t1» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact332 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic41 _ _ _ fact318 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact333 : ¬(T2Space (sp1)) :=
  propLogic41 _ _ _ fact320 («conditional_rule.sum-t2» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact334 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic41 _ _ _ fact252 («conditional_rule.sum-d-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact335 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic41 _ _ _ fact255 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact336 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic41 _ _ _ fact258 («conditional_rule.sum-sober» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact337 : ¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  have _h932 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h933 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic41 _ _ _ Shared01.fact194 («conditional_rule.product-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact338 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic43 _ _ _ fact337 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact339 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic41 _ _ _ fact262 («conditional_rule.sum-scott» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact340 : TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic26 _ _ _ Shared02.fact206 Shared01.fact195 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact341 : TopologyByExample.BSpace (sp1) :=
  propLogic54 _ _ _ fact340 fact266 («conditional_rule.sum-b-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact342 : TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic26 _ _ _ Shared02.fact209 Shared01.fact196 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact343 : TopologyByExample.CSpace (sp1) :=
  propLogic54 _ _ _ fact342 fact270 («conditional_rule.sum-c-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact344 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic26 _ _ _ Shared02.fact215 Shared01.fact206 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact345 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic54 _ _ _ fact344 fact274 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact346 : CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic26 _ _ _ Shared02.fact211 Shared01.fact204 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact347 : CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic1 _ _ _ Shared00.fact25 Shared03.fact164 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact348 : CompactSpace (sp1) :=
  propLogic54 _ _ _ fact346 fact347 («conditional_rule.sum-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact349 : LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic26 _ _ _ Shared02.fact214 Shared01.fact197 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact350 : LocallyCompactSpace (sp1) :=
  propLogic54 _ _ _ fact349 fact281 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact351 : PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic26 _ _ _ Shared02.fact212 Shared01.fact205 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact352 : PrespectralSpace (sp1) :=
  propLogic54 _ _ _ fact351 fact285 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact353 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  have _h966 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h967 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic44 _ _ _ _ _ Shared02.fact210 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact354 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic43 _ _ _ fact353 («conditional_rule.sum-coherent» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact355 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  have _h972 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h973 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic43 _ _ _ Shared02.fact223 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact356 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic43 _ _ _ fact355 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact357 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic41 _ _ _ fact325 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact358 : ¬(Finite (sp1)) :=
  propLogic41 _ _ _ fact327 («conditional_rule.sum-finite» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact359 : ¬(Countable (sp1)) :=
  propLogic41 _ _ _ fact296 («conditional_rule.sum-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact360 : FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic26 _ _ _ Shared02.fact219 Shared01.fact210 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact361 : FirstCountableTopology (sp1) :=
  propLogic54 _ _ _ fact360 fact300 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact362 : ¬(SecondCountableTopology (sp1)) :=
  propLogic41 _ _ _ fact303 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact363 : ¬(BaireSpace (sp1)) :=
  propLogic41 _ _ _ fact306 («conditional_rule.sum-baire» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact364 : T0Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic26 _ _ _ Shared02.fact229 Shared01.fact192 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact365 : T0Space (sp1) :=
  propLogic54 _ _ _ fact364 fact310 («conditional_rule.sum-t0» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact366 : TopologyByExample.TDSpace (sp12) :=
  propLogic55 _ _ _ Shared02.fact230 fact314 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact367 : ¬(T1Space (sp12)) :=
  propLogic57 _ _ _ Shared02.fact231 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact368 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic57 _ _ _ Shared02.fact221 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact369 : ¬(T2Space (sp12)) :=
  propLogic57 _ _ _ Shared02.fact232 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact370 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic56 _ _ _ fact252 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact371 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic56 _ _ _ fact255 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact372 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic56 _ _ _ fact258 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact373 : AlexandrovDiscrete (sp12) :=
  propLogic55 _ _ _ Shared02.fact205 fact323 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact374 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic56 _ _ _ fact262 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact375 : TopologyByExample.BSpace (sp12) :=
  propLogic55 _ _ _ Shared02.fact206 fact266 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact376 : TopologyByExample.CSpace (sp12) :=
  propLogic55 _ _ _ Shared02.fact209 fact270 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact377 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic55 _ _ _ Shared02.fact215 fact274 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact378 : CompactSpace (sp12) :=
  propLogic55 _ _ _ Shared02.fact211 fact347 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact379 : LocallyCompactSpace (sp12) :=
  propLogic55 _ _ _ Shared02.fact214 fact281 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact380 : PrespectralSpace (sp12) :=
  propLogic55 _ _ _ Shared02.fact212 fact285 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact381 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic57 _ _ _ Shared02.fact210 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact382 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic57 _ _ _ Shared02.fact223 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact383 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic57 _ _ _ Shared02.fact234 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact384 : ¬(Finite (sp12)) :=
  propLogic57 _ _ _ Shared02.fact218 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact385 : ¬(Countable (sp12)) :=
  propLogic56 _ _ _ fact296 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact386 : FirstCountableTopology (sp12) :=
  propLogic55 _ _ _ Shared02.fact219 fact300 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact387 : ¬(SecondCountableTopology (sp12)) :=
  propLogic56 _ _ _ fact303 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact388 : ¬(BaireSpace (sp12)) :=
  propLogic56 _ _ _ fact306 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact389 : T0Space (sp12) :=
  propLogic55 _ _ _ Shared02.fact229 fact310 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact390 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic43 _ _ _ Shared03.fact226 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact391 : ¬(T1Space (sp32)) :=
  propLogic41 _ _ _ Shared00.fact46 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact392 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic41 _ _ _ Shared00.fact43 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact393 : ¬(T2Space (sp32)) :=
  propLogic41 _ _ _ Shared00.fact47 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact394 : ¬(TopologyByExample.DSpace (sp32)) :=
  propLogic41 _ _ _ Shared00.fact37 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact395 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic41 _ _ _ Shared00.fact42 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact396 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic41 _ _ _ Shared00.fact44 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact397 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic43 _ _ _ Shared03.fact209 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact398 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic41 _ _ _ Shared00.fact39 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact399 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic43 _ _ _ Shared03.fact211 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact400 : TopologyByExample.CSpace (sp32) :=
  propLogic54 _ _ _ Shared03.fact213 Shared00.fact22 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact401 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic54 _ _ _ Shared03.fact217 Shared00.fact35 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact402 : ¬(CompactSpace (sp32)) :=
  propLogic43 _ _ _ Shared03.fact215 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact403 : LocallyCompactSpace (sp32) :=
  propLogic54 _ _ _ Shared03.fact216 Shared00.fact34 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact404 : ¬(PrespectralSpace (sp32)) :=
  propLogic43 _ _ _ Shared03.fact210 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact405 : TopologyByExample.CoherentSpace (sp32) :=
  propLogic54 _ _ _ Shared03.fact214 Shared00.fact24 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact406 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic43 _ _ _ Shared03.fact223 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact407 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic41 _ _ _ Shared00.fact48 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact408 : ¬(Finite (sp32)) :=
  propLogic41 _ _ _ Shared00.fact40 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact409 : ¬(Countable (sp32)) :=
  propLogic41 _ _ _ Shared00.fact36 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact410 : FirstCountableTopology (sp32) :=
  propLogic54 _ _ _ Shared03.fact220 Shared00.fact41 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact411 : ¬(SecondCountableTopology (sp32)) :=
  propLogic41 _ _ _ Shared00.fact31 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact412 : ¬(BaireSpace (sp32)) :=
  propLogic43 _ _ _ Shared03.fact212 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact413 : T0Space (sp32) :=
  propLogic54 _ _ _ Shared03.fact206 Shared00.fact38 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact414 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic40 _ _ fact390 («conditional_rule.open-extension-t-d» (X := (sp32)))
private theorem fact415 : ¬(T1Space (sp14)) :=
  have h1094 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h1094
  have _h1093 : Nonempty (sp32) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-t1» (X := (sp32)))
private theorem fact416 : ¬(TopologyByExample.KCSpace (sp14)) :=
  have h1098 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h1098
  have _h1097 : Nonempty (sp32) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-kc-space» (X := (sp32)))
private theorem fact417 : ¬(T2Space (sp14)) :=
  have h1102 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h1102
  have _h1101 : Nonempty (sp32) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-t2» (X := (sp32)))
private theorem fact418 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic40 _ _ fact394 («conditional_rule.open-extension-d-space» (X := (sp32)))
private theorem fact419 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic40 _ _ fact395 («conditional_rule.open-extension-well-filtered» (X := (sp32)))
private theorem fact420 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic40 _ _ fact396 («conditional_rule.open-extension-sober» (X := (sp32)))
private theorem fact421 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic40 _ _ fact397 («conditional_rule.open-extension-alexandrov» (X := (sp32)))
private theorem fact422 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic40 _ _ fact398 («conditional_rule.open-extension-scott» (X := (sp32)))
private theorem fact423 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic40 _ _ fact399 («conditional_rule.open-extension-b-space» (X := (sp32)))
private theorem fact424 : TopologyByExample.CSpace (sp14) :=
  propLogic37 _ _ fact400 («conditional_rule.open-extension-c-space» (X := (sp32)))
private theorem fact425 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic37 _ _ fact401 («conditional_rule.open-extension-core-compact» (X := (sp32)))
private theorem fact426 : CompactSpace (sp14) :=
  propLogic42 _ («conditional_rule.open-extension-compact» (X := (sp32)))
private theorem fact427 : LocallyCompactSpace (sp14) :=
  propLogic37 _ _ fact403 («conditional_rule.open-extension-locally-compact» (X := (sp32)))
private theorem fact428 : ¬(PrespectralSpace (sp14)) :=
  propLogic40 _ _ fact404 («conditional_rule.open-extension-compact-open-basis» (X := (sp32)))
private theorem fact429 : TopologyByExample.CoherentSpace (sp14) :=
  propLogic37 _ _ fact405 («conditional_rule.open-extension-coherent» (X := (sp32)))
private theorem fact430 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic40 _ _ fact406 («conditional_rule.open-extension-noetherian» (X := (sp32)))
private theorem fact431 : ¬(ZeroDimensionalSpace (sp14)) :=
  have h1132 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h1132
  have _h1131 : Nonempty (sp32) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp32)))
private theorem fact432 : ¬(Finite (sp14)) :=
  propLogic40 _ _ fact408 («conditional_rule.open-extension-finite» (X := (sp32)))
private theorem fact433 : ¬(Countable (sp14)) :=
  propLogic40 _ _ fact409 («conditional_rule.open-extension-countable» (X := (sp32)))
private theorem fact434 : FirstCountableTopology (sp14) :=
  propLogic37 _ _ fact410 («conditional_rule.open-extension-first-countable» (X := (sp32)))
private theorem fact435 : ¬(SecondCountableTopology (sp14)) :=
  propLogic40 _ _ fact411 («conditional_rule.open-extension-second-countable» (X := (sp32)))
private theorem fact436 : ¬(BaireSpace (sp14)) :=
  propLogic40 _ _ fact412 («conditional_rule.open-extension-baire» (X := (sp32)))
private theorem fact437 : T0Space (sp14) :=
  propLogic37 _ _ fact413 («conditional_rule.open-extension-t0» (X := (sp32)))
private theorem fact438 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic43 _ _ _ Shared01.fact193 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact439 : ¬(T1Space (sp4)) :=
  propLogic43 _ _ _ Shared01.fact213 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact440 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic43 _ _ _ Shared01.fact211 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact441 : ¬(T2Space (sp4)) :=
  propLogic43 _ _ _ Shared01.fact214 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact442 : ¬(TopologyByExample.DSpace (sp16)) :=
  propLogic56 _ _ _ fact252 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact443 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic41 _ _ _ fact442 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact444 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic56 _ _ _ fact255 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact445 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic41 _ _ _ fact444 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact446 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic56 _ _ _ fact258 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact447 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic41 _ _ _ fact446 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact448 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic43 _ _ _ Shared01.fact194 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact449 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic56 _ _ _ fact262 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact450 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic41 _ _ _ fact449 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact451 : TopologyByExample.BSpace (sp16) :=
  propLogic55 _ _ _ Shared01.fact106 fact266 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact452 : TopologyByExample.BSpace (sp4) :=
  propLogic54 _ _ _ Shared01.fact195 fact451 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact453 : TopologyByExample.CSpace (sp16) :=
  propLogic55 _ _ _ Shared01.fact109 fact270 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact454 : TopologyByExample.CSpace (sp4) :=
  propLogic54 _ _ _ Shared01.fact196 fact453 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact455 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic55 _ _ _ Shared01.fact120 fact274 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact456 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic54 _ _ _ Shared01.fact206 fact455 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact457 : ¬(CompactSpace (sp16)) :=
  propLogic57 _ _ _ Shared01.fact115 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact458 : ¬(CompactSpace (sp4)) :=
  propLogic41 _ _ _ fact457 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact459 : LocallyCompactSpace (sp16) :=
  propLogic55 _ _ _ Shared01.fact119 fact281 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact460 : LocallyCompactSpace (sp4) :=
  propLogic54 _ _ _ Shared01.fact197 fact459 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact461 : PrespectralSpace (sp16) :=
  propLogic55 _ _ _ Shared01.fact116 fact285 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact462 : PrespectralSpace (sp4) :=
  propLogic54 _ _ _ Shared01.fact205 fact461 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact463 : TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic1 _ _ _ Shared00.fact23 Shared03.fact162 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact464 : TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic4 _ _ fact463 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact465 : TopologyByExample.CoherentSpace (sp16) :=
  propLogic55 _ _ _ Shared01.fact113 fact464 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact466 : TopologyByExample.CoherentSpace (sp4) :=
  propLogic54 _ _ _ Shared01.fact203 fact465 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact467 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic57 _ _ _ Shared01.fact125 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact468 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic41 _ _ _ fact467 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact469 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic43 _ _ _ Shared01.fact216 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact470 : ¬(Finite (sp4)) :=
  propLogic43 _ _ _ Shared01.fact208 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact471 : ¬(Countable (sp16)) :=
  propLogic57 _ _ _ Shared01.fact121 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact472 : ¬(Countable (sp4)) :=
  propLogic41 _ _ _ fact471 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact473 : FirstCountableTopology (sp16) :=
  propLogic55 _ _ _ Shared01.fact124 fact300 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact474 : FirstCountableTopology (sp4) :=
  propLogic54 _ _ _ Shared01.fact210 fact473 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact475 : ¬(SecondCountableTopology (sp16)) :=
  propLogic57 _ _ _ Shared01.fact128 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact476 : ¬(SecondCountableTopology (sp4)) :=
  propLogic41 _ _ _ fact475 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact477 : ¬(BaireSpace (sp16)) :=
  propLogic56 _ _ _ fact306 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact478 : ¬(BaireSpace (sp4)) :=
  propLogic41 _ _ _ fact477 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact479 : T0Space (sp16) :=
  propLogic55 _ _ _ Shared01.fact130 fact310 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact480 : T0Space (sp4) :=
  propLogic54 _ _ _ Shared01.fact192 fact479 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact481 : TopologyByExample.TDSpace (sp16) :=
  propLogic55 _ _ _ Shared01.fact131 fact314 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact482 : ¬(T1Space (sp16)) :=
  propLogic56 _ _ _ fact316 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact483 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic56 _ _ _ fact318 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact484 : ¬(T2Space (sp16)) :=
  propLogic56 _ _ _ fact320 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact485 : AlexandrovDiscrete (sp16) :=
  propLogic55 _ _ _ Shared01.fact105 fact323 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact486 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic56 _ _ _ fact325 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact487 : ¬(Finite (sp16)) :=
  propLogic57 _ _ _ Shared01.fact114 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact488 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic43 _ _ _ Shared01.fact193 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact489 : ¬(T1Space (sp25)) :=
  propLogic43 _ _ _ Shared01.fact213 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact490 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic43 _ _ _ Shared01.fact211 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact491 : ¬(T2Space (sp25)) :=
  propLogic43 _ _ _ Shared01.fact214 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact492 : ¬(TopologyByExample.DSpace (sp48)) :=
  propLogic41 _ _ _ Shared03.fact169 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact493 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic41 _ _ _ fact492 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact494 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic41 _ _ _ Shared03.fact176 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact495 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic41 _ _ _ fact494 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact496 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic41 _ _ _ Shared03.fact177 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact497 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic41 _ _ _ fact496 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact498 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic43 _ _ _ Shared01.fact194 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact499 : TopologyByExample.ScottTopologySpace (sp48) :=
  propLogic54 _ _ _ Shared01.fact127 Shared03.fact173 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact500 : TopologyByExample.ScottTopologySpace (sp25) :=
  propLogic54 _ _ _ Shared01.fact212 fact499 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact501 : TopologyByExample.BSpace (sp48) :=
  propLogic54 _ _ _ Shared01.fact106 Shared03.fact159 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact502 : TopologyByExample.BSpace (sp25) :=
  propLogic54 _ _ _ Shared01.fact195 fact501 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact503 : TopologyByExample.CSpace (sp48) :=
  propLogic54 _ _ _ Shared01.fact109 Shared03.fact161 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact504 : TopologyByExample.CSpace (sp25) :=
  propLogic54 _ _ _ Shared01.fact196 fact503 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact505 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic54 _ _ _ Shared01.fact120 Shared03.fact167 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact506 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic54 _ _ _ Shared01.fact206 fact505 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact507 : ¬(CompactSpace (sp48)) :=
  propLogic43 _ _ _ Shared01.fact115 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact508 : ¬(CompactSpace (sp25)) :=
  propLogic41 _ _ _ fact507 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact509 : LocallyCompactSpace (sp48) :=
  propLogic54 _ _ _ Shared01.fact119 Shared03.fact166 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact510 : LocallyCompactSpace (sp25) :=
  propLogic54 _ _ _ Shared01.fact197 fact509 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact511 : PrespectralSpace (sp48) :=
  propLogic54 _ _ _ Shared01.fact116 Shared03.fact165 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact512 : PrespectralSpace (sp25) :=
  propLogic54 _ _ _ Shared01.fact205 fact511 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact513 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic54 _ _ _ Shared01.fact113 Shared03.fact163 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact514 : TopologyByExample.CoherentSpace (sp25) :=
  propLogic54 _ _ _ Shared01.fact203 fact513 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact515 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic43 _ _ _ Shared01.fact125 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact516 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic41 _ _ _ fact515 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact517 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic43 _ _ _ Shared01.fact216 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact518 : ¬(Finite (sp25)) :=
  propLogic43 _ _ _ Shared01.fact208 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact519 : ¬(Countable (sp48)) :=
  propLogic43 _ _ _ Shared01.fact121 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact520 : ¬(Countable (sp25)) :=
  propLogic41 _ _ _ fact519 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact521 : FirstCountableTopology (sp48) :=
  propLogic54 _ _ _ Shared01.fact124 Shared03.fact171 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact522 : FirstCountableTopology (sp25) :=
  propLogic54 _ _ _ Shared01.fact210 fact521 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact523 : ¬(SecondCountableTopology (sp48)) :=
  propLogic43 _ _ _ Shared01.fact128 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact524 : ¬(SecondCountableTopology (sp25)) :=
  propLogic41 _ _ _ fact523 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact525 : ¬(BaireSpace (sp48)) :=
  propLogic41 _ _ _ Shared03.fact160 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact526 : ¬(BaireSpace (sp25)) :=
  propLogic41 _ _ _ fact525 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact527 : T0Space (sp48) :=
  propLogic54 _ _ _ Shared01.fact130 Shared03.fact175 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact528 : T0Space (sp25) :=
  propLogic54 _ _ _ Shared01.fact192 fact527 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact529 : TopologyByExample.TDSpace (sp48) :=
  propLogic54 _ _ _ Shared01.fact131 Shared03.fact178 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact530 : ¬(T1Space (sp48)) :=
  propLogic41 _ _ _ Shared03.fact179 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact531 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic41 _ _ _ Shared03.fact172 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact532 : ¬(T2Space (sp48)) :=
  propLogic41 _ _ _ Shared03.fact180 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact533 : AlexandrovDiscrete (sp48) :=
  propLogic54 _ _ _ Shared01.fact105 Shared03.fact158 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact534 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic41 _ _ _ Shared03.fact182 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact535 : ¬(Finite (sp48)) :=
  propLogic43 _ _ _ Shared01.fact114 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact536 : TopologyByExample.TDSpace (sp57) :=
  propLogic26 _ _ _ Shared02.fact75 Shared01.fact61 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact537 : TopologyByExample.TDSpace (sp40) :=
  propLogic54 _ _ _ Shared01.fact95 fact536 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact538 : T1Space (sp57) :=
  propLogic26 _ _ _ Shared02.fact67 Shared01.fact39 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact539 : T1Space (sp40) :=
  propLogic54 _ _ _ Shared01.fact68 fact538 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact540 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic43 _ _ _ Shared01.fact94 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact541 : ¬(T2Space (sp40)) :=
  propLogic43 _ _ _ Shared01.fact98 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact542 : TopologyByExample.DSpace (sp57) :=
  propLogic26 _ _ _ Shared02.fact68 Shared01.fact54 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact543 : TopologyByExample.DSpace (sp40) :=
  propLogic54 _ _ _ Shared01.fact69 fact542 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact544 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic43 _ _ _ Shared01.fact70 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact545 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic43 _ _ _ Shared01.fact71 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact546 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic43 _ _ _ Shared01.fact67 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact547 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic43 _ _ _ Shared01.fact96 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact548 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic43 _ _ _ Shared01.fact73 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact549 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic43 _ _ _ Shared01.fact72 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact550 : TopologyByExample.CoreCompactSpace (sp57) :=
  propLogic26 _ _ _ Shared02.fact63 Shared01.fact52 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact551 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic54 _ _ _ Shared01.fact89 fact550 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact552 : ¬(CompactSpace (sp57)) :=
  have h1377 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1377
  have _h1376 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1377
    exact (inferInstance))
  have _h1378 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic43 _ _ _ Shared02.fact59 («conditional_rule.product-compact» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact553 : ¬(CompactSpace (sp40)) :=
  propLogic41 _ _ _ fact552 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact554 : LocallyCompactSpace (sp57) :=
  propLogic26 _ _ _ Shared02.fact61 Shared01.fact46 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact555 : LocallyCompactSpace (sp40) :=
  propLogic54 _ _ _ Shared01.fact88 fact554 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact556 : PrespectralSpace (sp57) :=
  propLogic26 _ _ _ Shared02.fact62 Shared01.fact45 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact557 : PrespectralSpace (sp40) :=
  propLogic54 _ _ _ Shared01.fact82 fact556 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact558 : ¬(TopologyByExample.CoherentSpace (sp57)) :=
  have h1392 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1392
  have _h1391 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1392
    exact (inferInstance))
  have _h1393 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic73 _ _ _ _ _ Shared01.fact50 («conditional_rule.product-coherent-transfers» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact559 : ¬(TopologyByExample.CoherentSpace (sp40)) :=
  propLogic41 _ _ _ fact558 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact560 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  have h1399 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1399
  have _h1398 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1399
    exact (inferInstance))
  have _h1400 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic41 _ _ _ Shared01.fact59 («conditional_rule.product-noetherian» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact561 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic41 _ _ _ fact560 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact562 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic43 _ _ _ Shared01.fact101 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact563 : ¬(Finite (sp40)) :=
  propLogic43 _ _ _ Shared01.fact91 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact564 : ¬(Countable (sp57)) :=
  have h1410 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1410
  have _h1409 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1410
    exact (inferInstance))
  have _h1411 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic41 _ _ _ Shared01.fact53 («conditional_rule.product-countable» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact565 : ¬(Countable (sp40)) :=
  propLogic41 _ _ _ fact564 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact566 : FirstCountableTopology (sp57) :=
  propLogic26 _ _ _ Shared02.fact69 Shared01.fact57 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact567 : FirstCountableTopology (sp40) :=
  propLogic54 _ _ _ Shared01.fact93 fact566 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact568 : SecondCountableTopology (sp57) :=
  propLogic26 _ _ _ Shared02.fact72 Shared01.fact56 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact569 : SecondCountableTopology (sp40) :=
  propLogic54 _ _ _ Shared01.fact92 fact568 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact570 : ¬(BaireSpace (sp40)) :=
  propLogic43 _ _ _ Shared01.fact77 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact571 : T0Space (sp57) :=
  propLogic26 _ _ _ Shared02.fact74 Shared01.fact62 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact572 : T0Space (sp40) :=
  propLogic54 _ _ _ Shared01.fact90 fact571 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact573 : TopologyByExample.TDSpace (sp60) :=
  propLogic54 _ _ _ Shared02.fact75 Shared03.fact262 («conditional_rule.sum-t-d» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact574 : TopologyByExample.TDSpace (sp42) :=
  propLogic54 _ _ _ Shared01.fact95 fact573 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact575 : T1Space (sp60) :=
  propLogic54 _ _ _ Shared02.fact67 Shared03.fact258 («conditional_rule.sum-t1» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact576 : T1Space (sp42) :=
  propLogic54 _ _ _ Shared01.fact68 fact575 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact577 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic43 _ _ _ Shared01.fact94 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact578 : ¬(T2Space (sp42)) :=
  propLogic43 _ _ _ Shared01.fact98 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact579 : TopologyByExample.DSpace (sp60) :=
  propLogic54 _ _ _ Shared02.fact68 Shared03.fact274 («conditional_rule.sum-d-space» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact580 : TopologyByExample.DSpace (sp42) :=
  propLogic54 _ _ _ Shared01.fact69 fact579 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact581 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic43 _ _ _ Shared01.fact70 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact582 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic43 _ _ _ Shared01.fact71 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact583 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic43 _ _ _ Shared01.fact67 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact584 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic43 _ _ _ Shared01.fact96 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact585 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic43 _ _ _ Shared01.fact73 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact586 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic43 _ _ _ Shared01.fact72 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact587 : TopologyByExample.CoreCompactSpace (sp60) :=
  propLogic54 _ _ _ Shared02.fact63 Shared03.fact271 («conditional_rule.sum-core-compact» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact588 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic54 _ _ _ Shared01.fact89 fact587 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact589 : ¬(CompactSpace (sp60)) :=
  propLogic43 _ _ _ Shared02.fact59 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact590 : ¬(CompactSpace (sp42)) :=
  propLogic41 _ _ _ fact589 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact591 : LocallyCompactSpace (sp60) :=
  propLogic54 _ _ _ Shared02.fact61 Shared03.fact270 («conditional_rule.sum-locally-compact» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact592 : LocallyCompactSpace (sp42) :=
  propLogic54 _ _ _ Shared01.fact88 fact591 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact593 : PrespectralSpace (sp60) :=
  propLogic54 _ _ _ Shared02.fact62 Shared03.fact269 («conditional_rule.sum-compact-open-basis» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact594 : PrespectralSpace (sp42) :=
  propLogic54 _ _ _ Shared01.fact82 fact593 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact595 : ¬(TopologyByExample.CoherentSpace (sp60)) :=
  propLogic41 _ _ _ Shared03.fact267 («conditional_rule.sum-coherent» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact596 : ¬(TopologyByExample.CoherentSpace (sp42)) :=
  propLogic41 _ _ _ fact595 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact597 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic43 _ _ _ fact166 («conditional_rule.sum-noetherian» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact598 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic41 _ _ _ fact597 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact599 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic43 _ _ _ Shared01.fact101 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact600 : ¬(Finite (sp42)) :=
  propLogic43 _ _ _ Shared01.fact91 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact601 : Countable (sp60) :=
  propLogic54 _ _ _ Shared02.fact64 Shared03.fact273 («conditional_rule.sum-countable» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact602 : Countable (sp42) :=
  propLogic54 _ _ _ Shared01.fact74 fact601 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact603 : FirstCountableTopology (sp60) :=
  propLogic54 _ _ _ Shared02.fact69 Shared03.fact275 («conditional_rule.sum-first-countable» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact604 : FirstCountableTopology (sp42) :=
  propLogic54 _ _ _ Shared01.fact93 fact603 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact605 : SecondCountableTopology (sp60) :=
  propLogic54 _ _ _ Shared02.fact72 Shared03.fact272 («conditional_rule.sum-second-countable» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact606 : SecondCountableTopology (sp42) :=
  propLogic54 _ _ _ Shared01.fact92 fact605 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact607 : ¬(BaireSpace (sp42)) :=
  propLogic43 _ _ _ Shared01.fact77 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact608 : T0Space (sp60) :=
  propLogic54 _ _ _ Shared02.fact74 Shared03.fact280 («conditional_rule.sum-t0» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact609 : T0Space (sp42) :=
  propLogic54 _ _ _ Shared01.fact90 fact608 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact610 : TopologyByExample.TDSpace (sp63) :=
  propLogic58 _ _ _ Shared01.fact95 Shared02.fact75 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact611 : T1Space (sp63) :=
  propLogic58 _ _ _ Shared01.fact68 Shared02.fact67 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact612 : ¬(TopologyByExample.KCSpace (sp63)) :=
  propLogic49 _ _ _ Shared01.fact94 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact613 : ¬(T2Space (sp63)) :=
  propLogic49 _ _ _ Shared01.fact98 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact614 : TopologyByExample.DSpace (sp63) :=
  propLogic58 _ _ _ Shared01.fact69 Shared02.fact68 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact615 : ¬(TopologyByExample.WellFilteredSpace (sp63)) :=
  propLogic49 _ _ _ Shared01.fact70 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact616 : ¬(TopologyByExample.SoberSpace (sp63)) :=
  propLogic49 _ _ _ Shared01.fact71 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact617 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic49 _ _ _ Shared01.fact67 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact618 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic49 _ _ _ Shared01.fact96 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact619 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic49 _ _ _ Shared01.fact73 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact620 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic49 _ _ _ Shared01.fact72 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact621 : TopologyByExample.CoreCompactSpace (sp63) :=
  propLogic58 _ _ _ Shared01.fact89 Shared02.fact63 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact622 : ¬(CompactSpace (sp63)) :=
  propLogic51 _ _ _ Shared02.fact59 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact623 : LocallyCompactSpace (sp63) :=
  propLogic58 _ _ _ Shared01.fact88 Shared02.fact61 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact624 : PrespectralSpace (sp63) :=
  propLogic58 _ _ _ Shared01.fact82 Shared02.fact62 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact625 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic58 _ _ _ Shared01.fact80 fact197 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact626 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic51 _ _ _ fact166 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact627 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic49 _ _ _ Shared01.fact101 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact628 : ¬(Finite (sp63)) :=
  propLogic49 _ _ _ Shared01.fact91 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact629 : Countable (sp63) :=
  propLogic58 _ _ _ Shared01.fact74 Shared02.fact64 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact630 : FirstCountableTopology (sp63) :=
  propLogic58 _ _ _ Shared01.fact93 Shared02.fact69 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact631 : SecondCountableTopology (sp63) :=
  propLogic58 _ _ _ Shared01.fact92 Shared02.fact72 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact632 : ¬(BaireSpace (sp63)) :=
  propLogic49 _ _ _ Shared01.fact77 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact633 : T0Space (sp63) :=
  propLogic58 _ _ _ Shared01.fact90 Shared02.fact74 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact634 : TopologyByExample.TDSpace (sp62) :=
  propLogic58 _ _ _ Shared01.fact95 fact208 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact635 : T1Space (sp62) :=
  propLogic58 _ _ _ Shared01.fact68 fact207 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact636 : ¬(TopologyByExample.KCSpace (sp62)) :=
  propLogic49 _ _ _ Shared01.fact94 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact637 : ¬(T2Space (sp62)) :=
  propLogic49 _ _ _ Shared01.fact98 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact638 : TopologyByExample.DSpace (sp62) :=
  propLogic58 _ _ _ Shared01.fact69 fact213 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact639 : ¬(TopologyByExample.WellFilteredSpace (sp62)) :=
  propLogic49 _ _ _ Shared01.fact70 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact640 : ¬(TopologyByExample.SoberSpace (sp62)) :=
  propLogic49 _ _ _ Shared01.fact71 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact641 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic49 _ _ _ Shared01.fact67 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact642 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic49 _ _ _ Shared01.fact96 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact643 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic49 _ _ _ Shared01.fact73 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact644 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic49 _ _ _ Shared01.fact72 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact645 : TopologyByExample.CoreCompactSpace (sp62) :=
  propLogic58 _ _ _ Shared01.fact89 fact226 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact646 : CompactSpace (sp62) :=
  propLogic58 _ _ _ Shared01.fact81 fact223 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact647 : LocallyCompactSpace (sp62) :=
  propLogic58 _ _ _ Shared01.fact88 fact225 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact648 : PrespectralSpace (sp62) :=
  propLogic58 _ _ _ Shared01.fact82 fact231 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact649 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic58 _ _ _ Shared01.fact80 fact233 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact650 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic51 _ _ _ fact237 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact651 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic49 _ _ _ Shared01.fact101 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact652 : ¬(Finite (sp62)) :=
  propLogic49 _ _ _ Shared01.fact91 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact653 : Countable (sp62) :=
  propLogic58 _ _ _ Shared01.fact74 fact241 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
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
    have h1592 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := propLogic83 (Countable ℕ) (DiscreteTopology ℕ) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) Shared02.fact64 Shared02.fact52 h1593
    exact h1592
private theorem fact655 : ∀ S : Set (Set ℕ), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic4 _ _ Shared02.fact71 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (ℕ)))
private theorem fact656 : ∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic67 _ _ fact655 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (ℕ)))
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
  propLogic58 _ _ _ Shared01.fact93 fact657 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact659 : SecondCountableTopology (OnePoint (ℕ)) :=
  propLogic16 _ _ _ fact241 fact657 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (OnePoint (ℕ))))
private theorem fact660 : SecondCountableTopology (sp62) :=
  propLogic58 _ _ _ Shared01.fact92 fact659 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact661 : ¬(BaireSpace (sp62)) :=
  propLogic49 _ _ _ Shared01.fact77 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact662 : T0Space (sp62) :=
  propLogic58 _ _ _ Shared01.fact90 fact246 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact663 : ¬(TopologyByExample.TDSpace (sp49)) :=
  have h1610 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1610
  have _h1609 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1610
    exact (inferInstance))
  have _h1611 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic51 _ _ _ Shared01.fact193 («conditional_rule.product-t-d» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact664 : ¬(T1Space (sp49)) :=
  have h1615 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1615
  have _h1614 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1615
    exact (inferInstance))
  have _h1616 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic51 _ _ _ Shared01.fact213 («conditional_rule.product-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact665 : ¬(TopologyByExample.KCSpace (sp49)) :=
  have h1620 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1620
  have _h1619 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1620
    exact (inferInstance))
  have _h1621 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic53 _ _ _ Shared01.fact94 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact666 : ¬(T2Space (sp49)) :=
  have h1625 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1625
  have _h1624 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1625
    exact (inferInstance))
  have _h1626 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic49 _ _ _ Shared01.fact98 («conditional_rule.product-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact667 : TopologyByExample.DSpace (sp49) :=
  propLogic1 _ _ _ Shared01.fact69 Shared01.fact198 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact668 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  have h1632 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1632
  have _h1631 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1632
    exact (inferInstance))
  have _h1633 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic48 _ _ _ _ _ Shared01.fact70 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact669 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  have h1637 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1637
  have _h1636 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1637
    exact (inferInstance))
  have _h1638 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic49 _ _ _ Shared01.fact71 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact670 : ¬(AlexandrovDiscrete (sp49)) :=
  have h1642 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1642
  have _h1641 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1642
    exact (inferInstance))
  have _h1643 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic49 _ _ _ Shared01.fact67 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact671 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  have h1647 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1647
  have _h1646 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1647
    exact (inferInstance))
  have _h1648 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic48 _ _ _ _ _ Shared01.fact96 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact672 : ¬(TopologyByExample.BSpace (sp49)) :=
  have h1652 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1652
  have _h1651 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1652
    exact (inferInstance))
  have _h1653 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic49 _ _ _ Shared01.fact73 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact673 : ¬(TopologyByExample.CSpace (sp49)) :=
  have h1657 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1657
  have _h1656 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1657
    exact (inferInstance))
  have _h1658 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic49 _ _ _ Shared01.fact72 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact674 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic1 _ _ _ Shared01.fact89 Shared01.fact206 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact675 : CompactSpace (sp49) :=
  propLogic1 _ _ _ Shared01.fact81 Shared01.fact204 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact676 : LocallyCompactSpace (sp49) :=
  propLogic1 _ _ _ Shared01.fact88 Shared01.fact197 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact677 : PrespectralSpace (sp49) :=
  propLogic1 _ _ _ Shared01.fact82 Shared01.fact205 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact678 : TopologicalSpace.NoetherianSpace (sp49) :=
  propLogic1 _ _ _ Shared01.fact79 Shared01.fact202 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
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
  propLogic49 _ _ _ Shared01.fact101 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact681 : ¬(Finite (sp49)) :=
  have h1679 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1679
  have _h1678 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1679
    exact (inferInstance))
  have _h1680 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic49 _ _ _ Shared01.fact91 («conditional_rule.product-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact682 : Countable (sp49) :=
  propLogic1 _ _ _ Shared01.fact74 Shared01.fact207 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact683 : FirstCountableTopology (sp49) :=
  propLogic1 _ _ _ Shared01.fact93 Shared01.fact210 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact684 : SecondCountableTopology (sp49) :=
  propLogic1 _ _ _ Shared01.fact92 Shared01.fact209 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact685 : ¬(BaireSpace (sp49)) :=
  have h1690 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1690
  have _h1689 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1690
    exact (inferInstance))
  have _h1691 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic52 _ _ _ _ _ _ _ Shared01.fact77 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact686 : T0Space (sp49) :=
  propLogic1 _ _ _ Shared01.fact90 Shared01.fact192 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact687 : TopologyByExample.TDSpace (sp54) :=
  propLogic37 _ _ Shared01.fact95 («conditional_rule.open-extension-t-d» (X := (CofiniteTopology ℕ)))
private theorem fact688 : ¬(T1Space (sp54)) :=
  have h1699 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1699
  have _h1698 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1699
    exact (inferInstance))
  propLogic38 _ («conditional_rule.open-extension-not-t1» (X := (CofiniteTopology ℕ)))
private theorem fact689 : ¬(TopologyByExample.KCSpace (sp54)) :=
  have h1703 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1703
  have _h1702 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1703
    exact (inferInstance))
  propLogic38 _ («conditional_rule.open-extension-not-kc-space» (X := (CofiniteTopology ℕ)))
private theorem fact690 : ¬(T2Space (sp54)) :=
  have h1707 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1707
  have _h1706 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1707
    exact (inferInstance))
  propLogic38 _ («conditional_rule.open-extension-not-t2» (X := (CofiniteTopology ℕ)))
private theorem fact691 : TopologyByExample.DSpace (sp54) :=
  propLogic37 _ _ Shared01.fact69 («conditional_rule.open-extension-d-space» (X := (CofiniteTopology ℕ)))
private theorem fact692 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic40 _ _ Shared01.fact70 («conditional_rule.open-extension-well-filtered» (X := (CofiniteTopology ℕ)))
private theorem fact693 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic40 _ _ Shared01.fact71 («conditional_rule.open-extension-sober» (X := (CofiniteTopology ℕ)))
private theorem fact694 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic40 _ _ Shared01.fact67 («conditional_rule.open-extension-alexandrov» (X := (CofiniteTopology ℕ)))
private theorem fact695 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic40 _ _ Shared01.fact96 («conditional_rule.open-extension-scott» (X := (CofiniteTopology ℕ)))
private theorem fact696 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic40 _ _ Shared01.fact73 («conditional_rule.open-extension-b-space» (X := (CofiniteTopology ℕ)))
private theorem fact697 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic40 _ _ Shared01.fact72 («conditional_rule.open-extension-c-space» (X := (CofiniteTopology ℕ)))
private theorem fact698 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic37 _ _ Shared01.fact89 («conditional_rule.open-extension-core-compact» (X := (CofiniteTopology ℕ)))
private theorem fact699 : CompactSpace (sp54) :=
  propLogic42 _ («conditional_rule.open-extension-compact» (X := (CofiniteTopology ℕ)))
private theorem fact700 : LocallyCompactSpace (sp54) :=
  propLogic37 _ _ Shared01.fact88 («conditional_rule.open-extension-locally-compact» (X := (CofiniteTopology ℕ)))
private theorem fact701 : PrespectralSpace (sp54) :=
  propLogic37 _ _ Shared01.fact82 («conditional_rule.open-extension-compact-open-basis» (X := (CofiniteTopology ℕ)))
private theorem fact702 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic37 _ _ Shared01.fact80 («conditional_rule.open-extension-coherent» (X := (CofiniteTopology ℕ)))
private theorem fact703 : TopologicalSpace.NoetherianSpace (sp54) :=
  propLogic37 _ _ Shared01.fact79 («conditional_rule.open-extension-noetherian» (X := (CofiniteTopology ℕ)))
private theorem fact704 : ¬(ZeroDimensionalSpace (sp54)) :=
  have h1737 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1737
  have _h1736 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1737
    exact (inferInstance))
  propLogic38 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (CofiniteTopology ℕ)))
private theorem fact705 : ¬(Finite (sp54)) :=
  propLogic40 _ _ Shared01.fact91 («conditional_rule.open-extension-finite» (X := (CofiniteTopology ℕ)))
private theorem fact706 : Countable (sp54) :=
  propLogic37 _ _ Shared01.fact74 («conditional_rule.open-extension-countable» (X := (CofiniteTopology ℕ)))
private theorem fact707 : FirstCountableTopology (sp54) :=
  propLogic37 _ _ Shared01.fact93 («conditional_rule.open-extension-first-countable» (X := (CofiniteTopology ℕ)))
private theorem fact708 : SecondCountableTopology (sp54) :=
  propLogic37 _ _ Shared01.fact92 («conditional_rule.open-extension-second-countable» (X := (CofiniteTopology ℕ)))
private theorem fact709 : ¬(BaireSpace (sp54)) :=
  propLogic40 _ _ Shared01.fact77 («conditional_rule.open-extension-baire» (X := (CofiniteTopology ℕ)))
private theorem fact710 : T0Space (sp54) :=
  propLogic37 _ _ Shared01.fact90 («conditional_rule.open-extension-t0» (X := (CofiniteTopology ℕ)))
private theorem fact711 : ¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) :=
  have _h1753 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1754 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic41 _ _ _ Shared01.fact292 («conditional_rule.product-t-d» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact712 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic41 _ _ _ fact711 («conditional_rule.sum-t-d» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact713 : ¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) :=
  have _h1759 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1760 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic41 _ _ _ Shared01.fact293 («conditional_rule.product-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact714 : ¬(T1Space (sp17)) :=
  propLogic41 _ _ _ fact713 («conditional_rule.sum-t1» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact715 : ¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) :=
  have _h1765 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1766 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic47 _ _ _ Shared01.fact289 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact716 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic41 _ _ _ fact715 («conditional_rule.sum-kc-space» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact717 : ¬(TopologyByExample.SoberSpace (sp61)) := TopologyByExample.DomainTheorySeedValues.cocountableReal_not_soberSpace
private theorem fact718 : ¬(T2Space (sp61)) :=
  propLogic2 _ _ fact717 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (sp61)))
private theorem fact719 : ¬(T2Space (sp17)) :=
  propLogic43 _ _ _ fact718 («conditional_rule.sum-t2» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact720 : T1Space (sp61) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.t1Space))
private theorem fact721 : TopologyByExample.DSpace (sp61) :=
  propLogic4 _ _ fact720 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp61)))
private theorem fact722 : TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) :=
  propLogic26 _ _ _ Shared02.fact251 Shared01.fact287 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact723 : TopologyByExample.DSpace (sp17) :=
  propLogic54 _ _ _ fact721 fact722 («conditional_rule.sum-d-space» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact724 : TopologyByExample.AnticompactSpace (sp61) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.anticompactSpace))
private theorem fact725 : TopologyByExample.KCSpace (sp61) :=
  propLogic10 _ _ _ fact724 fact720 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-space» (X := (sp61)))
private theorem fact726 : TopologyByExample.WellFilteredSpace (sp61) :=
  propLogic0 _ _ fact725 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp61)))
private theorem fact727 : TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) :=
  propLogic26 _ _ _ Shared02.fact257 Shared01.fact285 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact728 : TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) :=
  propLogic0 _ _ fact727 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact729 : TopologyByExample.WellFilteredSpace (sp17) :=
  propLogic54 _ _ _ fact726 fact728 («conditional_rule.sum-well-filtered» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact730 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic43 _ _ _ fact717 («conditional_rule.sum-sober» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact731 : LindelofSpace (sp61) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.lindelofSpace))
private theorem fact732 : ¬(TopologicalSpace.SeparableSpace (sp61)) :=
  have h1799 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h1799
  (by
    let X := ℝ
    let h_uncountable := h1799
    exact (TopologyByExample.CocountableTopology.not_separableSpace))
private theorem fact733 : ¬(TopologicalSpace.MetrizableSpace (sp61)) :=
  propLogic3 _ _ _ fact731 fact732 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (sp61)))
private theorem fact734 : ¬(DiscreteTopology (sp61)) :=
  propLogic5 _ _ fact733 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (sp61)))
private theorem fact735 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic7 _ _ _ fact720 fact734 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (sp61)))
private theorem fact736 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic43 _ _ _ fact735 («conditional_rule.sum-alexandrov» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact737 : TopologyByExample.TDSpace (sp61) :=
  propLogic4 _ _ fact720 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp61)))
private theorem fact738 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic11 _ _ _ fact737 fact735 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (sp61)))
private theorem fact739 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic43 _ _ _ fact738 («conditional_rule.sum-scott» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact740 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic15 _ _ _ fact721 fact717 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (sp61)))
private theorem fact741 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic5 _ _ fact740 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (sp61)))
private theorem fact742 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic43 _ _ _ fact741 («conditional_rule.sum-b-space» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact743 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic43 _ _ _ fact740 («conditional_rule.sum-c-space» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact744 : T0Space (sp61) :=
  propLogic4 _ _ fact720 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (sp61)))
private theorem fact745 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  propLogic84 _ _ _ _ fact744 fact726 fact717 (fun _ _ _ ↦ «conditional_rule.well-filtered-core-compact-t0-implies-sober» (X := (sp61)))
private theorem fact746 : ¬(TopologyByExample.CoreCompactSpace (sp17)) :=
  propLogic43 _ _ _ fact745 («conditional_rule.sum-core-compact» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact747 : ¬(Countable (sp61)) :=
  propLogic5 _ _ fact732 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp61)))
private theorem fact748 : ¬(SigmaCompactSpace (sp61)) :=
  propLogic17 _ _ _ fact724 fact747 (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (sp61)))
private theorem fact749 : ¬(CompactSpace (sp61)) :=
  propLogic5 _ _ fact748 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (sp61)))
private theorem fact750 : ¬(CompactSpace (sp17)) :=
  propLogic43 _ _ _ fact749 («conditional_rule.sum-compact» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact751 : ¬(LocallyCompactSpace (sp61)) :=
  propLogic84 _ _ _ _ fact744 fact726 fact717 (fun _ _ _ ↦ «conditional_rule.well-filtered-locally-compact-t0-implies-sober» (X := (sp61)))
private theorem fact752 : ¬(LocallyCompactSpace (sp17)) :=
  propLogic43 _ _ _ fact751 («conditional_rule.sum-locally-compact» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact753 : ¬(PrespectralSpace (sp61)) :=
  propLogic5 _ _ fact751 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (sp61)))
private theorem fact754 : ¬(PrespectralSpace (sp17)) :=
  propLogic43 _ _ _ fact753 («conditional_rule.sum-compact-open-basis» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact755 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) :=
  have _h1842 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1843 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic44 _ _ _ _ _ Shared02.fact243 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact756 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic41 _ _ _ fact755 («conditional_rule.sum-coherent» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact757 : ¬(SecondCountableTopology (sp61)) :=
  propLogic5 _ _ fact732 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (sp61)))
private theorem fact758 : ¬(Finite (sp61)) :=
  propLogic5 _ _ fact757 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp61)))
private theorem fact759 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic14 _ _ _ fact725 fact758 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (sp61)))
private theorem fact760 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic43 _ _ _ fact759 («conditional_rule.sum-noetherian» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact761 : ¬(TotallySeparatedSpace (sp61)) :=
  propLogic2 _ _ fact718 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (sp61)))
private theorem fact762 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic18 _ _ _ fact744 fact761 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (sp61)))
private theorem fact763 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic43 _ _ _ fact762 («conditional_rule.sum-zero-dimensional» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact764 : ¬(Finite (sp17)) :=
  propLogic43 _ _ _ fact758 («conditional_rule.sum-finite» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact765 : ¬(Countable (sp17)) :=
  propLogic43 _ _ _ fact747 («conditional_rule.sum-countable» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact766 : TopologyByExample.UniqueSequentialLimitsSpace (sp61) :=
  propLogic0 _ _ fact725 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp61)))
private theorem fact767 : ¬(FirstCountableTopology (sp61)) :=
  propLogic7 _ _ _ fact766 fact718 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (sp61)))
private theorem fact768 : ¬(FirstCountableTopology (sp17)) :=
  propLogic43 _ _ _ fact767 («conditional_rule.sum-first-countable» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact769 : ¬(SecondCountableTopology (sp17)) :=
  propLogic43 _ _ _ fact757 («conditional_rule.sum-second-countable» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact770 : BaireSpace (sp61) := TopologyByExample.DomainTheorySeedValues.cocountableReal_baireSpace
private theorem fact771 : BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) :=
  have _h1874 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1875 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic65 _ _ _ _ _ _ _ Shared02.fact239 Shared01.fact281 Shared01.fact286 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact772 : BaireSpace (sp17) :=
  propLogic54 _ _ _ fact770 fact771 («conditional_rule.sum-baire» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact773 : T0Space ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) :=
  propLogic26 _ _ _ Shared02.fact258 Shared01.fact284 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact774 : T0Space (sp17) :=
  propLogic54 _ _ _ fact744 fact773 («conditional_rule.sum-t0» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact775 : TopologyByExample.TDSpace (sp38) :=
  propLogic54 _ _ _ Shared02.fact241 fact737 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := (sp61)))
private theorem fact776 : TopologyByExample.TDSpace (sp19) :=
  propLogic37 _ _ fact775 («conditional_rule.closed-extension-t-d» (X := (sp38)))
private theorem fact777 : ¬(T1Space (sp19)) :=
  have h1888 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h1888
  have _h1887 : Nonempty (sp38) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t1» (X := (sp38)))
private theorem fact778 : ¬(TopologyByExample.KCSpace (sp19)) :=
  have h1892 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h1892
  have _h1891 : Nonempty (sp38) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp38)))
private theorem fact779 : ¬(T2Space (sp19)) :=
  have h1896 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h1896
  have _h1895 : Nonempty (sp38) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t2» (X := (sp38)))
private theorem fact780 : TopologyByExample.DSpace (sp38) :=
  propLogic54 _ _ _ Shared02.fact251 fact721 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := (sp61)))
private theorem fact781 : TopologyByExample.DSpace (sp19) :=
  propLogic37 _ _ fact780 («conditional_rule.closed-extension-d-space» (X := (sp38)))
private theorem fact782 : TopologyByExample.WellFilteredSpace (sp38) :=
  propLogic54 _ _ _ Shared02.fact260 fact726 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (sp61)))
private theorem fact783 : TopologyByExample.WellFilteredSpace (sp19) :=
  propLogic37 _ _ fact782 («conditional_rule.closed-extension-well-filtered» (X := (sp38)))
private theorem fact784 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic41 _ _ _ fact717 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (sp61)))
private theorem fact785 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic40 _ _ fact784 («conditional_rule.closed-extension-sober» (X := (sp38)))
private theorem fact786 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic41 _ _ _ fact735 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (sp61)))
private theorem fact787 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic62 _ _ fact786 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp38)))
private theorem fact788 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic41 _ _ _ fact738 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (sp61)))
private theorem fact789 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic63 _ _ _ fact788 («conditional_rule.closed-extension-scott» (X := (sp38)))
private theorem fact790 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic41 _ _ _ fact741 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (sp61)))
private theorem fact791 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic40 _ _ fact790 («conditional_rule.closed-extension-b-space» (X := (sp38)))
private theorem fact792 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic41 _ _ _ fact740 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (sp61)))
private theorem fact793 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic40 _ _ fact792 («conditional_rule.closed-extension-c-space» (X := (sp38)))
private theorem fact794 : ¬(TopologyByExample.CoreCompactSpace (sp38)) :=
  propLogic41 _ _ _ fact745 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := (sp61)))
private theorem fact795 : ¬(TopologyByExample.CoreCompactSpace (sp19)) :=
  propLogic40 _ _ fact794 («conditional_rule.closed-extension-core-compact» (X := (sp38)))
private theorem fact796 : ¬(CompactSpace (sp38)) :=
  propLogic41 _ _ _ fact749 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (sp61)))
private theorem fact797 : ¬(CompactSpace (sp19)) :=
  propLogic40 _ _ fact796 («conditional_rule.closed-extension-compact» (X := (sp38)))
private theorem fact798 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic41 _ _ _ fact751 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (sp61)))
private theorem fact799 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic40 _ _ fact798 («conditional_rule.closed-extension-locally-compact» (X := (sp38)))
private theorem fact800 : ¬(PrespectralSpace (sp38)) :=
  propLogic41 _ _ _ fact753 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (sp61)))
private theorem fact801 : ¬(PrespectralSpace (sp19)) :=
  propLogic40 _ _ fact800 («conditional_rule.closed-extension-compact-open-basis» (X := (sp38)))
private theorem fact802 : ¬(TopologyByExample.CoherentSpace (sp38)) :=
  propLogic43 _ _ _ Shared02.fact243 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (sp61)))
private theorem fact803 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic40 _ _ fact802 («conditional_rule.closed-extension-coherent» (X := (sp38)))
private theorem fact804 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic41 _ _ _ fact759 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (sp61)))
private theorem fact805 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic40 _ _ fact804 («conditional_rule.closed-extension-noetherian» (X := (sp38)))
private theorem fact806 : ¬(ZeroDimensionalSpace (sp19)) :=
  have h1952 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h1952
  have _h1951 : Nonempty (sp38) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp38)))
private theorem fact807 : ¬(Finite (sp38)) :=
  propLogic41 _ _ _ fact758 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (sp61)))
private theorem fact808 : ¬(Finite (sp19)) :=
  propLogic40 _ _ fact807 («conditional_rule.closed-extension-finite» (X := (sp38)))
private theorem fact809 : ¬(Countable (sp38)) :=
  propLogic41 _ _ _ fact747 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := (sp61)))
private theorem fact810 : ¬(Countable (sp19)) :=
  propLogic40 _ _ fact809 («conditional_rule.closed-extension-countable» (X := (sp38)))
private theorem fact811 : ¬(FirstCountableTopology (sp38)) :=
  propLogic41 _ _ _ fact767 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (sp61)))
private theorem fact812 : ¬(FirstCountableTopology (sp19)) :=
  propLogic40 _ _ fact811 («conditional_rule.closed-extension-first-countable» (X := (sp38)))
private theorem fact813 : ¬(SecondCountableTopology (sp38)) :=
  propLogic41 _ _ _ fact757 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (sp61)))
private theorem fact814 : ¬(SecondCountableTopology (sp19)) :=
  propLogic40 _ _ fact813 («conditional_rule.closed-extension-second-countable» (X := (sp38)))
private theorem fact815 : BaireSpace (sp19) :=
  propLogic42 _ («conditional_rule.closed-extension-baire» (X := (sp38)))
private theorem fact816 : T0Space (sp38) :=
  propLogic54 _ _ _ Shared02.fact258 fact744 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := (sp61)))
private theorem fact817 : T0Space (sp19) :=
  propLogic37 _ _ fact816 («conditional_rule.closed-extension-t0» (X := (sp38)))
private theorem fact818 : T1Space (sp38) :=
  propLogic54 _ _ _ Shared02.fact240 fact720 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (sp61)))
private theorem fact819 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic43 _ _ _ Shared02.fact254 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (sp61)))
private theorem fact820 : ¬(T2Space (sp38)) :=
  propLogic41 _ _ _ fact718 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (sp61)))
private theorem fact821 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic41 _ _ _ fact762 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (sp61)))
private theorem fact822 : BaireSpace (sp38) :=
  propLogic54 _ _ _ Shared02.fact239 fact770 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (sp61)))
private theorem fact823 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic40 _ _ fact712 («conditional_rule.open-extension-t-d» (X := (sp17)))
private theorem fact824 : ¬(T1Space (sp7)) :=
  have h1991 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h1991
  have h1990 : Nonempty (sp61) := (by
    let X := ℝ
    let h_uncountable := h1991
    exact (TopologyByExample.CocountableTopology.nonempty))
  let : Nonempty (sp61) := h1990
  have _h1989 : Nonempty (sp17) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-t1» (X := (sp17)))
private theorem fact825 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have h1996 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h1996
  have h1995 : Nonempty (sp61) := (by
    let X := ℝ
    let h_uncountable := h1996
    exact (TopologyByExample.CocountableTopology.nonempty))
  let : Nonempty (sp61) := h1995
  have _h1994 : Nonempty (sp17) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-kc-space» (X := (sp17)))
private theorem fact826 : ¬(T2Space (sp7)) :=
  have h2001 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h2001
  have h2000 : Nonempty (sp61) := (by
    let X := ℝ
    let h_uncountable := h2001
    exact (TopologyByExample.CocountableTopology.nonempty))
  let : Nonempty (sp61) := h2000
  have _h1999 : Nonempty (sp17) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-t2» (X := (sp17)))
private theorem fact827 : TopologyByExample.DSpace (sp7) :=
  propLogic37 _ _ fact723 («conditional_rule.open-extension-d-space» (X := (sp17)))
private theorem fact828 : TopologyByExample.WellFilteredSpace (sp7) :=
  propLogic37 _ _ fact729 («conditional_rule.open-extension-well-filtered» (X := (sp17)))
private theorem fact829 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic40 _ _ fact730 («conditional_rule.open-extension-sober» (X := (sp17)))
private theorem fact830 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic40 _ _ fact736 («conditional_rule.open-extension-alexandrov» (X := (sp17)))
private theorem fact831 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic40 _ _ fact739 («conditional_rule.open-extension-scott» (X := (sp17)))
private theorem fact832 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic40 _ _ fact742 («conditional_rule.open-extension-b-space» (X := (sp17)))
private theorem fact833 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic40 _ _ fact743 («conditional_rule.open-extension-c-space» (X := (sp17)))
private theorem fact834 : ¬(TopologyByExample.CoreCompactSpace (sp7)) :=
  propLogic40 _ _ fact746 («conditional_rule.open-extension-core-compact» (X := (sp17)))
private theorem fact835 : CompactSpace (sp7) :=
  propLogic42 _ («conditional_rule.open-extension-compact» (X := (sp17)))
private theorem fact836 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic40 _ _ fact752 («conditional_rule.open-extension-locally-compact» (X := (sp17)))
private theorem fact837 : ¬(PrespectralSpace (sp7)) :=
  propLogic40 _ _ fact754 («conditional_rule.open-extension-compact-open-basis» (X := (sp17)))
private theorem fact838 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic40 _ _ fact756 («conditional_rule.open-extension-coherent» (X := (sp17)))
private theorem fact839 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic40 _ _ fact760 («conditional_rule.open-extension-noetherian» (X := (sp17)))
private theorem fact840 : ¬(ZeroDimensionalSpace (sp7)) :=
  have h2032 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h2032
  have h2031 : Nonempty (sp61) := (by
    let X := ℝ
    let h_uncountable := h2032
    exact (TopologyByExample.CocountableTopology.nonempty))
  let : Nonempty (sp61) := h2031
  have _h2030 : Nonempty (sp17) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp17)))
private theorem fact841 : ¬(Finite (sp7)) :=
  propLogic40 _ _ fact764 («conditional_rule.open-extension-finite» (X := (sp17)))
private theorem fact842 : ¬(Countable (sp7)) :=
  propLogic40 _ _ fact765 («conditional_rule.open-extension-countable» (X := (sp17)))
private theorem fact843 : ¬(FirstCountableTopology (sp7)) :=
  propLogic40 _ _ fact768 («conditional_rule.open-extension-first-countable» (X := (sp17)))
private theorem fact844 : ¬(SecondCountableTopology (sp7)) :=
  propLogic40 _ _ fact769 («conditional_rule.open-extension-second-countable» (X := (sp17)))
private theorem fact845 : BaireSpace (sp7) :=
  propLogic37 _ _ fact772 («conditional_rule.open-extension-baire» (X := (sp17)))
private theorem fact846 : T0Space (sp7) :=
  propLogic37 _ _ fact774 («conditional_rule.open-extension-t0» (X := (sp17)))
private theorem fact847 : TopologyByExample.TDSpace (sp21) :=
  propLogic37 _ _ fact775 («conditional_rule.open-extension-t-d» (X := (sp38)))
private theorem fact848 : ¬(T1Space (sp21)) :=
  have h2050 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h2050
  have _h2049 : Nonempty (sp38) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-t1» (X := (sp38)))
private theorem fact849 : ¬(TopologyByExample.KCSpace (sp21)) :=
  have h2054 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h2054
  have _h2053 : Nonempty (sp38) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-kc-space» (X := (sp38)))
private theorem fact850 : ¬(T2Space (sp21)) :=
  have h2058 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h2058
  have _h2057 : Nonempty (sp38) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-t2» (X := (sp38)))
private theorem fact851 : TopologyByExample.DSpace (sp21) :=
  propLogic37 _ _ fact780 («conditional_rule.open-extension-d-space» (X := (sp38)))
private theorem fact852 : TopologyByExample.WellFilteredSpace (sp21) :=
  propLogic37 _ _ fact782 («conditional_rule.open-extension-well-filtered» (X := (sp38)))
private theorem fact853 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic40 _ _ fact784 («conditional_rule.open-extension-sober» (X := (sp38)))
private theorem fact854 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic40 _ _ fact786 («conditional_rule.open-extension-alexandrov» (X := (sp38)))
private theorem fact855 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic40 _ _ fact788 («conditional_rule.open-extension-scott» (X := (sp38)))
private theorem fact856 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic40 _ _ fact790 («conditional_rule.open-extension-b-space» (X := (sp38)))
private theorem fact857 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic40 _ _ fact792 («conditional_rule.open-extension-c-space» (X := (sp38)))
private theorem fact858 : ¬(TopologyByExample.CoreCompactSpace (sp21)) :=
  propLogic40 _ _ fact794 («conditional_rule.open-extension-core-compact» (X := (sp38)))
private theorem fact859 : CompactSpace (sp21) :=
  propLogic42 _ («conditional_rule.open-extension-compact» (X := (sp38)))
private theorem fact860 : ¬(LocallyCompactSpace (sp21)) :=
  propLogic40 _ _ fact798 («conditional_rule.open-extension-locally-compact» (X := (sp38)))
private theorem fact861 : ¬(PrespectralSpace (sp21)) :=
  propLogic40 _ _ fact800 («conditional_rule.open-extension-compact-open-basis» (X := (sp38)))
private theorem fact862 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic40 _ _ fact802 («conditional_rule.open-extension-coherent» (X := (sp38)))
private theorem fact863 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic40 _ _ fact804 («conditional_rule.open-extension-noetherian» (X := (sp38)))
private theorem fact864 : ¬(ZeroDimensionalSpace (sp21)) :=
  have h2088 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h2088
  have _h2087 : Nonempty (sp38) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp38)))
private theorem fact865 : ¬(Finite (sp21)) :=
  propLogic40 _ _ fact807 («conditional_rule.open-extension-finite» (X := (sp38)))
private theorem fact866 : ¬(Countable (sp21)) :=
  propLogic40 _ _ fact809 («conditional_rule.open-extension-countable» (X := (sp38)))
private theorem fact867 : ¬(FirstCountableTopology (sp21)) :=
  propLogic40 _ _ fact811 («conditional_rule.open-extension-first-countable» (X := (sp38)))
private theorem fact868 : ¬(SecondCountableTopology (sp21)) :=
  propLogic40 _ _ fact813 («conditional_rule.open-extension-second-countable» (X := (sp38)))
private theorem fact869 : BaireSpace (sp21) :=
  propLogic37 _ _ fact822 («conditional_rule.open-extension-baire» (X := (sp38)))
private theorem fact870 : T0Space (sp21) :=
  propLogic37 _ _ fact816 («conditional_rule.open-extension-t0» (X := (sp38)))
private theorem fact871 : TopologyByExample.TDSpace (sp11) :=
  propLogic37 _ _ fact1 («conditional_rule.closed-extension-t-d» (X := (sp29)))
private theorem fact872 : ¬(T1Space (sp11)) :=
  have h2106 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h2106
  have _h2105 : Nonempty (sp29) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t1» (X := (sp29)))
private theorem fact873 : ¬(TopologyByExample.KCSpace (sp11)) :=
  have h2110 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h2110
  have _h2109 : Nonempty (sp29) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp29)))
private theorem fact874 : ¬(T2Space (sp11)) :=
  have h2114 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h2114
  have _h2113 : Nonempty (sp29) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t2» (X := (sp29)))
private theorem fact875 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic40 _ _ fact9 («conditional_rule.closed-extension-d-space» (X := (sp29)))
private theorem fact876 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic40 _ _ fact11 («conditional_rule.closed-extension-well-filtered» (X := (sp29)))
private theorem fact877 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic40 _ _ fact13 («conditional_rule.closed-extension-sober» (X := (sp29)))
private theorem fact878 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic62 _ _ fact15 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp29)))
private theorem fact879 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic63 _ _ _ fact17 («conditional_rule.closed-extension-scott» (X := (sp29)))
private theorem fact880 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic40 _ _ fact19 («conditional_rule.closed-extension-b-space» (X := (sp29)))
private theorem fact881 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic40 _ _ fact21 («conditional_rule.closed-extension-c-space» (X := (sp29)))
private theorem fact882 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic37 _ _ fact23 («conditional_rule.closed-extension-core-compact» (X := (sp29)))
private theorem fact883 : CompactSpace (sp11) :=
  propLogic37 _ _ fact25 («conditional_rule.closed-extension-compact» (X := (sp29)))
private theorem fact884 : LocallyCompactSpace (sp11) :=
  propLogic37 _ _ fact27 («conditional_rule.closed-extension-locally-compact» (X := (sp29)))
private theorem fact885 : ¬(PrespectralSpace (sp11)) :=
  propLogic40 _ _ fact28 («conditional_rule.closed-extension-compact-open-basis» (X := (sp29)))
private theorem fact886 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic40 _ _ fact29 («conditional_rule.closed-extension-coherent» (X := (sp29)))
private theorem fact887 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic40 _ _ fact30 («conditional_rule.closed-extension-noetherian» (X := (sp29)))
private theorem fact888 : ¬(ZeroDimensionalSpace (sp11)) :=
  have h2144 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h2144
  have _h2143 : Nonempty (sp29) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp29)))
private theorem fact889 : ¬(Finite (sp11)) :=
  propLogic40 _ _ fact34 («conditional_rule.closed-extension-finite» (X := (sp29)))
private theorem fact890 : ¬(Countable (sp11)) :=
  propLogic40 _ _ fact36 («conditional_rule.closed-extension-countable» (X := (sp29)))
private theorem fact891 : ¬(FirstCountableTopology (sp11)) :=
  propLogic40 _ _ fact38 («conditional_rule.closed-extension-first-countable» (X := (sp29)))
private theorem fact892 : ¬(SecondCountableTopology (sp11)) :=
  propLogic40 _ _ fact40 («conditional_rule.closed-extension-second-countable» (X := (sp29)))
private theorem fact893 : BaireSpace (sp11) :=
  propLogic42 _ («conditional_rule.closed-extension-baire» (X := (sp29)))
private theorem fact894 : T0Space (sp11) :=
  propLogic37 _ _ fact44 («conditional_rule.closed-extension-t0» (X := (sp29)))
private theorem fact895 : ¬(TopologyByExample.TDSpace (sp51)) :=
  have h2161 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2162 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2161
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2162
  have h2163 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2161
    let h_uncountable := h2162
    exact (inferInstance))
  let : Infinite ℝ := h2163
  have _h2160 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2161
    let h_uncountable := h2162
    let h_infinite := h2163
    exact (inferInstance))
  have _h2164 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic51 _ _ _ Shared01.fact292 («conditional_rule.product-t-d» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact896 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic56 _ _ _ fact895 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact897 : ¬(T1Space (sp51)) :=
  have h2170 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2171 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2170
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2171
  have h2172 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2170
    let h_uncountable := h2171
    exact (inferInstance))
  let : Infinite ℝ := h2172
  have _h2169 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2170
    let h_uncountable := h2171
    let h_infinite := h2172
    exact (inferInstance))
  have _h2173 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic51 _ _ _ Shared01.fact293 («conditional_rule.product-t1» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact898 : ¬(T1Space (sp30)) :=
  propLogic56 _ _ _ fact897 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact899 : ¬(TopologyByExample.KCSpace (sp51)) :=
  have h2179 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2180 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2179
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2180
  have h2181 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2179
    let h_uncountable := h2180
    exact (inferInstance))
  let : Infinite ℝ := h2181
  have _h2178 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2179
    let h_uncountable := h2180
    let h_infinite := h2181
    exact (inferInstance))
  have _h2182 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic53 _ _ _ Shared02.fact45 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact900 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic56 _ _ _ fact899 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact901 : ¬(T2Space (sp51)) :=
  have h2188 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2189 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2188
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2189
  have h2190 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2188
    let h_uncountable := h2189
    exact (inferInstance))
  let : Infinite ℝ := h2190
  have _h2187 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2188
    let h_uncountable := h2189
    let h_infinite := h2190
    exact (inferInstance))
  have _h2191 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic49 _ _ _ Shared02.fact49 («conditional_rule.product-t2» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact902 : ¬(T2Space (sp30)) :=
  propLogic56 _ _ _ fact901 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact903 : TopologyByExample.DSpace (sp51) :=
  propLogic1 _ _ _ Shared02.fact28 Shared01.fact287 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact904 : TopologyByExample.DSpace (sp30) :=
  propLogic55 _ _ _ Shared02.fact251 fact903 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact905 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  have h2201 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2202 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2201
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2202
  have h2203 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2201
    let h_uncountable := h2202
    exact (inferInstance))
  let : Infinite ℝ := h2203
  have _h2200 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2201
    let h_uncountable := h2202
    let h_infinite := h2203
    exact (inferInstance))
  have _h2204 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic48 _ _ _ _ _ Shared02.fact29 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact906 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic56 _ _ _ fact905 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact907 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  have h2210 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2211 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2210
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2211
  have h2212 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2210
    let h_uncountable := h2211
    exact (inferInstance))
  let : Infinite ℝ := h2212
  have _h2209 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2210
    let h_uncountable := h2211
    let h_infinite := h2212
    exact (inferInstance))
  have _h2213 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic49 _ _ _ Shared02.fact30 («conditional_rule.product-sober» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact908 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic56 _ _ _ fact907 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact909 : ¬(AlexandrovDiscrete (sp51)) :=
  have h2219 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2220 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2219
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2220
  have h2221 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2219
    let h_uncountable := h2220
    exact (inferInstance))
  let : Infinite ℝ := h2221
  have _h2218 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2219
    let h_uncountable := h2220
    let h_infinite := h2221
    exact (inferInstance))
  have _h2222 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic49 _ _ _ Shared02.fact26 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact910 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic56 _ _ _ fact909 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact911 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  have h2228 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2229 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2228
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2229
  have h2230 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2228
    let h_uncountable := h2229
    exact (inferInstance))
  let : Infinite ℝ := h2230
  have _h2227 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2228
    let h_uncountable := h2229
    let h_infinite := h2230
    exact (inferInstance))
  have _h2231 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic48 _ _ _ _ _ Shared02.fact47 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact912 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic56 _ _ _ fact911 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact913 : ¬(TopologyByExample.BSpace (sp51)) :=
  have h2237 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2238 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2237
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2238
  have h2239 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2237
    let h_uncountable := h2238
    exact (inferInstance))
  let : Infinite ℝ := h2239
  have _h2236 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2237
    let h_uncountable := h2238
    let h_infinite := h2239
    exact (inferInstance))
  have _h2240 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic49 _ _ _ Shared02.fact32 («conditional_rule.product-b-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact914 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic56 _ _ _ fact913 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact915 : ¬(TopologyByExample.CSpace (sp51)) :=
  have h2246 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2247 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2246
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2247
  have h2248 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2246
    let h_uncountable := h2247
    exact (inferInstance))
  let : Infinite ℝ := h2248
  have _h2245 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2246
    let h_uncountable := h2247
    let h_infinite := h2248
    exact (inferInstance))
  have _h2249 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic49 _ _ _ Shared02.fact31 («conditional_rule.product-c-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact916 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic56 _ _ _ fact915 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact917 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic1 _ _ _ Shared02.fact39 Shared01.fact282 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact918 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic55 _ _ _ Shared02.fact248 fact917 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact919 : CompactSpace (sp51) :=
  propLogic1 _ _ _ Shared02.fact36 Shared01.fact279 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact920 : CompactSpace (sp30) :=
  propLogic55 _ _ _ Shared02.fact244 fact919 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact921 : LocallyCompactSpace (sp51) :=
  propLogic1 _ _ _ Shared02.fact38 Shared01.fact281 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact922 : LocallyCompactSpace (sp30) :=
  propLogic55 _ _ _ Shared02.fact247 fact921 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact923 : ¬(PrespectralSpace (sp30)) :=
  propLogic57 _ _ _ Shared02.fact235 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact924 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic57 _ _ _ Shared02.fact243 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact925 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic57 _ _ _ Shared02.fact255 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact926 : ¬(ZeroDimensionalSpace (sp51)) :=
  have h2273 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2274 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2273
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2274
  have h2275 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2273
    let h_uncountable := h2274
    exact (inferInstance))
  let : Infinite ℝ := h2275
  have _h2272 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2273
    let h_uncountable := h2274
    let h_infinite := h2275
    exact (inferInstance))
  have _h2276 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic49 _ _ _ Shared02.fact51 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact927 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic56 _ _ _ fact926 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact928 : ¬(Finite (sp51)) :=
  have h2282 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2283 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2282
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2283
  have h2284 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2282
    let h_uncountable := h2283
    exact (inferInstance))
  let : Infinite ℝ := h2284
  have _h2281 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2282
    let h_uncountable := h2283
    let h_infinite := h2284
    exact (inferInstance))
  have _h2285 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic49 _ _ _ Shared02.fact44 («conditional_rule.product-finite» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact929 : ¬(Finite (sp30)) :=
  propLogic56 _ _ _ fact928 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact930 : ¬(Countable (sp51)) :=
  have h2291 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2292 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2291
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2292
  have h2293 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2291
    let h_uncountable := h2292
    exact (inferInstance))
  let : Infinite ℝ := h2293
  have _h2290 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2291
    let h_uncountable := h2292
    let h_infinite := h2293
    exact (inferInstance))
  have _h2294 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic49 _ _ _ Shared02.fact42 («conditional_rule.product-countable» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact931 : ¬(Countable (sp30)) :=
  propLogic56 _ _ _ fact930 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact932 : ¬(FirstCountableTopology (sp51)) :=
  have _h2299 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic45 _ _ Shared02.fact25 («conditional_rule.product-first-countable-first-factor» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact933 : ¬(FirstCountableTopology (sp30)) :=
  propLogic56 _ _ _ fact932 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact934 : ¬(SecondCountableTopology (sp51)) :=
  have _h2304 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic45 _ _ Shared02.fact43 («conditional_rule.product-second-countable-first-factor» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact935 : ¬(SecondCountableTopology (sp30)) :=
  propLogic56 _ _ _ fact934 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact936 : BaireSpace (sp51) :=
  have h2310 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2311 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2310
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2311
  have h2312 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2310
    let h_uncountable := h2311
    exact (inferInstance))
  let : Infinite ℝ := h2312
  have _h2309 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2310
    let h_uncountable := h2311
    let h_infinite := h2312
    exact (inferInstance))
  have _h2313 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic64 _ _ _ _ _ _ _ Shared02.fact33 Shared01.fact281 Shared01.fact286 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact937 : BaireSpace (sp30) :=
  propLogic55 _ _ _ Shared02.fact239 fact936 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact938 : T0Space (sp51) :=
  propLogic1 _ _ _ Shared02.fact48 Shared01.fact284 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact939 : T0Space (sp30) :=
  propLogic55 _ _ _ Shared02.fact258 fact938 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact940 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic57 _ _ _ Shared01.fact292 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact941 : ¬(T1Space (sp24)) :=
  propLogic57 _ _ _ Shared01.fact293 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact942 : ¬(TopologyByExample.KCSpace (sp44)) :=
  have h2327 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2328 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2327
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2328
  have h2329 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2327
    let h_uncountable := h2328
    exact (inferInstance))
  let : Infinite ℝ := h2329
  have _h2326 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2327
    let h_uncountable := h2328
    let h_infinite := h2329
    exact (inferInstance))
  have _h2330 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic60 _ _ _ Shared01.fact58 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact943 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic56 _ _ _ fact942 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact944 : ¬(T2Space (sp44)) :=
  have h2336 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2337 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2336
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2337
  have h2338 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2336
    let h_uncountable := h2337
    exact (inferInstance))
  let : Infinite ℝ := h2338
  have _h2335 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2336
    let h_uncountable := h2337
    let h_infinite := h2338
    exact (inferInstance))
  have _h2339 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic51 _ _ _ Shared01.fact63 («conditional_rule.product-t2» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact945 : ¬(T2Space (sp24)) :=
  propLogic56 _ _ _ fact944 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact946 : TopologyByExample.DSpace (sp44) :=
  propLogic1 _ _ _ Shared02.fact28 Shared01.fact54 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact947 : TopologyByExample.DSpace (sp24) :=
  propLogic55 _ _ _ Shared01.fact287 fact946 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact948 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  have h2349 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2350 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2349
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2350
  have h2351 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2349
    let h_uncountable := h2350
    exact (inferInstance))
  let : Infinite ℝ := h2351
  have _h2348 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2349
    let h_uncountable := h2350
    let h_infinite := h2351
    exact (inferInstance))
  have _h2352 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic48 _ _ _ _ _ Shared02.fact29 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact949 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic56 _ _ _ fact948 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact950 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  have h2358 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2359 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2358
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2359
  have h2360 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2358
    let h_uncountable := h2359
    exact (inferInstance))
  let : Infinite ℝ := h2360
  have _h2357 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2358
    let h_uncountable := h2359
    let h_infinite := h2360
    exact (inferInstance))
  have _h2361 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic49 _ _ _ Shared02.fact30 («conditional_rule.product-sober» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact951 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic56 _ _ _ fact950 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact952 : ¬(AlexandrovDiscrete (sp44)) :=
  have h2367 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2368 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2367
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2368
  have h2369 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2367
    let h_uncountable := h2368
    exact (inferInstance))
  let : Infinite ℝ := h2369
  have _h2366 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2367
    let h_uncountable := h2368
    let h_infinite := h2369
    exact (inferInstance))
  have _h2370 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic51 _ _ _ Shared01.fact42 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact953 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic56 _ _ _ fact952 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact954 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  have h2376 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2377 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2376
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2377
  have h2378 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2376
    let h_uncountable := h2377
    exact (inferInstance))
  let : Infinite ℝ := h2378
  have _h2375 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2376
    let h_uncountable := h2377
    let h_infinite := h2378
    exact (inferInstance))
  have _h2379 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic76 _ _ _ _ _ Shared01.fact60 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact955 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic56 _ _ _ fact954 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact956 : ¬(TopologyByExample.BSpace (sp44)) :=
  have h2385 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2386 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2385
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2386
  have h2387 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2385
    let h_uncountable := h2386
    exact (inferInstance))
  let : Infinite ℝ := h2387
  have _h2384 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2385
    let h_uncountable := h2386
    let h_infinite := h2387
    exact (inferInstance))
  have _h2388 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic51 _ _ _ Shared01.fact44 («conditional_rule.product-b-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact957 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic56 _ _ _ fact956 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact958 : ¬(TopologyByExample.CSpace (sp44)) :=
  have h2394 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2395 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2394
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2395
  have h2396 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2394
    let h_uncountable := h2395
    exact (inferInstance))
  let : Infinite ℝ := h2396
  have _h2393 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2394
    let h_uncountable := h2395
    let h_infinite := h2396
    exact (inferInstance))
  have _h2397 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic51 _ _ _ Shared01.fact43 («conditional_rule.product-c-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact959 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic56 _ _ _ fact958 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact960 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic1 _ _ _ Shared02.fact39 Shared01.fact52 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact961 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic55 _ _ _ Shared01.fact282 fact960 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact962 : CompactSpace (sp44) :=
  propLogic1 _ _ _ Shared02.fact36 Shared01.fact51 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact963 : CompactSpace (sp24) :=
  propLogic55 _ _ _ Shared01.fact279 fact962 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact964 : LocallyCompactSpace (sp44) :=
  propLogic1 _ _ _ Shared02.fact38 Shared01.fact46 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact965 : LocallyCompactSpace (sp24) :=
  propLogic55 _ _ _ Shared01.fact281 fact964 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact966 : PrespectralSpace (sp44) :=
  propLogic1 _ _ _ Shared02.fact37 Shared01.fact45 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact967 : PrespectralSpace (sp24) :=
  propLogic55 _ _ _ Shared01.fact280 fact966 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact968 : ¬(TopologyByExample.CoherentSpace (sp44)) :=
  have h2419 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2420 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2419
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2420
  have h2421 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2419
    let h_uncountable := h2420
    exact (inferInstance))
  let : Infinite ℝ := h2421
  have _h2418 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2419
    let h_uncountable := h2420
    let h_infinite := h2421
    exact (inferInstance))
  have _h2422 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic50 _ _ _ _ _ Shared01.fact50 («conditional_rule.product-coherent-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact969 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic56 _ _ _ fact968 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact970 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  have h2428 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2429 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2428
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2429
  have h2430 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2428
    let h_uncountable := h2429
    exact (inferInstance))
  let : Infinite ℝ := h2430
  have _h2427 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2428
    let h_uncountable := h2429
    let h_infinite := h2430
    exact (inferInstance))
  have _h2431 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic51 _ _ _ Shared01.fact59 («conditional_rule.product-noetherian» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact971 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic56 _ _ _ fact970 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact972 : ¬(ZeroDimensionalSpace (sp44)) :=
  have h2437 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2438 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2437
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2438
  have h2439 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2437
    let h_uncountable := h2438
    exact (inferInstance))
  let : Infinite ℝ := h2439
  have _h2436 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2437
    let h_uncountable := h2438
    let h_infinite := h2439
    exact (inferInstance))
  have _h2440 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic51 _ _ _ Shared01.fact40 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact973 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic56 _ _ _ fact972 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact974 : ¬(Finite (sp44)) :=
  have h2446 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2447 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2446
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2447
  have h2448 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2446
    let h_uncountable := h2447
    exact (inferInstance))
  let : Infinite ℝ := h2448
  have _h2445 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2446
    let h_uncountable := h2447
    let h_infinite := h2448
    exact (inferInstance))
  have _h2449 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic51 _ _ _ Shared01.fact55 («conditional_rule.product-finite» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact975 : ¬(Finite (sp24)) :=
  propLogic56 _ _ _ fact974 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact976 : ¬(Countable (sp44)) :=
  have h2455 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2456 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2455
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2456
  have h2457 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2455
    let h_uncountable := h2456
    exact (inferInstance))
  let : Infinite ℝ := h2457
  have _h2454 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2455
    let h_uncountable := h2456
    let h_infinite := h2457
    exact (inferInstance))
  have _h2458 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic51 _ _ _ Shared01.fact53 («conditional_rule.product-countable» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact977 : ¬(Countable (sp24)) :=
  propLogic56 _ _ _ fact976 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact978 : ¬(FirstCountableTopology (sp44)) :=
  have _h2463 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic45 _ _ Shared02.fact25 («conditional_rule.product-first-countable-first-factor» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact979 : ¬(FirstCountableTopology (sp24)) :=
  propLogic56 _ _ _ fact978 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact980 : ¬(SecondCountableTopology (sp44)) :=
  have _h2468 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic45 _ _ Shared02.fact43 («conditional_rule.product-second-countable-first-factor» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact981 : ¬(SecondCountableTopology (sp24)) :=
  propLogic56 _ _ _ fact980 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact982 : BaireSpace (sp44) :=
  have h2474 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2475 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2474
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2475
  have h2476 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2474
    let h_uncountable := h2475
    exact (inferInstance))
  let : Infinite ℝ := h2476
  have _h2473 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2474
    let h_uncountable := h2475
    let h_infinite := h2476
    exact (inferInstance))
  have _h2477 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic64 _ _ _ _ _ _ _ Shared02.fact33 Shared01.fact46 Shared01.fact48 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact983 : BaireSpace (sp24) :=
  propLogic55 _ _ _ Shared01.fact276 fact982 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact984 : T0Space (sp44) :=
  propLogic1 _ _ _ Shared02.fact48 Shared01.fact62 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact985 : T0Space (sp24) :=
  propLogic55 _ _ _ Shared01.fact284 fact984 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact986 : TopologyByExample.TDSpace (sp41) :=
  propLogic1 _ _ _ Shared02.fact46 Shared03.fact200 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact987 : ¬(T1Space (sp41)) :=
  have h2488 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2489 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2488
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2489
  have h2490 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2488
    let h_uncountable := h2489
    exact (inferInstance))
  let : Infinite ℝ := h2490
  have _h2487 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2488
    let h_uncountable := h2489
    let h_infinite := h2490
    exact (inferInstance))
  have _h2491 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic51 _ _ _ Shared03.fact201 («conditional_rule.product-t1» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact988 : ¬(TopologyByExample.KCSpace (sp41)) :=
  have h2495 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2496 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2495
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2496
  have h2497 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2495
    let h_uncountable := h2496
    exact (inferInstance))
  let : Infinite ℝ := h2497
  have _h2494 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2495
    let h_uncountable := h2496
    let h_infinite := h2497
    exact (inferInstance))
  have _h2498 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic53 _ _ _ Shared02.fact45 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact989 : ¬(T2Space (sp41)) :=
  have h2502 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2503 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2502
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2503
  have h2504 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2502
    let h_uncountable := h2503
    exact (inferInstance))
  let : Infinite ℝ := h2504
  have _h2501 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2502
    let h_uncountable := h2503
    let h_infinite := h2504
    exact (inferInstance))
  have _h2505 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic49 _ _ _ Shared02.fact49 («conditional_rule.product-t2» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact990 : TopologyByExample.DSpace (sp41) :=
  propLogic1 _ _ _ Shared02.fact28 Shared03.fact192 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact991 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  have h2511 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2512 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2511
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2512
  have h2513 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2511
    let h_uncountable := h2512
    exact (inferInstance))
  let : Infinite ℝ := h2513
  have _h2510 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2511
    let h_uncountable := h2512
    let h_infinite := h2513
    exact (inferInstance))
  have _h2514 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic48 _ _ _ _ _ Shared02.fact29 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact992 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  have h2518 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2519 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2518
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2519
  have h2520 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2518
    let h_uncountable := h2519
    exact (inferInstance))
  let : Infinite ℝ := h2520
  have _h2517 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2518
    let h_uncountable := h2519
    let h_infinite := h2520
    exact (inferInstance))
  have _h2521 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic49 _ _ _ Shared02.fact30 («conditional_rule.product-sober» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact993 : ¬(AlexandrovDiscrete (sp41)) :=
  have h2525 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2526 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2525
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2526
  have h2527 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2525
    let h_uncountable := h2526
    exact (inferInstance))
  let : Infinite ℝ := h2527
  have _h2524 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2525
    let h_uncountable := h2526
    let h_infinite := h2527
    exact (inferInstance))
  have _h2528 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic49 _ _ _ Shared02.fact26 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact994 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  have h2532 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2533 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2532
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2533
  have h2534 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2532
    let h_uncountable := h2533
    exact (inferInstance))
  let : Infinite ℝ := h2534
  have _h2531 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2532
    let h_uncountable := h2533
    let h_infinite := h2534
    exact (inferInstance))
  have _h2535 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic48 _ _ _ _ _ Shared02.fact47 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact995 : ¬(TopologyByExample.BSpace (sp41)) :=
  have h2539 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2540 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2539
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2540
  have h2541 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2539
    let h_uncountable := h2540
    exact (inferInstance))
  let : Infinite ℝ := h2541
  have _h2538 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2539
    let h_uncountable := h2540
    let h_infinite := h2541
    exact (inferInstance))
  have _h2542 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic49 _ _ _ Shared02.fact32 («conditional_rule.product-b-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact996 : ¬(TopologyByExample.CSpace (sp41)) :=
  have h2546 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2547 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2546
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2547
  have h2548 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2546
    let h_uncountable := h2547
    exact (inferInstance))
  let : Infinite ℝ := h2548
  have _h2545 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2546
    let h_uncountable := h2547
    let h_infinite := h2548
    exact (inferInstance))
  have _h2549 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic49 _ _ _ Shared02.fact31 («conditional_rule.product-c-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact997 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic1 _ _ _ Shared02.fact39 Shared03.fact190 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact998 : CompactSpace (sp41) :=
  propLogic1 _ _ _ Shared02.fact36 Shared03.fact187 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact999 : LocallyCompactSpace (sp41) :=
  propLogic1 _ _ _ Shared02.fact38 Shared03.fact189 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1000 : PrespectralSpace (sp41) :=
  propLogic1 _ _ _ Shared02.fact37 Shared03.fact188 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1001 : ¬(TopologyByExample.CoherentSpace (sp41)) :=
  have h2561 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2562 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2561
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2562
  have h2563 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2561
    let h_uncountable := h2562
    exact (inferInstance))
  let : Infinite ℝ := h2563
  have _h2560 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2561
    let h_uncountable := h2562
    let h_infinite := h2563
    exact (inferInstance))
  have _h2564 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic50 _ _ _ _ _ Shared03.fact186 («conditional_rule.product-coherent-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1002 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  have h2568 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2569 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2568
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2569
  have h2570 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2568
    let h_uncountable := h2569
    exact (inferInstance))
  let : Infinite ℝ := h2570
  have _h2567 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2568
    let h_uncountable := h2569
    let h_infinite := h2570
    exact (inferInstance))
  have _h2571 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic51 _ _ _ Shared03.fact196 («conditional_rule.product-noetherian» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1003 : ¬(ZeroDimensionalSpace (sp41)) :=
  have h2575 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2576 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2575
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2576
  have h2577 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2575
    let h_uncountable := h2576
    exact (inferInstance))
  let : Infinite ℝ := h2577
  have _h2574 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2575
    let h_uncountable := h2576
    let h_infinite := h2577
    exact (inferInstance))
  have _h2578 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic49 _ _ _ Shared02.fact51 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1004 : ¬(Finite (sp41)) :=
  have h2582 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2583 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2582
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2583
  have h2584 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2582
    let h_uncountable := h2583
    exact (inferInstance))
  let : Infinite ℝ := h2584
  have _h2581 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2582
    let h_uncountable := h2583
    let h_infinite := h2584
    exact (inferInstance))
  have _h2585 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic49 _ _ _ Shared02.fact44 («conditional_rule.product-finite» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1005 : ¬(Countable (sp41)) :=
  have h2589 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2590 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2589
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2590
  have h2591 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2589
    let h_uncountable := h2590
    exact (inferInstance))
  let : Infinite ℝ := h2591
  have _h2588 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2589
    let h_uncountable := h2590
    let h_infinite := h2591
    exact (inferInstance))
  have _h2592 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic49 _ _ _ Shared02.fact42 («conditional_rule.product-countable» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1006 : ¬(FirstCountableTopology (sp41)) :=
  have _h2595 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic45 _ _ Shared02.fact25 («conditional_rule.product-first-countable-first-factor» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1007 : ¬(SecondCountableTopology (sp41)) :=
  have _h2598 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic45 _ _ Shared02.fact43 («conditional_rule.product-second-countable-first-factor» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1008 : BaireSpace (sp41) :=
  have h2602 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2603 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2602
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2603
  have h2604 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2602
    let h_uncountable := h2603
    exact (inferInstance))
  let : Infinite ℝ := h2604
  have _h2601 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2602
    let h_uncountable := h2603
    let h_infinite := h2604
    exact (inferInstance))
  have _h2605 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic64 _ _ _ _ _ _ _ Shared02.fact33 Shared03.fact189 Shared03.fact204 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1009 : T0Space (sp41) :=
  propLogic1 _ _ _ Shared02.fact48 Shared03.fact199 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1010 : TopologyByExample.TDSpace (sp44) :=
  propLogic1 _ _ _ Shared02.fact46 Shared01.fact61 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1011 : T1Space (sp44) :=
  propLogic1 _ _ _ Shared02.fact27 Shared01.fact39 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1012 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic43 _ _ _ Shared01.fact292 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp61)))
private theorem fact1013 : ¬(T1Space (sp34)) :=
  propLogic43 _ _ _ Shared01.fact293 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp61)))
private theorem fact1014 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic43 _ _ _ Shared01.fact289 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp61)))
private theorem fact1015 : ¬(T2Space (sp34)) :=
  propLogic41 _ _ _ fact718 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp61)))
private theorem fact1016 : TopologyByExample.DSpace (sp34) :=
  propLogic54 _ _ _ Shared01.fact287 fact721 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp61)))
private theorem fact1017 : TopologyByExample.WellFilteredSpace (sp34) :=
  propLogic54 _ _ _ Shared01.fact286 fact726 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp61)))
private theorem fact1018 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic41 _ _ _ fact717 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp61)))
private theorem fact1019 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic41 _ _ _ fact735 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp61)))
private theorem fact1020 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic41 _ _ _ fact738 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp61)))
private theorem fact1021 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic41 _ _ _ fact741 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp61)))
private theorem fact1022 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic41 _ _ _ fact740 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp61)))
private theorem fact1023 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic41 _ _ _ fact745 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp61)))
private theorem fact1024 : ¬(CompactSpace (sp34)) :=
  propLogic41 _ _ _ fact749 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp61)))
private theorem fact1025 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic41 _ _ _ fact751 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp61)))
private theorem fact1026 : ¬(PrespectralSpace (sp34)) :=
  propLogic41 _ _ _ fact753 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp61)))
private theorem fact1027 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic4 _ _ fact725 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp61)))
private theorem fact1028 : TopologyByExample.CoherentSpace (sp34) :=
  propLogic54 _ _ _ Shared01.fact278 fact1027 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp61)))
private theorem fact1029 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic41 _ _ _ fact759 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp61)))
private theorem fact1030 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic41 _ _ _ fact762 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp61)))
private theorem fact1031 : ¬(Finite (sp34)) :=
  propLogic41 _ _ _ fact758 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp61)))
private theorem fact1032 : ¬(Countable (sp34)) :=
  propLogic41 _ _ _ fact747 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp61)))
private theorem fact1033 : ¬(FirstCountableTopology (sp34)) :=
  propLogic41 _ _ _ fact767 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp61)))
private theorem fact1034 : ¬(SecondCountableTopology (sp34)) :=
  propLogic41 _ _ _ fact757 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp61)))
private theorem fact1035 : BaireSpace (sp34) :=
  propLogic54 _ _ _ Shared01.fact276 fact770 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp61)))
private theorem fact1036 : T0Space (sp34) :=
  propLogic54 _ _ _ Shared01.fact284 fact744 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp61)))
private theorem fact1037 : TopologyByExample.TDSpace (sp37) :=
  propLogic67 _ _ fact737 («conditional_rule.closed-extension-t-d» (X := (sp61)))
private theorem fact1038 : ¬(T1Space (sp37)) :=
  have h2667 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h2667
  have _h2666 : Nonempty (sp61) := (by
    let X := ℝ
    let h_uncountable := h2667
    exact (TopologyByExample.CocountableTopology.nonempty))
  propLogic38 _ («conditional_rule.closed-extension-not-t1» (X := (sp61)))
private theorem fact1039 : ¬(TopologyByExample.KCSpace (sp37)) :=
  have h2671 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h2671
  have _h2670 : Nonempty (sp61) := (by
    let X := ℝ
    let h_uncountable := h2671
    exact (TopologyByExample.CocountableTopology.nonempty))
  propLogic38 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp61)))
private theorem fact1040 : ¬(T2Space (sp37)) :=
  have h2675 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h2675
  have _h2674 : Nonempty (sp61) := (by
    let X := ℝ
    let h_uncountable := h2675
    exact (TopologyByExample.CocountableTopology.nonempty))
  propLogic38 _ («conditional_rule.closed-extension-not-t2» (X := (sp61)))
private theorem fact1041 : TopologyByExample.DSpace (sp37) :=
  propLogic67 _ _ fact721 («conditional_rule.closed-extension-d-space» (X := (sp61)))
private theorem fact1042 : TopologyByExample.WellFilteredSpace (sp37) :=
  propLogic67 _ _ fact726 («conditional_rule.closed-extension-well-filtered» (X := (sp61)))
private theorem fact1043 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic66 _ _ fact717 («conditional_rule.closed-extension-sober» (X := (sp61)))
private theorem fact1044 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic45 _ _ fact735 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp61)))
private theorem fact1045 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic68 _ _ _ fact738 («conditional_rule.closed-extension-scott» (X := (sp61)))
private theorem fact1046 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic66 _ _ fact741 («conditional_rule.closed-extension-b-space» (X := (sp61)))
private theorem fact1047 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic66 _ _ fact740 («conditional_rule.closed-extension-c-space» (X := (sp61)))
private theorem fact1048 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic66 _ _ fact745 («conditional_rule.closed-extension-core-compact» (X := (sp61)))
private theorem fact1049 : ¬(CompactSpace (sp37)) :=
  propLogic66 _ _ fact749 («conditional_rule.closed-extension-compact» (X := (sp61)))
private theorem fact1050 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic66 _ _ fact751 («conditional_rule.closed-extension-locally-compact» (X := (sp61)))
private theorem fact1051 : ¬(PrespectralSpace (sp37)) :=
  propLogic66 _ _ fact753 («conditional_rule.closed-extension-compact-open-basis» (X := (sp61)))
private theorem fact1052 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic67 _ _ fact1027 («conditional_rule.closed-extension-coherent» (X := (sp61)))
private theorem fact1053 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic66 _ _ fact759 («conditional_rule.closed-extension-noetherian» (X := (sp61)))
private theorem fact1054 : ¬(ZeroDimensionalSpace (sp37)) :=
  have h2705 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h2705
  have _h2704 : Nonempty (sp61) := (by
    let X := ℝ
    let h_uncountable := h2705
    exact (TopologyByExample.CocountableTopology.nonempty))
  propLogic38 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp61)))
private theorem fact1055 : ¬(Finite (sp37)) :=
  propLogic66 _ _ fact758 («conditional_rule.closed-extension-finite» (X := (sp61)))
private theorem fact1056 : ¬(Countable (sp37)) :=
  propLogic66 _ _ fact747 («conditional_rule.closed-extension-countable» (X := (sp61)))
private theorem fact1057 : ¬(FirstCountableTopology (sp37)) :=
  propLogic66 _ _ fact767 («conditional_rule.closed-extension-first-countable» (X := (sp61)))
private theorem fact1058 : ¬(SecondCountableTopology (sp37)) :=
  propLogic66 _ _ fact757 («conditional_rule.closed-extension-second-countable» (X := (sp61)))
private theorem fact1059 : BaireSpace (sp37) :=
  propLogic42 _ («conditional_rule.closed-extension-baire» (X := (sp61)))
private theorem fact1060 : T0Space (sp37) :=
  propLogic67 _ _ fact744 («conditional_rule.closed-extension-t0» (X := (sp61)))
private theorem fact1061 : T1Space (OnePoint TopologyByExample.ArensFort) :=
  propLogic67 _ _ Shared01.fact37 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.ArensFort)))
private theorem fact1062 : TopologyByExample.TDSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic4 _ _ fact1061 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (OnePoint TopologyByExample.ArensFort)))
private theorem fact1063 : TopologyByExample.TDSpace (sp33) :=
  propLogic58 _ _ _ fact1062 fact737 («conditional_rule.sum-t-d» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp61)))
private theorem fact1064 : T1Space (sp33) :=
  propLogic58 _ _ _ fact1061 fact720 («conditional_rule.sum-t1» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp61)))
private theorem fact1065 : ¬(TopologyByExample.KCSpace (OnePoint TopologyByExample.ArensFort)) := TopologyByExample.DomainTheorySeedValues.opcArensFort_not_kcSpace
private theorem fact1066 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic49 _ _ _ fact1065 («conditional_rule.sum-kc-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp61)))
private theorem fact1067 : ¬(T2Space (sp33)) :=
  propLogic51 _ _ _ fact718 («conditional_rule.sum-t2» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp61)))
private theorem fact1068 : TopologyByExample.DSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic4 _ _ fact1061 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (OnePoint TopologyByExample.ArensFort)))
private theorem fact1069 : TopologyByExample.DSpace (sp33) :=
  propLogic58 _ _ _ fact1068 fact721 («conditional_rule.sum-d-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp61)))
private theorem fact1070 : TopologyByExample.WellFilteredSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic85 _ _ _ _ _ _ _ _ _ _ Shared01.fact36 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ArensFort)))
private theorem fact1071 : TopologyByExample.WellFilteredSpace (sp33) :=
  propLogic58 _ _ _ fact1070 fact726 («conditional_rule.sum-well-filtered» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp61)))
private theorem fact1072 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic51 _ _ _ fact717 («conditional_rule.sum-sober» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp61)))
private theorem fact1073 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic51 _ _ _ fact735 («conditional_rule.sum-alexandrov» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp61)))
private theorem fact1074 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic51 _ _ _ fact738 («conditional_rule.sum-scott» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp61)))
private theorem fact1075 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic51 _ _ _ fact741 («conditional_rule.sum-b-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp61)))
private theorem fact1076 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic51 _ _ _ fact740 («conditional_rule.sum-c-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp61)))
private theorem fact1077 : ¬(TopologyByExample.CoreCompactSpace (sp33)) :=
  propLogic51 _ _ _ fact745 («conditional_rule.sum-core-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp61)))
private theorem fact1078 : ¬(CompactSpace (sp33)) :=
  propLogic51 _ _ _ fact749 («conditional_rule.sum-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp61)))
private theorem fact1079 : ¬(LocallyCompactSpace (sp33)) :=
  propLogic51 _ _ _ fact751 («conditional_rule.sum-locally-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp61)))
private theorem fact1080 : ¬(PrespectralSpace (sp33)) :=
  propLogic51 _ _ _ fact753 («conditional_rule.sum-compact-open-basis» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp61)))
private theorem fact1081 : TopologyByExample.CoherentSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic81 _ _ _ _ _ _ _ _ _ _ Shared01.fact36 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ArensFort)))
private theorem fact1082 : TopologyByExample.CoherentSpace (sp33) :=
  propLogic58 _ _ _ fact1081 fact1027 («conditional_rule.sum-coherent» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp61)))
private theorem fact1083 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic51 _ _ _ fact759 («conditional_rule.sum-noetherian» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp61)))
private theorem fact1084 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic51 _ _ _ fact762 («conditional_rule.sum-zero-dimensional» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp61)))
private theorem fact1085 : ¬(Finite (sp33)) :=
  propLogic51 _ _ _ fact758 («conditional_rule.sum-finite» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp61)))
private theorem fact1086 : ¬(Countable (sp33)) :=
  propLogic51 _ _ _ fact747 («conditional_rule.sum-countable» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp61)))
private theorem fact1087 : ¬(FirstCountableTopology (sp33)) :=
  propLogic51 _ _ _ fact767 («conditional_rule.sum-first-countable» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp61)))
private theorem fact1088 : ¬(SecondCountableTopology (sp33)) :=
  propLogic51 _ _ _ fact757 («conditional_rule.sum-second-countable» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp61)))
private theorem fact1089 : TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic67 _ _ Shared01.fact33 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.ArensFort)))
private theorem fact1090 : BaireSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic4 _ _ fact1089 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (OnePoint TopologyByExample.ArensFort)))
private theorem fact1091 : BaireSpace (sp33) :=
  propLogic58 _ _ _ fact1090 fact770 («conditional_rule.sum-baire» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp61)))
private theorem fact1092 : T0Space (OnePoint TopologyByExample.ArensFort) :=
  propLogic67 _ _ Shared01.fact35 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.ArensFort)))
private theorem fact1093 : T0Space (sp33) :=
  propLogic58 _ _ _ fact1092 fact744 («conditional_rule.sum-t0» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp61)))
private theorem fact1094 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic40 _ _ fact1012 («conditional_rule.open-extension-t-d» (X := (sp34)))
private theorem fact1095 : ¬(T1Space (sp18)) :=
  have h2787 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  let : Nonempty TopologyByExample.SpecRealSpace := h2787
  have _h2786 : Nonempty (sp34) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-t1» (X := (sp34)))
private theorem fact1096 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have h2791 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  let : Nonempty TopologyByExample.SpecRealSpace := h2791
  have _h2790 : Nonempty (sp34) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-kc-space» (X := (sp34)))
private theorem fact1097 : ¬(T2Space (sp18)) :=
  have h2795 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  let : Nonempty TopologyByExample.SpecRealSpace := h2795
  have _h2794 : Nonempty (sp34) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-t2» (X := (sp34)))
private theorem fact1098 : TopologyByExample.DSpace (sp18) :=
  propLogic37 _ _ fact1016 («conditional_rule.open-extension-d-space» (X := (sp34)))
private theorem fact1099 : TopologyByExample.WellFilteredSpace (sp18) :=
  propLogic37 _ _ fact1017 («conditional_rule.open-extension-well-filtered» (X := (sp34)))
private theorem fact1100 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic40 _ _ fact1018 («conditional_rule.open-extension-sober» (X := (sp34)))
private theorem fact1101 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic40 _ _ fact1019 («conditional_rule.open-extension-alexandrov» (X := (sp34)))
private theorem fact1102 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic40 _ _ fact1020 («conditional_rule.open-extension-scott» (X := (sp34)))
private theorem fact1103 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic40 _ _ fact1021 («conditional_rule.open-extension-b-space» (X := (sp34)))
private theorem fact1104 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic40 _ _ fact1022 («conditional_rule.open-extension-c-space» (X := (sp34)))
private theorem fact1105 : ¬(TopologyByExample.CoreCompactSpace (sp18)) :=
  propLogic40 _ _ fact1023 («conditional_rule.open-extension-core-compact» (X := (sp34)))
private theorem fact1106 : CompactSpace (sp18) :=
  propLogic42 _ («conditional_rule.open-extension-compact» (X := (sp34)))
private theorem fact1107 : ¬(LocallyCompactSpace (sp18)) :=
  propLogic40 _ _ fact1025 («conditional_rule.open-extension-locally-compact» (X := (sp34)))
private theorem fact1108 : ¬(PrespectralSpace (sp18)) :=
  propLogic40 _ _ fact1026 («conditional_rule.open-extension-compact-open-basis» (X := (sp34)))
private theorem fact1109 : TopologyByExample.CoherentSpace (sp18) :=
  propLogic37 _ _ fact1028 («conditional_rule.open-extension-coherent» (X := (sp34)))
private theorem fact1110 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic40 _ _ fact1029 («conditional_rule.open-extension-noetherian» (X := (sp34)))
private theorem fact1111 : ¬(ZeroDimensionalSpace (sp18)) :=
  have h2825 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  let : Nonempty TopologyByExample.SpecRealSpace := h2825
  have _h2824 : Nonempty (sp34) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp34)))
private theorem fact1112 : ¬(Finite (sp18)) :=
  propLogic40 _ _ fact1031 («conditional_rule.open-extension-finite» (X := (sp34)))
private theorem fact1113 : ¬(Countable (sp18)) :=
  propLogic40 _ _ fact1032 («conditional_rule.open-extension-countable» (X := (sp34)))
private theorem fact1114 : ¬(FirstCountableTopology (sp18)) :=
  propLogic40 _ _ fact1033 («conditional_rule.open-extension-first-countable» (X := (sp34)))
private theorem fact1115 : ¬(SecondCountableTopology (sp18)) :=
  propLogic40 _ _ fact1034 («conditional_rule.open-extension-second-countable» (X := (sp34)))
private theorem fact1116 : BaireSpace (sp18) :=
  propLogic37 _ _ fact1035 («conditional_rule.open-extension-baire» (X := (sp34)))
private theorem fact1117 : T0Space (sp18) :=
  propLogic37 _ _ fact1036 («conditional_rule.open-extension-t0» (X := (sp34)))
private theorem fact1118 : TopologyByExample.TDSpace (sp39) :=
  propLogic37 _ _ fact737 («conditional_rule.open-extension-t-d» (X := (sp61)))
private theorem fact1119 : ¬(T1Space (sp39)) :=
  have h2843 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h2843
  have _h2842 : Nonempty (sp61) := (by
    let X := ℝ
    let h_uncountable := h2843
    exact (TopologyByExample.CocountableTopology.nonempty))
  propLogic38 _ («conditional_rule.open-extension-not-t1» (X := (sp61)))
private theorem fact1120 : ¬(TopologyByExample.KCSpace (sp39)) :=
  have h2847 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h2847
  have _h2846 : Nonempty (sp61) := (by
    let X := ℝ
    let h_uncountable := h2847
    exact (TopologyByExample.CocountableTopology.nonempty))
  propLogic38 _ («conditional_rule.open-extension-not-kc-space» (X := (sp61)))
private theorem fact1121 : ¬(T2Space (sp39)) :=
  have h2851 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h2851
  have _h2850 : Nonempty (sp61) := (by
    let X := ℝ
    let h_uncountable := h2851
    exact (TopologyByExample.CocountableTopology.nonempty))
  propLogic38 _ («conditional_rule.open-extension-not-t2» (X := (sp61)))
private theorem fact1122 : TopologyByExample.DSpace (sp39) :=
  propLogic37 _ _ fact721 («conditional_rule.open-extension-d-space» (X := (sp61)))
private theorem fact1123 : TopologyByExample.WellFilteredSpace (sp39) :=
  propLogic37 _ _ fact726 («conditional_rule.open-extension-well-filtered» (X := (sp61)))
private theorem fact1124 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic40 _ _ fact717 («conditional_rule.open-extension-sober» (X := (sp61)))
private theorem fact1125 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic40 _ _ fact735 («conditional_rule.open-extension-alexandrov» (X := (sp61)))
private theorem fact1126 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic40 _ _ fact738 («conditional_rule.open-extension-scott» (X := (sp61)))
private theorem fact1127 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic40 _ _ fact741 («conditional_rule.open-extension-b-space» (X := (sp61)))
private theorem fact1128 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic40 _ _ fact740 («conditional_rule.open-extension-c-space» (X := (sp61)))
private theorem fact1129 : ¬(TopologyByExample.CoreCompactSpace (sp39)) :=
  propLogic40 _ _ fact745 («conditional_rule.open-extension-core-compact» (X := (sp61)))
private theorem fact1130 : CompactSpace (sp39) :=
  propLogic42 _ («conditional_rule.open-extension-compact» (X := (sp61)))
private theorem fact1131 : ¬(LocallyCompactSpace (sp39)) :=
  propLogic40 _ _ fact751 («conditional_rule.open-extension-locally-compact» (X := (sp61)))
private theorem fact1132 : ¬(PrespectralSpace (sp39)) :=
  propLogic40 _ _ fact753 («conditional_rule.open-extension-compact-open-basis» (X := (sp61)))
private theorem fact1133 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic37 _ _ fact1027 («conditional_rule.open-extension-coherent» (X := (sp61)))
private theorem fact1134 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic40 _ _ fact759 («conditional_rule.open-extension-noetherian» (X := (sp61)))
private theorem fact1135 : ¬(ZeroDimensionalSpace (sp39)) :=
  have h2881 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h2881
  have _h2880 : Nonempty (sp61) := (by
    let X := ℝ
    let h_uncountable := h2881
    exact (TopologyByExample.CocountableTopology.nonempty))
  propLogic38 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp61)))
private theorem fact1136 : ¬(Finite (sp39)) :=
  propLogic40 _ _ fact758 («conditional_rule.open-extension-finite» (X := (sp61)))
private theorem fact1137 : ¬(Countable (sp39)) :=
  propLogic40 _ _ fact747 («conditional_rule.open-extension-countable» (X := (sp61)))
private theorem fact1138 : ¬(FirstCountableTopology (sp39)) :=
  propLogic40 _ _ fact767 («conditional_rule.open-extension-first-countable» (X := (sp61)))
private theorem fact1139 : ¬(SecondCountableTopology (sp39)) :=
  propLogic40 _ _ fact757 («conditional_rule.open-extension-second-countable» (X := (sp61)))
private theorem fact1140 : BaireSpace (sp39) :=
  propLogic37 _ _ fact770 («conditional_rule.open-extension-baire» (X := (sp61)))
private theorem fact1141 : T0Space (sp39) :=
  propLogic37 _ _ fact744 («conditional_rule.open-extension-t0» (X := (sp61)))
private theorem fact1142 : TopologyByExample.TDSpace (sp2) :=
  propLogic37 _ _ fact46 («conditional_rule.closed-extension-t-d» (X := (sp9)))
private theorem fact1143 : ¬(T1Space (sp2)) :=
  have h2900 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := h2900
  have h2899 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := inferInstance
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := h2899
  have _h2898 : Nonempty (sp9) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t1» (X := (sp9)))
private theorem fact1144 : ¬(TopologyByExample.KCSpace (sp2)) :=
  have h2905 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := h2905
  have h2904 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := inferInstance
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := h2904
  have _h2903 : Nonempty (sp9) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp9)))
private theorem fact1145 : ¬(T2Space (sp2)) :=
  have h2910 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := h2910
  have h2909 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := inferInstance
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := h2909
  have _h2908 : Nonempty (sp9) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t2» (X := (sp9)))
private theorem fact1146 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic40 _ _ fact53 («conditional_rule.closed-extension-d-space» (X := (sp9)))
private theorem fact1147 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic40 _ _ fact54 («conditional_rule.closed-extension-well-filtered» (X := (sp9)))
private theorem fact1148 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic40 _ _ fact55 («conditional_rule.closed-extension-sober» (X := (sp9)))
private theorem fact1149 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic62 _ _ fact56 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp9)))
private theorem fact1150 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic63 _ _ _ fact57 («conditional_rule.closed-extension-scott» (X := (sp9)))
private theorem fact1151 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic40 _ _ fact58 («conditional_rule.closed-extension-b-space» (X := (sp9)))
private theorem fact1152 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic40 _ _ fact59 («conditional_rule.closed-extension-c-space» (X := (sp9)))
private theorem fact1153 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic37 _ _ fact61 («conditional_rule.closed-extension-core-compact» (X := (sp9)))
private theorem fact1154 : CompactSpace (sp2) :=
  propLogic37 _ _ fact63 («conditional_rule.closed-extension-compact» (X := (sp9)))
private theorem fact1155 : LocallyCompactSpace (sp2) :=
  propLogic37 _ _ fact65 («conditional_rule.closed-extension-locally-compact» (X := (sp9)))
private theorem fact1156 : PrespectralSpace (sp2) :=
  propLogic37 _ _ fact68 («conditional_rule.closed-extension-compact-open-basis» (X := (sp9)))
private theorem fact1157 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic37 _ _ fact72 («conditional_rule.closed-extension-coherent» (X := (sp9)))
private theorem fact1158 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic40 _ _ fact74 («conditional_rule.closed-extension-noetherian» (X := (sp9)))
private theorem fact1159 : ¬(ZeroDimensionalSpace (sp2)) :=
  have h2941 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := h2941
  have h2940 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := inferInstance
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := h2940
  have _h2939 : Nonempty (sp9) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp9)))
private theorem fact1160 : ¬(Finite (sp2)) :=
  propLogic40 _ _ fact78 («conditional_rule.closed-extension-finite» (X := (sp9)))
private theorem fact1161 : ¬(Countable (sp2)) :=
  propLogic40 _ _ fact80 («conditional_rule.closed-extension-countable» (X := (sp9)))
private theorem fact1162 : ¬(FirstCountableTopology (sp2)) :=
  propLogic40 _ _ fact81 («conditional_rule.closed-extension-first-countable» (X := (sp9)))
private theorem fact1163 : ¬(SecondCountableTopology (sp2)) :=
  propLogic40 _ _ fact83 («conditional_rule.closed-extension-second-countable» (X := (sp9)))
private theorem fact1164 : BaireSpace (sp2) :=
  propLogic42 _ («conditional_rule.closed-extension-baire» (X := (sp9)))
private theorem fact1165 : T0Space (sp2) :=
  propLogic37 _ _ fact86 («conditional_rule.closed-extension-t0» (X := (sp9)))
private theorem fact1166 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic56 _ _ _ fact895 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp51)))
private theorem fact1167 : ¬(T1Space (sp10)) :=
  propLogic57 _ _ _ fact47 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp51)))
private theorem fact1168 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic57 _ _ _ fact49 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp51)))
private theorem fact1169 : ¬(T2Space (sp10)) :=
  propLogic57 _ _ _ fact51 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp51)))
private theorem fact1170 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := TopologyByExample.DomainTheorySeedValues.eitherOr_dSpace
private theorem fact1171 : TopologyByExample.DSpace (sp10) :=
  propLogic55 _ _ _ fact1170 fact903 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp51)))
private theorem fact1172 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic56 _ _ _ fact905 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp51)))
private theorem fact1173 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic56 _ _ _ fact907 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp51)))
private theorem fact1174 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic56 _ _ _ fact909 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp51)))
private theorem fact1175 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic56 _ _ _ fact911 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp51)))
private theorem fact1176 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic56 _ _ _ fact913 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp51)))
private theorem fact1177 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic56 _ _ _ fact915 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp51)))
private theorem fact1178 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic55 _ _ _ fact60 fact917 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp51)))
private theorem fact1179 : CompactSpace (sp10) :=
  propLogic55 _ _ _ fact62 fact919 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp51)))
private theorem fact1180 : LocallyCompactSpace (sp10) :=
  propLogic55 _ _ _ fact64 fact921 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp51)))
private theorem fact1181 : PrespectralSpace (sp51) :=
  propLogic1 _ _ _ Shared02.fact37 Shared01.fact280 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1182 : PrespectralSpace (sp10) :=
  propLogic55 _ _ _ fact66 fact1181 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp51)))
private theorem fact1183 : TopologicalSpace.NoetherianSpace (sp51) :=
  propLogic1 _ _ _ Shared02.fact34 Shared01.fact277 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1184 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic4 _ _ fact1183 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (sp51)))
private theorem fact1185 : TopologyByExample.CoherentSpace (sp10) :=
  propLogic55 _ _ _ fact69 fact1184 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp51)))
private theorem fact1186 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic57 _ _ _ fact73 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp51)))
private theorem fact1187 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic57 _ _ _ fact75 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp51)))
private theorem fact1188 : ¬(Finite (sp10)) :=
  propLogic57 _ _ _ fact77 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp51)))
private theorem fact1189 : ¬(Countable (sp10)) :=
  propLogic57 _ _ _ fact79 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp51)))
private theorem fact1190 : ¬(FirstCountableTopology (sp10)) :=
  propLogic56 _ _ _ fact932 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp51)))
private theorem fact1191 : ¬(SecondCountableTopology (sp10)) :=
  propLogic57 _ _ _ fact82 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp51)))
private theorem fact1192 : BaireSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic77 _ _ _ Shared03.fact34 Shared01.fact168 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
private theorem fact1193 : BaireSpace (sp10) :=
  propLogic55 _ _ _ fact1192 fact936 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp51)))
private theorem fact1194 : T0Space (sp10) :=
  propLogic55 _ _ _ fact85 fact938 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp51)))
private theorem fact1195 : TopologyByExample.TDSpace (sp31) :=
  propLogic54 _ _ _ fact45 Shared02.fact46 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact1196 : ¬(T1Space (sp31)) :=
  propLogic43 _ _ _ fact47 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact1197 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic41 _ _ _ Shared02.fact45 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact1198 : ¬(T2Space (sp31)) :=
  propLogic41 _ _ _ Shared02.fact49 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact1199 : TopologyByExample.DSpace (sp31) :=
  propLogic54 _ _ _ fact1170 Shared02.fact28 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact1200 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic41 _ _ _ Shared02.fact29 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact1201 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic41 _ _ _ Shared02.fact30 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact1202 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic41 _ _ _ Shared02.fact26 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact1203 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic41 _ _ _ Shared02.fact47 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact1204 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic41 _ _ _ Shared02.fact32 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact1205 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic41 _ _ _ Shared02.fact31 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact1206 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic54 _ _ _ fact60 Shared02.fact39 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact1207 : CompactSpace (sp31) :=
  propLogic54 _ _ _ fact62 Shared02.fact36 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact1208 : LocallyCompactSpace (sp31) :=
  propLogic54 _ _ _ fact64 Shared02.fact38 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact1209 : PrespectralSpace (sp31) :=
  propLogic54 _ _ _ fact66 Shared02.fact37 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact1210 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic54 _ _ _ fact69 Shared02.fact35 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact1211 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic43 _ _ _ fact73 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact1212 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic41 _ _ _ Shared02.fact51 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact1213 : ¬(Finite (sp31)) :=
  propLogic41 _ _ _ Shared02.fact44 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact1214 : ¬(Countable (sp31)) :=
  propLogic41 _ _ _ Shared02.fact42 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact1215 : ¬(FirstCountableTopology (sp31)) :=
  propLogic41 _ _ _ Shared02.fact25 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact1216 : ¬(SecondCountableTopology (sp31)) :=
  propLogic41 _ _ _ Shared02.fact43 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact1217 : BaireSpace (sp31) :=
  propLogic54 _ _ _ fact1192 Shared02.fact33 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact1218 : T0Space (sp31) :=
  propLogic54 _ _ _ fact85 Shared02.fact48 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact1219 : TopologyByExample.TDSpace (sp28) :=
  propLogic37 _ _ fact0 («conditional_rule.closed-extension-t-d» (X := (sp50)))
private theorem fact1220 : ¬(T1Space (sp28)) :=
  have h3064 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h3065 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h3064
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h3065
  have h3066 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h3064
    let h_uncountable := h3065
    exact (inferInstance))
  let : Infinite ℝ := h3066
  have h3063 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h3064
    let h_uncountable := h3065
    let h_infinite := h3066
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℝ) := h3063
  have h3067 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  let : Nonempty TopologyByExample.NatUpperSpace := h3067
  have _h3062 : Nonempty (sp50) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t1» (X := (sp50)))
private theorem fact1221 : ¬(TopologyByExample.KCSpace (sp28)) :=
  have h3072 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h3073 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h3072
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h3073
  have h3074 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h3072
    let h_uncountable := h3073
    exact (inferInstance))
  let : Infinite ℝ := h3074
  have h3071 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h3072
    let h_uncountable := h3073
    let h_infinite := h3074
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℝ) := h3071
  have h3075 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  let : Nonempty TopologyByExample.NatUpperSpace := h3075
  have _h3070 : Nonempty (sp50) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp50)))
private theorem fact1222 : ¬(T2Space (sp28)) :=
  have h3080 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h3081 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h3080
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h3081
  have h3082 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h3080
    let h_uncountable := h3081
    exact (inferInstance))
  let : Infinite ℝ := h3082
  have h3079 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h3080
    let h_uncountable := h3081
    let h_infinite := h3082
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℝ) := h3079
  have h3083 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  let : Nonempty TopologyByExample.NatUpperSpace := h3083
  have _h3078 : Nonempty (sp50) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t2» (X := (sp50)))
private theorem fact1223 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic40 _ _ fact8 («conditional_rule.closed-extension-d-space» (X := (sp50)))
private theorem fact1224 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic40 _ _ fact10 («conditional_rule.closed-extension-well-filtered» (X := (sp50)))
private theorem fact1225 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic40 _ _ fact12 («conditional_rule.closed-extension-sober» (X := (sp50)))
private theorem fact1226 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic62 _ _ fact14 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp50)))
private theorem fact1227 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic63 _ _ _ fact16 («conditional_rule.closed-extension-scott» (X := (sp50)))
private theorem fact1228 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic40 _ _ fact18 («conditional_rule.closed-extension-b-space» (X := (sp50)))
private theorem fact1229 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic40 _ _ fact20 («conditional_rule.closed-extension-c-space» (X := (sp50)))
private theorem fact1230 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic37 _ _ fact22 («conditional_rule.closed-extension-core-compact» (X := (sp50)))
private theorem fact1231 : CompactSpace (sp28) :=
  propLogic37 _ _ fact24 («conditional_rule.closed-extension-compact» (X := (sp50)))
private theorem fact1232 : LocallyCompactSpace (sp28) :=
  propLogic37 _ _ fact26 («conditional_rule.closed-extension-locally-compact» (X := (sp50)))
private theorem fact1233 : PrespectralSpace (sp28) :=
  propLogic37 _ _ fact67 («conditional_rule.closed-extension-compact-open-basis» (X := (sp50)))
private theorem fact1234 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic37 _ _ fact71 («conditional_rule.closed-extension-coherent» (X := (sp50)))
private theorem fact1235 : TopologicalSpace.NoetherianSpace (sp28) :=
  propLogic37 _ _ fact70 («conditional_rule.closed-extension-noetherian» (X := (sp50)))
private theorem fact1236 : ¬(ZeroDimensionalSpace (sp28)) :=
  have h3114 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h3115 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h3114
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h3115
  have h3116 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h3114
    let h_uncountable := h3115
    exact (inferInstance))
  let : Infinite ℝ := h3116
  have h3113 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h3114
    let h_uncountable := h3115
    let h_infinite := h3116
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℝ) := h3113
  have h3117 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  let : Nonempty TopologyByExample.NatUpperSpace := h3117
  have _h3112 : Nonempty (sp50) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp50)))
private theorem fact1237 : ¬(Finite (sp28)) :=
  propLogic40 _ _ fact33 («conditional_rule.closed-extension-finite» (X := (sp50)))
private theorem fact1238 : ¬(Countable (sp28)) :=
  propLogic40 _ _ fact35 («conditional_rule.closed-extension-countable» (X := (sp50)))
private theorem fact1239 : ¬(FirstCountableTopology (sp28)) :=
  propLogic40 _ _ fact37 («conditional_rule.closed-extension-first-countable» (X := (sp50)))
private theorem fact1240 : ¬(SecondCountableTopology (sp28)) :=
  propLogic40 _ _ fact39 («conditional_rule.closed-extension-second-countable» (X := (sp50)))
private theorem fact1241 : BaireSpace (sp28) :=
  propLogic42 _ («conditional_rule.closed-extension-baire» (X := (sp50)))
private theorem fact1242 : T0Space (sp28) :=
  propLogic37 _ _ fact43 («conditional_rule.closed-extension-t0» (X := (sp50)))
private theorem fact1243 : TopologyByExample.TDSpace (sp55) :=
  propLogic37 _ _ Shared02.fact46 («conditional_rule.open-extension-t-d» (X := (CofiniteTopology ℝ)))
private theorem fact1244 : ¬(T1Space (sp55)) :=
  have h3135 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h3136 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h3135
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h3136
  have h3137 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h3135
    let h_uncountable := h3136
    exact (inferInstance))
  let : Infinite ℝ := h3137
  have _h3134 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h3135
    let h_uncountable := h3136
    let h_infinite := h3137
    exact (inferInstance))
  propLogic38 _ («conditional_rule.open-extension-not-t1» (X := (CofiniteTopology ℝ)))
private theorem fact1245 : ¬(TopologyByExample.KCSpace (sp55)) :=
  have h3141 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h3142 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h3141
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h3142
  have h3143 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h3141
    let h_uncountable := h3142
    exact (inferInstance))
  let : Infinite ℝ := h3143
  have _h3140 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h3141
    let h_uncountable := h3142
    let h_infinite := h3143
    exact (inferInstance))
  propLogic38 _ («conditional_rule.open-extension-not-kc-space» (X := (CofiniteTopology ℝ)))
private theorem fact1246 : ¬(T2Space (sp55)) :=
  have h3147 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h3148 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h3147
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h3148
  have h3149 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h3147
    let h_uncountable := h3148
    exact (inferInstance))
  let : Infinite ℝ := h3149
  have _h3146 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h3147
    let h_uncountable := h3148
    let h_infinite := h3149
    exact (inferInstance))
  propLogic38 _ («conditional_rule.open-extension-not-t2» (X := (CofiniteTopology ℝ)))
private theorem fact1247 : TopologyByExample.DSpace (sp55) :=
  propLogic37 _ _ Shared02.fact28 («conditional_rule.open-extension-d-space» (X := (CofiniteTopology ℝ)))
private theorem fact1248 : ¬(TopologyByExample.WellFilteredSpace (sp55)) :=
  propLogic40 _ _ Shared02.fact29 («conditional_rule.open-extension-well-filtered» (X := (CofiniteTopology ℝ)))
private theorem fact1249 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic40 _ _ Shared02.fact30 («conditional_rule.open-extension-sober» (X := (CofiniteTopology ℝ)))
private theorem fact1250 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic40 _ _ Shared02.fact26 («conditional_rule.open-extension-alexandrov» (X := (CofiniteTopology ℝ)))
private theorem fact1251 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic40 _ _ Shared02.fact47 («conditional_rule.open-extension-scott» (X := (CofiniteTopology ℝ)))
private theorem fact1252 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic40 _ _ Shared02.fact32 («conditional_rule.open-extension-b-space» (X := (CofiniteTopology ℝ)))
private theorem fact1253 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic40 _ _ Shared02.fact31 («conditional_rule.open-extension-c-space» (X := (CofiniteTopology ℝ)))
private theorem fact1254 : TopologyByExample.CoreCompactSpace (sp55) :=
  propLogic37 _ _ Shared02.fact39 («conditional_rule.open-extension-core-compact» (X := (CofiniteTopology ℝ)))
private theorem fact1255 : CompactSpace (sp55) :=
  propLogic42 _ («conditional_rule.open-extension-compact» (X := (CofiniteTopology ℝ)))
private theorem fact1256 : LocallyCompactSpace (sp55) :=
  propLogic37 _ _ Shared02.fact38 («conditional_rule.open-extension-locally-compact» (X := (CofiniteTopology ℝ)))
private theorem fact1257 : PrespectralSpace (sp55) :=
  propLogic37 _ _ Shared02.fact37 («conditional_rule.open-extension-compact-open-basis» (X := (CofiniteTopology ℝ)))
private theorem fact1258 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic37 _ _ Shared02.fact35 («conditional_rule.open-extension-coherent» (X := (CofiniteTopology ℝ)))
private theorem fact1259 : TopologicalSpace.NoetherianSpace (sp55) :=
  propLogic37 _ _ Shared02.fact34 («conditional_rule.open-extension-noetherian» (X := (CofiniteTopology ℝ)))
private theorem fact1260 : ¬(ZeroDimensionalSpace (sp55)) :=
  have h3179 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h3180 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h3179
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h3180
  have h3181 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h3179
    let h_uncountable := h3180
    exact (inferInstance))
  let : Infinite ℝ := h3181
  have _h3178 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h3179
    let h_uncountable := h3180
    let h_infinite := h3181
    exact (inferInstance))
  propLogic38 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (CofiniteTopology ℝ)))
private theorem fact1261 : ¬(Finite (sp55)) :=
  propLogic40 _ _ Shared02.fact44 («conditional_rule.open-extension-finite» (X := (CofiniteTopology ℝ)))
private theorem fact1262 : ¬(Countable (sp55)) :=
  propLogic40 _ _ Shared02.fact42 («conditional_rule.open-extension-countable» (X := (CofiniteTopology ℝ)))
private theorem fact1263 : ¬(FirstCountableTopology (sp55)) :=
  propLogic40 _ _ Shared02.fact25 («conditional_rule.open-extension-first-countable» (X := (CofiniteTopology ℝ)))
private theorem fact1264 : ¬(SecondCountableTopology (sp55)) :=
  propLogic40 _ _ Shared02.fact43 («conditional_rule.open-extension-second-countable» (X := (CofiniteTopology ℝ)))
private theorem fact1265 : BaireSpace (sp55) :=
  propLogic37 _ _ Shared02.fact33 («conditional_rule.open-extension-baire» (X := (CofiniteTopology ℝ)))
private theorem fact1266 : T0Space (sp55) :=
  propLogic37 _ _ Shared02.fact48 («conditional_rule.open-extension-t0» (X := (CofiniteTopology ℝ)))
private theorem fact1267 : ¬(TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have h3198 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3199 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3198
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3199
  have _h3197 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3198
    let h_nonempty := h3199
    exact (inferInstance))
  have _h3200 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic51 _ _ _ Shared01.fact193 («conditional_rule.product-t-d» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1268 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic41 _ _ _ fact1267 («conditional_rule.sum-t-d» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1269 : ¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have h3206 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3207 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3206
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3207
  have _h3205 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3206
    let h_nonempty := h3207
    exact (inferInstance))
  have _h3208 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic49 _ _ _ Shared00.fact46 («conditional_rule.product-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1270 : ¬(T1Space (sp3)) :=
  propLogic41 _ _ _ fact1269 («conditional_rule.sum-t1» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1271 : ¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have h3214 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3215 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3214
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3215
  have _h3213 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3214
    let h_nonempty := h3215
    exact (inferInstance))
  have _h3216 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic53 _ _ _ Shared00.fact43 («conditional_rule.product-kc-space-factors» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1272 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic41 _ _ _ fact1271 («conditional_rule.sum-kc-space» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1273 : ¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have h3222 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3223 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3222
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3223
  have _h3221 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3222
    let h_nonempty := h3223
    exact (inferInstance))
  have _h3224 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic49 _ _ _ Shared00.fact47 («conditional_rule.product-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1274 : ¬(T2Space (sp3)) :=
  propLogic41 _ _ _ fact1273 («conditional_rule.sum-t2» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1275 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have h3230 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3231 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3230
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3231
  have _h3229 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3230
    let h_nonempty := h3231
    exact (inferInstance))
  have _h3232 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic49 _ _ _ Shared00.fact37 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1276 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic41 _ _ _ fact1275 («conditional_rule.sum-d-space» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1277 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have h3238 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3239 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3238
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3239
  have _h3237 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3238
    let h_nonempty := h3239
    exact (inferInstance))
  have _h3240 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic48 _ _ _ _ _ Shared00.fact42 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1278 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic41 _ _ _ fact1277 («conditional_rule.sum-well-filtered» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1279 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have h3246 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3247 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3246
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3247
  have _h3245 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3246
    let h_nonempty := h3247
    exact (inferInstance))
  have _h3248 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic49 _ _ _ Shared00.fact44 («conditional_rule.product-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1280 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic41 _ _ _ fact1279 («conditional_rule.sum-sober» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1281 : ¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have h3254 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3255 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3254
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3255
  have _h3253 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3254
    let h_nonempty := h3255
    exact (inferInstance))
  have _h3256 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic51 _ _ _ Shared01.fact194 («conditional_rule.product-alexandrov» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1282 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic41 _ _ _ fact1281 («conditional_rule.sum-alexandrov» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1283 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have h3262 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3263 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3262
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3263
  have _h3261 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3262
    let h_nonempty := h3263
    exact (inferInstance))
  have _h3264 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic48 _ _ _ _ _ Shared00.fact39 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1284 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic41 _ _ _ fact1283 («conditional_rule.sum-scott» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1285 : TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic1 _ _ _ Shared00.fact20 Shared01.fact195 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1286 : TopologyByExample.BSpace (sp3) :=
  propLogic54 _ _ _ fact265 fact1285 («conditional_rule.sum-b-space» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1287 : TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic1 _ _ _ Shared00.fact22 Shared01.fact196 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1288 : TopologyByExample.CSpace (sp3) :=
  propLogic54 _ _ _ fact269 fact1287 («conditional_rule.sum-c-space» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1289 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic1 _ _ _ Shared00.fact35 Shared01.fact206 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1290 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic54 _ _ _ fact273 fact1289 («conditional_rule.sum-core-compact» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1291 : ¬(CompactSpace (sp3)) :=
  propLogic43 _ _ _ fact277 («conditional_rule.sum-compact» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1292 : LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic1 _ _ _ Shared00.fact34 Shared01.fact197 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1293 : LocallyCompactSpace (sp3) :=
  propLogic54 _ _ _ fact280 fact1292 («conditional_rule.sum-locally-compact» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1294 : PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic1 _ _ _ Shared00.fact26 Shared01.fact205 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1295 : PrespectralSpace (sp3) :=
  propLogic54 _ _ _ fact284 fact1294 («conditional_rule.sum-compact-open-basis» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1296 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic43 _ _ _ fact288 («conditional_rule.sum-coherent» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1297 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic43 _ _ _ fact291 («conditional_rule.sum-noetherian» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1298 : ¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have h3296 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3297 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3296
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3297
  have _h3295 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3296
    let h_nonempty := h3297
    exact (inferInstance))
  have _h3298 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic49 _ _ _ Shared00.fact48 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1299 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic41 _ _ _ fact1298 («conditional_rule.sum-zero-dimensional» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1300 : ¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have h3304 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3305 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3304
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3305
  have _h3303 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3304
    let h_nonempty := h3305
    exact (inferInstance))
  have _h3306 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic49 _ _ _ Shared00.fact40 («conditional_rule.product-finite» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1301 : ¬(Finite (sp3)) :=
  propLogic41 _ _ _ fact1300 («conditional_rule.sum-finite» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1302 : ¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have h3312 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3313 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3312
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3313
  have _h3311 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3312
    let h_nonempty := h3313
    exact (inferInstance))
  have _h3314 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic49 _ _ _ Shared00.fact36 («conditional_rule.product-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1303 : ¬(Countable (sp3)) :=
  propLogic41 _ _ _ fact1302 («conditional_rule.sum-countable» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1304 : FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic1 _ _ _ Shared00.fact41 Shared01.fact210 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1305 : FirstCountableTopology (sp3) :=
  propLogic54 _ _ _ fact299 fact1304 («conditional_rule.sum-first-countable» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1306 : ¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have _h3323 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic45 _ _ Shared00.fact31 («conditional_rule.product-second-countable-first-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1307 : ¬(SecondCountableTopology (sp3)) :=
  propLogic41 _ _ _ fact1306 («conditional_rule.sum-second-countable» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1308 : BaireSpace (sp47) :=
  have _h3328 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have h3330 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h3330
  have h3331 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3330
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h3331
  have _h3329 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3330
    let h_infinite := h3331
    exact (inferInstance))
  propLogic64 _ _ _ _ _ _ _ Shared02.fact208 Shared01.fact119 Shared01.fact132 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1309 : BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  have h3335 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3336 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3335
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3336
  have _h3334 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3335
    let h_nonempty := h3336
    exact (inferInstance))
  have _h3337 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic64 _ _ _ _ _ _ _ Shared00.fact21 Shared01.fact197 Shared01.fact200 («conditional_rule.product-baire-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1310 : BaireSpace (sp3) :=
  propLogic54 _ _ _ fact1308 fact1309 («conditional_rule.sum-baire» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1311 : T0Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic1 _ _ _ Shared00.fact38 Shared01.fact192 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1312 : T0Space (sp3) :=
  propLogic54 _ _ _ fact309 fact1311 («conditional_rule.sum-t0» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1313 : TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic1 _ _ _ Shared00.fact45 Shared03.fact200 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1314 : TopologyByExample.TDSpace (sp8) :=
  propLogic55 _ _ _ Shared01.fact131 fact1313 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1315 : ¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have h3351 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3352 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3351
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3352
  have _h3350 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3351
    let h_nonempty := h3352
    exact (inferInstance))
  have _h3353 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic49 _ _ _ Shared00.fact46 («conditional_rule.product-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1316 : ¬(T1Space (sp8)) :=
  propLogic56 _ _ _ fact1315 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1317 : ¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have h3359 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3360 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3359
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3360
  have _h3358 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3359
    let h_nonempty := h3360
    exact (inferInstance))
  have _h3361 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic53 _ _ _ Shared00.fact43 («conditional_rule.product-kc-space-factors» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1318 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic56 _ _ _ fact1317 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1319 : ¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have h3367 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3368 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3367
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3368
  have _h3366 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3367
    let h_nonempty := h3368
    exact (inferInstance))
  have _h3369 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic49 _ _ _ Shared00.fact47 («conditional_rule.product-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1320 : ¬(T2Space (sp8)) :=
  propLogic56 _ _ _ fact1319 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1321 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have h3375 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3376 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3375
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3376
  have _h3374 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3375
    let h_nonempty := h3376
    exact (inferInstance))
  have _h3377 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic49 _ _ _ Shared00.fact37 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1322 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic56 _ _ _ fact1321 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1323 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have h3383 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3384 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3383
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3384
  have _h3382 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3383
    let h_nonempty := h3384
    exact (inferInstance))
  have _h3385 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic48 _ _ _ _ _ Shared00.fact42 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1324 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic56 _ _ _ fact1323 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1325 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have h3391 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3392 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3391
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3392
  have _h3390 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3391
    let h_nonempty := h3392
    exact (inferInstance))
  have _h3393 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic49 _ _ _ Shared00.fact44 («conditional_rule.product-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1326 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic56 _ _ _ fact1325 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1327 : AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic1 _ _ _ Shared00.fact19 Shared03.fact183 (fun _ _ ↦ «conditional_rule.product-alexandrov.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1328 : AlexandrovDiscrete (sp8) :=
  propLogic55 _ _ _ Shared01.fact105 fact1327 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1329 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have h3403 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3404 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3403
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3404
  have _h3402 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3403
    let h_nonempty := h3404
    exact (inferInstance))
  have _h3405 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic48 _ _ _ _ _ Shared00.fact39 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1330 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic56 _ _ _ fact1329 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1331 : TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic1 _ _ _ Shared00.fact20 Shared03.fact184 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1332 : TopologyByExample.BSpace (sp8) :=
  propLogic55 _ _ _ Shared01.fact106 fact1331 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1333 : TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic1 _ _ _ Shared00.fact22 Shared03.fact185 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1334 : TopologyByExample.CSpace (sp8) :=
  propLogic55 _ _ _ Shared01.fact109 fact1333 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1335 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic1 _ _ _ Shared00.fact35 Shared03.fact190 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1336 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic55 _ _ _ Shared01.fact120 fact1335 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1337 : ¬(CompactSpace (sp8)) :=
  propLogic57 _ _ _ Shared01.fact115 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1338 : LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic1 _ _ _ Shared00.fact34 Shared03.fact189 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1339 : LocallyCompactSpace (sp8) :=
  propLogic55 _ _ _ Shared01.fact119 fact1338 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1340 : PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic1 _ _ _ Shared00.fact26 Shared03.fact188 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1341 : PrespectralSpace (sp8) :=
  propLogic55 _ _ _ Shared01.fact116 fact1340 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1342 : ¬(TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have h3433 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3434 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3433
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3434
  have _h3432 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3433
    let h_nonempty := h3434
    exact (inferInstance))
  have _h3435 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic50 _ _ _ _ _ Shared03.fact186 («conditional_rule.product-coherent-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1343 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic56 _ _ _ fact1342 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1344 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic57 _ _ _ Shared01.fact125 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1345 : ¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have h3443 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3444 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3443
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3444
  have _h3442 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3443
    let h_nonempty := h3444
    exact (inferInstance))
  have _h3445 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic49 _ _ _ Shared00.fact48 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1346 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic56 _ _ _ fact1345 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1347 : ¬(Finite (sp8)) :=
  propLogic57 _ _ _ Shared01.fact114 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1348 : ¬(Countable (sp8)) :=
  propLogic57 _ _ _ Shared01.fact121 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1349 : FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic1 _ _ _ Shared00.fact41 Shared03.fact194 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1350 : FirstCountableTopology (sp8) :=
  propLogic55 _ _ _ Shared01.fact124 fact1349 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1351 : ¬(SecondCountableTopology (sp8)) :=
  propLogic57 _ _ _ Shared01.fact128 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1352 : BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  have h3461 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3462 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3461
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3462
  have _h3460 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3461
    let h_nonempty := h3462
    exact (inferInstance))
  have _h3463 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic64 _ _ _ _ _ _ _ Shared00.fact21 Shared03.fact189 Shared03.fact204 («conditional_rule.product-baire-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1353 : BaireSpace (sp8) :=
  propLogic55 _ _ _ Shared01.fact108 fact1352 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1354 : T0Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic1 _ _ _ Shared00.fact38 Shared03.fact199 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1355 : T0Space (sp8) :=
  propLogic55 _ _ _ Shared01.fact130 fact1354 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1356 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic43 _ _ _ Shared01.fact193 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact1357 : ¬(T1Space (sp6)) :=
  propLogic43 _ _ _ Shared01.fact213 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact1358 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic43 _ _ _ Shared01.fact211 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact1359 : ¬(T2Space (sp6)) :=
  propLogic43 _ _ _ Shared01.fact214 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact1360 : ¬(TopologyByExample.DSpace (sp22)) :=
  propLogic43 _ _ _ Shared02.fact191 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact1361 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic41 _ _ _ fact1360 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact1362 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic43 _ _ _ Shared02.fact198 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact1363 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic41 _ _ _ fact1362 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact1364 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic43 _ _ _ Shared02.fact199 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact1365 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic41 _ _ _ fact1364 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact1366 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic43 _ _ _ Shared01.fact194 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact1367 : TopologyByExample.DSpace (sp47) :=
  propLogic1 _ _ _ Shared02.fact217 Shared01.fact123 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1368 : TopologyByExample.ScottTopologySpace (sp47) :=
  propLogic16 _ _ _ fact269 fact1367 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (sp47)))
private theorem fact1369 : TopologyByExample.ScottTopologySpace (sp22) :=
  propLogic54 _ _ _ Shared02.fact195 fact1368 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact1370 : TopologyByExample.ScottTopologySpace (sp6) :=
  propLogic54 _ _ _ Shared01.fact212 fact1369 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact1371 : TopologyByExample.BSpace (sp22) :=
  propLogic54 _ _ _ Shared02.fact181 fact265 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact1372 : TopologyByExample.BSpace (sp6) :=
  propLogic54 _ _ _ Shared01.fact195 fact1371 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact1373 : TopologyByExample.CSpace (sp22) :=
  propLogic54 _ _ _ Shared02.fact183 fact269 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact1374 : TopologyByExample.CSpace (sp6) :=
  propLogic54 _ _ _ Shared01.fact196 fact1373 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact1375 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic54 _ _ _ Shared02.fact189 fact273 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact1376 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic54 _ _ _ Shared01.fact206 fact1375 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact1377 : ¬(CompactSpace (sp22)) :=
  propLogic41 _ _ _ fact277 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact1378 : ¬(CompactSpace (sp6)) :=
  propLogic41 _ _ _ fact1377 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact1379 : LocallyCompactSpace (sp22) :=
  propLogic54 _ _ _ Shared02.fact188 fact280 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact1380 : LocallyCompactSpace (sp6) :=
  propLogic54 _ _ _ Shared01.fact197 fact1379 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact1381 : PrespectralSpace (sp22) :=
  propLogic54 _ _ _ Shared02.fact187 fact284 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact1382 : PrespectralSpace (sp6) :=
  propLogic54 _ _ _ Shared01.fact205 fact1381 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact1383 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic41 _ _ _ fact288 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact1384 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic41 _ _ _ fact1383 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact1385 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic41 _ _ _ fact291 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact1386 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic41 _ _ _ fact1385 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact1387 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic43 _ _ _ Shared01.fact216 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact1388 : ¬(Finite (sp6)) :=
  propLogic43 _ _ _ Shared01.fact208 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact1389 : ¬(Countable (sp47)) :=
  have _h3539 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have h3541 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h3541
  have h3542 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3541
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h3542
  have _h3540 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3541
    let h_infinite := h3542
    exact (inferInstance))
  propLogic51 _ _ _ Shared01.fact121 («conditional_rule.product-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1390 : ¬(Countable (sp22)) :=
  propLogic41 _ _ _ fact1389 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact1391 : ¬(Countable (sp6)) :=
  propLogic41 _ _ _ fact1390 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact1392 : FirstCountableTopology (sp22) :=
  propLogic54 _ _ _ Shared02.fact193 fact299 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact1393 : FirstCountableTopology (sp6) :=
  propLogic54 _ _ _ Shared01.fact210 fact1392 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact1394 : ¬(SecondCountableTopology (sp47)) :=
  have _h3553 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  propLogic45 _ _ Shared01.fact128 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1395 : ¬(SecondCountableTopology (sp22)) :=
  propLogic41 _ _ _ fact1394 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact1396 : ¬(SecondCountableTopology (sp6)) :=
  propLogic41 _ _ _ fact1395 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact1397 : BaireSpace (sp22) :=
  propLogic54 _ _ _ Shared02.fact182 fact1308 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact1398 : BaireSpace (sp6) :=
  propLogic54 _ _ _ Shared01.fact201 fact1397 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact1399 : T0Space (sp22) :=
  propLogic54 _ _ _ Shared02.fact197 fact309 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact1400 : T0Space (sp6) :=
  propLogic54 _ _ _ Shared01.fact192 fact1399 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact1401 : TopologyByExample.TDSpace (sp22) :=
  propLogic54 _ _ _ Shared02.fact200 fact313 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact1402 : ¬(T1Space (sp22)) :=
  propLogic43 _ _ _ Shared02.fact201 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact1403 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic43 _ _ _ Shared02.fact194 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact1404 : ¬(T2Space (sp22)) :=
  propLogic43 _ _ _ Shared02.fact202 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact1405 : AlexandrovDiscrete (sp22) :=
  propLogic54 _ _ _ Shared02.fact180 fact322 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact1406 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic43 _ _ _ Shared02.fact204 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact1407 : ¬(Finite (sp22)) :=
  propLogic43 _ _ _ Shared02.fact192 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact1408 : ¬(T1Space (sp47)) :=
  have _h3580 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have h3582 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h3582
  have h3583 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3582
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h3583
  have _h3581 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3582
    let h_infinite := h3583
    exact (inferInstance))
  propLogic49 _ _ _ Shared02.fact231 («conditional_rule.product-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1409 : ¬(TopologyByExample.KCSpace (sp47)) :=
  have _h3586 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have h3588 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h3588
  have h3589 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3588
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h3589
  have _h3587 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3588
    let h_infinite := h3589
    exact (inferInstance))
  propLogic53 _ _ _ Shared02.fact221 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1410 : ¬(T2Space (sp47)) :=
  have _h3592 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have h3594 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h3594
  have h3595 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3594
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h3595
  have _h3593 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3594
    let h_infinite := h3595
    exact (inferInstance))
  propLogic49 _ _ _ Shared02.fact232 («conditional_rule.product-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1411 : TopologyByExample.SoberSpace (sp47) :=
  propLogic1 _ _ _ Shared02.fact228 Shared01.fact129 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1412 : TopologyByExample.WellFilteredSpace (sp47) :=
  propLogic0 _ _ fact1411 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp47)))
private theorem fact1413 : ¬(ZeroDimensionalSpace (sp47)) :=
  have _h3602 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have h3604 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h3604
  have h3605 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3604
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h3605
  have _h3603 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3604
    let h_infinite := h3605
    exact (inferInstance))
  propLogic49 _ _ _ Shared02.fact234 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1414 : ¬(Finite (sp47)) :=
  have _h3608 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have h3610 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h3610
  have h3611 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3610
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h3611
  have _h3609 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3610
    let h_infinite := h3611
    exact (inferInstance))
  propLogic51 _ _ _ Shared01.fact114 («conditional_rule.product-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1415 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic40 _ _ fact390 («conditional_rule.closed-extension-t-d» (X := (sp32)))
private theorem fact1416 : ¬(T1Space (sp13)) :=
  have h3617 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h3617
  have _h3616 : Nonempty (sp32) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t1» (X := (sp32)))
private theorem fact1417 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have h3621 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h3621
  have _h3620 : Nonempty (sp32) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp32)))
private theorem fact1418 : ¬(T2Space (sp13)) :=
  have h3625 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h3625
  have _h3624 : Nonempty (sp32) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t2» (X := (sp32)))
private theorem fact1419 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic40 _ _ fact394 («conditional_rule.closed-extension-d-space» (X := (sp32)))
private theorem fact1420 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic40 _ _ fact395 («conditional_rule.closed-extension-well-filtered» (X := (sp32)))
private theorem fact1421 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic40 _ _ fact396 («conditional_rule.closed-extension-sober» (X := (sp32)))
private theorem fact1422 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic62 _ _ fact397 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp32)))
private theorem fact1423 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic63 _ _ _ fact398 («conditional_rule.closed-extension-scott» (X := (sp32)))
private theorem fact1424 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic40 _ _ fact399 («conditional_rule.closed-extension-b-space» (X := (sp32)))
private theorem fact1425 : TopologyByExample.CSpace (sp13) :=
  propLogic37 _ _ fact400 («conditional_rule.closed-extension-c-space» (X := (sp32)))
private theorem fact1426 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic37 _ _ fact401 («conditional_rule.closed-extension-core-compact» (X := (sp32)))
private theorem fact1427 : ¬(CompactSpace (sp13)) :=
  propLogic40 _ _ fact402 («conditional_rule.closed-extension-compact» (X := (sp32)))
private theorem fact1428 : LocallyCompactSpace (sp13) :=
  propLogic37 _ _ fact403 («conditional_rule.closed-extension-locally-compact» (X := (sp32)))
private theorem fact1429 : ¬(PrespectralSpace (sp13)) :=
  propLogic40 _ _ fact404 («conditional_rule.closed-extension-compact-open-basis» (X := (sp32)))
private theorem fact1430 : TopologyByExample.CoherentSpace (sp13) :=
  propLogic37 _ _ fact405 («conditional_rule.closed-extension-coherent» (X := (sp32)))
private theorem fact1431 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic40 _ _ fact406 («conditional_rule.closed-extension-noetherian» (X := (sp32)))
private theorem fact1432 : ¬(ZeroDimensionalSpace (sp13)) :=
  have h3655 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h3655
  have _h3654 : Nonempty (sp32) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp32)))
private theorem fact1433 : ¬(Finite (sp13)) :=
  propLogic40 _ _ fact408 («conditional_rule.closed-extension-finite» (X := (sp32)))
private theorem fact1434 : ¬(Countable (sp13)) :=
  propLogic40 _ _ fact409 («conditional_rule.closed-extension-countable» (X := (sp32)))
private theorem fact1435 : FirstCountableTopology (sp13) :=
  propLogic37 _ _ fact410 («conditional_rule.closed-extension-first-countable» (X := (sp32)))
private theorem fact1436 : ¬(SecondCountableTopology (sp13)) :=
  propLogic40 _ _ fact411 («conditional_rule.closed-extension-second-countable» (X := (sp32)))
private theorem fact1437 : BaireSpace (sp13) :=
  propLogic42 _ («conditional_rule.closed-extension-baire» (X := (sp32)))
private theorem fact1438 : T0Space (sp13) :=
  propLogic37 _ _ fact413 («conditional_rule.closed-extension-t0» (X := (sp32)))
private theorem fact1439 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic56 _ _ _ fact1267 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1440 : ¬(T1Space (sp15)) :=
  propLogic56 _ _ _ fact1269 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1441 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic56 _ _ _ fact1271 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1442 : ¬(T2Space (sp15)) :=
  propLogic56 _ _ _ fact1273 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1443 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic56 _ _ _ fact1275 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1444 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic56 _ _ _ fact1277 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1445 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic56 _ _ _ fact1279 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1446 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic56 _ _ _ fact1281 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1447 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic56 _ _ _ fact1283 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1448 : TopologyByExample.BSpace (sp15) :=
  propLogic55 _ _ _ Shared01.fact106 fact1285 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1449 : TopologyByExample.CSpace (sp15) :=
  propLogic55 _ _ _ Shared01.fact109 fact1287 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1450 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic55 _ _ _ Shared01.fact120 fact1289 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1451 : ¬(CompactSpace (sp15)) :=
  propLogic57 _ _ _ Shared01.fact115 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1452 : LocallyCompactSpace (sp15) :=
  propLogic55 _ _ _ Shared01.fact119 fact1292 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1453 : PrespectralSpace (sp15) :=
  propLogic55 _ _ _ Shared01.fact116 fact1294 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1454 : TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic1 _ _ _ Shared00.fact23 Shared01.fact202 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1455 : TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic4 _ _ fact1454 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1456 : TopologyByExample.CoherentSpace (sp15) :=
  propLogic55 _ _ _ Shared01.fact113 fact1455 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1457 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic57 _ _ _ Shared01.fact125 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1458 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic56 _ _ _ fact1298 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1459 : ¬(Finite (sp15)) :=
  propLogic57 _ _ _ Shared01.fact114 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1460 : ¬(Countable (sp15)) :=
  propLogic57 _ _ _ Shared01.fact121 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1461 : FirstCountableTopology (sp15) :=
  propLogic55 _ _ _ Shared01.fact124 fact1304 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1462 : ¬(SecondCountableTopology (sp15)) :=
  propLogic57 _ _ _ Shared01.fact128 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1463 : BaireSpace (sp15) :=
  propLogic55 _ _ _ Shared01.fact108 fact1309 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1464 : T0Space (sp15) :=
  propLogic55 _ _ _ Shared01.fact130 fact1311 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1465 : TopologyByExample.TDSpace (sp35) :=
  propLogic54 _ _ _ Shared01.fact131 Shared00.fact45 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1466 : ¬(T1Space (sp35)) :=
  propLogic41 _ _ _ Shared00.fact46 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1467 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic41 _ _ _ Shared00.fact43 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1468 : ¬(T2Space (sp35)) :=
  propLogic41 _ _ _ Shared00.fact47 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1469 : ¬(TopologyByExample.DSpace (sp35)) :=
  propLogic41 _ _ _ Shared00.fact37 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1470 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic41 _ _ _ Shared00.fact42 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1471 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic41 _ _ _ Shared00.fact44 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1472 : AlexandrovDiscrete (sp35) :=
  propLogic54 _ _ _ Shared01.fact105 Shared00.fact19 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1473 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic41 _ _ _ Shared00.fact39 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1474 : TopologyByExample.BSpace (sp35) :=
  propLogic54 _ _ _ Shared01.fact106 Shared00.fact20 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1475 : TopologyByExample.CSpace (sp35) :=
  propLogic54 _ _ _ Shared01.fact109 Shared00.fact22 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1476 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic54 _ _ _ Shared01.fact120 Shared00.fact35 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1477 : ¬(CompactSpace (sp35)) :=
  propLogic43 _ _ _ Shared01.fact115 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1478 : LocallyCompactSpace (sp35) :=
  propLogic54 _ _ _ Shared01.fact119 Shared00.fact34 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1479 : PrespectralSpace (sp35) :=
  propLogic54 _ _ _ Shared01.fact116 Shared00.fact26 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1480 : TopologyByExample.CoherentSpace (sp35) :=
  propLogic54 _ _ _ Shared01.fact113 Shared00.fact24 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1481 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic43 _ _ _ Shared01.fact125 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1482 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic41 _ _ _ Shared00.fact48 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1483 : ¬(Finite (sp35)) :=
  propLogic41 _ _ _ Shared00.fact40 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1484 : ¬(Countable (sp35)) :=
  propLogic41 _ _ _ Shared00.fact36 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1485 : FirstCountableTopology (sp35) :=
  propLogic54 _ _ _ Shared01.fact124 Shared00.fact41 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1486 : ¬(SecondCountableTopology (sp35)) :=
  propLogic41 _ _ _ Shared00.fact31 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1487 : BaireSpace (sp35) :=
  propLogic54 _ _ _ Shared01.fact108 Shared00.fact21 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1488 : T0Space (sp35) :=
  propLogic54 _ _ _ Shared01.fact130 Shared00.fact38 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1489 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic43 _ _ _ Shared01.fact193 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1490 : ¬(T1Space (sp20)) :=
  propLogic43 _ _ _ Shared01.fact213 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1491 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic43 _ _ _ Shared01.fact211 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1492 : ¬(T2Space (sp20)) :=
  propLogic43 _ _ _ Shared01.fact214 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1493 : ¬(TopologyByExample.DSpace (sp43)) :=
  propLogic41 _ _ _ Shared02.fact191 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1494 : ¬(TopologyByExample.DSpace (sp20)) :=
  propLogic41 _ _ _ fact1493 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1495 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic41 _ _ _ Shared02.fact198 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1496 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic41 _ _ _ fact1495 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1497 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic41 _ _ _ Shared02.fact199 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1498 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic41 _ _ _ fact1497 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1499 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic43 _ _ _ Shared01.fact194 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1500 : TopologyByExample.ScottTopologySpace (sp43) :=
  propLogic54 _ _ _ Shared01.fact127 Shared02.fact195 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1501 : TopologyByExample.ScottTopologySpace (sp20) :=
  propLogic54 _ _ _ Shared01.fact212 fact1500 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1502 : TopologyByExample.BSpace (sp43) :=
  propLogic54 _ _ _ Shared01.fact106 Shared02.fact181 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1503 : TopologyByExample.BSpace (sp20) :=
  propLogic54 _ _ _ Shared01.fact195 fact1502 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1504 : TopologyByExample.CSpace (sp43) :=
  propLogic54 _ _ _ Shared01.fact109 Shared02.fact183 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1505 : TopologyByExample.CSpace (sp20) :=
  propLogic54 _ _ _ Shared01.fact196 fact1504 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1506 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic54 _ _ _ Shared01.fact120 Shared02.fact189 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1507 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic54 _ _ _ Shared01.fact206 fact1506 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1508 : ¬(CompactSpace (sp43)) :=
  propLogic43 _ _ _ Shared01.fact115 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1509 : ¬(CompactSpace (sp20)) :=
  propLogic41 _ _ _ fact1508 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1510 : LocallyCompactSpace (sp43) :=
  propLogic54 _ _ _ Shared01.fact119 Shared02.fact188 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1511 : LocallyCompactSpace (sp20) :=
  propLogic54 _ _ _ Shared01.fact197 fact1510 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1512 : PrespectralSpace (sp43) :=
  propLogic54 _ _ _ Shared01.fact116 Shared02.fact187 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1513 : PrespectralSpace (sp20) :=
  propLogic54 _ _ _ Shared01.fact205 fact1512 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1514 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic54 _ _ _ Shared01.fact113 Shared02.fact185 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1515 : TopologyByExample.CoherentSpace (sp20) :=
  propLogic54 _ _ _ Shared01.fact203 fact1514 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1516 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic43 _ _ _ Shared01.fact125 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1517 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic41 _ _ _ fact1516 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1518 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic43 _ _ _ Shared01.fact216 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1519 : ¬(Finite (sp20)) :=
  propLogic43 _ _ _ Shared01.fact208 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1520 : ¬(Countable (sp43)) :=
  propLogic43 _ _ _ Shared01.fact121 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1521 : ¬(Countable (sp20)) :=
  propLogic41 _ _ _ fact1520 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1522 : FirstCountableTopology (sp43) :=
  propLogic54 _ _ _ Shared01.fact124 Shared02.fact193 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1523 : FirstCountableTopology (sp20) :=
  propLogic54 _ _ _ Shared01.fact210 fact1522 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1524 : ¬(SecondCountableTopology (sp43)) :=
  propLogic43 _ _ _ Shared01.fact128 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1525 : ¬(SecondCountableTopology (sp20)) :=
  propLogic41 _ _ _ fact1524 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1526 : BaireSpace (sp43) :=
  propLogic54 _ _ _ Shared01.fact108 Shared02.fact182 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1527 : BaireSpace (sp20) :=
  propLogic54 _ _ _ Shared01.fact201 fact1526 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1528 : T0Space (sp43) :=
  propLogic54 _ _ _ Shared01.fact130 Shared02.fact197 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1529 : T0Space (sp20) :=
  propLogic54 _ _ _ Shared01.fact192 fact1528 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1530 : ¬(TopologyByExample.TDSpace (sp46)) :=
  propLogic49 _ _ _ Shared01.fact193 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1531 : ¬(T1Space (sp46)) :=
  propLogic49 _ _ _ Shared01.fact213 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1532 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic49 _ _ _ Shared01.fact211 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1533 : ¬(T2Space (sp46)) :=
  propLogic49 _ _ _ Shared01.fact214 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1534 : TopologyByExample.DSpace (sp46) :=
  propLogic58 _ _ _ Shared01.fact198 Shared01.fact123 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1535 : TopologyByExample.WellFilteredSpace (sp46) :=
  propLogic58 _ _ _ Shared01.fact200 Shared01.fact132 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1536 : TopologyByExample.SoberSpace (sp46) :=
  propLogic58 _ _ _ Shared01.fact199 Shared01.fact129 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1537 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic49 _ _ _ Shared01.fact194 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1538 : TopologyByExample.ScottTopologySpace (sp46) :=
  propLogic58 _ _ _ Shared01.fact212 Shared01.fact127 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1539 : TopologyByExample.BSpace (sp46) :=
  propLogic58 _ _ _ Shared01.fact195 Shared01.fact106 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1540 : TopologyByExample.CSpace (sp46) :=
  propLogic58 _ _ _ Shared01.fact196 Shared01.fact109 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1541 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic58 _ _ _ Shared01.fact206 Shared01.fact120 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1542 : ¬(CompactSpace (sp46)) :=
  propLogic51 _ _ _ Shared01.fact115 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1543 : LocallyCompactSpace (sp46) :=
  propLogic58 _ _ _ Shared01.fact197 Shared01.fact119 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1544 : PrespectralSpace (sp46) :=
  propLogic58 _ _ _ Shared01.fact205 Shared01.fact116 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1545 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic58 _ _ _ Shared01.fact203 Shared01.fact113 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1546 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic51 _ _ _ Shared01.fact125 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1547 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic49 _ _ _ Shared01.fact216 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1548 : ¬(Finite (sp46)) :=
  propLogic51 _ _ _ Shared01.fact114 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1549 : ¬(Countable (sp46)) :=
  propLogic51 _ _ _ Shared01.fact121 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1550 : FirstCountableTopology (sp46) :=
  propLogic58 _ _ _ Shared01.fact210 Shared01.fact124 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1551 : ¬(SecondCountableTopology (sp46)) :=
  propLogic51 _ _ _ Shared01.fact128 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1552 : BaireSpace (sp46) :=
  propLogic58 _ _ _ Shared01.fact201 Shared01.fact108 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1553 : T0Space (sp46) :=
  propLogic58 _ _ _ Shared01.fact192 Shared01.fact130 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1554 : TopologyByExample.TDSpace (sp43) :=
  propLogic54 _ _ _ Shared01.fact131 Shared02.fact200 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1555 : ¬(T1Space (sp43)) :=
  propLogic41 _ _ _ Shared02.fact201 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1556 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic41 _ _ _ Shared02.fact194 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1557 : ¬(T2Space (sp43)) :=
  propLogic41 _ _ _ Shared02.fact202 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1558 : AlexandrovDiscrete (sp43) :=
  propLogic54 _ _ _ Shared01.fact105 Shared02.fact180 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1559 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic41 _ _ _ Shared02.fact204 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1560 : ¬(Finite (sp43)) :=
  propLogic43 _ _ _ Shared01.fact114 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1561 : ¬(TopologyByExample.KCSpace (sp57)) :=
  have h3915 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3915
  have _h3914 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h3915
    exact (inferInstance))
  have _h3916 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic47 _ _ _ Shared01.fact58 («conditional_rule.product-kc-space-factors» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1562 : ¬(T2Space (sp57)) :=
  have h3920 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3920
  have _h3919 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h3920
    exact (inferInstance))
  have _h3921 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic41 _ _ _ Shared01.fact63 («conditional_rule.product-t2» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1563 : TopologyByExample.SoberSpace (sp57) :=
  propLogic26 _ _ _ Shared02.fact73 Shared01.fact47 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1564 : TopologyByExample.WellFilteredSpace (sp57) :=
  propLogic0 _ _ fact1563 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp57)))
private theorem fact1565 : ¬(AlexandrovDiscrete (sp57)) :=
  have h3929 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3929
  have _h3928 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h3929
    exact (inferInstance))
  have _h3930 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic41 _ _ _ Shared01.fact42 («conditional_rule.product-alexandrov» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1566 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  have h3934 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3934
  have _h3933 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h3934
    exact (inferInstance))
  have _h3935 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic39 _ _ _ _ _ Shared01.fact60 («conditional_rule.product-scott-transfers» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1567 : ¬(TopologyByExample.BSpace (sp57)) :=
  have h3939 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3939
  have _h3938 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h3939
    exact (inferInstance))
  have _h3940 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic41 _ _ _ Shared01.fact44 («conditional_rule.product-b-space» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1568 : ¬(TopologyByExample.CSpace (sp57)) :=
  have h3944 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3944
  have _h3943 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h3944
    exact (inferInstance))
  have _h3945 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic41 _ _ _ Shared01.fact43 («conditional_rule.product-c-space» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1569 : ¬(ZeroDimensionalSpace (sp57)) :=
  have h3949 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3949
  have _h3948 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h3949
    exact (inferInstance))
  have _h3950 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic41 _ _ _ Shared01.fact40 («conditional_rule.product-zero-dimensional» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1570 : ¬(Finite (sp57)) :=
  have h3954 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3954
  have _h3953 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h3954
    exact (inferInstance))
  have _h3955 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic41 _ _ _ Shared01.fact55 («conditional_rule.product-finite» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1571 : BaireSpace (sp57) :=
  have h3959 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3959
  have _h3958 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h3959
    exact (inferInstance))
  have _h3960 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic65 _ _ _ _ _ _ _ Shared02.fact57 Shared01.fact46 Shared01.fact48 («conditional_rule.product-baire-transfers» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1572 : TopologyByExample.TDSpace (sp23) :=
  propLogic37 _ _ fact574 («conditional_rule.closed-extension-t-d» (X := (sp42)))
private theorem fact1573 : ¬(T1Space (sp23)) :=
  have h3967 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3967
  have h3966 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3967
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h3966
  have _h3965 : Nonempty (sp42) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t1» (X := (sp42)))
private theorem fact1574 : ¬(TopologyByExample.KCSpace (sp23)) :=
  have h3972 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3972
  have h3971 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3972
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h3971
  have _h3970 : Nonempty (sp42) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp42)))
private theorem fact1575 : ¬(T2Space (sp23)) :=
  have h3977 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3977
  have h3976 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3977
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h3976
  have _h3975 : Nonempty (sp42) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t2» (X := (sp42)))
private theorem fact1576 : TopologyByExample.DSpace (sp23) :=
  propLogic37 _ _ fact580 («conditional_rule.closed-extension-d-space» (X := (sp42)))
private theorem fact1577 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic40 _ _ fact581 («conditional_rule.closed-extension-well-filtered» (X := (sp42)))
private theorem fact1578 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic40 _ _ fact582 («conditional_rule.closed-extension-sober» (X := (sp42)))
private theorem fact1579 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic62 _ _ fact583 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp42)))
private theorem fact1580 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic63 _ _ _ fact584 («conditional_rule.closed-extension-scott» (X := (sp42)))
private theorem fact1581 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic40 _ _ fact585 («conditional_rule.closed-extension-b-space» (X := (sp42)))
private theorem fact1582 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic40 _ _ fact586 («conditional_rule.closed-extension-c-space» (X := (sp42)))
private theorem fact1583 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic37 _ _ fact588 («conditional_rule.closed-extension-core-compact» (X := (sp42)))
private theorem fact1584 : ¬(CompactSpace (sp23)) :=
  propLogic40 _ _ fact590 («conditional_rule.closed-extension-compact» (X := (sp42)))
private theorem fact1585 : LocallyCompactSpace (sp23) :=
  propLogic37 _ _ fact592 («conditional_rule.closed-extension-locally-compact» (X := (sp42)))
private theorem fact1586 : PrespectralSpace (sp23) :=
  propLogic37 _ _ fact594 («conditional_rule.closed-extension-compact-open-basis» (X := (sp42)))
private theorem fact1587 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic40 _ _ fact596 («conditional_rule.closed-extension-coherent» (X := (sp42)))
private theorem fact1588 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic40 _ _ fact598 («conditional_rule.closed-extension-noetherian» (X := (sp42)))
private theorem fact1589 : ¬(ZeroDimensionalSpace (sp23)) :=
  have h4008 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h4008
  have h4007 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h4008
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h4007
  have _h4006 : Nonempty (sp42) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp42)))
private theorem fact1590 : ¬(Finite (sp23)) :=
  propLogic40 _ _ fact600 («conditional_rule.closed-extension-finite» (X := (sp42)))
private theorem fact1591 : Countable (sp23) :=
  propLogic37 _ _ fact602 («conditional_rule.closed-extension-countable» (X := (sp42)))
private theorem fact1592 : FirstCountableTopology (sp23) :=
  propLogic37 _ _ fact604 («conditional_rule.closed-extension-first-countable» (X := (sp42)))
private theorem fact1593 : SecondCountableTopology (sp23) :=
  propLogic37 _ _ fact606 («conditional_rule.closed-extension-second-countable» (X := (sp42)))
private theorem fact1594 : BaireSpace (sp23) :=
  propLogic42 _ («conditional_rule.closed-extension-baire» (X := (sp42)))
private theorem fact1595 : T0Space (sp23) :=
  propLogic37 _ _ fact609 («conditional_rule.closed-extension-t0» (X := (sp42)))
private theorem fact1596 : ¬(TopologyByExample.KCSpace (sp60)) :=
  propLogic41 _ _ _ Shared03.fact276 («conditional_rule.sum-kc-space» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1597 : ¬(T2Space (sp60)) :=
  propLogic41 _ _ _ Shared03.fact281 («conditional_rule.sum-t2» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1598 : TopologyByExample.WellFilteredSpace ℕ :=
  propLogic0 _ _ fact196 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (ℕ)))
private theorem fact1599 : TopologyByExample.WellFilteredSpace (sp60) :=
  propLogic54 _ _ _ fact1598 Shared03.fact283 («conditional_rule.sum-well-filtered» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1600 : TopologyByExample.SoberSpace (sp60) :=
  propLogic54 _ _ _ Shared02.fact73 Shared03.fact279 («conditional_rule.sum-sober» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1601 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic41 _ _ _ Shared03.fact261 («conditional_rule.sum-alexandrov» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1602 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic41 _ _ _ Shared03.fact278 («conditional_rule.sum-scott» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1603 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic41 _ _ _ Shared03.fact264 («conditional_rule.sum-b-space» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1604 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic41 _ _ _ Shared03.fact263 («conditional_rule.sum-c-space» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1605 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic41 _ _ _ Shared03.fact284 («conditional_rule.sum-zero-dimensional» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1606 : ¬(Finite (sp60)) :=
  propLogic43 _ _ _ Shared02.fact58 («conditional_rule.sum-finite» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1607 : BaireSpace (sp60) :=
  propLogic54 _ _ _ Shared02.fact57 Shared03.fact266 («conditional_rule.sum-baire» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1608 : TopologyByExample.TDSpace (sp56) :=
  propLogic54 _ _ _ Shared03.fact116 fact208 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1609 : ¬(T1Space (sp56)) :=
  propLogic43 _ _ _ Shared03.fact118 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1610 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic43 _ _ _ Shared03.fact106 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1611 : ¬(T2Space (sp56)) :=
  propLogic43 _ _ _ Shared03.fact119 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1612 : TopologyByExample.DSpace (sp56) :=
  propLogic54 _ _ _ Shared03.fact100 fact213 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1613 : TopologyByExample.WellFilteredSpace (OnePoint (ℕ)) :=
  propLogic85 _ _ _ _ _ _ _ _ _ _ Shared02.fact66 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℕ)))
private theorem fact1614 : TopologyByExample.WellFilteredSpace (sp56) :=
  propLogic54 _ _ _ Shared03.fact120 fact1613 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1615 : TopologyByExample.SoberSpace (OnePoint (ℕ)) :=
  propLogic86 _ _ _ _ _ _ _ _ _ _ Shared02.fact66 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℕ)))
private theorem fact1616 : TopologyByExample.SoberSpace (sp56) :=
  propLogic54 _ _ _ Shared03.fact113 fact1615 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1617 : ¬(DiscreteTopology (OnePoint (ℕ))) :=
  propLogic62 _ _ Shared02.fact59 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
private theorem fact1618 : ¬(AlexandrovDiscrete (OnePoint (ℕ))) :=
  propLogic7 _ _ _ fact207 fact1617 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact1619 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic41 _ _ _ fact1618 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1620 : ¬(TopologyByExample.ScottTopologySpace (OnePoint (ℕ))) :=
  propLogic11 _ _ _ fact208 fact1618 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (OnePoint (ℕ))))
private theorem fact1621 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic41 _ _ _ fact1620 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1622 : ¬(TopologyByExample.CSpace (OnePoint (ℕ))) :=
  propLogic11 _ _ _ fact208 fact1618 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (OnePoint (ℕ))))
private theorem fact1623 : ¬(TopologyByExample.BSpace (OnePoint (ℕ))) :=
  propLogic5 _ _ fact1622 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (OnePoint (ℕ))))
private theorem fact1624 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic41 _ _ _ fact1623 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1625 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic41 _ _ _ fact1622 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1626 : TopologyByExample.CoreCompactSpace (sp56) :=
  propLogic54 _ _ _ Shared03.fact98 fact226 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1627 : ¬(CompactSpace (sp56)) :=
  propLogic43 _ _ _ Shared03.fact94 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1628 : LocallyCompactSpace (sp56) :=
  propLogic54 _ _ _ Shared03.fact97 fact225 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1629 : PrespectralSpace (sp56) :=
  propLogic54 _ _ _ Shared03.fact95 fact231 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1630 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic54 _ _ _ Shared03.fact91 fact233 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1631 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic43 _ _ _ Shared03.fact107 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1632 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic43 _ _ _ Shared03.fact105 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1633 : ¬(Finite (sp56)) :=
  propLogic43 _ _ _ Shared03.fact101 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1634 : Countable (sp56) :=
  propLogic54 _ _ _ Shared03.fact99 fact241 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1635 : FirstCountableTopology (sp56) :=
  propLogic54 _ _ _ Shared03.fact102 fact657 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1636 : SecondCountableTopology (sp56) :=
  propLogic54 _ _ _ Shared03.fact112 fact659 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1637 : TopologyByExample.ScatteredSpace (OnePoint (ℕ)) :=
  propLogic67 _ _ Shared02.fact70 («conditional_rule.one-point-compactification-scattered» (X := (ℕ)))
private theorem fact1638 : BaireSpace (OnePoint (ℕ)) :=
  propLogic4 _ _ fact1637 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (OnePoint (ℕ))))
private theorem fact1639 : BaireSpace (sp56) :=
  propLogic54 _ _ _ Shared03.fact88 fact1638 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1640 : T0Space (sp56) :=
  propLogic54 _ _ _ Shared03.fact115 fact246 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1641 : TopologyByExample.TDSpace (sp58) :=
  propLogic37 _ _ fact208 («conditional_rule.open-extension-t-d» (X := (OnePoint (ℕ))))
private theorem fact1642 : PreconnectedSpace (sp58) :=
  propLogic42 _ («conditional_rule.open-extension-connected» (X := (OnePoint (ℕ))))
private theorem fact1643 : TopologyByExample.ScatteredSpace (sp58) :=
  propLogic37 _ _ fact1637 («conditional_rule.open-extension-scattered» (X := (OnePoint (ℕ))))
private theorem fact1644 : TotallyDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic16 _ _ _ fact1637 fact207 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (ℕ))))
private theorem fact1645 : TopologyByExample.HasDispersionPoint (sp58) :=
  propLogic87 _ _ fact1644 («conditional_rule.open-extension-dispersion-point» (X := (OnePoint (ℕ))))
private theorem fact1646 : TopologyByExample.HasIsolatedPoint (sp58) :=
  propLogic88 _ _ _ fact1643 fact1645 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-dispersion-point» (X := (sp58)) (h2 := h2))
private theorem fact1647 : ¬(Finite (sp58)) :=
  propLogic40 _ _ fact236 («conditional_rule.open-extension-finite» (X := (OnePoint (ℕ))))
private theorem fact1648 : ¬(Subsingleton (sp58)) :=
  propLogic2 _ _ fact1647 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (sp58)))
private theorem fact1649 : ¬(T1Space (sp58)) :=
  propLogic24 _ _ _ _ fact1642 fact1646 fact1648 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp58)))
private theorem fact1650 : PrespectralSpace (sp58) :=
  propLogic37 _ _ fact231 («conditional_rule.open-extension-compact-open-basis» (X := (OnePoint (ℕ))))
private theorem fact1651 : T2Space (OnePoint (ℕ)) :=
  propLogic89 _ _ _ Shared02.fact66 fact221 («conditional_rule.one-point-compactification-t2» (X := (ℕ)))
private theorem fact1652 : ¬(TopologyByExample.LocallyArcConnectedSpace (OnePoint (ℕ))) :=
  propLogic30 _ _ _ fact1637 fact1617 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact1653 : ¬(LocallyPathConnectedSpace (OnePoint (ℕ))) :=
  propLogic11 _ _ _ fact1651 fact1652 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (OnePoint (ℕ))))
private theorem fact1654 : ¬(LocallyPathConnectedSpace (sp58)) :=
  propLogic40 _ _ fact1653 («conditional_rule.open-extension-locally-path-connected» (X := (OnePoint (ℕ))))
private theorem fact1655 : ¬(IndiscreteTopology (sp58)) :=
  propLogic5 _ _ fact1654 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (sp58)))
private theorem fact1656 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic17 _ _ _ fact1642 fact1655 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp58)))
private theorem fact1657 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic3 _ _ _ fact1650 fact1656 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (sp58)))
private theorem fact1658 : CompactSpace (sp58) :=
  propLogic42 _ («conditional_rule.open-extension-compact» (X := (OnePoint (ℕ))))
private theorem fact1659 : Countable (sp58) :=
  propLogic37 _ _ fact241 («conditional_rule.open-extension-countable» (X := (OnePoint (ℕ))))
private theorem fact1660 : ¬(LocallyConnectedSpace (OnePoint (ℕ))) :=
  propLogic30 _ _ _ fact1644 fact1617 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact1661 : ¬(LocallyConnectedSpace (sp58)) :=
  propLogic40 _ _ fact1660 («conditional_rule.open-extension-locally-connected» (X := (OnePoint (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact1662 : ¬(∃ o : LinearOrder (sp58), @OrderTopology (sp58) _ o.toPreorder) := by
  have h4156 : (∃ o : LinearOrder (sp58), @OrderTopology (sp58) _ o.toPreorder) → (PreconnectedSpace (sp58)) → (LocallyConnectedSpace (sp58)) := by
    clear * - 
    let X : Type _ := sp58
    intro h1 h2
    let : PreconnectedSpace (sp58) := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace (sp58))
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace (sp58))
  have h4151 : ¬(∃ o : LinearOrder (sp58), @OrderTopology (sp58) _ o.toPreorder) := propLogic3 (PreconnectedSpace (sp58)) (∃ o : LinearOrder (sp58), @OrderTopology (sp58) _ o.toPreorder) (LocallyConnectedSpace (sp58)) fact1642 fact1661 h4156
  exact h4151
private theorem fact1663 : ¬(T2Space (sp58)) :=
  propLogic24 _ _ _ _ fact1658 fact1659 fact1662 (fun _ _ _ ↦ «conditional_rule.mazurkiewicz-sierpinski-countable-compact-t2-linearly-orderable» (X := (sp58)))
private theorem fact1664 : TopologyByExample.DSpace (sp58) :=
  propLogic37 _ _ fact213 («conditional_rule.open-extension-d-space» (X := (OnePoint (ℕ))))
private theorem fact1665 : TopologyByExample.WellFilteredSpace (sp58) :=
  propLogic37 _ _ fact1613 («conditional_rule.open-extension-well-filtered» (X := (OnePoint (ℕ))))
private theorem fact1666 : TopologyByExample.SoberSpace (sp58) :=
  propLogic37 _ _ fact1615 («conditional_rule.open-extension-sober» (X := (OnePoint (ℕ))))
private theorem fact1667 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic40 _ _ fact1618 («conditional_rule.open-extension-alexandrov» (X := (OnePoint (ℕ))))
private theorem fact1668 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic40 _ _ fact1620 («conditional_rule.open-extension-scott» (X := (OnePoint (ℕ))))
private theorem fact1669 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic40 _ _ fact1623 («conditional_rule.open-extension-b-space» (X := (OnePoint (ℕ))))
private theorem fact1670 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic40 _ _ fact1622 («conditional_rule.open-extension-c-space» (X := (OnePoint (ℕ))))
private theorem fact1671 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic37 _ _ fact226 («conditional_rule.open-extension-core-compact» (X := (OnePoint (ℕ))))
private theorem fact1672 : LocallyCompactSpace (sp58) :=
  propLogic37 _ _ fact225 («conditional_rule.open-extension-locally-compact» (X := (OnePoint (ℕ))))
private theorem fact1673 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic37 _ _ fact233 («conditional_rule.open-extension-coherent» (X := (OnePoint (ℕ))))
private theorem fact1674 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic40 _ _ fact237 («conditional_rule.open-extension-noetherian» (X := (OnePoint (ℕ))))
private theorem fact1675 : FirstCountableTopology (sp58) :=
  propLogic37 _ _ fact657 («conditional_rule.open-extension-first-countable» (X := (OnePoint (ℕ))))
private theorem fact1676 : SecondCountableTopology (sp58) :=
  propLogic37 _ _ fact659 («conditional_rule.open-extension-second-countable» (X := (OnePoint (ℕ))))
private theorem fact1677 : BaireSpace (sp58) :=
  propLogic37 _ _ fact1638 («conditional_rule.open-extension-baire» (X := (OnePoint (ℕ))))
private theorem fact1678 : T0Space (sp58) :=
  propLogic37 _ _ fact246 («conditional_rule.open-extension-t0» (X := (OnePoint (ℕ))))
private theorem fact1679 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic40 _ _ fact663 («conditional_rule.closed-extension-t-d» (X := (sp49)))
private theorem fact1680 : ¬(T1Space (sp26)) :=
  have h4193 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h4193
  have h4192 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h4193
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h4192
  have h4194 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h4194
  have _h4191 : Nonempty (sp49) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t1» (X := (sp49)))
private theorem fact1681 : ¬(TopologyByExample.KCSpace (sp26)) :=
  have h4199 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h4199
  have h4198 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h4199
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h4198
  have h4200 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h4200
  have _h4197 : Nonempty (sp49) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp49)))
private theorem fact1682 : ¬(T2Space (sp26)) :=
  have h4205 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h4205
  have h4204 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h4205
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h4204
  have h4206 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h4206
  have _h4203 : Nonempty (sp49) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t2» (X := (sp49)))
private theorem fact1683 : TopologyByExample.DSpace (sp26) :=
  propLogic37 _ _ fact667 («conditional_rule.closed-extension-d-space» (X := (sp49)))
private theorem fact1684 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic40 _ _ fact668 («conditional_rule.closed-extension-well-filtered» (X := (sp49)))
private theorem fact1685 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic40 _ _ fact669 («conditional_rule.closed-extension-sober» (X := (sp49)))
private theorem fact1686 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic62 _ _ fact670 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp49)))
private theorem fact1687 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic63 _ _ _ fact671 («conditional_rule.closed-extension-scott» (X := (sp49)))
private theorem fact1688 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic40 _ _ fact672 («conditional_rule.closed-extension-b-space» (X := (sp49)))
private theorem fact1689 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic40 _ _ fact673 («conditional_rule.closed-extension-c-space» (X := (sp49)))
private theorem fact1690 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic37 _ _ fact674 («conditional_rule.closed-extension-core-compact» (X := (sp49)))
private theorem fact1691 : CompactSpace (sp26) :=
  propLogic37 _ _ fact675 («conditional_rule.closed-extension-compact» (X := (sp49)))
private theorem fact1692 : LocallyCompactSpace (sp26) :=
  propLogic37 _ _ fact676 («conditional_rule.closed-extension-locally-compact» (X := (sp49)))
private theorem fact1693 : PrespectralSpace (sp26) :=
  propLogic37 _ _ fact677 («conditional_rule.closed-extension-compact-open-basis» (X := (sp49)))
private theorem fact1694 : TopologyByExample.CoherentSpace (sp26) :=
  propLogic37 _ _ fact679 («conditional_rule.closed-extension-coherent» (X := (sp49)))
private theorem fact1695 : TopologicalSpace.NoetherianSpace (sp26) :=
  propLogic37 _ _ fact678 («conditional_rule.closed-extension-noetherian» (X := (sp49)))
private theorem fact1696 : ¬(ZeroDimensionalSpace (sp26)) :=
  have h4237 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h4237
  have h4236 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h4237
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h4236
  have h4238 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h4238
  have _h4235 : Nonempty (sp49) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp49)))
private theorem fact1697 : ¬(Finite (sp26)) :=
  propLogic40 _ _ fact681 («conditional_rule.closed-extension-finite» (X := (sp49)))
private theorem fact1698 : Countable (sp26) :=
  propLogic37 _ _ fact682 («conditional_rule.closed-extension-countable» (X := (sp49)))
private theorem fact1699 : FirstCountableTopology (sp26) :=
  propLogic37 _ _ fact683 («conditional_rule.closed-extension-first-countable» (X := (sp49)))
private theorem fact1700 : SecondCountableTopology (sp26) :=
  propLogic37 _ _ fact684 («conditional_rule.closed-extension-second-countable» (X := (sp49)))
private theorem fact1701 : BaireSpace (sp26) :=
  propLogic42 _ («conditional_rule.closed-extension-baire» (X := (sp49)))
private theorem fact1702 : T0Space (sp26) :=
  propLogic37 _ _ fact686 («conditional_rule.closed-extension-t0» (X := (sp49)))
private theorem fact1703 : TopologyByExample.TDSpace (sp52) :=
  propLogic37 _ _ Shared01.fact95 («conditional_rule.closed-extension-t-d» (X := (CofiniteTopology ℕ)))
private theorem fact1704 : ¬(T1Space (sp52)) :=
  have h4256 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h4256
  have _h4255 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h4256
    exact (inferInstance))
  propLogic38 _ («conditional_rule.closed-extension-not-t1» (X := (CofiniteTopology ℕ)))
private theorem fact1705 : ¬(TopologyByExample.KCSpace (sp52)) :=
  have h4260 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h4260
  have _h4259 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h4260
    exact (inferInstance))
  propLogic38 _ («conditional_rule.closed-extension-not-kc-space» (X := (CofiniteTopology ℕ)))
private theorem fact1706 : ¬(T2Space (sp52)) :=
  have h4264 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h4264
  have _h4263 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h4264
    exact (inferInstance))
  propLogic38 _ («conditional_rule.closed-extension-not-t2» (X := (CofiniteTopology ℕ)))
private theorem fact1707 : TopologyByExample.DSpace (sp52) :=
  propLogic37 _ _ Shared01.fact69 («conditional_rule.closed-extension-d-space» (X := (CofiniteTopology ℕ)))
private theorem fact1708 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic40 _ _ Shared01.fact70 («conditional_rule.closed-extension-well-filtered» (X := (CofiniteTopology ℕ)))
private theorem fact1709 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic40 _ _ Shared01.fact71 («conditional_rule.closed-extension-sober» (X := (CofiniteTopology ℕ)))
private theorem fact1710 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic62 _ _ Shared01.fact67 («conditional_rule.closed-extension-alexandrov-reflection» (X := (CofiniteTopology ℕ)))
private theorem fact1711 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic63 _ _ _ Shared01.fact96 («conditional_rule.closed-extension-scott» (X := (CofiniteTopology ℕ)))
private theorem fact1712 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic40 _ _ Shared01.fact73 («conditional_rule.closed-extension-b-space» (X := (CofiniteTopology ℕ)))
private theorem fact1713 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic40 _ _ Shared01.fact72 («conditional_rule.closed-extension-c-space» (X := (CofiniteTopology ℕ)))
private theorem fact1714 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic37 _ _ Shared01.fact89 («conditional_rule.closed-extension-core-compact» (X := (CofiniteTopology ℕ)))
private theorem fact1715 : CompactSpace (sp52) :=
  propLogic37 _ _ Shared01.fact81 («conditional_rule.closed-extension-compact» (X := (CofiniteTopology ℕ)))
private theorem fact1716 : LocallyCompactSpace (sp52) :=
  propLogic37 _ _ Shared01.fact88 («conditional_rule.closed-extension-locally-compact» (X := (CofiniteTopology ℕ)))
private theorem fact1717 : PrespectralSpace (sp52) :=
  propLogic37 _ _ Shared01.fact82 («conditional_rule.closed-extension-compact-open-basis» (X := (CofiniteTopology ℕ)))
private theorem fact1718 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic37 _ _ Shared01.fact80 («conditional_rule.closed-extension-coherent» (X := (CofiniteTopology ℕ)))
private theorem fact1719 : TopologicalSpace.NoetherianSpace (sp52) :=
  propLogic37 _ _ Shared01.fact79 («conditional_rule.closed-extension-noetherian» (X := (CofiniteTopology ℕ)))
private theorem fact1720 : ¬(ZeroDimensionalSpace (sp52)) :=
  have h4294 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h4294
  have _h4293 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h4294
    exact (inferInstance))
  propLogic38 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (CofiniteTopology ℕ)))
private theorem fact1721 : ¬(Finite (sp52)) :=
  propLogic40 _ _ Shared01.fact91 («conditional_rule.closed-extension-finite» (X := (CofiniteTopology ℕ)))
private theorem fact1722 : Countable (sp52) :=
  propLogic37 _ _ Shared01.fact74 («conditional_rule.closed-extension-countable» (X := (CofiniteTopology ℕ)))
private theorem fact1723 : FirstCountableTopology (sp52) :=
  propLogic37 _ _ Shared01.fact93 («conditional_rule.closed-extension-first-countable» (X := (CofiniteTopology ℕ)))
private theorem fact1724 : SecondCountableTopology (sp52) :=
  propLogic37 _ _ Shared01.fact92 («conditional_rule.closed-extension-second-countable» (X := (CofiniteTopology ℕ)))
private theorem fact1725 : BaireSpace (sp52) :=
  propLogic42 _ («conditional_rule.closed-extension-baire» (X := (CofiniteTopology ℕ)))
private theorem fact1726 : T0Space (sp52) :=
  propLogic37 _ _ Shared01.fact90 («conditional_rule.closed-extension-t0» (X := (CofiniteTopology ℕ)))
private theorem fact1727 : TopologyByExample.TDSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic54 _ _ _ Shared02.fact75 fact208 («conditional_rule.sum-t-d» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1728 : T1Space ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic54 _ _ _ Shared02.fact67 fact207 («conditional_rule.sum-t1» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1729 : TopologyByExample.KCSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic54 _ _ _ fact196 fact235 («conditional_rule.sum-kc-space» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1730 : T2Space ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic54 _ _ _ Shared02.fact66 fact1651 («conditional_rule.sum-t2» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1731 : TopologyByExample.DSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic54 _ _ _ Shared02.fact68 fact213 («conditional_rule.sum-d-space» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1732 : TopologyByExample.WellFilteredSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic54 _ _ _ fact1598 fact1613 («conditional_rule.sum-well-filtered» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1733 : TopologyByExample.SoberSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic54 _ _ _ Shared02.fact73 fact1615 («conditional_rule.sum-sober» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1734 : ¬(AlexandrovDiscrete ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic41 _ _ _ fact1618 («conditional_rule.sum-alexandrov» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1735 : ¬(TopologyByExample.ScottTopologySpace ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic41 _ _ _ fact1620 («conditional_rule.sum-scott» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1736 : ¬(TopologyByExample.BSpace ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic41 _ _ _ fact1623 («conditional_rule.sum-b-space» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1737 : ¬(TopologyByExample.CSpace ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic41 _ _ _ fact1622 («conditional_rule.sum-c-space» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1738 : TopologyByExample.CoreCompactSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic54 _ _ _ Shared02.fact63 fact226 («conditional_rule.sum-core-compact» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1739 : ¬(CompactSpace ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic43 _ _ _ Shared02.fact59 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1740 : LocallyCompactSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic54 _ _ _ Shared02.fact61 fact225 («conditional_rule.sum-locally-compact» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1741 : PrespectralSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic54 _ _ _ Shared02.fact62 fact231 («conditional_rule.sum-compact-open-basis» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1742 : TopologyByExample.CoherentSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic54 _ _ _ fact197 fact233 («conditional_rule.sum-coherent» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1743 : ¬(TopologicalSpace.NoetherianSpace ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic43 _ _ _ fact166 («conditional_rule.sum-noetherian» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1744 : ZeroDimensionalSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic54 _ _ _ Shared02.fact54 fact230 («conditional_rule.sum-zero-dimensional» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1745 : ¬(Finite ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic43 _ _ _ Shared02.fact58 («conditional_rule.sum-finite» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1746 : Countable ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic54 _ _ _ Shared02.fact64 fact241 («conditional_rule.sum-countable» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1747 : FirstCountableTopology ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic54 _ _ _ Shared02.fact69 fact657 («conditional_rule.sum-first-countable» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1748 : SecondCountableTopology ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic54 _ _ _ Shared02.fact72 fact659 («conditional_rule.sum-second-countable» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1749 : BaireSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic54 _ _ _ Shared02.fact57 fact1638 («conditional_rule.sum-baire» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1750 : T0Space ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic54 _ _ _ Shared02.fact74 fact246 («conditional_rule.sum-t0» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1751 : TopologyByExample.BSpace ℕ :=
  propLogic0 _ _ Shared02.fact55 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (ℕ)))
private theorem fact1752 : TopologyByExample.CSpace ℕ :=
  propLogic0 _ _ fact1751 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (ℕ)))
private theorem fact1753 : TopologyByExample.ScottTopologySpace ℕ :=
  propLogic16 _ _ _ fact1752 Shared02.fact68 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (ℕ)))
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
theorem witness492 : (TopologyByExample.TDSpace (CofiniteTopology ℕ)) ∧ (T1Space (CofiniteTopology ℕ)) ∧ (¬(TopologyByExample.KCSpace (CofiniteTopology ℕ))) ∧ (¬(T2Space (CofiniteTopology ℕ))) ∧ (TopologyByExample.DSpace (CofiniteTopology ℕ)) ∧ (¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.SoberSpace (CofiniteTopology ℕ))) ∧ (¬(AlexandrovDiscrete (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.ScottTopologySpace (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.BSpace (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.CSpace (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoreCompactSpace (CofiniteTopology ℕ)) ∧ (CompactSpace (CofiniteTopology ℕ)) ∧ (LocallyCompactSpace (CofiniteTopology ℕ)) ∧ (PrespectralSpace (CofiniteTopology ℕ)) ∧ (TopologyByExample.CoherentSpace (CofiniteTopology ℕ)) ∧ (TopologicalSpace.NoetherianSpace (CofiniteTopology ℕ)) ∧ (¬(ZeroDimensionalSpace (CofiniteTopology ℕ))) ∧ (¬(Finite (CofiniteTopology ℕ))) ∧ (Countable (CofiniteTopology ℕ)) ∧ (FirstCountableTopology (CofiniteTopology ℕ)) ∧ (SecondCountableTopology (CofiniteTopology ℕ)) ∧ (¬(BaireSpace (CofiniteTopology ℕ))) := ⟨Shared01.fact95, Shared01.fact68, Shared01.fact94, Shared01.fact98, Shared01.fact69, Shared01.fact70, Shared01.fact71, Shared01.fact67, Shared01.fact96, Shared01.fact73, Shared01.fact72, Shared01.fact89, Shared01.fact81, Shared01.fact88, Shared01.fact82, Shared01.fact80, Shared01.fact79, Shared01.fact101, Shared01.fact91, Shared01.fact74, Shared01.fact93, Shared01.fact92, Shared01.fact77⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises492 : Core.studyRow (CofiniteTopology ℕ) = (fun i ↦ (3799059 : Nat).testBit i.val) :=
  Core.mk_realises 3799059 (dec_true Shared01.fact95) (dec_true Shared01.fact68) (dec_false Shared01.fact94) (dec_false Shared01.fact98) (dec_true Shared01.fact69) (dec_false Shared01.fact70) (dec_false Shared01.fact71) (dec_false Shared01.fact67) (dec_false Shared01.fact96) (dec_false Shared01.fact73) (dec_false Shared01.fact72) (dec_true Shared01.fact89) (dec_true Shared01.fact81) (dec_true Shared01.fact88) (dec_true Shared01.fact82) (dec_true Shared01.fact80) (dec_true Shared01.fact79) (dec_false Shared01.fact101) (dec_false Shared01.fact91) (dec_true Shared01.fact74) (dec_true Shared01.fact93) (dec_true Shared01.fact92) (dec_false Shared01.fact77)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow492 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3799059 : Nat).testBit i.val) :=
  ⟨(CofiniteTopology ℕ), inferInstance, Shared01.fact90, realises492⟩
-- 00001100000000000000001: sum(cocountable-reals, product(telophase, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness504 : (¬(TopologyByExample.TDSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) := ⟨fact712, fact714, fact716, fact719, fact723, fact729, fact730, fact736, fact739, fact742, fact743, fact746, fact750, fact752, fact754, fact756, fact760, fact763, fact764, fact765, fact768, fact769, fact772⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises504 : Core.studyRow ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4194352 : Nat).testBit i.val) :=
  Core.mk_realises 4194352 (dec_false fact712) (dec_false fact714) (dec_false fact716) (dec_false fact719) (dec_true fact723) (dec_true fact729) (dec_false fact730) (dec_false fact736) (dec_false fact739) (dec_false fact742) (dec_false fact743) (dec_false fact746) (dec_false fact750) (dec_false fact752) (dec_false fact754) (dec_false fact756) (dec_false fact760) (dec_false fact763) (dec_false fact764) (dec_false fact765) (dec_false fact768) (dec_false fact769) (dec_true fact772)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow504 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194352 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))), inferInstance, fact774, realises504⟩
-- 10001100000000000000001: closed-extension(sum(telophase, cocountable-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness505 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) := ⟨fact776, fact777, fact778, fact779, fact781, fact783, fact785, fact787, fact789, fact791, fact793, fact795, fact797, fact799, fact801, fact803, fact805, fact806, fact808, fact810, fact812, fact814, fact815⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises505 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))) = (fun i ↦ (4194353 : Nat).testBit i.val) :=
  Core.mk_realises 4194353 (dec_true fact776) (dec_false fact777) (dec_false fact778) (dec_false fact779) (dec_true fact781) (dec_true fact783) (dec_false fact785) (dec_false fact787) (dec_false fact789) (dec_false fact791) (dec_false fact793) (dec_false fact795) (dec_false fact797) (dec_false fact799) (dec_false fact801) (dec_false fact803) (dec_false fact805) (dec_false fact806) (dec_false fact808) (dec_false fact810) (dec_false fact812) (dec_false fact814) (dec_true fact815)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow505 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194353 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))), inferInstance, fact817, realises505⟩
-- 11001100000000000000001: sum(telophase, cocountable-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness506 : (TopologyByExample.TDSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (T1Space ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))) := ⟨fact775, fact818, fact819, fact820, fact780, fact782, fact784, fact786, fact788, fact790, fact792, fact794, fact796, fact798, fact800, fact802, fact804, fact821, fact807, fact809, fact811, fact813, fact822⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises506 : Core.studyRow ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)) = (fun i ↦ (4194355 : Nat).testBit i.val) :=
  Core.mk_realises 4194355 (dec_true fact775) (dec_true fact818) (dec_false fact819) (dec_false fact820) (dec_true fact780) (dec_true fact782) (dec_false fact784) (dec_false fact786) (dec_false fact788) (dec_false fact790) (dec_false fact792) (dec_false fact794) (dec_false fact796) (dec_false fact798) (dec_false fact800) (dec_false fact802) (dec_false fact804) (dec_false fact821) (dec_false fact807) (dec_false fact809) (dec_false fact811) (dec_false fact813) (dec_true fact822)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow506 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194355 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)), inferInstance, fact816, realises506⟩
-- 00001100000010000000001: open-extension(sum(cocountable-reals, product(telophase, spec-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness518 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) := ⟨fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises518 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) = (fun i ↦ (4198448 : Nat).testBit i.val) :=
  Core.mk_realises 4198448 (dec_false fact823) (dec_false fact824) (dec_false fact825) (dec_false fact826) (dec_true fact827) (dec_true fact828) (dec_false fact829) (dec_false fact830) (dec_false fact831) (dec_false fact832) (dec_false fact833) (dec_false fact834) (dec_true fact835) (dec_false fact836) (dec_false fact837) (dec_false fact838) (dec_false fact839) (dec_false fact840) (dec_false fact841) (dec_false fact842) (dec_false fact843) (dec_false fact844) (dec_true fact845)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow518 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198448 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))), inferInstance, fact846, realises518⟩
-- 10001100000010000000001: open-extension(sum(telophase, cocountable-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness519 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) := ⟨fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856, fact857, fact858, fact859, fact860, fact861, fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises519 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))) = (fun i ↦ (4198449 : Nat).testBit i.val) :=
  Core.mk_realises 4198449 (dec_true fact847) (dec_false fact848) (dec_false fact849) (dec_false fact850) (dec_true fact851) (dec_true fact852) (dec_false fact853) (dec_false fact854) (dec_false fact855) (dec_false fact856) (dec_false fact857) (dec_false fact858) (dec_true fact859) (dec_false fact860) (dec_false fact861) (dec_false fact862) (dec_false fact863) (dec_false fact864) (dec_false fact865) (dec_false fact866) (dec_false fact867) (dec_false fact868) (dec_true fact869)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow519 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198449 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))), inferInstance, fact870, realises519⟩
-- 10000000000111000000001: closed-extension(sum(telophase, product(cofinite-reals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness540 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises540 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4208641 : Nat).testBit i.val) :=
  Core.mk_realises 4208641 (dec_true fact871) (dec_false fact872) (dec_false fact873) (dec_false fact874) (dec_false fact875) (dec_false fact876) (dec_false fact877) (dec_false fact878) (dec_false fact879) (dec_false fact880) (dec_false fact881) (dec_true fact882) (dec_true fact883) (dec_true fact884) (dec_false fact885) (dec_false fact886) (dec_false fact887) (dec_false fact888) (dec_false fact889) (dec_false fact890) (dec_false fact891) (dec_false fact892) (dec_true fact893)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow540 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208641 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact894, realises540⟩
-- 00001000000111000000001: sum(telophase, product(cofinite-reals, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness541 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) := ⟨fact896, fact898, fact900, fact902, fact904, fact906, fact908, fact910, fact912, fact914, fact916, fact918, fact920, fact922, fact923, fact924, fact925, fact927, fact929, fact931, fact933, fact935, fact937⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises541 : Core.studyRow ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4208656 : Nat).testBit i.val) :=
  Core.mk_realises 4208656 (dec_false fact896) (dec_false fact898) (dec_false fact900) (dec_false fact902) (dec_true fact904) (dec_false fact906) (dec_false fact908) (dec_false fact910) (dec_false fact912) (dec_false fact914) (dec_false fact916) (dec_true fact918) (dec_true fact920) (dec_true fact922) (dec_false fact923) (dec_false fact924) (dec_false fact925) (dec_false fact927) (dec_false fact929) (dec_false fact931) (dec_false fact933) (dec_false fact935) (dec_true fact937)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow541 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208656 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))), inferInstance, fact939, realises541⟩
-- 00001000000111100000001: sum(spec-reals, product(cofinite-reals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness567 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact940, fact941, fact943, fact945, fact947, fact949, fact951, fact953, fact955, fact957, fact959, fact961, fact963, fact965, fact967, fact969, fact971, fact973, fact975, fact977, fact979, fact981, fact983⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises567 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4225040 : Nat).testBit i.val) :=
  Core.mk_realises 4225040 (dec_false fact940) (dec_false fact941) (dec_false fact943) (dec_false fact945) (dec_true fact947) (dec_false fact949) (dec_false fact951) (dec_false fact953) (dec_false fact955) (dec_false fact957) (dec_false fact959) (dec_true fact961) (dec_true fact963) (dec_true fact965) (dec_true fact967) (dec_false fact969) (dec_false fact971) (dec_false fact973) (dec_false fact975) (dec_false fact977) (dec_false fact979) (dec_false fact981) (dec_true fact983)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow567 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225040 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact985, realises567⟩
-- 10001000000111100000001: product(cofinite-reals, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness568 : (TopologyByExample.TDSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact986, fact987, fact988, fact989, fact990, fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises568 : Core.studyRow ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4225041 : Nat).testBit i.val) :=
  Core.mk_realises 4225041 (dec_true fact986) (dec_false fact987) (dec_false fact988) (dec_false fact989) (dec_true fact990) (dec_false fact991) (dec_false fact992) (dec_false fact993) (dec_false fact994) (dec_false fact995) (dec_false fact996) (dec_true fact997) (dec_true fact998) (dec_true fact999) (dec_true fact1000) (dec_false fact1001) (dec_false fact1002) (dec_false fact1003) (dec_false fact1004) (dec_false fact1005) (dec_false fact1006) (dec_false fact1007) (dec_true fact1008)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow568 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225041 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1009, realises568⟩
-- 11001000000111100000001: product(cofinite-reals, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness569 : (TopologyByExample.TDSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1010, fact1011, fact942, fact944, fact946, fact948, fact950, fact952, fact954, fact956, fact958, fact960, fact962, fact964, fact966, fact968, fact970, fact972, fact974, fact976, fact978, fact980, fact982⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises569 : Core.studyRow ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (4225043 : Nat).testBit i.val) :=
  Core.mk_realises 4225043 (dec_true fact1010) (dec_true fact1011) (dec_false fact942) (dec_false fact944) (dec_true fact946) (dec_false fact948) (dec_false fact950) (dec_false fact952) (dec_false fact954) (dec_false fact956) (dec_false fact958) (dec_true fact960) (dec_true fact962) (dec_true fact964) (dec_true fact966) (dec_false fact968) (dec_false fact970) (dec_false fact972) (dec_false fact974) (dec_false fact976) (dec_false fact978) (dec_false fact980) (dec_true fact982)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow569 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225043 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact984, realises569⟩
-- 00001100000000010000001: sum(spec-reals, cocountable-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness583 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))) := ⟨fact1012, fact1013, fact1014, fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises583 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)) = (fun i ↦ (4227120 : Nat).testBit i.val) :=
  Core.mk_realises 4227120 (dec_false fact1012) (dec_false fact1013) (dec_false fact1014) (dec_false fact1015) (dec_true fact1016) (dec_true fact1017) (dec_false fact1018) (dec_false fact1019) (dec_false fact1020) (dec_false fact1021) (dec_false fact1022) (dec_false fact1023) (dec_false fact1024) (dec_false fact1025) (dec_false fact1026) (dec_true fact1028) (dec_false fact1029) (dec_false fact1030) (dec_false fact1031) (dec_false fact1032) (dec_false fact1033) (dec_false fact1034) (dec_true fact1035)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow583 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227120 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)), inferInstance, fact1036, realises583⟩
-- 10001100000000010000001: closed-extension(cocountable-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness584 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ))) := ⟨fact1037, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises584 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)) = (fun i ↦ (4227121 : Nat).testBit i.val) :=
  Core.mk_realises 4227121 (dec_true fact1037) (dec_false fact1038) (dec_false fact1039) (dec_false fact1040) (dec_true fact1041) (dec_true fact1042) (dec_false fact1043) (dec_false fact1044) (dec_false fact1045) (dec_false fact1046) (dec_false fact1047) (dec_false fact1048) (dec_false fact1049) (dec_false fact1050) (dec_false fact1051) (dec_true fact1052) (dec_false fact1053) (dec_false fact1054) (dec_false fact1055) (dec_false fact1056) (dec_false fact1057) (dec_false fact1058) (dec_true fact1059)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow584 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227121 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)), inferInstance, fact1060, realises584⟩
-- 11001100000000010000001: sum(opc-arens-fort, cocountable-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness585 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Countable ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ))) := ⟨fact1063, fact1064, fact1066, fact1067, fact1069, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1082, fact1083, fact1084, fact1085, fact1086, fact1087, fact1088, fact1091⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises585 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)) = (fun i ↦ (4227123 : Nat).testBit i.val) :=
  Core.mk_realises 4227123 (dec_true fact1063) (dec_true fact1064) (dec_false fact1066) (dec_false fact1067) (dec_true fact1069) (dec_true fact1071) (dec_false fact1072) (dec_false fact1073) (dec_false fact1074) (dec_false fact1075) (dec_false fact1076) (dec_false fact1077) (dec_false fact1078) (dec_false fact1079) (dec_false fact1080) (dec_true fact1082) (dec_false fact1083) (dec_false fact1084) (dec_false fact1085) (dec_false fact1086) (dec_false fact1087) (dec_false fact1088) (dec_true fact1091)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow585 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227123 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)), inferInstance, fact1093, realises585⟩
-- 11101100000000010000001: cocountable-reals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness586 : (TopologyByExample.TDSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (T1Space (TopologyByExample.CocountableTopology ℝ)) ∧ (TopologyByExample.KCSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (¬(T2Space (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.DSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(CompactSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(LocallyCompactSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(PrespectralSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(Finite (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(Countable (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(FirstCountableTopology (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(SecondCountableTopology (TopologyByExample.CocountableTopology ℝ))) ∧ (BaireSpace (TopologyByExample.CocountableTopology ℝ)) := ⟨fact737, fact720, fact725, fact718, fact721, fact726, fact717, fact735, fact738, fact741, fact740, fact745, fact749, fact751, fact753, fact1027, fact759, fact762, fact758, fact747, fact767, fact757, fact770⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises586 : Core.studyRow (TopologyByExample.CocountableTopology ℝ) = (fun i ↦ (4227127 : Nat).testBit i.val) :=
  Core.mk_realises 4227127 (dec_true fact737) (dec_true fact720) (dec_true fact725) (dec_false fact718) (dec_true fact721) (dec_true fact726) (dec_false fact717) (dec_false fact735) (dec_false fact738) (dec_false fact741) (dec_false fact740) (dec_false fact745) (dec_false fact749) (dec_false fact751) (dec_false fact753) (dec_true fact1027) (dec_false fact759) (dec_false fact762) (dec_false fact758) (dec_false fact747) (dec_false fact767) (dec_false fact757) (dec_true fact770)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow586 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227127 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CocountableTopology ℝ), inferInstance, fact744, realises586⟩
-- 00001100000010010000001: open-extension(sum(spec-reals, cocountable-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness600 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) := ⟨fact1094, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises600 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))) = (fun i ↦ (4231216 : Nat).testBit i.val) :=
  Core.mk_realises 4231216 (dec_false fact1094) (dec_false fact1095) (dec_false fact1096) (dec_false fact1097) (dec_true fact1098) (dec_true fact1099) (dec_false fact1100) (dec_false fact1101) (dec_false fact1102) (dec_false fact1103) (dec_false fact1104) (dec_false fact1105) (dec_true fact1106) (dec_false fact1107) (dec_false fact1108) (dec_true fact1109) (dec_false fact1110) (dec_false fact1111) (dec_false fact1112) (dec_false fact1113) (dec_false fact1114) (dec_false fact1115) (dec_true fact1116)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow600 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231216 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))), inferInstance, fact1117, realises600⟩
-- 10001100000010010000001: open-extension(cocountable-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness601 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) := ⟨fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises601 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)) = (fun i ↦ (4231217 : Nat).testBit i.val) :=
  Core.mk_realises 4231217 (dec_true fact1118) (dec_false fact1119) (dec_false fact1120) (dec_false fact1121) (dec_true fact1122) (dec_true fact1123) (dec_false fact1124) (dec_false fact1125) (dec_false fact1126) (dec_false fact1127) (dec_false fact1128) (dec_false fact1129) (dec_true fact1130) (dec_false fact1131) (dec_false fact1132) (dec_true fact1133) (dec_false fact1134) (dec_false fact1135) (dec_false fact1136) (dec_false fact1137) (dec_false fact1138) (dec_false fact1139) (dec_true fact1140)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow601 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231217 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)), inferInstance, fact1141, realises601⟩
-- 10000000000111110000001: closed-extension(sum(either-or, product(cofinite-reals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness648 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises648 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4257793 : Nat).testBit i.val) :=
  Core.mk_realises 4257793 (dec_true fact1142) (dec_false fact1143) (dec_false fact1144) (dec_false fact1145) (dec_false fact1146) (dec_false fact1147) (dec_false fact1148) (dec_false fact1149) (dec_false fact1150) (dec_false fact1151) (dec_false fact1152) (dec_true fact1153) (dec_true fact1154) (dec_true fact1155) (dec_true fact1156) (dec_true fact1157) (dec_false fact1158) (dec_false fact1159) (dec_false fact1160) (dec_false fact1161) (dec_false fact1162) (dec_false fact1163) (dec_true fact1164)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow648 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4257793 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1165, realises648⟩
-- 00001000000111110000001: sum(either-or, product(cofinite-reals, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness649 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) := ⟨fact1166, fact1167, fact1168, fact1169, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1182, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1193⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises649 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4257808 : Nat).testBit i.val) :=
  Core.mk_realises 4257808 (dec_false fact1166) (dec_false fact1167) (dec_false fact1168) (dec_false fact1169) (dec_true fact1171) (dec_false fact1172) (dec_false fact1173) (dec_false fact1174) (dec_false fact1175) (dec_false fact1176) (dec_false fact1177) (dec_true fact1178) (dec_true fact1179) (dec_true fact1180) (dec_true fact1182) (dec_true fact1185) (dec_false fact1186) (dec_false fact1187) (dec_false fact1188) (dec_false fact1189) (dec_false fact1190) (dec_false fact1191) (dec_true fact1193)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow649 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4257808 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))), inferInstance, fact1194, realises649⟩
-- 10001000000111110000001: sum(either-or, cofinite-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness650 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) := ⟨fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises650 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)) = (fun i ↦ (4257809 : Nat).testBit i.val) :=
  Core.mk_realises 4257809 (dec_true fact1195) (dec_false fact1196) (dec_false fact1197) (dec_false fact1198) (dec_true fact1199) (dec_false fact1200) (dec_false fact1201) (dec_false fact1202) (dec_false fact1203) (dec_false fact1204) (dec_false fact1205) (dec_true fact1206) (dec_true fact1207) (dec_true fact1208) (dec_true fact1209) (dec_true fact1210) (dec_false fact1211) (dec_false fact1212) (dec_false fact1213) (dec_false fact1214) (dec_false fact1215) (dec_false fact1216) (dec_true fact1217)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow650 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4257809 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)), inferInstance, fact1218, realises650⟩
-- 10000000000111111000001: closed-extension(product(cofinite-reals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness660 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) := ⟨fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises660 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (4323329 : Nat).testBit i.val) :=
  Core.mk_realises 4323329 (dec_true fact1219) (dec_false fact1220) (dec_false fact1221) (dec_false fact1222) (dec_false fact1223) (dec_false fact1224) (dec_false fact1225) (dec_false fact1226) (dec_false fact1227) (dec_false fact1228) (dec_false fact1229) (dec_true fact1230) (dec_true fact1231) (dec_true fact1232) (dec_true fact1233) (dec_true fact1234) (dec_true fact1235) (dec_false fact1236) (dec_false fact1237) (dec_false fact1238) (dec_false fact1239) (dec_false fact1240) (dec_true fact1241)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow660 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4323329 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact1242, realises660⟩
-- 00001000000111111000001: product(cofinite-reals, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness661 : (¬(TopologyByExample.TDSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ∧ (TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) := ⟨fact895, fact897, fact899, fact901, fact903, fact905, fact907, fact909, fact911, fact913, fact915, fact917, fact919, fact921, fact1181, fact1184, fact1183, fact926, fact928, fact930, fact932, fact934, fact936⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises661 : Core.studyRow ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4323344 : Nat).testBit i.val) :=
  Core.mk_realises 4323344 (dec_false fact895) (dec_false fact897) (dec_false fact899) (dec_false fact901) (dec_true fact903) (dec_false fact905) (dec_false fact907) (dec_false fact909) (dec_false fact911) (dec_false fact913) (dec_false fact915) (dec_true fact917) (dec_true fact919) (dec_true fact921) (dec_true fact1181) (dec_true fact1184) (dec_true fact1183) (dec_false fact926) (dec_false fact928) (dec_false fact930) (dec_false fact932) (dec_false fact934) (dec_true fact936)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow661 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4323344 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)), inferInstance, fact938, realises661⟩
-- 10001000000111111000001: open-extension(cofinite-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness662 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) ∧ (CompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) := ⟨fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises662 : Core.studyRow (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) = (fun i ↦ (4323345 : Nat).testBit i.val) :=
  Core.mk_realises 4323345 (dec_true fact1243) (dec_false fact1244) (dec_false fact1245) (dec_false fact1246) (dec_true fact1247) (dec_false fact1248) (dec_false fact1249) (dec_false fact1250) (dec_false fact1251) (dec_false fact1252) (dec_false fact1253) (dec_true fact1254) (dec_true fact1255) (dec_true fact1256) (dec_true fact1257) (dec_true fact1258) (dec_true fact1259) (dec_false fact1260) (dec_false fact1261) (dec_false fact1262) (dec_false fact1263) (dec_false fact1264) (dec_true fact1265)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow662 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4323345 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (CofiniteTopology ℝ)), inferInstance, fact1266, realises662⟩
-- 11001000000111111000001: cofinite-reals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness663 : (TopologyByExample.TDSpace (CofiniteTopology ℝ)) ∧ (T1Space (CofiniteTopology ℝ)) ∧ (¬(TopologyByExample.KCSpace (CofiniteTopology ℝ))) ∧ (¬(T2Space (CofiniteTopology ℝ))) ∧ (TopologyByExample.DSpace (CofiniteTopology ℝ)) ∧ (¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.SoberSpace (CofiniteTopology ℝ))) ∧ (¬(AlexandrovDiscrete (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.ScottTopologySpace (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.BSpace (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.CSpace (CofiniteTopology ℝ))) ∧ (TopologyByExample.CoreCompactSpace (CofiniteTopology ℝ)) ∧ (CompactSpace (CofiniteTopology ℝ)) ∧ (LocallyCompactSpace (CofiniteTopology ℝ)) ∧ (PrespectralSpace (CofiniteTopology ℝ)) ∧ (TopologyByExample.CoherentSpace (CofiniteTopology ℝ)) ∧ (TopologicalSpace.NoetherianSpace (CofiniteTopology ℝ)) ∧ (¬(ZeroDimensionalSpace (CofiniteTopology ℝ))) ∧ (¬(Finite (CofiniteTopology ℝ))) ∧ (¬(Countable (CofiniteTopology ℝ))) ∧ (¬(FirstCountableTopology (CofiniteTopology ℝ))) ∧ (¬(SecondCountableTopology (CofiniteTopology ℝ))) ∧ (BaireSpace (CofiniteTopology ℝ)) := ⟨Shared02.fact46, Shared02.fact27, Shared02.fact45, Shared02.fact49, Shared02.fact28, Shared02.fact29, Shared02.fact30, Shared02.fact26, Shared02.fact47, Shared02.fact32, Shared02.fact31, Shared02.fact39, Shared02.fact36, Shared02.fact38, Shared02.fact37, Shared02.fact35, Shared02.fact34, Shared02.fact51, Shared02.fact44, Shared02.fact42, Shared02.fact25, Shared02.fact43, Shared02.fact33⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises663 : Core.studyRow (CofiniteTopology ℝ) = (fun i ↦ (4323347 : Nat).testBit i.val) :=
  Core.mk_realises 4323347 (dec_true Shared02.fact46) (dec_true Shared02.fact27) (dec_false Shared02.fact45) (dec_false Shared02.fact49) (dec_true Shared02.fact28) (dec_false Shared02.fact29) (dec_false Shared02.fact30) (dec_false Shared02.fact26) (dec_false Shared02.fact47) (dec_false Shared02.fact32) (dec_false Shared02.fact31) (dec_true Shared02.fact39) (dec_true Shared02.fact36) (dec_true Shared02.fact38) (dec_true Shared02.fact37) (dec_true Shared02.fact35) (dec_true Shared02.fact34) (dec_false Shared02.fact51) (dec_false Shared02.fact44) (dec_false Shared02.fact42) (dec_false Shared02.fact25) (dec_false Shared02.fact43) (dec_true Shared02.fact33)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow663 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4323347 : Nat).testBit i.val) :=
  ⟨(CofiniteTopology ℝ), inferInstance, Shared02.fact48, realises663⟩
-- 00000000011101100000101: sum(product(poset-two-zeros, discrete-reals), product(closed-ray-omega-one, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness789 : (¬(TopologyByExample.TDSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.BSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1268, fact1270, fact1272, fact1274, fact1276, fact1278, fact1280, fact1282, fact1284, fact1286, fact1288, fact1290, fact1291, fact1293, fact1295, fact1296, fact1297, fact1299, fact1301, fact1303, fact1305, fact1307, fact1310⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises789 : Core.studyRow (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5271040 : Nat).testBit i.val) :=
  Core.mk_realises 5271040 (dec_false fact1268) (dec_false fact1270) (dec_false fact1272) (dec_false fact1274) (dec_false fact1276) (dec_false fact1278) (dec_false fact1280) (dec_false fact1282) (dec_false fact1284) (dec_true fact1286) (dec_true fact1288) (dec_true fact1290) (dec_false fact1291) (dec_true fact1293) (dec_true fact1295) (dec_false fact1296) (dec_false fact1297) (dec_false fact1299) (dec_false fact1301) (dec_false fact1303) (dec_true fact1305) (dec_false fact1307) (dec_true fact1310)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow789 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5271040 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1312, realises789⟩
-- 10000001011101100000101: sum(discrete-reals, product(closed-ray-omega-one, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness790 : (TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1314, fact1316, fact1318, fact1320, fact1322, fact1324, fact1326, fact1328, fact1330, fact1332, fact1334, fact1336, fact1337, fact1339, fact1341, fact1343, fact1344, fact1346, fact1347, fact1348, fact1350, fact1351, fact1353⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises790 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (5271169 : Nat).testBit i.val) :=
  Core.mk_realises 5271169 (dec_true fact1314) (dec_false fact1316) (dec_false fact1318) (dec_false fact1320) (dec_false fact1322) (dec_false fact1324) (dec_false fact1326) (dec_true fact1328) (dec_false fact1330) (dec_true fact1332) (dec_true fact1334) (dec_true fact1336) (dec_false fact1337) (dec_true fact1339) (dec_true fact1341) (dec_false fact1343) (dec_false fact1344) (dec_false fact1346) (dec_false fact1347) (dec_false fact1348) (dec_true fact1350) (dec_false fact1351) (dec_true fact1353)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow790 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5271169 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1355, realises790⟩
-- 00000000111101100000101: sum(nat-top-scott, sum(nat-two-tops-alexandrov, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness791 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) := ⟨fact1356, fact1357, fact1358, fact1359, fact1361, fact1363, fact1365, fact1366, fact1370, fact1372, fact1374, fact1376, fact1378, fact1380, fact1382, fact1384, fact1386, fact1387, fact1388, fact1391, fact1393, fact1396, fact1398⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises791 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (5271296 : Nat).testBit i.val) :=
  Core.mk_realises 5271296 (dec_false fact1356) (dec_false fact1357) (dec_false fact1358) (dec_false fact1359) (dec_false fact1361) (dec_false fact1363) (dec_false fact1365) (dec_false fact1366) (dec_true fact1370) (dec_true fact1372) (dec_true fact1374) (dec_true fact1376) (dec_false fact1378) (dec_true fact1380) (dec_true fact1382) (dec_false fact1384) (dec_false fact1386) (dec_false fact1387) (dec_false fact1388) (dec_false fact1391) (dec_true fact1393) (dec_false fact1396) (dec_true fact1398)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow791 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5271296 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact1400, realises791⟩
-- 10000001111101100000101: sum(nat-two-tops-alexandrov, product(poset-two-zeros, discrete-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness793 : (TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) := ⟨fact1401, fact1402, fact1403, fact1404, fact1360, fact1362, fact1364, fact1405, fact1369, fact1371, fact1373, fact1375, fact1377, fact1379, fact1381, fact1383, fact1385, fact1406, fact1407, fact1390, fact1392, fact1395, fact1397⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises793 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) = (fun i ↦ (5271425 : Nat).testBit i.val) :=
  Core.mk_realises 5271425 (dec_true fact1401) (dec_false fact1402) (dec_false fact1403) (dec_false fact1404) (dec_false fact1360) (dec_false fact1362) (dec_false fact1364) (dec_true fact1405) (dec_true fact1369) (dec_true fact1371) (dec_true fact1373) (dec_true fact1375) (dec_false fact1377) (dec_true fact1379) (dec_true fact1381) (dec_false fact1383) (dec_false fact1385) (dec_false fact1406) (dec_false fact1407) (dec_false fact1390) (dec_true fact1392) (dec_false fact1395) (dec_true fact1397)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow793 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5271425 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))), inferInstance, fact1399, realises793⟩
-- 10001111111101100000101: product(poset-two-zeros, discrete-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness794 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (¬(CompactSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) := ⟨fact313, fact1408, fact1409, fact1410, fact1367, fact1412, fact1411, fact322, fact1368, fact265, fact269, fact273, fact277, fact280, fact284, fact288, fact291, fact1413, fact1414, fact1389, fact299, fact1394, fact1308⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises794 : Core.studyRow ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) = (fun i ↦ (5271537 : Nat).testBit i.val) :=
  Core.mk_realises 5271537 (dec_true fact313) (dec_false fact1408) (dec_false fact1409) (dec_false fact1410) (dec_true fact1367) (dec_true fact1412) (dec_true fact1411) (dec_true fact322) (dec_true fact1368) (dec_true fact265) (dec_true fact269) (dec_true fact273) (dec_false fact277) (dec_true fact280) (dec_true fact284) (dec_false fact288) (dec_false fact291) (dec_false fact1413) (dec_false fact1414) (dec_false fact1389) (dec_true fact299) (dec_false fact1394) (dec_true fact1308)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow794 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5271537 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)), inferInstance, fact309, realises794⟩
-- 00000000001101010000101: closed-extension(sum(real-scott, closed-ray-omega-one))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness834 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) := ⟨fact1415, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises834 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) = (fun i ↦ (5286912 : Nat).testBit i.val) :=
  Core.mk_realises 5286912 (dec_false fact1415) (dec_false fact1416) (dec_false fact1417) (dec_false fact1418) (dec_false fact1419) (dec_false fact1420) (dec_false fact1421) (dec_false fact1422) (dec_false fact1423) (dec_false fact1424) (dec_true fact1425) (dec_true fact1426) (dec_false fact1427) (dec_true fact1428) (dec_false fact1429) (dec_true fact1430) (dec_false fact1431) (dec_false fact1432) (dec_false fact1433) (dec_false fact1434) (dec_true fact1435) (dec_false fact1436) (dec_true fact1437)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow834 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286912 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))), inferInstance, fact1438, realises834⟩
-- 00000000011101110000101: sum(discrete-reals, product(closed-ray-omega-one, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness857 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises857 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5303808 : Nat).testBit i.val) :=
  Core.mk_realises 5303808 (dec_false fact1439) (dec_false fact1440) (dec_false fact1441) (dec_false fact1442) (dec_false fact1443) (dec_false fact1444) (dec_false fact1445) (dec_false fact1446) (dec_false fact1447) (dec_true fact1448) (dec_true fact1449) (dec_true fact1450) (dec_false fact1451) (dec_true fact1452) (dec_true fact1453) (dec_true fact1456) (dec_false fact1457) (dec_false fact1458) (dec_false fact1459) (dec_false fact1460) (dec_true fact1461) (dec_false fact1462) (dec_true fact1463)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow857 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5303808 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1464, realises857⟩
-- 10000001011101110000101: sum(discrete-reals, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness858 : (TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact1465, fact1466, fact1467, fact1468, fact1469, fact1470, fact1471, fact1472, fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises858 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (5303937 : Nat).testBit i.val) :=
  Core.mk_realises 5303937 (dec_true fact1465) (dec_false fact1466) (dec_false fact1467) (dec_false fact1468) (dec_false fact1469) (dec_false fact1470) (dec_false fact1471) (dec_true fact1472) (dec_false fact1473) (dec_true fact1474) (dec_true fact1475) (dec_true fact1476) (dec_false fact1477) (dec_true fact1478) (dec_true fact1479) (dec_true fact1480) (dec_false fact1481) (dec_false fact1482) (dec_false fact1483) (dec_false fact1484) (dec_true fact1485) (dec_false fact1486) (dec_true fact1487)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow858 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5303937 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact1488, realises858⟩
-- 00000000111101110000101: sum(nat-top-scott, sum(discrete-reals, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness859 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1489, fact1490, fact1491, fact1492, fact1494, fact1496, fact1498, fact1499, fact1501, fact1503, fact1505, fact1507, fact1509, fact1511, fact1513, fact1515, fact1517, fact1518, fact1519, fact1521, fact1523, fact1525, fact1527⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises859 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (5304064 : Nat).testBit i.val) :=
  Core.mk_realises 5304064 (dec_false fact1489) (dec_false fact1490) (dec_false fact1491) (dec_false fact1492) (dec_false fact1494) (dec_false fact1496) (dec_false fact1498) (dec_false fact1499) (dec_true fact1501) (dec_true fact1503) (dec_true fact1505) (dec_true fact1507) (dec_false fact1509) (dec_true fact1511) (dec_true fact1513) (dec_true fact1515) (dec_false fact1517) (dec_false fact1518) (dec_false fact1519) (dec_false fact1521) (dec_true fact1523) (dec_false fact1525) (dec_true fact1527)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow859 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5304064 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1529, realises859⟩
-- 00001110111101110000101: sum(nat-top-scott, discrete-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness860 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) := ⟨fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548, fact1549, fact1550, fact1551, fact1552⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises860 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)) = (fun i ↦ (5304176 : Nat).testBit i.val) :=
  Core.mk_realises 5304176 (dec_false fact1530) (dec_false fact1531) (dec_false fact1532) (dec_false fact1533) (dec_true fact1534) (dec_true fact1535) (dec_true fact1536) (dec_false fact1537) (dec_true fact1538) (dec_true fact1539) (dec_true fact1540) (dec_true fact1541) (dec_false fact1542) (dec_true fact1543) (dec_true fact1544) (dec_true fact1545) (dec_false fact1546) (dec_false fact1547) (dec_false fact1548) (dec_false fact1549) (dec_true fact1550) (dec_false fact1551) (dec_true fact1552)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow860 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5304176 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)), inferInstance, fact1553, realises860⟩
-- 10000001111101110000101: sum(discrete-reals, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness861 : (TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1554, fact1555, fact1556, fact1557, fact1493, fact1495, fact1497, fact1558, fact1500, fact1502, fact1504, fact1506, fact1508, fact1510, fact1512, fact1514, fact1516, fact1559, fact1560, fact1520, fact1522, fact1524, fact1526⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises861 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (5304193 : Nat).testBit i.val) :=
  Core.mk_realises 5304193 (dec_true fact1554) (dec_false fact1555) (dec_false fact1556) (dec_false fact1557) (dec_false fact1493) (dec_false fact1495) (dec_false fact1497) (dec_true fact1558) (dec_true fact1500) (dec_true fact1502) (dec_true fact1504) (dec_true fact1506) (dec_false fact1508) (dec_true fact1510) (dec_true fact1512) (dec_true fact1514) (dec_false fact1516) (dec_false fact1559) (dec_false fact1560) (dec_false fact1520) (dec_true fact1522) (dec_false fact1524) (dec_true fact1526)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow861 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5304193 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1528, realises861⟩
-- 11111111111101110100101: discrete-reals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness886 : (TopologyByExample.TDSpace (WithDiscreteTopology ℝ)) ∧ (T1Space (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.KCSpace (WithDiscreteTopology ℝ)) ∧ (T2Space (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.DSpace (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.WellFilteredSpace (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.SoberSpace (WithDiscreteTopology ℝ)) ∧ (AlexandrovDiscrete (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.ScottTopologySpace (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.BSpace (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.CSpace (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.CoreCompactSpace (WithDiscreteTopology ℝ)) ∧ (¬(CompactSpace (WithDiscreteTopology ℝ))) ∧ (LocallyCompactSpace (WithDiscreteTopology ℝ)) ∧ (PrespectralSpace (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.CoherentSpace (WithDiscreteTopology ℝ)) ∧ (¬(TopologicalSpace.NoetherianSpace (WithDiscreteTopology ℝ))) ∧ (ZeroDimensionalSpace (WithDiscreteTopology ℝ)) ∧ (¬(Finite (WithDiscreteTopology ℝ))) ∧ (¬(Countable (WithDiscreteTopology ℝ))) ∧ (FirstCountableTopology (WithDiscreteTopology ℝ)) ∧ (¬(SecondCountableTopology (WithDiscreteTopology ℝ))) ∧ (BaireSpace (WithDiscreteTopology ℝ)) := ⟨Shared01.fact131, Shared01.fact122, Shared01.fact112, Shared01.fact111, Shared01.fact123, Shared01.fact132, Shared01.fact129, Shared01.fact105, Shared01.fact127, Shared01.fact106, Shared01.fact109, Shared01.fact120, Shared01.fact115, Shared01.fact119, Shared01.fact116, Shared01.fact113, Shared01.fact125, Shared01.fact104, Shared01.fact114, Shared01.fact121, Shared01.fact124, Shared01.fact128, Shared01.fact108⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises886 : Core.studyRow (WithDiscreteTopology ℝ) = (fun i ↦ (5435391 : Nat).testBit i.val) :=
  Core.mk_realises 5435391 (dec_true Shared01.fact131) (dec_true Shared01.fact122) (dec_true Shared01.fact112) (dec_true Shared01.fact111) (dec_true Shared01.fact123) (dec_true Shared01.fact132) (dec_true Shared01.fact129) (dec_true Shared01.fact105) (dec_true Shared01.fact127) (dec_true Shared01.fact106) (dec_true Shared01.fact109) (dec_true Shared01.fact120) (dec_false Shared01.fact115) (dec_true Shared01.fact119) (dec_true Shared01.fact116) (dec_true Shared01.fact113) (dec_false Shared01.fact125) (dec_true Shared01.fact104) (dec_false Shared01.fact114) (dec_false Shared01.fact121) (dec_true Shared01.fact124) (dec_false Shared01.fact128) (dec_true Shared01.fact108)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow886 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5435391 : Nat).testBit i.val) :=
  ⟨(WithDiscreteTopology ℝ), inferInstance, Shared01.fact130, realises886⟩
-- 11001110000101100000111: product(discrete-naturals, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness933 : (TopologyByExample.TDSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(CompactSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (BaireSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact536, fact538, fact1561, fact1562, fact542, fact1564, fact1563, fact1565, fact1566, fact1567, fact1568, fact550, fact552, fact554, fact556, fact558, fact560, fact1569, fact1570, fact564, fact566, fact568, fact1571⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises933 : Core.studyRow ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (7366771 : Nat).testBit i.val) :=
  Core.mk_realises 7366771 (dec_true fact536) (dec_true fact538) (dec_false fact1561) (dec_false fact1562) (dec_true fact542) (dec_true fact1564) (dec_true fact1563) (dec_false fact1565) (dec_false fact1566) (dec_false fact1567) (dec_false fact1568) (dec_true fact550) (dec_false fact552) (dec_true fact554) (dec_true fact556) (dec_false fact558) (dec_false fact560) (dec_false fact1569) (dec_false fact1570) (dec_false fact564) (dec_true fact566) (dec_true fact568) (dec_true fact1571)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow933 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366771 : Nat).testBit i.val) :=
  ⟨((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact571, realises933⟩
-- 10001000000101100001111: closed-extension(sum(cofinite-naturals, sum(discrete-naturals, two-limit-sequence)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1031 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) := ⟨fact1572, fact1573, fact1574, fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591, fact1592, fact1593, fact1594⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1031 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) = (fun i ↦ (7890961 : Nat).testBit i.val) :=
  Core.mk_realises 7890961 (dec_true fact1572) (dec_false fact1573) (dec_false fact1574) (dec_false fact1575) (dec_true fact1576) (dec_false fact1577) (dec_false fact1578) (dec_false fact1579) (dec_false fact1580) (dec_false fact1581) (dec_false fact1582) (dec_true fact1583) (dec_false fact1584) (dec_true fact1585) (dec_true fact1586) (dec_false fact1587) (dec_false fact1588) (dec_false fact1589) (dec_false fact1590) (dec_true fact1591) (dec_true fact1592) (dec_true fact1593) (dec_true fact1594)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1031 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7890961 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))), inferInstance, fact1595, realises1031⟩
-- 11001110000101100001111: sum(discrete-naturals, two-limit-sequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1034 : (TopologyByExample.TDSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (T1Space ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.KCSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T2Space ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.DSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.WellFilteredSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.SoberSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(AlexandrovDiscrete ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.BSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.CoreCompactSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(CompactSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (LocallyCompactSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (PrespectralSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.CoherentSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(Finite ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (Countable ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (FirstCountableTopology ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (SecondCountableTopology ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (BaireSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) := ⟨fact573, fact575, fact1596, fact1597, fact579, fact1599, fact1600, fact1601, fact1602, fact1603, fact1604, fact587, fact589, fact591, fact593, fact595, fact597, fact1605, fact1606, fact601, fact603, fact605, fact1607⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1034 : Core.studyRow ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)) = (fun i ↦ (7891059 : Nat).testBit i.val) :=
  Core.mk_realises 7891059 (dec_true fact573) (dec_true fact575) (dec_false fact1596) (dec_false fact1597) (dec_true fact579) (dec_true fact1599) (dec_true fact1600) (dec_false fact1601) (dec_false fact1602) (dec_false fact1603) (dec_false fact1604) (dec_true fact587) (dec_false fact589) (dec_true fact591) (dec_true fact593) (dec_false fact595) (dec_false fact597) (dec_false fact1605) (dec_false fact1606) (dec_true fact601) (dec_true fact603) (dec_true fact605) (dec_true fact1607)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1034 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7891059 : Nat).testBit i.val) :=
  ⟨((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)), inferInstance, fact608, realises1034⟩
-- 10001110000101110001111: sum(khalimsky-line, one-point-compactification(discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1076 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) := ⟨fact1608, fact1609, fact1610, fact1611, fact1612, fact1614, fact1616, fact1619, fact1621, fact1624, fact1625, fact1626, fact1627, fact1628, fact1629, fact1630, fact1631, fact1632, fact1633, fact1634, fact1635, fact1636, fact1639⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1076 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))) = (fun i ↦ (7923825 : Nat).testBit i.val) :=
  Core.mk_realises 7923825 (dec_true fact1608) (dec_false fact1609) (dec_false fact1610) (dec_false fact1611) (dec_true fact1612) (dec_true fact1614) (dec_true fact1616) (dec_false fact1619) (dec_false fact1621) (dec_false fact1624) (dec_false fact1625) (dec_true fact1626) (dec_false fact1627) (dec_true fact1628) (dec_true fact1629) (dec_true fact1630) (dec_false fact1631) (dec_false fact1632) (dec_false fact1633) (dec_true fact1634) (dec_true fact1635) (dec_true fact1636) (dec_true fact1639)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1076 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923825 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))), inferInstance, fact1640, realises1076⟩
-- 10001110000111110001111: open-extension(one-point-compactification(discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1090 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (Countable (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) := ⟨fact1641, fact1649, fact1657, fact1663, fact1664, fact1665, fact1666, fact1667, fact1668, fact1669, fact1670, fact1671, fact1658, fact1672, fact1650, fact1673, fact1674, fact1656, fact1647, fact1659, fact1675, fact1676, fact1677⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1090 : Core.studyRow (TopologyByExample.OpenExtension (OnePoint (ℕ))) = (fun i ↦ (7927921 : Nat).testBit i.val) :=
  Core.mk_realises 7927921 (dec_true fact1641) (dec_false fact1649) (dec_false fact1657) (dec_false fact1663) (dec_true fact1664) (dec_true fact1665) (dec_true fact1666) (dec_false fact1667) (dec_false fact1668) (dec_false fact1669) (dec_false fact1670) (dec_true fact1671) (dec_true fact1658) (dec_true fact1672) (dec_true fact1650) (dec_true fact1673) (dec_false fact1674) (dec_false fact1656) (dec_false fact1647) (dec_true fact1659) (dec_true fact1675) (dec_true fact1676) (dec_true fact1677)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1090 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927921 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (OnePoint (ℕ))), inferInstance, fact1678, realises1090⟩
-- 00001000000111111001111: closed-extension(product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1101 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1679, fact1680, fact1681, fact1682, fact1683, fact1684, fact1685, fact1686, fact1687, fact1688, fact1689, fact1690, fact1691, fact1692, fact1693, fact1694, fact1695, fact1696, fact1697, fact1698, fact1699, fact1700, fact1701⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1101 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7993360 : Nat).testBit i.val) :=
  Core.mk_realises 7993360 (dec_false fact1679) (dec_false fact1680) (dec_false fact1681) (dec_false fact1682) (dec_true fact1683) (dec_false fact1684) (dec_false fact1685) (dec_false fact1686) (dec_false fact1687) (dec_false fact1688) (dec_false fact1689) (dec_true fact1690) (dec_true fact1691) (dec_true fact1692) (dec_true fact1693) (dec_true fact1694) (dec_true fact1695) (dec_false fact1696) (dec_false fact1697) (dec_true fact1698) (dec_true fact1699) (dec_true fact1700) (dec_true fact1701)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1101 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7993360 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1702, realises1101⟩
-- 10001000000111111001111: closed-extension(cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1102 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (Countable (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) := ⟨fact1703, fact1704, fact1705, fact1706, fact1707, fact1708, fact1709, fact1710, fact1711, fact1712, fact1713, fact1714, fact1715, fact1716, fact1717, fact1718, fact1719, fact1720, fact1721, fact1722, fact1723, fact1724, fact1725⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1102 : Core.studyRow (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)) = (fun i ↦ (7993361 : Nat).testBit i.val) :=
  Core.mk_realises 7993361 (dec_true fact1703) (dec_false fact1704) (dec_false fact1705) (dec_false fact1706) (dec_true fact1707) (dec_false fact1708) (dec_false fact1709) (dec_false fact1710) (dec_false fact1711) (dec_false fact1712) (dec_false fact1713) (dec_true fact1714) (dec_true fact1715) (dec_true fact1716) (dec_true fact1717) (dec_true fact1718) (dec_true fact1719) (dec_false fact1720) (dec_false fact1721) (dec_true fact1722) (dec_true fact1723) (dec_true fact1724) (dec_true fact1725)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1102 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7993361 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (CofiniteTopology ℕ)), inferInstance, fact1726, realises1102⟩
-- 11111110000101110101111: sum(discrete-naturals, one-point-compactification(discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1112 : (TopologyByExample.TDSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (T1Space ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.KCSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (T2Space ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.DSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.SoberSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (¬(AlexandrovDiscrete ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.BSpace ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.CSpace ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (¬(CompactSpace ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (LocallyCompactSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (PrespectralSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.CoherentSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (ZeroDimensionalSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (¬(Finite ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (Countable ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (FirstCountableTopology ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (SecondCountableTopology ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (BaireSpace ((ℕ) ⊕ (OnePoint (ℕ)))) := ⟨fact1727, fact1728, fact1729, fact1730, fact1731, fact1732, fact1733, fact1734, fact1735, fact1736, fact1737, fact1738, fact1739, fact1740, fact1741, fact1742, fact1743, fact1744, fact1745, fact1746, fact1747, fact1748, fact1749⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1112 : Core.studyRow ((ℕ) ⊕ (OnePoint (ℕ))) = (fun i ↦ (8054911 : Nat).testBit i.val) :=
  Core.mk_realises 8054911 (dec_true fact1727) (dec_true fact1728) (dec_true fact1729) (dec_true fact1730) (dec_true fact1731) (dec_true fact1732) (dec_true fact1733) (dec_false fact1734) (dec_false fact1735) (dec_false fact1736) (dec_false fact1737) (dec_true fact1738) (dec_false fact1739) (dec_true fact1740) (dec_true fact1741) (dec_true fact1742) (dec_false fact1743) (dec_true fact1744) (dec_false fact1745) (dec_true fact1746) (dec_true fact1747) (dec_true fact1748) (dec_true fact1749)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1112 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8054911 : Nat).testBit i.val) :=
  ⟨((ℕ) ⊕ (OnePoint (ℕ))), inferInstance, fact1750, realises1112⟩
-- 11111111111101110101111: discrete-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1113 : (TopologyByExample.TDSpace ℕ) ∧ (T1Space ℕ) ∧ (TopologyByExample.KCSpace ℕ) ∧ (T2Space ℕ) ∧ (TopologyByExample.DSpace ℕ) ∧ (TopologyByExample.WellFilteredSpace ℕ) ∧ (TopologyByExample.SoberSpace ℕ) ∧ (AlexandrovDiscrete ℕ) ∧ (TopologyByExample.ScottTopologySpace ℕ) ∧ (TopologyByExample.BSpace ℕ) ∧ (TopologyByExample.CSpace ℕ) ∧ (TopologyByExample.CoreCompactSpace ℕ) ∧ (¬(CompactSpace ℕ)) ∧ (LocallyCompactSpace ℕ) ∧ (PrespectralSpace ℕ) ∧ (TopologyByExample.CoherentSpace ℕ) ∧ (¬(TopologicalSpace.NoetherianSpace ℕ)) ∧ (ZeroDimensionalSpace ℕ) ∧ (¬(Finite ℕ)) ∧ (Countable ℕ) ∧ (FirstCountableTopology ℕ) ∧ (SecondCountableTopology ℕ) ∧ (BaireSpace ℕ) := ⟨Shared02.fact75, Shared02.fact67, fact196, Shared02.fact66, Shared02.fact68, fact1598, Shared02.fact73, Shared02.fact55, fact1753, fact1751, fact1752, Shared02.fact63, Shared02.fact59, Shared02.fact61, Shared02.fact62, fact197, fact166, Shared02.fact54, Shared02.fact58, Shared02.fact64, Shared02.fact69, Shared02.fact72, Shared02.fact57⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1113 : Core.studyRow (ℕ) = (fun i ↦ (8056831 : Nat).testBit i.val) :=
  Core.mk_realises 8056831 (dec_true Shared02.fact75) (dec_true Shared02.fact67) (dec_true fact196) (dec_true Shared02.fact66) (dec_true Shared02.fact68) (dec_true fact1598) (dec_true Shared02.fact73) (dec_true Shared02.fact55) (dec_true fact1753) (dec_true fact1751) (dec_true fact1752) (dec_true Shared02.fact63) (dec_false Shared02.fact59) (dec_true Shared02.fact61) (dec_true Shared02.fact62) (dec_true fact197) (dec_false fact166) (dec_true Shared02.fact54) (dec_false Shared02.fact58) (dec_true Shared02.fact64) (dec_true Shared02.fact69) (dec_true Shared02.fact72) (dec_true Shared02.fact57)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1113 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8056831 : Nat).testBit i.val) :=
  ⟨(ℕ), inferInstance, Shared02.fact74, realises1113⟩
-- 11111110000111110101111: one-point-compactification(discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1114 : (TopologyByExample.TDSpace (OnePoint (ℕ))) ∧ (T1Space (OnePoint (ℕ))) ∧ (TopologyByExample.KCSpace (OnePoint (ℕ))) ∧ (T2Space (OnePoint (ℕ))) ∧ (TopologyByExample.DSpace (OnePoint (ℕ))) ∧ (TopologyByExample.WellFilteredSpace (OnePoint (ℕ))) ∧ (TopologyByExample.SoberSpace (OnePoint (ℕ))) ∧ (¬(AlexandrovDiscrete (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.BSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.CSpace (OnePoint (ℕ)))) ∧ (TopologyByExample.CoreCompactSpace (OnePoint (ℕ))) ∧ (CompactSpace (OnePoint (ℕ))) ∧ (LocallyCompactSpace (OnePoint (ℕ))) ∧ (PrespectralSpace (OnePoint (ℕ))) ∧ (TopologyByExample.CoherentSpace (OnePoint (ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace (OnePoint (ℕ)))) ∧ (ZeroDimensionalSpace (OnePoint (ℕ))) ∧ (¬(Finite (OnePoint (ℕ)))) ∧ (Countable (OnePoint (ℕ))) ∧ (FirstCountableTopology (OnePoint (ℕ))) ∧ (SecondCountableTopology (OnePoint (ℕ))) ∧ (BaireSpace (OnePoint (ℕ))) := ⟨fact208, fact207, fact235, fact1651, fact213, fact1613, fact1615, fact1618, fact1620, fact1623, fact1622, fact226, fact223, fact225, fact231, fact233, fact237, fact230, fact236, fact241, fact657, fact659, fact1638⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1114 : Core.studyRow (OnePoint (ℕ)) = (fun i ↦ (8059007 : Nat).testBit i.val) :=
  Core.mk_realises 8059007 (dec_true fact208) (dec_true fact207) (dec_true fact235) (dec_true fact1651) (dec_true fact213) (dec_true fact1613) (dec_true fact1615) (dec_false fact1618) (dec_false fact1620) (dec_false fact1623) (dec_false fact1622) (dec_true fact226) (dec_true fact223) (dec_true fact225) (dec_true fact231) (dec_true fact233) (dec_false fact237) (dec_true fact230) (dec_false fact236) (dec_true fact241) (dec_true fact657) (dec_true fact659) (dec_true fact1638)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1114 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8059007 : Nat).testBit i.val) :=
  ⟨(OnePoint (ℕ)), inferInstance, fact246, realises1114⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
