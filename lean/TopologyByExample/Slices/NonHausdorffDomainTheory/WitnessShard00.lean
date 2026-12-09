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
public import TopologyByExample.Spaces.ArensSpace
public import TopologyByExample.Spaces.BaireSpace
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.KhalimskyLine
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.TwoLimitSequence
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ClosedRayTopologies
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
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
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.HomeomorphismGroupExamples2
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
Generated witness proof shard 00 for explicit study spaces.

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
private noncomputable abbrev sp0 := TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private noncomputable abbrev sp1 := (TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp2 := TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp3 := TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp4 := TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp5 := TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private noncomputable abbrev sp6 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private noncomputable abbrev sp7 := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp8 := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp9 := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp10 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp11 := TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp12 := TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp13 := TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))
private noncomputable abbrev sp14 := TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp15 := TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp16 := TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))
private noncomputable abbrev sp17 := TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp18 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))
private noncomputable abbrev sp19 := (TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp20 := TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp21 := TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))
private noncomputable abbrev sp22 := TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp23 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp24 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp25 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp26 := TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp27 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp28 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp29 := (TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp30 := TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp31 := TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp32 := TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp33 := TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp34 := ((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp35 := TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp36 := TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp37 := (TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp38 := (TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp39 := (TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp40 := (ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp41 := (ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp42 := TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp43 := (ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp44 := (ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp45 := (TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp46 := (TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp47 := (TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp48 := (TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp49 := TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp50 := (TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp51 := (TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp52 := TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp53 := (TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))
private noncomputable abbrev sp54 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))
private noncomputable abbrev sp55 := (ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))
private noncomputable abbrev sp56 := (TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp57 := (TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)
private noncomputable abbrev sp58 := TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)
private noncomputable abbrev sp59 := TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)
private noncomputable abbrev sp60 := (ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp61 := (ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp62 := TopologyByExample.OpenExtension (ℕ → Bool)
private noncomputable abbrev sp63 := TopologyByExample.ClosedExtension (ℕ → ℕ)
private noncomputable abbrev sp64 := (TopologyByExample.ArensSpace) × (ℚ)
private theorem fact0 : TopologyByExample.TDSpace (sp51) :=
  propLogic15 _ _ _ Shared03.fact419 Shared02.fact267 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1 : TopologyByExample.TDSpace (sp36) :=
  propLogic12 _ _ fact0 («conditional_rule.open-extension-t-d» (X := (sp51)))
private theorem fact2 : ¬(T1Space (sp36)) :=
  have h7 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h7
  have h8 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h8
  have _h6 : Nonempty (sp51) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp51)))
private theorem fact3 : ¬(TopologyByExample.KCSpace (sp36)) :=
  have h12 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h12
  have h13 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h13
  have _h11 : Nonempty (sp51) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp51)))
private theorem fact4 : ¬(T2Space (sp36)) :=
  have h17 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h17
  have h18 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h18
  have _h16 : Nonempty (sp51) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp51)))
private theorem fact5 : TopologyByExample.DSpace (sp51) :=
  propLogic15 _ _ _ Shared03.fact404 Shared02.fact253 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact6 : TopologyByExample.DSpace (sp36) :=
  propLogic12 _ _ fact5 («conditional_rule.open-extension-d-space» (X := (sp51)))
private theorem fact7 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  have _h26 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h27 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic70 _ _ _ _ _ Shared02.fact264 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact8 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic44 _ _ fact7 («conditional_rule.open-extension-well-filtered» (X := (sp51)))
private theorem fact9 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  have _h32 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h33 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic46 _ _ _ Shared02.fact265 («conditional_rule.product-sober» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact10 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic44 _ _ fact9 («conditional_rule.open-extension-sober» (X := (sp51)))
private theorem fact11 : ¬(AlexandrovDiscrete (sp51)) :=
  have _h38 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h39 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic46 _ _ _ Shared02.fact236 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact12 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic44 _ _ fact11 («conditional_rule.open-extension-alexandrov» (X := (sp51)))
private theorem fact13 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  have _h44 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h45 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic70 _ _ _ _ _ Shared02.fact260 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact14 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic44 _ _ fact13 («conditional_rule.open-extension-scott» (X := (sp51)))
private theorem fact15 : ¬(TopologyByExample.BSpace (sp51)) :=
  have _h50 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h51 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic46 _ _ _ Shared02.fact239 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact16 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic44 _ _ fact15 («conditional_rule.open-extension-b-space» (X := (sp51)))
private theorem fact17 : ¬(TopologyByExample.CSpace (sp51)) :=
  have _h56 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h57 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic46 _ _ _ Shared02.fact238 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact18 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic44 _ _ fact17 («conditional_rule.open-extension-c-space» (X := (sp51)))
private theorem fact19 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic15 _ _ _ Shared03.fact756 Shared02.fact250 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact20 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic12 _ _ fact19 («conditional_rule.open-extension-core-compact» (X := (sp51)))
private theorem fact21 : CompactSpace (sp36) :=
  propLogic21 _ («conditional_rule.open-extension-compact» (X := (sp51)))
private theorem fact22 : LocallyCompactSpace (sp51) :=
  propLogic15 _ _ _ Shared03.fact755 Shared02.fact249 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact23 : LocallyCompactSpace (sp36) :=
  propLogic12 _ _ fact22 («conditional_rule.open-extension-locally-compact» (X := (sp51)))
private theorem fact24 : ¬(PrespectralSpace (sp51)) :=
  have _h72 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h73 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic43 _ _ _ Shared03.fact420 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact25 : ¬(PrespectralSpace (sp36)) :=
  propLogic44 _ _ fact24 («conditional_rule.open-extension-compact-open-basis» (X := (sp51)))
private theorem fact26 : ¬(TopologyByExample.CoherentSpace (sp51)) :=
  have _h78 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h79 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic67 _ _ _ _ _ Shared03.fact386 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact27 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  propLogic44 _ _ fact26 («conditional_rule.open-extension-coherent» (X := (sp51)))
private theorem fact28 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  have _h84 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h85 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic43 _ _ _ Shared00.fact1067 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact29 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic44 _ _ fact28 («conditional_rule.open-extension-noetherian» (X := (sp51)))
private theorem fact30 : ¬(ZeroDimensionalSpace (sp36)) :=
  have h90 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h90
  have h91 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h91
  have _h89 : Nonempty (sp51) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp51)))
private theorem fact31 : ¬(Finite (sp51)) :=
  have _h95 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h96 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic46 _ _ _ Shared02.fact255 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact32 : ¬(Finite (sp36)) :=
  propLogic44 _ _ fact31 («conditional_rule.open-extension-finite» (X := (sp51)))
private theorem fact33 : ¬(Countable (sp51)) :=
  have _h101 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h102 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic43 _ _ _ Shared03.fact400 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact34 : ¬(Countable (sp36)) :=
  propLogic44 _ _ fact33 («conditional_rule.open-extension-countable» (X := (sp51)))
private theorem fact35 : ¬(FirstCountableTopology (sp51)) :=
  have _h107 : Nonempty TopologyByExample.Telophase := inferInstance
  propLogic19 _ _ Shared02.fact235 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact36 : ¬(FirstCountableTopology (sp36)) :=
  propLogic44 _ _ fact35 («conditional_rule.open-extension-first-countable» (X := (sp51)))
private theorem fact37 : ¬(SecondCountableTopology (sp51)) :=
  have _h112 : Nonempty TopologyByExample.Telophase := inferInstance
  propLogic19 _ _ Shared02.fact262 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact38 : ¬(SecondCountableTopology (sp36)) :=
  propLogic44 _ _ fact37 («conditional_rule.open-extension-second-countable» (X := (sp51)))
private theorem fact39 : ¬(BaireSpace (sp51)) :=
  have _h117 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h118 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic86 _ _ _ _ _ _ _ Shared02.fact241 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact40 : ¬(BaireSpace (sp36)) :=
  propLogic44 _ _ fact39 («conditional_rule.open-extension-baire» (X := (sp51)))
private theorem fact41 : T0Space (sp51) :=
  propLogic15 _ _ _ Shared03.fact435 Shared02.fact269 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact42 : T0Space (sp36) :=
  propLogic12 _ _ fact41 («conditional_rule.open-extension-t0» (X := (sp51)))
private theorem fact43 : T1Space (sp51) :=
  propLogic15 _ _ _ Shared03.fact403 Shared02.fact252 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact44 : ¬(TopologyByExample.KCSpace (sp51)) :=
  have _h128 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h129 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic69 _ _ _ Shared02.fact769 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact45 : ¬(T2Space (sp51)) :=
  have _h132 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h133 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic46 _ _ _ Shared02.fact781 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact46 : CompactSpace (sp51) :=
  propLogic15 _ _ _ Shared03.fact750 Shared02.fact753 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact47 : ¬(ZeroDimensionalSpace (sp51)) :=
  have _h138 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h139 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic46 _ _ _ Shared02.fact785 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact48 : TopologyByExample.TDSpace (sp22) :=
  propLogic12 _ _ Shared00.fact442 («conditional_rule.open-extension-t-d» (X := (sp39)))
private theorem fact49 : ¬(T1Space (sp22)) :=
  have h145 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h145
  have h146 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h146
  have _h144 : Nonempty (sp39) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp39)))
private theorem fact50 : ¬(TopologyByExample.KCSpace (sp22)) :=
  have h150 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h150
  have h151 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h151
  have _h149 : Nonempty (sp39) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp39)))
private theorem fact51 : ¬(T2Space (sp22)) :=
  have h155 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h155
  have h156 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h156
  have _h154 : Nonempty (sp39) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp39)))
private theorem fact52 : TopologyByExample.DSpace (sp22) :=
  propLogic12 _ _ Shared00.fact432 («conditional_rule.open-extension-d-space» (X := (sp39)))
private theorem fact53 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic44 _ _ Shared00.fact452 («conditional_rule.open-extension-well-filtered» (X := (sp39)))
private theorem fact54 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic44 _ _ Shared00.fact440 («conditional_rule.open-extension-sober» (X := (sp39)))
private theorem fact55 : ¬(AlexandrovDiscrete (sp39)) :=
  have _h166 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h167 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic56 _ _ _ Shared02.fact236 («conditional_rule.product-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact56 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic44 _ _ fact55 («conditional_rule.open-extension-alexandrov» (X := (sp39)))
private theorem fact57 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  have _h172 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h173 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic58 _ _ _ _ _ Shared02.fact260 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact58 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic44 _ _ fact57 («conditional_rule.open-extension-scott» (X := (sp39)))
private theorem fact59 : ¬(TopologyByExample.BSpace (sp39)) :=
  have _h178 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h179 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic56 _ _ _ Shared02.fact239 («conditional_rule.product-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact60 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic44 _ _ fact59 («conditional_rule.open-extension-b-space» (X := (sp39)))
private theorem fact61 : ¬(TopologyByExample.CSpace (sp39)) :=
  have _h184 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h185 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic56 _ _ _ Shared02.fact238 («conditional_rule.product-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact62 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic44 _ _ fact61 («conditional_rule.open-extension-c-space» (X := (sp39)))
private theorem fact63 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic12 _ _ Shared00.fact429 («conditional_rule.open-extension-core-compact» (X := (sp39)))
private theorem fact64 : CompactSpace (sp22) :=
  propLogic21 _ («conditional_rule.open-extension-compact» (X := (sp39)))
private theorem fact65 : LocallyCompactSpace (sp22) :=
  propLogic12 _ _ Shared00.fact438 («conditional_rule.open-extension-locally-compact» (X := (sp39)))
private theorem fact66 : PrespectralSpace (sp22) :=
  propLogic12 _ _ Shared00.fact426 («conditional_rule.open-extension-compact-open-basis» (X := (sp39)))
private theorem fact67 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic44 _ _ Shared00.fact424 («conditional_rule.open-extension-coherent» (X := (sp39)))
private theorem fact68 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  have _h200 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h201 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic61 _ _ _ Shared03.fact349 («conditional_rule.product-noetherian» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact69 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic44 _ _ fact68 («conditional_rule.open-extension-noetherian» (X := (sp39)))
private theorem fact70 : ¬(ZeroDimensionalSpace (sp22)) :=
  have h206 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h206
  have h207 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h207
  have _h205 : Nonempty (sp39) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp39)))
private theorem fact71 : ¬(Finite (sp39)) :=
  have _h211 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h212 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic56 _ _ _ Shared02.fact255 («conditional_rule.product-finite» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact72 : ¬(Finite (sp22)) :=
  propLogic44 _ _ fact71 («conditional_rule.open-extension-finite» (X := (sp39)))
private theorem fact73 : ¬(Countable (sp39)) :=
  have _h217 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h218 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic61 _ _ _ Shared03.fact332 («conditional_rule.product-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact74 : ¬(Countable (sp22)) :=
  propLogic44 _ _ fact73 («conditional_rule.open-extension-countable» (X := (sp39)))
private theorem fact75 : ¬(FirstCountableTopology (sp22)) :=
  propLogic44 _ _ Shared00.fact434 («conditional_rule.open-extension-first-countable» (X := (sp39)))
private theorem fact76 : ¬(SecondCountableTopology (sp39)) :=
  have _h225 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic19 _ _ Shared02.fact262 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact77 : ¬(SecondCountableTopology (sp22)) :=
  propLogic44 _ _ fact76 («conditional_rule.open-extension-second-countable» (X := (sp39)))
private theorem fact78 : ¬(BaireSpace (sp22)) :=
  propLogic44 _ _ Shared00.fact423 («conditional_rule.open-extension-baire» (X := (sp39)))
private theorem fact79 : T0Space (sp22) :=
  propLogic12 _ _ Shared00.fact444 («conditional_rule.open-extension-t0» (X := (sp39)))
private theorem fact80 : CompactSpace (sp39) :=
  propLogic14 _ _ _ Shared02.fact753 Shared03.fact452 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact81 : TopologyByExample.TDSpace (sp38) :=
  propLogic50 _ _ _ Shared00.fact27 Shared02.fact799 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact82 : ¬(T1Space (sp38)) :=
  propLogic46 _ _ _ Shared02.fact801 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact83 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic46 _ _ _ Shared02.fact792 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact84 : ¬(T2Space (sp38)) :=
  propLogic46 _ _ _ Shared02.fact802 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact85 : ¬(TopologyByExample.DSpace (sp38)) :=
  propLogic46 _ _ _ Shared02.fact791 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact86 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic46 _ _ _ Shared02.fact803 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact87 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic46 _ _ _ Shared02.fact798 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact88 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic43 _ _ _ Shared00.fact2 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact89 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic43 _ _ _ Shared00.fact28 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact90 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic43 _ _ _ Shared00.fact6 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact91 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic43 _ _ _ Shared00.fact5 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact92 : ¬(TopologyByExample.CoreCompactSpace (sp38)) :=
  propLogic43 _ _ _ Shared00.fact22 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact93 : ¬(CompactSpace (sp38)) :=
  propLogic43 _ _ _ Shared00.fact18 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact94 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic43 _ _ _ Shared00.fact19 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact95 : ¬(PrespectralSpace (sp38)) :=
  propLogic43 _ _ _ Shared00.fact20 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact96 : ¬(TopologyByExample.CoherentSpace (sp38)) :=
  propLogic46 _ _ _ Shared02.fact788 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact97 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic43 _ _ _ Shared00.fact26 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact98 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic46 _ _ _ Shared02.fact804 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact99 : ¬(Finite (sp38)) :=
  propLogic43 _ _ _ Shared00.fact25 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact100 : Countable (sp38) :=
  propLogic50 _ _ _ Shared00.fact3 Shared02.fact790 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact101 : ¬(FirstCountableTopology (sp38)) :=
  propLogic43 _ _ _ Shared00.fact1 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact102 : ¬(SecondCountableTopology (sp38)) :=
  propLogic43 _ _ _ Shared00.fact4 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact103 : ¬(BaireSpace (sp38)) :=
  propLogic46 _ _ _ Shared02.fact787 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact104 : T0Space (sp38) :=
  propLogic50 _ _ _ Shared00.fact10 Shared02.fact800 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact105 : TopologyByExample.TDSpace (sp41) :=
  propLogic75 _ _ _ Shared01.fact761 Shared01.fact691 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp48)))
private theorem fact106 : ¬(T1Space (sp41)) :=
  propLogic74 _ _ _ Shared01.fact698 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp48)))
private theorem fact107 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic74 _ _ _ Shared01.fact684 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp48)))
private theorem fact108 : ¬(T2Space (sp41)) :=
  propLogic74 _ _ _ Shared01.fact699 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp48)))
private theorem fact109 : TopologyByExample.DSpace (sp41) :=
  propLogic75 _ _ _ Shared01.fact757 Shared01.fact682 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp48)))
private theorem fact110 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic74 _ _ _ Shared01.fact700 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp48)))
private theorem fact111 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic74 _ _ _ Shared01.fact687 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp48)))
private theorem fact112 : ¬(AlexandrovDiscrete (sp48)) :=
  have _h298 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h299 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic46 _ _ _ Shared02.fact236 («conditional_rule.product-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact113 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic74 _ _ _ fact112 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp48)))
private theorem fact114 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  have _h304 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h305 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic70 _ _ _ _ _ Shared02.fact260 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact115 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic74 _ _ _ fact114 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp48)))
private theorem fact116 : ¬(TopologyByExample.BSpace (sp48)) :=
  have _h310 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h311 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic46 _ _ _ Shared02.fact239 («conditional_rule.product-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact117 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic74 _ _ _ fact116 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp48)))
private theorem fact118 : ¬(TopologyByExample.CSpace (sp48)) :=
  have _h316 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h317 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic46 _ _ _ Shared02.fact238 («conditional_rule.product-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact119 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic74 _ _ _ fact118 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp48)))
private theorem fact120 : ¬(TopologyByExample.CoreCompactSpace (sp41)) :=
  propLogic73 _ _ _ Shared01.fact756 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp48)))
private theorem fact121 : ¬(CompactSpace (sp41)) :=
  propLogic73 _ _ _ Shared01.fact747 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp48)))
private theorem fact122 : ¬(LocallyCompactSpace (sp41)) :=
  propLogic73 _ _ _ Shared01.fact631 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp48)))
private theorem fact123 : ¬(PrespectralSpace (sp41)) :=
  propLogic73 _ _ _ Shared01.fact748 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp48)))
private theorem fact124 : ¬(TopologyByExample.CoherentSpace (sp41)) :=
  propLogic74 _ _ _ Shared01.fact673 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp48)))
private theorem fact125 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  have _h332 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h333 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic43 _ _ _ Shared02.fact337 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact126 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic74 _ _ _ fact125 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp48)))
private theorem fact127 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic74 _ _ _ Shared01.fact701 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp48)))
private theorem fact128 : ¬(Finite (sp48)) :=
  have _h340 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h341 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic46 _ _ _ Shared02.fact255 («conditional_rule.product-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact129 : ¬(Finite (sp41)) :=
  propLogic74 _ _ _ fact128 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp48)))
private theorem fact130 : Countable (sp48) :=
  propLogic15 _ _ _ Shared03.fact692 Shared02.fact763 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact131 : Countable (sp41) :=
  propLogic75 _ _ _ Shared01.fact626 fact130 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp48)))
private theorem fact132 : ¬(FirstCountableTopology (sp41)) :=
  propLogic74 _ _ _ Shared01.fact683 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp48)))
private theorem fact133 : ¬(SecondCountableTopology (sp41)) :=
  propLogic74 _ _ _ Shared01.fact686 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp48)))
private theorem fact134 : ¬(BaireSpace (sp41)) :=
  propLogic74 _ _ _ Shared01.fact671 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp48)))
private theorem fact135 : T0Space (sp41) :=
  propLogic75 _ _ _ Shared01.fact664 Shared01.fact692 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp48)))
private theorem fact136 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic61 _ _ _ Shared03.fact1071 («conditional_rule.sum-t-d» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact137 : ¬(T1Space (sp34)) :=
  propLogic61 _ _ _ Shared02.fact667 («conditional_rule.sum-t1» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact138 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic61 _ _ _ Shared02.fact659 («conditional_rule.sum-kc-space» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact139 : ¬(T2Space (sp34)) :=
  propLogic61 _ _ _ Shared02.fact669 («conditional_rule.sum-t2» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact140 : TopologyByExample.DSpace (sp64) :=
  propLogic14 _ _ _ Shared00.fact24 Shared01.fact757 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact141 : TopologyByExample.DSpace (sp34) :=
  propLogic77 _ _ _ fact140 Shared03.fact1063 («conditional_rule.sum-d-space» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact142 : TopologyByExample.SoberSpace (sp64) :=
  propLogic14 _ _ _ Shared00.fact21 Shared01.fact755 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact143 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic4 _ _ fact142 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp64)))
private theorem fact144 : TopologyByExample.WellFilteredSpace (sp34) :=
  propLogic77 _ _ _ fact143 Shared02.fact670 («conditional_rule.sum-well-filtered» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact145 : TopologyByExample.SoberSpace (sp34) :=
  propLogic77 _ _ _ fact142 Shared02.fact664 («conditional_rule.sum-sober» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact146 : ¬(AlexandrovDiscrete (sp64)) :=
  have _h378 : Nonempty TopologyByExample.ArensSpace := inferInstance
  have _h379 : Nonempty ℚ := inferInstance
  propLogic56 _ _ _ Shared00.fact2 («conditional_rule.product-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact147 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic56 _ _ _ fact146 («conditional_rule.sum-alexandrov» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact148 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  have _h384 : Nonempty TopologyByExample.ArensSpace := inferInstance
  have _h385 : Nonempty ℚ := inferInstance
  propLogic58 _ _ _ _ _ Shared00.fact28 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact149 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic56 _ _ _ fact148 («conditional_rule.sum-scott» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact150 : ¬(TopologyByExample.BSpace (sp64)) :=
  have _h390 : Nonempty TopologyByExample.ArensSpace := inferInstance
  have _h391 : Nonempty ℚ := inferInstance
  propLogic56 _ _ _ Shared00.fact6 («conditional_rule.product-b-space» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact151 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic56 _ _ _ fact150 («conditional_rule.sum-b-space» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact152 : ¬(TopologyByExample.CSpace (sp64)) :=
  have _h396 : Nonempty TopologyByExample.ArensSpace := inferInstance
  have _h397 : Nonempty ℚ := inferInstance
  propLogic56 _ _ _ Shared00.fact5 («conditional_rule.product-c-space» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact153 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic56 _ _ _ fact152 («conditional_rule.sum-c-space» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact154 : ¬(TopologyByExample.CoreCompactSpace (sp64)) :=
  have _h402 : Nonempty TopologyByExample.ArensSpace := inferInstance
  have _h403 : Nonempty ℚ := inferInstance
  propLogic56 _ _ _ Shared00.fact22 («conditional_rule.product-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact155 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic56 _ _ _ fact154 («conditional_rule.sum-core-compact» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact156 : ¬(CompactSpace (sp64)) :=
  have _h408 : Nonempty TopologyByExample.ArensSpace := inferInstance
  have _h409 : Nonempty ℚ := inferInstance
  propLogic56 _ _ _ Shared00.fact18 («conditional_rule.product-compact» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact157 : ¬(CompactSpace (sp34)) :=
  propLogic56 _ _ _ fact156 («conditional_rule.sum-compact» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact158 : ¬(LocallyCompactSpace (sp64)) :=
  have _h414 : Nonempty TopologyByExample.ArensSpace := inferInstance
  have _h415 : Nonempty ℚ := inferInstance
  propLogic55 _ _ _ Shared00.fact19 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact159 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic56 _ _ _ fact158 («conditional_rule.sum-locally-compact» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact160 : ¬(PrespectralSpace (sp64)) :=
  have _h420 : Nonempty TopologyByExample.ArensSpace := inferInstance
  have _h421 : Nonempty ℚ := inferInstance
  propLogic56 _ _ _ Shared00.fact20 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact161 : ¬(PrespectralSpace (sp34)) :=
  propLogic56 _ _ _ fact160 («conditional_rule.sum-compact-open-basis» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact162 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic61 _ _ _ Shared03.fact1040 («conditional_rule.sum-coherent» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact163 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  have _h428 : Nonempty TopologyByExample.ArensSpace := inferInstance
  have _h429 : Nonempty ℚ := inferInstance
  propLogic56 _ _ _ Shared00.fact26 («conditional_rule.product-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact164 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic56 _ _ _ fact163 («conditional_rule.sum-noetherian» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact165 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic61 _ _ _ Shared02.fact673 («conditional_rule.sum-zero-dimensional» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact166 : ¬(Finite (sp64)) :=
  have _h436 : Nonempty TopologyByExample.ArensSpace := inferInstance
  have _h437 : Nonempty ℚ := inferInstance
  propLogic56 _ _ _ Shared00.fact25 («conditional_rule.product-finite» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact167 : ¬(Finite (sp34)) :=
  propLogic56 _ _ _ fact166 («conditional_rule.sum-finite» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact168 : Countable (sp64) :=
  propLogic14 _ _ _ Shared00.fact3 Shared01.fact626 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact169 : Countable (sp34) :=
  propLogic77 _ _ _ fact168 Shared03.fact1054 («conditional_rule.sum-countable» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact170 : ¬(FirstCountableTopology (sp64)) :=
  have _h446 : Nonempty ℚ := inferInstance
  propLogic19 _ _ Shared00.fact1 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact171 : ¬(FirstCountableTopology (sp34)) :=
  propLogic56 _ _ _ fact170 («conditional_rule.sum-first-countable» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact172 : ¬(SecondCountableTopology (sp64)) :=
  have _h451 : Nonempty ℚ := inferInstance
  propLogic19 _ _ Shared00.fact4 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact173 : ¬(SecondCountableTopology (sp34)) :=
  propLogic56 _ _ _ fact172 («conditional_rule.sum-second-countable» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact174 : ¬(BaireSpace (sp64)) :=
  have _h456 : Nonempty TopologyByExample.ArensSpace := inferInstance
  have _h457 : Nonempty ℚ := inferInstance
  propLogic72 _ _ _ _ _ _ _ Shared01.fact632 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact175 : ¬(BaireSpace (sp34)) :=
  propLogic56 _ _ _ fact174 («conditional_rule.sum-baire» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact176 : T0Space (sp64) :=
  propLogic14 _ _ _ Shared00.fact10 Shared01.fact664 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact177 : T0Space (sp34) :=
  propLogic77 _ _ _ fact176 Shared03.fact1073 («conditional_rule.sum-t0» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact178 : TopologyByExample.TDSpace (sp50) :=
  propLogic14 _ _ _ Shared00.fact27 Shared03.fact527 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact179 : TopologyByExample.TDSpace (sp43) :=
  propLogic75 _ _ _ Shared01.fact761 fact178 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp50)))
private theorem fact180 : ¬(T1Space (sp50)) :=
  have _h470 : Nonempty TopologyByExample.ArensSpace := inferInstance
  have _h471 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic61 _ _ _ Shared03.fact579 («conditional_rule.product-t1» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact181 : ¬(T1Space (sp43)) :=
  propLogic74 _ _ _ fact180 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp50)))
private theorem fact182 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have _h476 : Nonempty TopologyByExample.ArensSpace := inferInstance
  have _h477 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic63 _ _ _ Shared01.fact213 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact183 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic74 _ _ _ fact182 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp50)))
private theorem fact184 : ¬(T2Space (sp50)) :=
  have _h482 : Nonempty TopologyByExample.ArensSpace := inferInstance
  have _h483 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic61 _ _ _ Shared01.fact220 («conditional_rule.product-t2» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact185 : ¬(T2Space (sp43)) :=
  propLogic74 _ _ _ fact184 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp50)))
private theorem fact186 : TopologyByExample.DSpace (sp50) :=
  propLogic14 _ _ _ Shared00.fact24 Shared03.fact496 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact187 : TopologyByExample.DSpace (sp43) :=
  propLogic75 _ _ _ Shared01.fact757 fact186 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp50)))
private theorem fact188 : TopologyByExample.SoberSpace (sp50) :=
  propLogic14 _ _ _ Shared00.fact21 Shared03.fact497 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact189 : TopologyByExample.WellFilteredSpace (sp50) :=
  propLogic4 _ _ fact188 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp50)))
private theorem fact190 : TopologyByExample.WellFilteredSpace (sp43) :=
  propLogic75 _ _ _ Shared01.fact764 fact189 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp50)))
private theorem fact191 : TopologyByExample.SoberSpace (sp43) :=
  propLogic75 _ _ _ Shared01.fact755 fact188 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp50)))
private theorem fact192 : ¬(AlexandrovDiscrete (sp50)) :=
  have _h500 : Nonempty TopologyByExample.ArensSpace := inferInstance
  have _h501 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic56 _ _ _ Shared00.fact2 («conditional_rule.product-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact193 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic74 _ _ _ fact192 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp50)))
private theorem fact194 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  have _h506 : Nonempty TopologyByExample.ArensSpace := inferInstance
  have _h507 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic58 _ _ _ _ _ Shared00.fact28 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact195 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic74 _ _ _ fact194 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp50)))
private theorem fact196 : ¬(TopologyByExample.BSpace (sp50)) :=
  have _h512 : Nonempty TopologyByExample.ArensSpace := inferInstance
  have _h513 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic56 _ _ _ Shared00.fact6 («conditional_rule.product-b-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact197 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic74 _ _ _ fact196 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp50)))
private theorem fact198 : ¬(TopologyByExample.CSpace (sp50)) :=
  have _h518 : Nonempty TopologyByExample.ArensSpace := inferInstance
  have _h519 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic56 _ _ _ Shared00.fact5 («conditional_rule.product-c-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact199 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic74 _ _ _ fact198 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp50)))
private theorem fact200 : ¬(TopologyByExample.CoreCompactSpace (sp50)) :=
  have _h524 : Nonempty TopologyByExample.ArensSpace := inferInstance
  have _h525 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic56 _ _ _ Shared00.fact22 («conditional_rule.product-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact201 : ¬(TopologyByExample.CoreCompactSpace (sp43)) :=
  propLogic74 _ _ _ fact200 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp50)))
private theorem fact202 : ¬(CompactSpace (sp50)) :=
  have _h530 : Nonempty TopologyByExample.ArensSpace := inferInstance
  have _h531 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic56 _ _ _ Shared00.fact18 («conditional_rule.product-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact203 : ¬(CompactSpace (sp43)) :=
  propLogic74 _ _ _ fact202 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp50)))
private theorem fact204 : ¬(LocallyCompactSpace (sp50)) :=
  have _h536 : Nonempty TopologyByExample.ArensSpace := inferInstance
  have _h537 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic55 _ _ _ Shared00.fact19 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact205 : ¬(LocallyCompactSpace (sp43)) :=
  propLogic74 _ _ _ fact204 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp50)))
private theorem fact206 : ¬(PrespectralSpace (sp50)) :=
  have _h542 : Nonempty TopologyByExample.ArensSpace := inferInstance
  have _h543 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic56 _ _ _ Shared00.fact20 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact207 : ¬(PrespectralSpace (sp43)) :=
  propLogic74 _ _ _ fact206 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp50)))
private theorem fact208 : ¬(TopologyByExample.CoherentSpace (sp50)) :=
  have _h548 : Nonempty TopologyByExample.ArensSpace := inferInstance
  have _h549 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic54 _ _ _ _ _ Shared03.fact502 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact209 : ¬(TopologyByExample.CoherentSpace (sp43)) :=
  propLogic74 _ _ _ fact208 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp50)))
private theorem fact210 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  have _h554 : Nonempty TopologyByExample.ArensSpace := inferInstance
  have _h555 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic56 _ _ _ Shared00.fact26 («conditional_rule.product-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact211 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic74 _ _ _ fact210 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp50)))
private theorem fact212 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h560 : Nonempty TopologyByExample.ArensSpace := inferInstance
  have _h561 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic61 _ _ _ Shared01.fact223 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact213 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic74 _ _ _ fact212 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp50)))
private theorem fact214 : ¬(Finite (sp50)) :=
  have _h566 : Nonempty TopologyByExample.ArensSpace := inferInstance
  have _h567 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic56 _ _ _ Shared00.fact25 («conditional_rule.product-finite» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact215 : ¬(Finite (sp43)) :=
  propLogic74 _ _ _ fact214 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp50)))
private theorem fact216 : Countable (sp50) :=
  propLogic14 _ _ _ Shared00.fact3 Shared03.fact560 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact217 : Countable (sp43) :=
  propLogic75 _ _ _ Shared01.fact626 fact216 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp50)))
private theorem fact218 : ¬(FirstCountableTopology (sp50)) :=
  have _h576 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic19 _ _ Shared00.fact1 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact219 : ¬(FirstCountableTopology (sp43)) :=
  propLogic74 _ _ _ fact218 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp50)))
private theorem fact220 : ¬(SecondCountableTopology (sp50)) :=
  have _h581 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic19 _ _ Shared00.fact4 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact221 : ¬(SecondCountableTopology (sp43)) :=
  propLogic74 _ _ _ fact220 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp50)))
private theorem fact222 : ¬(BaireSpace (sp43)) :=
  propLogic73 _ _ _ Shared01.fact632 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp50)))
private theorem fact223 : T0Space (sp50) :=
  propLogic14 _ _ _ Shared00.fact10 Shared03.fact526 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact224 : T0Space (sp43) :=
  propLogic75 _ _ _ Shared01.fact664 fact223 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp50)))
private theorem fact225 : TopologyByExample.TDSpace (sp53) :=
  propLogic50 _ _ _ Shared00.fact27 Shared00.fact891 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact226 : T1Space (sp53) :=
  propLogic50 _ _ _ Shared00.fact23 Shared00.fact894 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact227 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic46 _ _ _ Shared00.fact885 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact228 : ¬(T2Space (sp53)) :=
  propLogic46 _ _ _ Shared00.fact896 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact229 : TopologyByExample.DSpace (sp53) :=
  propLogic50 _ _ _ Shared00.fact24 Shared00.fact883 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact230 : TopologyByExample.WellFilteredSpace (sp53) :=
  propLogic50 _ _ _ Shared00.fact29 Shared00.fact897 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact231 : TopologyByExample.SoberSpace (sp53) :=
  propLogic50 _ _ _ Shared00.fact21 Shared00.fact888 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact232 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic43 _ _ _ Shared00.fact2 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact233 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic43 _ _ _ Shared00.fact28 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact234 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic43 _ _ _ Shared00.fact6 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact235 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic43 _ _ _ Shared00.fact5 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact236 : ¬(TopologyByExample.CoreCompactSpace (sp53)) :=
  propLogic43 _ _ _ Shared00.fact22 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact237 : ¬(CompactSpace (sp53)) :=
  propLogic43 _ _ _ Shared00.fact18 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact238 : ¬(LocallyCompactSpace (sp53)) :=
  propLogic43 _ _ _ Shared00.fact19 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact239 : ¬(PrespectralSpace (sp53)) :=
  propLogic43 _ _ _ Shared00.fact20 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact240 : ¬(TopologyByExample.CoherentSpace (sp53)) :=
  propLogic46 _ _ _ Shared00.fact875 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact241 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic43 _ _ _ Shared00.fact26 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact242 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic46 _ _ _ Shared00.fact900 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact243 : ¬(Finite (sp53)) :=
  propLogic43 _ _ _ Shared00.fact25 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact244 : Countable (sp53) :=
  propLogic50 _ _ _ Shared00.fact3 Shared00.fact879 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact245 : ¬(FirstCountableTopology (sp53)) :=
  propLogic43 _ _ _ Shared00.fact1 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact246 : ¬(SecondCountableTopology (sp53)) :=
  propLogic43 _ _ _ Shared00.fact4 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact247 : ¬(BaireSpace (sp53)) :=
  propLogic46 _ _ _ Shared00.fact873 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact248 : T0Space (sp53) :=
  propLogic50 _ _ _ Shared00.fact10 Shared00.fact893 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact249 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic73 _ _ _ Shared03.fact979 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact250 : ¬(T1Space (sp1)) :=
  propLogic73 _ _ _ Shared03.fact983 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact251 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic73 _ _ _ Shared03.fact975 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact252 : ¬(T2Space (sp1)) :=
  propLogic73 _ _ _ Shared03.fact985 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact253 : ¬(TopologyByExample.DSpace (sp46)) :=
  have _h649 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h650 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic61 _ _ _ Shared03.fact762 («conditional_rule.product-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact254 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic46 _ _ _ fact253 («conditional_rule.sum-d-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact255 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic74 _ _ _ fact254 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact256 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  have _h657 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h658 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic58 _ _ _ _ _ Shared02.fact264 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact257 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic46 _ _ _ fact256 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact258 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic74 _ _ _ fact257 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact259 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  have _h665 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h666 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic56 _ _ _ Shared02.fact265 («conditional_rule.product-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact260 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic46 _ _ _ fact259 («conditional_rule.sum-sober» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact261 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic74 _ _ _ fact260 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact262 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic73 _ _ _ Shared03.fact1030 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact263 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  have _h675 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h676 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic58 _ _ _ _ _ Shared02.fact260 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact264 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic46 _ _ _ fact263 («conditional_rule.sum-scott» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact265 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic74 _ _ _ fact264 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact266 : ¬(TopologyByExample.BSpace (sp46)) :=
  have _h683 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h684 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic56 _ _ _ Shared02.fact239 («conditional_rule.product-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact267 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic46 _ _ _ fact266 («conditional_rule.sum-b-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact268 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic74 _ _ _ fact267 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact269 : ¬(TopologyByExample.CSpace (sp46)) :=
  have _h691 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h692 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic56 _ _ _ Shared02.fact238 («conditional_rule.product-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact270 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic46 _ _ _ fact269 («conditional_rule.sum-c-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact271 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic74 _ _ _ fact270 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact272 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic14 _ _ _ Shared02.fact250 Shared03.fact759 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact273 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic50 _ _ _ Shared03.fact627 fact272 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact274 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic75 _ _ _ Shared03.fact1050 fact273 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact275 : ¬(CompactSpace (sp8)) :=
  propLogic43 _ _ _ Shared03.fact625 («conditional_rule.sum-compact» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact276 : ¬(CompactSpace (sp1)) :=
  propLogic74 _ _ _ fact275 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact277 : LocallyCompactSpace (sp46) :=
  propLogic14 _ _ _ Shared02.fact249 Shared03.fact758 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact278 : LocallyCompactSpace (sp8) :=
  propLogic50 _ _ _ Shared03.fact633 fact277 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact279 : LocallyCompactSpace (sp1) :=
  propLogic75 _ _ _ Shared03.fact958 fact278 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact280 : PrespectralSpace (sp46) :=
  propLogic14 _ _ _ Shared02.fact247 Shared03.fact1046 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact281 : PrespectralSpace (sp8) :=
  propLogic50 _ _ _ Shared03.fact626 fact280 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact282 : PrespectralSpace (sp1) :=
  propLogic75 _ _ _ Shared03.fact1047 fact281 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact283 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic43 _ _ _ Shared03.fact624 («conditional_rule.sum-coherent» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact284 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic74 _ _ _ fact283 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact285 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic43 _ _ _ Shared03.fact634 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact286 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic74 _ _ _ fact285 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact287 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic73 _ _ _ Shared03.fact989 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact288 : ¬(Finite (sp1)) :=
  propLogic73 _ _ _ Shared03.fact974 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact289 : Countable (sp46) :=
  propLogic14 _ _ _ Shared02.fact763 Shared03.fact1053 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact290 : Countable (sp8) :=
  propLogic50 _ _ _ Shared03.fact628 fact289 («conditional_rule.sum-countable» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact291 : Countable (sp1) :=
  propLogic75 _ _ _ Shared03.fact968 fact290 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact292 : ¬(FirstCountableTopology (sp46)) :=
  have _h739 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic19 _ _ Shared02.fact235 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact293 : ¬(FirstCountableTopology (sp8)) :=
  propLogic46 _ _ _ fact292 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact294 : ¬(FirstCountableTopology (sp1)) :=
  propLogic74 _ _ _ fact293 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact295 : ¬(SecondCountableTopology (sp46)) :=
  have _h746 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic19 _ _ Shared02.fact262 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact296 : ¬(SecondCountableTopology (sp8)) :=
  propLogic46 _ _ _ fact295 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact297 : ¬(SecondCountableTopology (sp1)) :=
  propLogic74 _ _ _ fact296 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact298 : ¬(BaireSpace (sp46)) :=
  have _h753 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h754 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic53 _ _ _ _ _ _ _ Shared02.fact241 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact299 : ¬(BaireSpace (sp8)) :=
  propLogic46 _ _ _ fact298 («conditional_rule.sum-baire» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact300 : ¬(BaireSpace (sp1)) :=
  propLogic74 _ _ _ fact299 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact301 : T0Space (sp46) :=
  propLogic14 _ _ _ Shared02.fact269 Shared03.fact773 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact302 : T0Space (sp8) :=
  propLogic50 _ _ _ Shared03.fact639 fact301 («conditional_rule.sum-t0» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact303 : T0Space (sp1) :=
  propLogic75 _ _ _ Shared03.fact981 fact302 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact304 : TopologyByExample.TDSpace (sp46) :=
  propLogic14 _ _ _ Shared02.fact267 Shared03.fact777 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact305 : TopologyByExample.TDSpace (sp8) :=
  propLogic50 _ _ _ Shared03.fact638 fact304 («conditional_rule.sum-t-d» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact306 : ¬(T1Space (sp46)) :=
  have _h770 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h771 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic61 _ _ _ Shared03.fact780 («conditional_rule.product-t1» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact307 : ¬(T1Space (sp8)) :=
  propLogic46 _ _ _ fact306 («conditional_rule.sum-t1» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact308 : ¬(TopologyByExample.KCSpace (sp46)) :=
  have _h776 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h777 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic55 _ _ _ Shared02.fact769 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact309 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic46 _ _ _ fact308 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact310 : ¬(T2Space (sp46)) :=
  have _h782 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h783 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic56 _ _ _ Shared02.fact781 («conditional_rule.product-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact311 : ¬(T2Space (sp8)) :=
  propLogic46 _ _ _ fact310 («conditional_rule.sum-t2» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact312 : ¬(AlexandrovDiscrete (sp46)) :=
  have _h788 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h789 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic56 _ _ _ Shared02.fact236 («conditional_rule.product-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact313 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic46 _ _ _ fact312 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact314 : ¬(ZeroDimensionalSpace (sp46)) :=
  have _h794 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h795 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic56 _ _ _ Shared02.fact785 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact315 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic46 _ _ _ fact314 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact316 : ¬(Finite (sp46)) :=
  have _h800 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h801 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic56 _ _ _ Shared02.fact255 («conditional_rule.product-finite» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact317 : ¬(Finite (sp8)) :=
  propLogic46 _ _ _ fact316 («conditional_rule.sum-finite» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact318 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic46 _ _ _ Shared01.fact436 («conditional_rule.sum-t-d» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact319 : ¬(T1Space (sp45)) :=
  have _h808 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h809 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic61 _ _ _ Shared03.fact983 («conditional_rule.product-t1» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact320 : ¬(T1Space (sp7)) :=
  propLogic46 _ _ _ fact319 («conditional_rule.sum-t1» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact321 : ¬(TopologyByExample.KCSpace (sp45)) :=
  have _h814 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h815 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic55 _ _ _ Shared02.fact769 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact322 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic46 _ _ _ fact321 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact323 : ¬(T2Space (sp45)) :=
  have _h820 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h821 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic56 _ _ _ Shared02.fact781 («conditional_rule.product-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact324 : ¬(T2Space (sp7)) :=
  propLogic46 _ _ _ fact323 («conditional_rule.sum-t2» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact325 : TopologyByExample.DSpace (sp45) :=
  propLogic14 _ _ _ Shared02.fact253 Shared03.fact959 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact326 : TopologyByExample.DSpace (sp7) :=
  propLogic50 _ _ _ Shared03.fact629 fact325 («conditional_rule.sum-d-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact327 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  have _h830 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h831 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic58 _ _ _ _ _ Shared02.fact264 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact328 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic46 _ _ _ fact327 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact329 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  have _h836 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h837 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic56 _ _ _ Shared02.fact265 («conditional_rule.product-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact330 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic46 _ _ _ fact329 («conditional_rule.sum-sober» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact331 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic46 _ _ _ Shared01.fact419 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact332 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  have _h844 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h845 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic58 _ _ _ _ _ Shared02.fact260 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact333 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic46 _ _ _ fact332 («conditional_rule.sum-scott» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact334 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic46 _ _ _ Shared01.fact420 («conditional_rule.sum-b-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact335 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic46 _ _ _ Shared01.fact422 («conditional_rule.sum-c-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact336 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic50 _ _ _ Shared03.fact627 Shared01.fact431 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact337 : ¬(CompactSpace (sp7)) :=
  propLogic43 _ _ _ Shared03.fact625 («conditional_rule.sum-compact» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact338 : LocallyCompactSpace (sp7) :=
  propLogic50 _ _ _ Shared03.fact633 Shared01.fact434 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact339 : PrespectralSpace (sp7) :=
  propLogic50 _ _ _ Shared03.fact626 Shared01.fact428 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact340 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic43 _ _ _ Shared03.fact624 («conditional_rule.sum-coherent» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact341 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic43 _ _ _ Shared03.fact634 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact342 : ¬(ZeroDimensionalSpace (sp45)) :=
  have _h866 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h867 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic56 _ _ _ Shared02.fact785 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact343 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic46 _ _ _ fact342 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact344 : ¬(Finite (sp45)) :=
  have _h872 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h873 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic56 _ _ _ Shared02.fact255 («conditional_rule.product-finite» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact345 : ¬(Finite (sp7)) :=
  propLogic46 _ _ _ fact344 («conditional_rule.sum-finite» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact346 : Countable (sp7) :=
  propLogic50 _ _ _ Shared03.fact628 Shared01.fact432 («conditional_rule.sum-countable» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact347 : ¬(FirstCountableTopology (sp7)) :=
  propLogic46 _ _ _ Shared01.fact433 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact348 : ¬(SecondCountableTopology (sp7)) :=
  propLogic46 _ _ _ Shared01.fact435 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact349 : ¬(BaireSpace (sp7)) :=
  propLogic46 _ _ _ Shared01.fact421 («conditional_rule.sum-baire» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact350 : T0Space (sp7) :=
  propLogic50 _ _ _ Shared03.fact639 Shared01.fact437 («conditional_rule.sum-t0» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact351 : TopologyByExample.TDSpace (sp28) :=
  propLogic50 _ _ _ Shared03.fact187 Shared01.fact691 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact352 : ¬(T1Space (sp28)) :=
  propLogic43 _ _ _ Shared03.fact189 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact353 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic43 _ _ _ Shared03.fact177 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact354 : ¬(T2Space (sp28)) :=
  propLogic43 _ _ _ Shared03.fact190 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact355 : TopologyByExample.DSpace (sp28) :=
  propLogic50 _ _ _ Shared03.fact171 Shared01.fact682 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact356 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic46 _ _ _ Shared01.fact700 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact357 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic46 _ _ _ Shared01.fact687 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact358 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic46 _ _ _ fact112 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact359 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic46 _ _ _ fact114 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact360 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic46 _ _ _ fact116 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact361 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic46 _ _ _ fact118 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact362 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic50 _ _ _ Shared03.fact169 Shared01.fact680 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact363 : ¬(CompactSpace (sp28)) :=
  propLogic43 _ _ _ Shared03.fact165 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact364 : LocallyCompactSpace (sp28) :=
  propLogic50 _ _ _ Shared03.fact168 Shared01.fact685 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact365 : PrespectralSpace (sp28) :=
  propLogic50 _ _ _ Shared03.fact166 Shared01.fact677 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact366 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic46 _ _ _ Shared01.fact673 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact367 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic43 _ _ _ Shared03.fact178 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact368 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic43 _ _ _ Shared03.fact176 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact369 : ¬(Finite (sp28)) :=
  propLogic43 _ _ _ Shared03.fact172 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact370 : Countable (sp28) :=
  propLogic50 _ _ _ Shared03.fact170 fact130 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact371 : ¬(FirstCountableTopology (sp28)) :=
  propLogic46 _ _ _ Shared01.fact683 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact372 : ¬(SecondCountableTopology (sp28)) :=
  propLogic46 _ _ _ Shared01.fact686 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact373 : ¬(BaireSpace (sp28)) :=
  propLogic46 _ _ _ Shared01.fact671 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact374 : T0Space (sp28) :=
  propLogic50 _ _ _ Shared03.fact186 Shared01.fact692 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact375 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic43 _ _ _ Shared03.fact1071 («conditional_rule.sum-t-d» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact376 : ¬(T1Space (sp9)) :=
  propLogic46 _ _ _ fact306 («conditional_rule.sum-t1» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact377 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic46 _ _ _ fact308 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact378 : ¬(T2Space (sp9)) :=
  propLogic46 _ _ _ fact310 («conditional_rule.sum-t2» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact379 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic46 _ _ _ fact253 («conditional_rule.sum-d-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact380 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic46 _ _ _ fact256 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact381 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic46 _ _ _ fact259 («conditional_rule.sum-sober» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact382 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic46 _ _ _ fact312 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact383 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic46 _ _ _ fact263 («conditional_rule.sum-scott» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact384 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic46 _ _ _ fact266 («conditional_rule.sum-b-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact385 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic46 _ _ _ fact269 («conditional_rule.sum-c-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact386 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic50 _ _ _ Shared03.fact1051 fact272 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact387 : CompactSpace (sp46) :=
  propLogic14 _ _ _ Shared02.fact753 Shared03.fact752 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact388 : CompactSpace (sp9) :=
  propLogic50 _ _ _ Shared03.fact1044 fact387 («conditional_rule.sum-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact389 : LocallyCompactSpace (sp9) :=
  propLogic50 _ _ _ Shared03.fact1060 fact277 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact390 : PrespectralSpace (sp9) :=
  propLogic50 _ _ _ Shared03.fact1048 fact280 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact391 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic43 _ _ _ Shared03.fact1040 («conditional_rule.sum-coherent» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact392 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic43 _ _ _ Shared02.fact661 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact393 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic46 _ _ _ fact314 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact394 : ¬(Finite (sp9)) :=
  propLogic46 _ _ _ fact316 («conditional_rule.sum-finite» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact395 : Countable (sp9) :=
  propLogic50 _ _ _ Shared03.fact1054 fact289 («conditional_rule.sum-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact396 : ¬(FirstCountableTopology (sp9)) :=
  propLogic46 _ _ _ fact292 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact397 : ¬(SecondCountableTopology (sp9)) :=
  propLogic46 _ _ _ fact295 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact398 : ¬(BaireSpace (sp9)) :=
  propLogic46 _ _ _ fact298 («conditional_rule.sum-baire» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact399 : T0Space (sp9) :=
  propLogic50 _ _ _ Shared03.fact1073 fact301 («conditional_rule.sum-t0» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact400 : TopologyByExample.TDSpace (sp29) :=
  propLogic75 _ _ _ Shared02.fact344 fact304 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact401 : ¬(T1Space (sp29)) :=
  propLogic73 _ _ _ Shared03.fact696 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact402 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic73 _ _ _ Shared03.fact683 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact403 : ¬(T2Space (sp29)) :=
  propLogic73 _ _ _ Shared03.fact698 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact404 : ¬(TopologyByExample.DSpace (sp29)) :=
  propLogic74 _ _ _ fact253 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact405 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic74 _ _ _ fact256 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact406 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic74 _ _ _ fact259 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact407 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic74 _ _ _ fact312 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact408 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic74 _ _ _ fact263 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact409 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic74 _ _ _ fact266 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact410 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic74 _ _ _ fact269 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact411 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic75 _ _ _ Shared03.fact677 fact272 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact412 : CompactSpace (sp29) :=
  propLogic75 _ _ _ Shared03.fact1042 fact387 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact413 : LocallyCompactSpace (sp29) :=
  propLogic75 _ _ _ Shared03.fact676 fact277 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact414 : PrespectralSpace (sp29) :=
  propLogic75 _ _ _ Shared03.fact674 fact280 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact415 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic73 _ _ _ Shared03.fact670 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact416 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic73 _ _ _ Shared02.fact337 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact417 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic73 _ _ _ Shared03.fact703 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact418 : ¬(Finite (sp29)) :=
  propLogic73 _ _ _ Shared02.fact332 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact419 : Countable (sp29) :=
  propLogic75 _ _ _ Shared03.fact692 fact289 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact420 : ¬(FirstCountableTopology (sp29)) :=
  propLogic74 _ _ _ fact292 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact421 : ¬(SecondCountableTopology (sp29)) :=
  propLogic74 _ _ _ fact295 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact422 : ¬(BaireSpace (sp29)) :=
  propLogic74 _ _ _ fact298 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact423 : T0Space (sp29) :=
  propLogic75 _ _ _ Shared03.fact690 fact301 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact424 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic43 _ _ _ Shared03.fact979 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact425 : ¬(T1Space (sp25)) :=
  propLogic43 _ _ _ Shared03.fact983 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact426 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic43 _ _ _ Shared03.fact975 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact427 : ¬(T2Space (sp25)) :=
  propLogic43 _ _ _ Shared03.fact985 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact428 : TopologyByExample.DSpace (sp25) :=
  propLogic50 _ _ _ Shared03.fact959 Shared01.fact682 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact429 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic46 _ _ _ Shared01.fact700 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact430 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic46 _ _ _ Shared01.fact687 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact431 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic43 _ _ _ Shared03.fact1030 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact432 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic46 _ _ _ fact114 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact433 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic46 _ _ _ fact116 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact434 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic46 _ _ _ fact118 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact435 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic50 _ _ _ Shared03.fact1050 Shared01.fact680 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact436 : CompactSpace (sp48) :=
  propLogic15 _ _ _ Shared03.fact1042 Shared02.fact753 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact437 : CompactSpace (sp25) :=
  propLogic50 _ _ _ Shared03.fact1043 fact436 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact438 : LocallyCompactSpace (sp25) :=
  propLogic50 _ _ _ Shared03.fact958 Shared01.fact685 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact439 : PrespectralSpace (sp25) :=
  propLogic50 _ _ _ Shared03.fact1047 Shared01.fact677 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact440 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic46 _ _ _ Shared01.fact673 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact441 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic46 _ _ _ fact125 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact442 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic43 _ _ _ Shared03.fact989 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact443 : ¬(Finite (sp25)) :=
  propLogic43 _ _ _ Shared03.fact974 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact444 : Countable (sp25) :=
  propLogic50 _ _ _ Shared03.fact968 fact130 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact445 : ¬(FirstCountableTopology (sp25)) :=
  propLogic46 _ _ _ Shared01.fact683 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact446 : ¬(SecondCountableTopology (sp25)) :=
  propLogic46 _ _ _ Shared01.fact686 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact447 : ¬(BaireSpace (sp25)) :=
  propLogic46 _ _ _ Shared01.fact671 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact448 : T0Space (sp25) :=
  propLogic50 _ _ _ Shared03.fact981 Shared01.fact692 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact449 : TopologyByExample.TDSpace (sp40) :=
  propLogic75 _ _ _ Shared01.fact761 fact304 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp46)))
private theorem fact450 : ¬(T1Space (sp40)) :=
  propLogic74 _ _ _ fact306 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp46)))
private theorem fact451 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic74 _ _ _ fact308 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp46)))
private theorem fact452 : ¬(T2Space (sp40)) :=
  propLogic74 _ _ _ fact310 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp46)))
private theorem fact453 : ¬(TopologyByExample.DSpace (sp40)) :=
  propLogic74 _ _ _ fact253 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp46)))
private theorem fact454 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic74 _ _ _ fact256 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp46)))
private theorem fact455 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic74 _ _ _ fact259 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp46)))
private theorem fact456 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic74 _ _ _ fact312 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp46)))
private theorem fact457 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic74 _ _ _ fact263 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp46)))
private theorem fact458 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic74 _ _ _ fact266 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp46)))
private theorem fact459 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic74 _ _ _ fact269 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp46)))
private theorem fact460 : ¬(TopologyByExample.CoreCompactSpace (sp40)) :=
  propLogic73 _ _ _ Shared01.fact756 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp46)))
private theorem fact461 : ¬(CompactSpace (sp40)) :=
  propLogic73 _ _ _ Shared01.fact747 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp46)))
private theorem fact462 : ¬(LocallyCompactSpace (sp40)) :=
  propLogic73 _ _ _ Shared01.fact631 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp46)))
private theorem fact463 : ¬(PrespectralSpace (sp40)) :=
  propLogic73 _ _ _ Shared01.fact748 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp46)))
private theorem fact464 : TopologicalSpace.NoetherianSpace (sp46) :=
  propLogic14 _ _ _ Shared02.fact244 Shared03.fact751 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact465 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic3 _ _ fact464 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (sp46)))
private theorem fact466 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic75 _ _ _ Shared01.fact746 fact465 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp46)))
private theorem fact467 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic73 _ _ _ Shared01.fact760 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp46)))
private theorem fact468 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic74 _ _ _ fact314 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp46)))
private theorem fact469 : ¬(Finite (sp40)) :=
  propLogic74 _ _ _ fact316 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp46)))
private theorem fact470 : Countable (sp40) :=
  propLogic75 _ _ _ Shared01.fact626 fact289 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp46)))
private theorem fact471 : ¬(FirstCountableTopology (sp40)) :=
  propLogic74 _ _ _ fact292 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp46)))
private theorem fact472 : ¬(SecondCountableTopology (sp40)) :=
  propLogic74 _ _ _ fact295 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp46)))
private theorem fact473 : ¬(BaireSpace (sp40)) :=
  propLogic74 _ _ _ fact298 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp46)))
private theorem fact474 : T0Space (sp40) :=
  propLogic75 _ _ _ Shared01.fact664 fact301 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp46)))
private theorem fact475 : TopologyByExample.TDSpace (sp44) :=
  propLogic50 _ _ _ Shared01.fact761 Shared02.fact268 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp52)))
private theorem fact476 : ¬(T1Space (sp44)) :=
  propLogic46 _ _ _ Shared02.fact271 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp52)))
private theorem fact477 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic46 _ _ _ Shared02.fact258 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp52)))
private theorem fact478 : ¬(T2Space (sp44)) :=
  propLogic46 _ _ _ Shared02.fact272 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp52)))
private theorem fact479 : TopologyByExample.DSpace (sp44) :=
  propLogic50 _ _ _ Shared01.fact757 Shared02.fact254 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp52)))
private theorem fact480 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic46 _ _ _ Shared02.fact273 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp52)))
private theorem fact481 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic46 _ _ _ Shared02.fact266 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp52)))
private theorem fact482 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic46 _ _ _ Shared02.fact237 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp52)))
private theorem fact483 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic46 _ _ _ Shared02.fact261 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp52)))
private theorem fact484 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic46 _ _ _ Shared02.fact240 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp52)))
private theorem fact485 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic46 _ _ _ Shared02.fact243 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp52)))
private theorem fact486 : ¬(TopologyByExample.CoreCompactSpace (sp44)) :=
  propLogic43 _ _ _ Shared01.fact756 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp52)))
private theorem fact487 : ¬(CompactSpace (sp44)) :=
  propLogic43 _ _ _ Shared01.fact747 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp52)))
private theorem fact488 : ¬(LocallyCompactSpace (sp44)) :=
  propLogic43 _ _ _ Shared01.fact631 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp52)))
private theorem fact489 : ¬(PrespectralSpace (sp44)) :=
  propLogic43 _ _ _ Shared01.fact748 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp52)))
private theorem fact490 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic50 _ _ _ Shared01.fact746 Shared02.fact246 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp52)))
private theorem fact491 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic43 _ _ _ Shared01.fact760 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp52)))
private theorem fact492 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic46 _ _ _ Shared02.fact274 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp52)))
private theorem fact493 : ¬(Finite (sp44)) :=
  propLogic46 _ _ _ Shared02.fact256 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp52)))
private theorem fact494 : Countable (sp52) :=
  propLogic12 _ _ Shared02.fact763 («conditional_rule.open-extension-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact495 : Countable (sp44) :=
  propLogic50 _ _ _ Shared01.fact626 fact494 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp52)))
private theorem fact496 : ¬(FirstCountableTopology (sp44)) :=
  propLogic46 _ _ _ Shared02.fact257 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp52)))
private theorem fact497 : ¬(SecondCountableTopology (sp44)) :=
  propLogic46 _ _ _ Shared02.fact263 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp52)))
private theorem fact498 : ¬(BaireSpace (sp44)) :=
  propLogic46 _ _ _ Shared02.fact242 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp52)))
private theorem fact499 : T0Space (sp44) :=
  propLogic50 _ _ _ Shared01.fact664 Shared02.fact270 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp52)))
private theorem fact500 : TopologyByExample.TDSpace (sp61) :=
  propLogic50 _ _ _ Shared01.fact761 Shared02.fact267 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact501 : T1Space (sp61) :=
  propLogic50 _ _ _ Shared01.fact647 Shared02.fact252 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact502 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic46 _ _ _ Shared02.fact769 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact503 : ¬(T2Space (sp61)) :=
  propLogic46 _ _ _ Shared02.fact781 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact504 : TopologyByExample.DSpace (sp61) :=
  propLogic50 _ _ _ Shared01.fact757 Shared02.fact253 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact505 : ¬(TopologyByExample.WellFilteredSpace (sp61)) :=
  propLogic46 _ _ _ Shared02.fact264 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact506 : ¬(TopologyByExample.SoberSpace (sp61)) :=
  propLogic46 _ _ _ Shared02.fact265 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact507 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic46 _ _ _ Shared02.fact236 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact508 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic46 _ _ _ Shared02.fact260 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact509 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic46 _ _ _ Shared02.fact239 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact510 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic46 _ _ _ Shared02.fact238 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact511 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  propLogic43 _ _ _ Shared01.fact756 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact512 : ¬(CompactSpace (sp61)) :=
  propLogic43 _ _ _ Shared01.fact747 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact513 : ¬(LocallyCompactSpace (sp61)) :=
  propLogic43 _ _ _ Shared01.fact631 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact514 : ¬(PrespectralSpace (sp61)) :=
  propLogic43 _ _ _ Shared01.fact748 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact515 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic50 _ _ _ Shared01.fact746 Shared02.fact245 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact516 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic43 _ _ _ Shared01.fact760 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact517 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic46 _ _ _ Shared02.fact785 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact518 : ¬(Finite (sp61)) :=
  propLogic46 _ _ _ Shared02.fact255 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact519 : Countable (sp61) :=
  propLogic50 _ _ _ Shared01.fact626 Shared02.fact763 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact520 : ¬(FirstCountableTopology (sp61)) :=
  propLogic46 _ _ _ Shared02.fact235 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact521 : ¬(SecondCountableTopology (sp61)) :=
  propLogic46 _ _ _ Shared02.fact262 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact522 : ¬(BaireSpace (sp61)) :=
  propLogic46 _ _ _ Shared02.fact241 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact523 : T0Space (sp61) :=
  propLogic50 _ _ _ Shared01.fact664 Shared02.fact269 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact524 : ¬(TopologyByExample.TDSpace (sp54)) :=
  propLogic73 _ _ _ Shared03.fact979 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact525 : ¬(T1Space (sp54)) :=
  propLogic73 _ _ _ Shared03.fact983 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact526 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic73 _ _ _ Shared03.fact975 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact527 : ¬(T2Space (sp54)) :=
  propLogic73 _ _ _ Shared03.fact985 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact528 : TopologyByExample.DSpace (sp54) :=
  propLogic75 _ _ _ Shared03.fact959 fact140 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact529 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic75 _ _ _ Shared03.fact961 fact143 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact530 : TopologyByExample.SoberSpace (sp54) :=
  propLogic75 _ _ _ Shared03.fact960 fact142 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact531 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic73 _ _ _ Shared03.fact1030 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact532 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic74 _ _ _ fact148 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact533 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic74 _ _ _ fact150 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact534 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic74 _ _ _ fact152 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact535 : ¬(TopologyByExample.CoreCompactSpace (sp54)) :=
  propLogic74 _ _ _ fact154 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact536 : ¬(CompactSpace (sp54)) :=
  propLogic74 _ _ _ fact156 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact537 : ¬(LocallyCompactSpace (sp54)) :=
  propLogic74 _ _ _ fact158 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact538 : ¬(PrespectralSpace (sp54)) :=
  propLogic74 _ _ _ fact160 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact539 : T2Space (sp64) :=
  propLogic14 _ _ _ Shared00.fact12 Shared01.fact629 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact540 : TopologyByExample.KCSpace (sp64) :=
  propLogic3 _ _ fact539 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (sp64)))
private theorem fact541 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic3 _ _ fact540 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp64)))
private theorem fact542 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic75 _ _ _ Shared03.fact965 fact541 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact543 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic74 _ _ _ fact163 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact544 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic73 _ _ _ Shared03.fact989 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact545 : ¬(Finite (sp54)) :=
  propLogic73 _ _ _ Shared03.fact974 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact546 : Countable (sp54) :=
  propLogic75 _ _ _ Shared03.fact968 fact168 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact547 : ¬(FirstCountableTopology (sp54)) :=
  propLogic74 _ _ _ fact170 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact548 : ¬(SecondCountableTopology (sp54)) :=
  propLogic74 _ _ _ fact172 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact549 : ¬(BaireSpace (sp54)) :=
  propLogic74 _ _ _ fact174 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact550 : T0Space (sp54) :=
  propLogic75 _ _ _ Shared03.fact981 fact176 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact551 : TopologyByExample.TDSpace (sp59) :=
  propLogic12 _ _ Shared00.fact27 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.ArensSpace)))
private theorem fact552 : TopologyByExample.TDSpace (sp55) :=
  propLogic50 _ _ _ Shared01.fact761 fact551 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp59)))
private theorem fact553 : ¬(T1Space (sp59)) :=
  have _h1292 : Nonempty TopologyByExample.ArensSpace := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.ArensSpace)))
private theorem fact554 : ¬(T1Space (sp55)) :=
  propLogic46 _ _ _ fact553 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp59)))
private theorem fact555 : ¬(TopologyByExample.KCSpace (sp59)) :=
  have _h1297 : Nonempty TopologyByExample.ArensSpace := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.ArensSpace)))
private theorem fact556 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic46 _ _ _ fact555 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp59)))
private theorem fact557 : ¬(T2Space (sp59)) :=
  have _h1302 : Nonempty TopologyByExample.ArensSpace := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.ArensSpace)))
private theorem fact558 : ¬(T2Space (sp55)) :=
  propLogic46 _ _ _ fact557 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp59)))
private theorem fact559 : TopologyByExample.DSpace (sp59) :=
  propLogic12 _ _ Shared00.fact24 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.ArensSpace)))
private theorem fact560 : TopologyByExample.DSpace (sp55) :=
  propLogic50 _ _ _ Shared01.fact757 fact559 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp59)))
private theorem fact561 : TopologyByExample.WellFilteredSpace (sp59) :=
  propLogic12 _ _ Shared00.fact29 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.ArensSpace)))
private theorem fact562 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic50 _ _ _ Shared01.fact764 fact561 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp59)))
private theorem fact563 : TopologyByExample.SoberSpace (sp59) :=
  propLogic12 _ _ Shared00.fact21 («conditional_rule.open-extension-sober» (X := (TopologyByExample.ArensSpace)))
private theorem fact564 : TopologyByExample.SoberSpace (sp55) :=
  propLogic50 _ _ _ Shared01.fact755 fact563 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp59)))
private theorem fact565 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic44 _ _ Shared00.fact2 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.ArensSpace)))
private theorem fact566 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic46 _ _ _ fact565 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp59)))
private theorem fact567 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic44 _ _ Shared00.fact28 («conditional_rule.open-extension-scott» (X := (TopologyByExample.ArensSpace)))
private theorem fact568 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic46 _ _ _ fact567 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp59)))
private theorem fact569 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic44 _ _ Shared00.fact6 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.ArensSpace)))
private theorem fact570 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic46 _ _ _ fact569 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp59)))
private theorem fact571 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic44 _ _ Shared00.fact5 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.ArensSpace)))
private theorem fact572 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic46 _ _ _ fact571 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp59)))
private theorem fact573 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  propLogic44 _ _ Shared00.fact22 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.ArensSpace)))
private theorem fact574 : ¬(TopologyByExample.CoreCompactSpace (sp55)) :=
  propLogic46 _ _ _ fact573 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp59)))
private theorem fact575 : ¬(CompactSpace (sp55)) :=
  propLogic43 _ _ _ Shared01.fact747 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp59)))
private theorem fact576 : ¬(LocallyCompactSpace (sp59)) :=
  propLogic44 _ _ Shared00.fact19 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.ArensSpace)))
private theorem fact577 : ¬(LocallyCompactSpace (sp55)) :=
  propLogic46 _ _ _ fact576 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp59)))
private theorem fact578 : ¬(PrespectralSpace (sp59)) :=
  propLogic44 _ _ Shared00.fact20 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.ArensSpace)))
private theorem fact579 : ¬(PrespectralSpace (sp55)) :=
  propLogic46 _ _ _ fact578 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp59)))
private theorem fact580 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic12 _ _ Shared00.fact14 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.ArensSpace)))
private theorem fact581 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic50 _ _ _ Shared01.fact746 fact580 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp59)))
private theorem fact582 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic44 _ _ Shared00.fact26 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.ArensSpace)))
private theorem fact583 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic46 _ _ _ fact582 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp59)))
private theorem fact584 : ¬(ZeroDimensionalSpace (sp59)) :=
  have _h1357 : Nonempty TopologyByExample.ArensSpace := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.ArensSpace)))
private theorem fact585 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic46 _ _ _ fact584 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp59)))
private theorem fact586 : ¬(Finite (sp59)) :=
  propLogic44 _ _ Shared00.fact25 («conditional_rule.open-extension-finite» (X := (TopologyByExample.ArensSpace)))
private theorem fact587 : ¬(Finite (sp55)) :=
  propLogic46 _ _ _ fact586 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp59)))
private theorem fact588 : Countable (sp59) :=
  propLogic12 _ _ Shared00.fact3 («conditional_rule.open-extension-countable» (X := (TopologyByExample.ArensSpace)))
private theorem fact589 : Countable (sp55) :=
  propLogic50 _ _ _ Shared01.fact626 fact588 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp59)))
private theorem fact590 : ¬(FirstCountableTopology (sp59)) :=
  propLogic44 _ _ Shared00.fact1 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.ArensSpace)))
private theorem fact591 : ¬(FirstCountableTopology (sp55)) :=
  propLogic46 _ _ _ fact590 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp59)))
private theorem fact592 : ¬(SecondCountableTopology (sp59)) :=
  propLogic44 _ _ Shared00.fact4 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.ArensSpace)))
private theorem fact593 : ¬(SecondCountableTopology (sp55)) :=
  propLogic46 _ _ _ fact592 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp59)))
private theorem fact594 : ¬(BaireSpace (sp55)) :=
  propLogic43 _ _ _ Shared01.fact632 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp59)))
private theorem fact595 : T0Space (sp59) :=
  propLogic12 _ _ Shared00.fact10 («conditional_rule.open-extension-t0» (X := (TopologyByExample.ArensSpace)))
private theorem fact596 : T0Space (sp55) :=
  propLogic50 _ _ _ Shared01.fact664 fact595 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp59)))
private theorem fact597 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic73 _ _ _ Shared03.fact979 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact598 : ¬(T1Space (sp10)) :=
  propLogic73 _ _ _ Shared03.fact983 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact599 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic73 _ _ _ Shared03.fact975 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact600 : ¬(T2Space (sp10)) :=
  propLogic73 _ _ _ Shared03.fact985 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact601 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic74 _ _ _ fact253 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact602 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic74 _ _ _ fact601 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact603 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic74 _ _ _ fact256 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact604 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic74 _ _ _ fact603 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact605 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic74 _ _ _ fact259 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact606 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic74 _ _ _ fact605 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact607 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic73 _ _ _ Shared03.fact1030 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact608 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic74 _ _ _ fact263 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact609 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic74 _ _ _ fact608 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact610 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic74 _ _ _ fact266 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact611 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic74 _ _ _ fact610 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact612 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic74 _ _ _ fact269 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact613 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic74 _ _ _ fact612 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact614 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic75 _ _ _ Shared03.fact169 fact272 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact615 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic75 _ _ _ Shared03.fact1050 fact614 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact616 : ¬(CompactSpace (sp27)) :=
  propLogic73 _ _ _ Shared03.fact165 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact617 : ¬(CompactSpace (sp10)) :=
  propLogic74 _ _ _ fact616 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact618 : LocallyCompactSpace (sp27) :=
  propLogic75 _ _ _ Shared03.fact168 fact277 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact619 : LocallyCompactSpace (sp10) :=
  propLogic75 _ _ _ Shared03.fact958 fact618 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact620 : PrespectralSpace (sp27) :=
  propLogic75 _ _ _ Shared03.fact166 fact280 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact621 : PrespectralSpace (sp10) :=
  propLogic75 _ _ _ Shared03.fact1047 fact620 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact622 : TopologyByExample.CoherentSpace (sp27) :=
  propLogic75 _ _ _ Shared03.fact162 fact465 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact623 : TopologyByExample.CoherentSpace (sp10) :=
  propLogic75 _ _ _ Shared03.fact965 fact622 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact624 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic73 _ _ _ Shared03.fact178 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact625 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic74 _ _ _ fact624 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact626 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic73 _ _ _ Shared03.fact989 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact627 : ¬(Finite (sp10)) :=
  propLogic73 _ _ _ Shared03.fact974 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact628 : Countable (sp27) :=
  propLogic75 _ _ _ Shared03.fact170 fact289 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact629 : Countable (sp10) :=
  propLogic75 _ _ _ Shared03.fact968 fact628 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact630 : ¬(FirstCountableTopology (sp27)) :=
  propLogic74 _ _ _ fact292 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact631 : ¬(FirstCountableTopology (sp10)) :=
  propLogic74 _ _ _ fact630 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact632 : ¬(SecondCountableTopology (sp27)) :=
  propLogic74 _ _ _ fact295 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact633 : ¬(SecondCountableTopology (sp10)) :=
  propLogic74 _ _ _ fact632 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact634 : ¬(BaireSpace (sp27)) :=
  propLogic74 _ _ _ fact298 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact635 : ¬(BaireSpace (sp10)) :=
  propLogic74 _ _ _ fact634 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact636 : T0Space (sp27) :=
  propLogic75 _ _ _ Shared03.fact186 fact301 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact637 : T0Space (sp10) :=
  propLogic75 _ _ _ Shared03.fact981 fact636 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact638 : TopologyByExample.TDSpace (sp27) :=
  propLogic75 _ _ _ Shared03.fact187 fact304 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact639 : ¬(T1Space (sp27)) :=
  propLogic73 _ _ _ Shared03.fact189 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact640 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic73 _ _ _ Shared03.fact177 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact641 : ¬(T2Space (sp27)) :=
  propLogic73 _ _ _ Shared03.fact190 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact642 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic74 _ _ _ fact312 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact643 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic73 _ _ _ Shared03.fact176 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact644 : ¬(Finite (sp27)) :=
  propLogic73 _ _ _ Shared03.fact172 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact645 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic74 _ _ _ Shared01.fact436 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact646 : ¬(T1Space (sp23)) :=
  propLogic73 _ _ _ Shared03.fact189 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact647 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic73 _ _ _ Shared03.fact177 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact648 : ¬(T2Space (sp23)) :=
  propLogic73 _ _ _ Shared03.fact190 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact649 : TopologyByExample.DSpace (sp23) :=
  propLogic75 _ _ _ Shared03.fact171 fact325 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact650 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic74 _ _ _ fact327 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact651 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic74 _ _ _ fact329 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact652 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic74 _ _ _ Shared01.fact419 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact653 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic74 _ _ _ fact332 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact654 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic74 _ _ _ Shared01.fact420 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact655 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic74 _ _ _ Shared01.fact422 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact656 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic75 _ _ _ Shared03.fact169 Shared01.fact431 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact657 : ¬(CompactSpace (sp23)) :=
  propLogic73 _ _ _ Shared03.fact165 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact658 : LocallyCompactSpace (sp23) :=
  propLogic75 _ _ _ Shared03.fact168 Shared01.fact434 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact659 : PrespectralSpace (sp23) :=
  propLogic75 _ _ _ Shared03.fact166 Shared01.fact428 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact660 : TopologyByExample.CoherentSpace (sp23) :=
  propLogic75 _ _ _ Shared03.fact162 Shared01.fact424 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact661 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic73 _ _ _ Shared03.fact178 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact662 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic73 _ _ _ Shared03.fact176 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact663 : ¬(Finite (sp23)) :=
  propLogic73 _ _ _ Shared03.fact172 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact664 : Countable (sp23) :=
  propLogic75 _ _ _ Shared03.fact170 Shared01.fact432 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact665 : ¬(FirstCountableTopology (sp23)) :=
  propLogic74 _ _ _ Shared01.fact433 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact666 : ¬(SecondCountableTopology (sp23)) :=
  propLogic74 _ _ _ Shared01.fact435 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact667 : ¬(BaireSpace (sp23)) :=
  propLogic74 _ _ _ Shared01.fact421 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact668 : T0Space (sp23) :=
  propLogic75 _ _ _ Shared03.fact186 Shared01.fact437 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact669 : TopologyByExample.TDSpace (sp47) :=
  propLogic50 _ _ _ Shared03.fact187 Shared02.fact267 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact670 : ¬(T1Space (sp47)) :=
  propLogic43 _ _ _ Shared03.fact189 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact671 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic46 _ _ _ Shared02.fact769 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact672 : ¬(T2Space (sp47)) :=
  propLogic46 _ _ _ Shared02.fact781 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact673 : TopologyByExample.DSpace (sp47) :=
  propLogic50 _ _ _ Shared03.fact171 Shared02.fact253 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact674 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic46 _ _ _ Shared02.fact264 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact675 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic46 _ _ _ Shared02.fact265 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact676 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic46 _ _ _ Shared02.fact236 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact677 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic46 _ _ _ Shared02.fact260 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact678 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic46 _ _ _ Shared02.fact239 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact679 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic46 _ _ _ Shared02.fact238 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact680 : TopologyByExample.CoreCompactSpace (sp47) :=
  propLogic50 _ _ _ Shared03.fact169 Shared02.fact250 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact681 : ¬(CompactSpace (sp47)) :=
  propLogic43 _ _ _ Shared03.fact165 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact682 : LocallyCompactSpace (sp47) :=
  propLogic50 _ _ _ Shared03.fact168 Shared02.fact249 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact683 : PrespectralSpace (sp47) :=
  propLogic50 _ _ _ Shared03.fact166 Shared02.fact247 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact684 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic50 _ _ _ Shared03.fact162 Shared02.fact245 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact685 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic43 _ _ _ Shared03.fact178 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact686 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic46 _ _ _ Shared02.fact785 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact687 : ¬(Finite (sp47)) :=
  propLogic46 _ _ _ Shared02.fact255 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact688 : Countable (sp47) :=
  propLogic50 _ _ _ Shared03.fact170 Shared02.fact763 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact689 : ¬(FirstCountableTopology (sp47)) :=
  propLogic46 _ _ _ Shared02.fact235 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact690 : ¬(SecondCountableTopology (sp47)) :=
  propLogic46 _ _ _ Shared02.fact262 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact691 : ¬(BaireSpace (sp47)) :=
  propLogic46 _ _ _ Shared02.fact241 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact692 : T0Space (sp47) :=
  propLogic50 _ _ _ Shared03.fact186 Shared02.fact269 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact693 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic44 _ _ fact645 («conditional_rule.open-extension-t-d» (X := (sp23)))
private theorem fact694 : ¬(T1Space (sp14)) :=
  have h1578 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h1578
  have _h1577 : Nonempty (sp23) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp23)))
private theorem fact695 : ¬(TopologyByExample.KCSpace (sp14)) :=
  have h1582 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h1582
  have _h1581 : Nonempty (sp23) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp23)))
private theorem fact696 : ¬(T2Space (sp14)) :=
  have h1586 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h1586
  have _h1585 : Nonempty (sp23) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp23)))
private theorem fact697 : TopologyByExample.DSpace (sp14) :=
  propLogic12 _ _ fact649 («conditional_rule.open-extension-d-space» (X := (sp23)))
private theorem fact698 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic44 _ _ fact650 («conditional_rule.open-extension-well-filtered» (X := (sp23)))
private theorem fact699 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic44 _ _ fact651 («conditional_rule.open-extension-sober» (X := (sp23)))
private theorem fact700 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic44 _ _ fact652 («conditional_rule.open-extension-alexandrov» (X := (sp23)))
private theorem fact701 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic44 _ _ fact653 («conditional_rule.open-extension-scott» (X := (sp23)))
private theorem fact702 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic44 _ _ fact654 («conditional_rule.open-extension-b-space» (X := (sp23)))
private theorem fact703 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic44 _ _ fact655 («conditional_rule.open-extension-c-space» (X := (sp23)))
private theorem fact704 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic12 _ _ fact656 («conditional_rule.open-extension-core-compact» (X := (sp23)))
private theorem fact705 : CompactSpace (sp14) :=
  propLogic21 _ («conditional_rule.open-extension-compact» (X := (sp23)))
private theorem fact706 : LocallyCompactSpace (sp14) :=
  propLogic12 _ _ fact658 («conditional_rule.open-extension-locally-compact» (X := (sp23)))
private theorem fact707 : PrespectralSpace (sp14) :=
  propLogic12 _ _ fact659 («conditional_rule.open-extension-compact-open-basis» (X := (sp23)))
private theorem fact708 : TopologyByExample.CoherentSpace (sp14) :=
  propLogic12 _ _ fact660 («conditional_rule.open-extension-coherent» (X := (sp23)))
private theorem fact709 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic44 _ _ fact661 («conditional_rule.open-extension-noetherian» (X := (sp23)))
private theorem fact710 : ¬(ZeroDimensionalSpace (sp14)) :=
  have h1616 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h1616
  have _h1615 : Nonempty (sp23) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp23)))
private theorem fact711 : ¬(Finite (sp14)) :=
  propLogic44 _ _ fact663 («conditional_rule.open-extension-finite» (X := (sp23)))
private theorem fact712 : Countable (sp14) :=
  propLogic12 _ _ fact664 («conditional_rule.open-extension-countable» (X := (sp23)))
private theorem fact713 : ¬(FirstCountableTopology (sp14)) :=
  propLogic44 _ _ fact665 («conditional_rule.open-extension-first-countable» (X := (sp23)))
private theorem fact714 : ¬(SecondCountableTopology (sp14)) :=
  propLogic44 _ _ fact666 («conditional_rule.open-extension-second-countable» (X := (sp23)))
private theorem fact715 : ¬(BaireSpace (sp14)) :=
  propLogic44 _ _ fact667 («conditional_rule.open-extension-baire» (X := (sp23)))
private theorem fact716 : T0Space (sp14) :=
  propLogic12 _ _ fact668 («conditional_rule.open-extension-t0» (X := (sp23)))
private theorem fact717 : TopologyByExample.TDSpace (sp33) :=
  propLogic12 _ _ fact669 («conditional_rule.open-extension-t-d» (X := (sp47)))
private theorem fact718 : ¬(T1Space (sp33)) :=
  have h1634 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h1634
  have _h1633 : Nonempty (sp47) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp47)))
private theorem fact719 : ¬(TopologyByExample.KCSpace (sp33)) :=
  have h1638 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h1638
  have _h1637 : Nonempty (sp47) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp47)))
private theorem fact720 : ¬(T2Space (sp33)) :=
  have h1642 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h1642
  have _h1641 : Nonempty (sp47) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp47)))
private theorem fact721 : TopologyByExample.DSpace (sp33) :=
  propLogic12 _ _ fact673 («conditional_rule.open-extension-d-space» (X := (sp47)))
private theorem fact722 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic44 _ _ fact674 («conditional_rule.open-extension-well-filtered» (X := (sp47)))
private theorem fact723 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic44 _ _ fact675 («conditional_rule.open-extension-sober» (X := (sp47)))
private theorem fact724 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic44 _ _ fact676 («conditional_rule.open-extension-alexandrov» (X := (sp47)))
private theorem fact725 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic44 _ _ fact677 («conditional_rule.open-extension-scott» (X := (sp47)))
private theorem fact726 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic44 _ _ fact678 («conditional_rule.open-extension-b-space» (X := (sp47)))
private theorem fact727 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic44 _ _ fact679 («conditional_rule.open-extension-c-space» (X := (sp47)))
private theorem fact728 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic12 _ _ fact680 («conditional_rule.open-extension-core-compact» (X := (sp47)))
private theorem fact729 : CompactSpace (sp33) :=
  propLogic21 _ («conditional_rule.open-extension-compact» (X := (sp47)))
private theorem fact730 : LocallyCompactSpace (sp33) :=
  propLogic12 _ _ fact682 («conditional_rule.open-extension-locally-compact» (X := (sp47)))
private theorem fact731 : PrespectralSpace (sp33) :=
  propLogic12 _ _ fact683 («conditional_rule.open-extension-compact-open-basis» (X := (sp47)))
private theorem fact732 : TopologyByExample.CoherentSpace (sp33) :=
  propLogic12 _ _ fact684 («conditional_rule.open-extension-coherent» (X := (sp47)))
private theorem fact733 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic44 _ _ fact685 («conditional_rule.open-extension-noetherian» (X := (sp47)))
private theorem fact734 : ¬(ZeroDimensionalSpace (sp33)) :=
  have h1672 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h1672
  have _h1671 : Nonempty (sp47) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp47)))
private theorem fact735 : ¬(Finite (sp33)) :=
  propLogic44 _ _ fact687 («conditional_rule.open-extension-finite» (X := (sp47)))
private theorem fact736 : Countable (sp33) :=
  propLogic12 _ _ fact688 («conditional_rule.open-extension-countable» (X := (sp47)))
private theorem fact737 : ¬(FirstCountableTopology (sp33)) :=
  propLogic44 _ _ fact689 («conditional_rule.open-extension-first-countable» (X := (sp47)))
private theorem fact738 : ¬(SecondCountableTopology (sp33)) :=
  propLogic44 _ _ fact690 («conditional_rule.open-extension-second-countable» (X := (sp47)))
private theorem fact739 : ¬(BaireSpace (sp33)) :=
  propLogic44 _ _ fact691 («conditional_rule.open-extension-baire» (X := (sp47)))
private theorem fact740 : T0Space (sp33) :=
  propLogic12 _ _ fact692 («conditional_rule.open-extension-t0» (X := (sp47)))
private theorem fact741 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic73 _ _ _ Shared03.fact979 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact742 : ¬(T1Space (sp24)) :=
  propLogic73 _ _ _ Shared03.fact983 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact743 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic73 _ _ _ Shared03.fact975 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact744 : ¬(T2Space (sp24)) :=
  propLogic73 _ _ _ Shared03.fact985 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact745 : ¬(TopologyByExample.DSpace (sp24)) :=
  propLogic74 _ _ _ fact253 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact746 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic74 _ _ _ fact256 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact747 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic74 _ _ _ fact259 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact748 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic73 _ _ _ Shared03.fact1030 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact749 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic74 _ _ _ fact263 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact750 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic74 _ _ _ fact266 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact751 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic74 _ _ _ fact269 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact752 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic75 _ _ _ Shared03.fact1050 fact272 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact753 : CompactSpace (sp24) :=
  propLogic75 _ _ _ Shared03.fact1043 fact387 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact754 : LocallyCompactSpace (sp24) :=
  propLogic75 _ _ _ Shared03.fact958 fact277 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact755 : PrespectralSpace (sp24) :=
  propLogic75 _ _ _ Shared03.fact1047 fact280 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact756 : TopologyByExample.CoherentSpace (sp24) :=
  propLogic75 _ _ _ Shared03.fact965 fact465 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact757 : TopologicalSpace.NoetherianSpace (sp24) :=
  propLogic75 _ _ _ Shared03.fact964 fact464 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact758 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic73 _ _ _ Shared03.fact989 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact759 : ¬(Finite (sp24)) :=
  propLogic73 _ _ _ Shared03.fact974 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact760 : Countable (sp24) :=
  propLogic75 _ _ _ Shared03.fact968 fact289 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact761 : ¬(FirstCountableTopology (sp24)) :=
  propLogic74 _ _ _ fact292 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact762 : ¬(SecondCountableTopology (sp24)) :=
  propLogic74 _ _ _ fact295 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact763 : ¬(BaireSpace (sp24)) :=
  propLogic74 _ _ _ fact298 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact764 : T0Space (sp24) :=
  propLogic75 _ _ _ Shared03.fact981 fact301 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact765 : CompactSpace (sp52) :=
  propLogic21 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact766 : TopologicalSpace.NoetherianSpace (sp52) :=
  propLogic12 _ _ Shared02.fact244 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact767 : TopologyByExample.TDSpace (sp64) :=
  propLogic14 _ _ _ Shared00.fact27 Shared01.fact761 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact768 : T1Space (sp64) :=
  propLogic14 _ _ _ Shared00.fact23 Shared01.fact647 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact769 : ZeroDimensionalSpace (sp64) :=
  propLogic14 _ _ _ Shared00.fact9 Shared01.fact765 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact770 : TopologyByExample.TDSpace (sp35) :=
  propLogic12 _ _ fact0 («conditional_rule.closed-extension-t-d» (X := (sp51)))
private theorem fact771 : ¬(T1Space (sp35)) :=
  have h1748 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h1748
  have h1749 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h1749
  have _h1747 : Nonempty (sp51) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp51)))
private theorem fact772 : ¬(TopologyByExample.KCSpace (sp35)) :=
  have h1753 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h1753
  have h1754 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h1754
  have _h1752 : Nonempty (sp51) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp51)))
private theorem fact773 : ¬(T2Space (sp35)) :=
  have h1758 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h1758
  have h1759 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h1759
  have _h1757 : Nonempty (sp51) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp51)))
private theorem fact774 : TopologyByExample.DSpace (sp35) :=
  propLogic12 _ _ fact5 («conditional_rule.closed-extension-d-space» (X := (sp51)))
private theorem fact775 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic44 _ _ fact7 («conditional_rule.closed-extension-well-filtered» (X := (sp51)))
private theorem fact776 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic44 _ _ fact9 («conditional_rule.closed-extension-sober» (X := (sp51)))
private theorem fact777 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic93 _ _ fact11 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp51)))
private theorem fact778 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic94 _ _ _ fact13 («conditional_rule.closed-extension-scott» (X := (sp51)))
private theorem fact779 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic44 _ _ fact15 («conditional_rule.closed-extension-b-space» (X := (sp51)))
private theorem fact780 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic44 _ _ fact17 («conditional_rule.closed-extension-c-space» (X := (sp51)))
private theorem fact781 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic12 _ _ fact19 («conditional_rule.closed-extension-core-compact» (X := (sp51)))
private theorem fact782 : CompactSpace (sp35) :=
  propLogic12 _ _ fact46 («conditional_rule.closed-extension-compact» (X := (sp51)))
private theorem fact783 : LocallyCompactSpace (sp35) :=
  propLogic12 _ _ fact22 («conditional_rule.closed-extension-locally-compact» (X := (sp51)))
private theorem fact784 : ¬(PrespectralSpace (sp35)) :=
  propLogic44 _ _ fact24 («conditional_rule.closed-extension-compact-open-basis» (X := (sp51)))
private theorem fact785 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic44 _ _ fact26 («conditional_rule.closed-extension-coherent» (X := (sp51)))
private theorem fact786 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic44 _ _ fact28 («conditional_rule.closed-extension-noetherian» (X := (sp51)))
private theorem fact787 : ¬(ZeroDimensionalSpace (sp35)) :=
  have h1789 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h1789
  have h1790 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h1790
  have _h1788 : Nonempty (sp51) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp51)))
private theorem fact788 : ¬(Finite (sp35)) :=
  propLogic44 _ _ fact31 («conditional_rule.closed-extension-finite» (X := (sp51)))
private theorem fact789 : ¬(Countable (sp35)) :=
  propLogic44 _ _ fact33 («conditional_rule.closed-extension-countable» (X := (sp51)))
private theorem fact790 : ¬(FirstCountableTopology (sp35)) :=
  propLogic44 _ _ fact35 («conditional_rule.closed-extension-first-countable» (X := (sp51)))
private theorem fact791 : ¬(SecondCountableTopology (sp35)) :=
  propLogic44 _ _ fact37 («conditional_rule.closed-extension-second-countable» (X := (sp51)))
private theorem fact792 : BaireSpace (sp35) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp51)))
private theorem fact793 : T0Space (sp35) :=
  propLogic12 _ _ fact41 («conditional_rule.closed-extension-t0» (X := (sp51)))
private theorem fact794 : TopologyByExample.TDSpace (sp19) :=
  propLogic75 _ _ _ Shared00.fact27 Shared02.fact455 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact795 : ¬(T1Space (sp19)) :=
  propLogic74 _ _ _ Shared02.fact458 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact796 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic74 _ _ _ Shared02.fact447 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact797 : ¬(T2Space (sp19)) :=
  propLogic74 _ _ _ Shared02.fact460 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact798 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic74 _ _ _ Shared02.fact441 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact799 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic74 _ _ _ Shared02.fact461 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact800 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic74 _ _ _ Shared02.fact451 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact801 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic73 _ _ _ Shared00.fact2 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact802 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic73 _ _ _ Shared00.fact28 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact803 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic73 _ _ _ Shared00.fact6 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact804 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic73 _ _ _ Shared00.fact5 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact805 : ¬(TopologyByExample.CoreCompactSpace (sp19)) :=
  propLogic73 _ _ _ Shared00.fact22 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact806 : ¬(CompactSpace (sp19)) :=
  propLogic73 _ _ _ Shared00.fact18 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact807 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic73 _ _ _ Shared00.fact19 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact808 : ¬(PrespectralSpace (sp19)) :=
  propLogic73 _ _ _ Shared00.fact20 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact809 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic74 _ _ _ Shared02.fact430 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact810 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic73 _ _ _ Shared00.fact26 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact811 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic74 _ _ _ Shared02.fact469 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact812 : ¬(Finite (sp19)) :=
  propLogic73 _ _ _ Shared00.fact25 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact813 : Countable (sp19) :=
  propLogic75 _ _ _ Shared00.fact3 Shared02.fact439 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact814 : ¬(FirstCountableTopology (sp19)) :=
  propLogic73 _ _ _ Shared00.fact1 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact815 : ¬(SecondCountableTopology (sp19)) :=
  propLogic73 _ _ _ Shared00.fact4 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact816 : BaireSpace (sp19) :=
  propLogic75 _ _ _ Shared00.fact8 Shared02.fact428 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact817 : T0Space (sp19) :=
  propLogic75 _ _ _ Shared00.fact10 Shared02.fact456 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact818 : TopologyByExample.TDSpace (sp21) :=
  propLogic12 _ _ fact105 («conditional_rule.closed-extension-t-d» (X := (sp41)))
private theorem fact819 : ¬(T1Space (sp21)) :=
  have h1856 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h1856
  have _h1855 : Nonempty (sp41) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp41)))
private theorem fact820 : ¬(TopologyByExample.KCSpace (sp21)) :=
  have h1860 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h1860
  have _h1859 : Nonempty (sp41) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp41)))
private theorem fact821 : ¬(T2Space (sp21)) :=
  have h1864 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h1864
  have _h1863 : Nonempty (sp41) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp41)))
private theorem fact822 : TopologyByExample.DSpace (sp21) :=
  propLogic12 _ _ fact109 («conditional_rule.closed-extension-d-space» (X := (sp41)))
private theorem fact823 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic44 _ _ fact110 («conditional_rule.closed-extension-well-filtered» (X := (sp41)))
private theorem fact824 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic44 _ _ fact111 («conditional_rule.closed-extension-sober» (X := (sp41)))
private theorem fact825 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic93 _ _ fact113 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp41)))
private theorem fact826 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic94 _ _ _ fact115 («conditional_rule.closed-extension-scott» (X := (sp41)))
private theorem fact827 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic44 _ _ fact117 («conditional_rule.closed-extension-b-space» (X := (sp41)))
private theorem fact828 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic44 _ _ fact119 («conditional_rule.closed-extension-c-space» (X := (sp41)))
private theorem fact829 : ¬(TopologyByExample.CoreCompactSpace (sp21)) :=
  propLogic44 _ _ fact120 («conditional_rule.closed-extension-core-compact» (X := (sp41)))
private theorem fact830 : ¬(CompactSpace (sp21)) :=
  propLogic44 _ _ fact121 («conditional_rule.closed-extension-compact» (X := (sp41)))
private theorem fact831 : ¬(LocallyCompactSpace (sp21)) :=
  propLogic44 _ _ fact122 («conditional_rule.closed-extension-locally-compact» (X := (sp41)))
private theorem fact832 : ¬(PrespectralSpace (sp21)) :=
  propLogic44 _ _ fact123 («conditional_rule.closed-extension-compact-open-basis» (X := (sp41)))
private theorem fact833 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic44 _ _ fact124 («conditional_rule.closed-extension-coherent» (X := (sp41)))
private theorem fact834 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic44 _ _ fact126 («conditional_rule.closed-extension-noetherian» (X := (sp41)))
private theorem fact835 : ¬(ZeroDimensionalSpace (sp21)) :=
  have h1894 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h1894
  have _h1893 : Nonempty (sp41) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp41)))
private theorem fact836 : ¬(Finite (sp21)) :=
  propLogic44 _ _ fact129 («conditional_rule.closed-extension-finite» (X := (sp41)))
private theorem fact837 : Countable (sp21) :=
  propLogic12 _ _ fact131 («conditional_rule.closed-extension-countable» (X := (sp41)))
private theorem fact838 : ¬(FirstCountableTopology (sp21)) :=
  propLogic44 _ _ fact132 («conditional_rule.closed-extension-first-countable» (X := (sp41)))
private theorem fact839 : ¬(SecondCountableTopology (sp21)) :=
  propLogic44 _ _ fact133 («conditional_rule.closed-extension-second-countable» (X := (sp41)))
private theorem fact840 : BaireSpace (sp21) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp41)))
private theorem fact841 : T0Space (sp21) :=
  propLogic12 _ _ fact135 («conditional_rule.closed-extension-t0» (X := (sp41)))
private theorem fact842 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic46 _ _ _ Shared03.fact1071 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact843 : ¬(T1Space (sp37)) :=
  propLogic46 _ _ _ Shared02.fact667 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact844 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic46 _ _ _ Shared02.fact659 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact845 : ¬(T2Space (sp37)) :=
  propLogic46 _ _ _ Shared02.fact669 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact846 : TopologyByExample.DSpace (sp37) :=
  propLogic50 _ _ _ Shared00.fact24 Shared03.fact1063 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact847 : TopologyByExample.WellFilteredSpace (sp37) :=
  propLogic50 _ _ _ Shared00.fact29 Shared02.fact670 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact848 : TopologyByExample.SoberSpace (sp37) :=
  propLogic50 _ _ _ Shared00.fact21 Shared02.fact664 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact849 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic43 _ _ _ Shared00.fact2 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact850 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic43 _ _ _ Shared00.fact28 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact851 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic43 _ _ _ Shared00.fact6 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact852 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic43 _ _ _ Shared00.fact5 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact853 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic43 _ _ _ Shared00.fact22 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact854 : ¬(CompactSpace (sp37)) :=
  propLogic43 _ _ _ Shared00.fact18 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact855 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic43 _ _ _ Shared00.fact19 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact856 : ¬(PrespectralSpace (sp37)) :=
  propLogic43 _ _ _ Shared00.fact20 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact857 : ¬(TopologyByExample.CoherentSpace (sp37)) :=
  propLogic46 _ _ _ Shared03.fact1040 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact858 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic43 _ _ _ Shared00.fact26 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact859 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic46 _ _ _ Shared02.fact673 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact860 : ¬(Finite (sp37)) :=
  propLogic43 _ _ _ Shared00.fact25 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact861 : Countable (sp37) :=
  propLogic50 _ _ _ Shared00.fact3 Shared03.fact1054 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact862 : ¬(FirstCountableTopology (sp37)) :=
  propLogic43 _ _ _ Shared00.fact1 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact863 : ¬(SecondCountableTopology (sp37)) :=
  propLogic43 _ _ _ Shared00.fact4 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact864 : BaireSpace (sp37) :=
  propLogic50 _ _ _ Shared00.fact8 Shared02.fact647 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact865 : T0Space (sp37) :=
  propLogic50 _ _ _ Shared00.fact10 Shared03.fact1073 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact866 : BaireSpace (sp50) :=
  have _h1957 : Nonempty TopologyByExample.ArensSpace := inferInstance
  have _h1958 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic59 _ _ _ _ _ _ _ Shared00.fact8 Shared03.fact494 Shared03.fact498 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact867 : TopologyByExample.TDSpace (sp57) :=
  propLogic77 _ _ _ Shared00.fact27 Shared03.fact1169 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact868 : T1Space (sp57) :=
  propLogic77 _ _ _ Shared00.fact23 Shared03.fact1165 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact869 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic61 _ _ _ Shared03.fact1183 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact870 : ¬(T2Space (sp57)) :=
  propLogic61 _ _ _ Shared03.fact1188 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact871 : TopologyByExample.DSpace (sp57) :=
  propLogic77 _ _ _ Shared00.fact24 Shared03.fact1181 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact872 : TopologyByExample.WellFilteredSpace (sp57) :=
  propLogic77 _ _ _ Shared00.fact29 Shared03.fact1190 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact873 : TopologyByExample.SoberSpace (sp57) :=
  propLogic77 _ _ _ Shared00.fact21 Shared03.fact1186 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact874 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic56 _ _ _ Shared00.fact2 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact875 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic56 _ _ _ Shared00.fact28 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact876 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic56 _ _ _ Shared00.fact6 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact877 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic56 _ _ _ Shared00.fact5 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact878 : ¬(TopologyByExample.CoreCompactSpace (sp57)) :=
  propLogic56 _ _ _ Shared00.fact22 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact879 : ¬(CompactSpace (sp57)) :=
  propLogic56 _ _ _ Shared00.fact18 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact880 : ¬(LocallyCompactSpace (sp57)) :=
  propLogic56 _ _ _ Shared00.fact19 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact881 : ¬(PrespectralSpace (sp57)) :=
  propLogic56 _ _ _ Shared00.fact20 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact882 : ¬(TopologyByExample.CoherentSpace (sp57)) :=
  propLogic61 _ _ _ Shared03.fact1174 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact883 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic56 _ _ _ Shared00.fact26 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact884 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic61 _ _ _ Shared03.fact1191 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact885 : ¬(Finite (sp57)) :=
  propLogic56 _ _ _ Shared00.fact25 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact886 : Countable (sp57) :=
  propLogic77 _ _ _ Shared00.fact3 Shared03.fact1180 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact887 : ¬(FirstCountableTopology (sp57)) :=
  propLogic56 _ _ _ Shared00.fact1 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact888 : ¬(SecondCountableTopology (sp57)) :=
  propLogic56 _ _ _ Shared00.fact4 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact889 : BaireSpace (sp57) :=
  propLogic77 _ _ _ Shared00.fact8 Shared03.fact1173 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact890 : T0Space (sp57) :=
  propLogic77 _ _ _ Shared00.fact10 Shared03.fact1187 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact891 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic44 _ _ fact249 («conditional_rule.closed-extension-t-d» (X := (sp1)))
private theorem fact892 : ¬(T1Space (sp0)) :=
  have h2012 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h2012
  have _h2011 : Nonempty (sp1) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp1)))
private theorem fact893 : ¬(TopologyByExample.KCSpace (sp0)) :=
  have h2016 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h2016
  have _h2015 : Nonempty (sp1) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp1)))
private theorem fact894 : ¬(T2Space (sp0)) :=
  have h2020 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h2020
  have _h2019 : Nonempty (sp1) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp1)))
private theorem fact895 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic44 _ _ fact255 («conditional_rule.closed-extension-d-space» (X := (sp1)))
private theorem fact896 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic44 _ _ fact258 («conditional_rule.closed-extension-well-filtered» (X := (sp1)))
private theorem fact897 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic44 _ _ fact261 («conditional_rule.closed-extension-sober» (X := (sp1)))
private theorem fact898 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic93 _ _ fact262 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp1)))
private theorem fact899 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic94 _ _ _ fact265 («conditional_rule.closed-extension-scott» (X := (sp1)))
private theorem fact900 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic44 _ _ fact268 («conditional_rule.closed-extension-b-space» (X := (sp1)))
private theorem fact901 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic44 _ _ fact271 («conditional_rule.closed-extension-c-space» (X := (sp1)))
private theorem fact902 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic12 _ _ fact274 («conditional_rule.closed-extension-core-compact» (X := (sp1)))
private theorem fact903 : ¬(CompactSpace (sp0)) :=
  propLogic44 _ _ fact276 («conditional_rule.closed-extension-compact» (X := (sp1)))
private theorem fact904 : LocallyCompactSpace (sp0) :=
  propLogic12 _ _ fact279 («conditional_rule.closed-extension-locally-compact» (X := (sp1)))
private theorem fact905 : PrespectralSpace (sp0) :=
  propLogic12 _ _ fact282 («conditional_rule.closed-extension-compact-open-basis» (X := (sp1)))
private theorem fact906 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic44 _ _ fact284 («conditional_rule.closed-extension-coherent» (X := (sp1)))
private theorem fact907 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic44 _ _ fact286 («conditional_rule.closed-extension-noetherian» (X := (sp1)))
private theorem fact908 : ¬(ZeroDimensionalSpace (sp0)) :=
  have h2050 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h2050
  have _h2049 : Nonempty (sp1) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp1)))
private theorem fact909 : ¬(Finite (sp0)) :=
  propLogic44 _ _ fact288 («conditional_rule.closed-extension-finite» (X := (sp1)))
private theorem fact910 : Countable (sp0) :=
  propLogic12 _ _ fact291 («conditional_rule.closed-extension-countable» (X := (sp1)))
private theorem fact911 : ¬(FirstCountableTopology (sp0)) :=
  propLogic44 _ _ fact294 («conditional_rule.closed-extension-first-countable» (X := (sp1)))
private theorem fact912 : ¬(SecondCountableTopology (sp0)) :=
  propLogic44 _ _ fact297 («conditional_rule.closed-extension-second-countable» (X := (sp1)))
private theorem fact913 : BaireSpace (sp0) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp1)))
private theorem fact914 : T0Space (sp0) :=
  propLogic12 _ _ fact303 («conditional_rule.closed-extension-t0» (X := (sp1)))
private theorem fact915 : TopologyByExample.TDSpace (sp3) :=
  propLogic12 _ _ fact305 («conditional_rule.closed-extension-t-d» (X := (sp8)))
private theorem fact916 : ¬(T1Space (sp3)) :=
  have h2069 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h2069
  have h2070 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  let : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := h2070
  have h2068 : Nonempty ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) := inferInstance
  let : Nonempty ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) := h2068
  have _h2067 : Nonempty (sp8) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp8)))
private theorem fact917 : ¬(TopologyByExample.KCSpace (sp3)) :=
  have h2075 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h2075
  have h2076 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  let : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := h2076
  have h2074 : Nonempty ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) := inferInstance
  let : Nonempty ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) := h2074
  have _h2073 : Nonempty (sp8) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp8)))
private theorem fact918 : ¬(T2Space (sp3)) :=
  have h2081 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h2081
  have h2082 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  let : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := h2082
  have h2080 : Nonempty ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) := inferInstance
  let : Nonempty ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) := h2080
  have _h2079 : Nonempty (sp8) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp8)))
private theorem fact919 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic44 _ _ fact254 («conditional_rule.closed-extension-d-space» (X := (sp8)))
private theorem fact920 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic44 _ _ fact257 («conditional_rule.closed-extension-well-filtered» (X := (sp8)))
private theorem fact921 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic44 _ _ fact260 («conditional_rule.closed-extension-sober» (X := (sp8)))
private theorem fact922 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic93 _ _ fact313 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp8)))
private theorem fact923 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic94 _ _ _ fact264 («conditional_rule.closed-extension-scott» (X := (sp8)))
private theorem fact924 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic44 _ _ fact267 («conditional_rule.closed-extension-b-space» (X := (sp8)))
private theorem fact925 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic44 _ _ fact270 («conditional_rule.closed-extension-c-space» (X := (sp8)))
private theorem fact926 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic12 _ _ fact273 («conditional_rule.closed-extension-core-compact» (X := (sp8)))
private theorem fact927 : ¬(CompactSpace (sp3)) :=
  propLogic44 _ _ fact275 («conditional_rule.closed-extension-compact» (X := (sp8)))
private theorem fact928 : LocallyCompactSpace (sp3) :=
  propLogic12 _ _ fact278 («conditional_rule.closed-extension-locally-compact» (X := (sp8)))
private theorem fact929 : PrespectralSpace (sp3) :=
  propLogic12 _ _ fact281 («conditional_rule.closed-extension-compact-open-basis» (X := (sp8)))
private theorem fact930 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic44 _ _ fact283 («conditional_rule.closed-extension-coherent» (X := (sp8)))
private theorem fact931 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic44 _ _ fact285 («conditional_rule.closed-extension-noetherian» (X := (sp8)))
private theorem fact932 : ¬(ZeroDimensionalSpace (sp3)) :=
  have h2113 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h2113
  have h2114 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  let : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := h2114
  have h2112 : Nonempty ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) := inferInstance
  let : Nonempty ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) := h2112
  have _h2111 : Nonempty (sp8) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp8)))
private theorem fact933 : ¬(Finite (sp3)) :=
  propLogic44 _ _ fact317 («conditional_rule.closed-extension-finite» (X := (sp8)))
private theorem fact934 : Countable (sp3) :=
  propLogic12 _ _ fact290 («conditional_rule.closed-extension-countable» (X := (sp8)))
private theorem fact935 : ¬(FirstCountableTopology (sp3)) :=
  propLogic44 _ _ fact293 («conditional_rule.closed-extension-first-countable» (X := (sp8)))
private theorem fact936 : ¬(SecondCountableTopology (sp3)) :=
  propLogic44 _ _ fact296 («conditional_rule.closed-extension-second-countable» (X := (sp8)))
private theorem fact937 : BaireSpace (sp3) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp8)))
private theorem fact938 : T0Space (sp3) :=
  propLogic12 _ _ fact302 («conditional_rule.closed-extension-t0» (X := (sp8)))
private theorem fact939 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic44 _ _ fact318 («conditional_rule.closed-extension-t-d» (X := (sp7)))
private theorem fact940 : ¬(T1Space (sp2)) :=
  have h2133 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h2133
  have h2134 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  let : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := h2134
  have h2132 : Nonempty ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) := inferInstance
  let : Nonempty ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) := h2132
  have _h2131 : Nonempty (sp7) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp7)))
private theorem fact941 : ¬(TopologyByExample.KCSpace (sp2)) :=
  have h2139 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h2139
  have h2140 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  let : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := h2140
  have h2138 : Nonempty ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) := inferInstance
  let : Nonempty ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) := h2138
  have _h2137 : Nonempty (sp7) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp7)))
private theorem fact942 : ¬(T2Space (sp2)) :=
  have h2145 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h2145
  have h2146 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  let : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := h2146
  have h2144 : Nonempty ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) := inferInstance
  let : Nonempty ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) := h2144
  have _h2143 : Nonempty (sp7) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp7)))
private theorem fact943 : TopologyByExample.DSpace (sp2) :=
  propLogic12 _ _ fact326 («conditional_rule.closed-extension-d-space» (X := (sp7)))
private theorem fact944 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic44 _ _ fact328 («conditional_rule.closed-extension-well-filtered» (X := (sp7)))
private theorem fact945 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic44 _ _ fact330 («conditional_rule.closed-extension-sober» (X := (sp7)))
private theorem fact946 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic93 _ _ fact331 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp7)))
private theorem fact947 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic94 _ _ _ fact333 («conditional_rule.closed-extension-scott» (X := (sp7)))
private theorem fact948 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic44 _ _ fact334 («conditional_rule.closed-extension-b-space» (X := (sp7)))
private theorem fact949 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic44 _ _ fact335 («conditional_rule.closed-extension-c-space» (X := (sp7)))
private theorem fact950 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic12 _ _ fact336 («conditional_rule.closed-extension-core-compact» (X := (sp7)))
private theorem fact951 : ¬(CompactSpace (sp2)) :=
  propLogic44 _ _ fact337 («conditional_rule.closed-extension-compact» (X := (sp7)))
private theorem fact952 : LocallyCompactSpace (sp2) :=
  propLogic12 _ _ fact338 («conditional_rule.closed-extension-locally-compact» (X := (sp7)))
private theorem fact953 : PrespectralSpace (sp2) :=
  propLogic12 _ _ fact339 («conditional_rule.closed-extension-compact-open-basis» (X := (sp7)))
private theorem fact954 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic44 _ _ fact340 («conditional_rule.closed-extension-coherent» (X := (sp7)))
private theorem fact955 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic44 _ _ fact341 («conditional_rule.closed-extension-noetherian» (X := (sp7)))
private theorem fact956 : ¬(ZeroDimensionalSpace (sp2)) :=
  have h2177 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h2177
  have h2178 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  let : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := h2178
  have h2176 : Nonempty ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) := inferInstance
  let : Nonempty ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) := h2176
  have _h2175 : Nonempty (sp7) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp7)))
private theorem fact957 : ¬(Finite (sp2)) :=
  propLogic44 _ _ fact345 («conditional_rule.closed-extension-finite» (X := (sp7)))
private theorem fact958 : Countable (sp2) :=
  propLogic12 _ _ fact346 («conditional_rule.closed-extension-countable» (X := (sp7)))
private theorem fact959 : ¬(FirstCountableTopology (sp2)) :=
  propLogic44 _ _ fact347 («conditional_rule.closed-extension-first-countable» (X := (sp7)))
private theorem fact960 : ¬(SecondCountableTopology (sp2)) :=
  propLogic44 _ _ fact348 («conditional_rule.closed-extension-second-countable» (X := (sp7)))
private theorem fact961 : BaireSpace (sp2) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp7)))
private theorem fact962 : T0Space (sp2) :=
  propLogic12 _ _ fact350 («conditional_rule.closed-extension-t0» (X := (sp7)))
private theorem fact963 : TopologyByExample.TDSpace (sp16) :=
  propLogic12 _ _ fact351 («conditional_rule.closed-extension-t-d» (X := (sp28)))
private theorem fact964 : ¬(T1Space (sp16)) :=
  have h2196 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h2196
  have _h2195 : Nonempty (sp28) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp28)))
private theorem fact965 : ¬(TopologyByExample.KCSpace (sp16)) :=
  have h2200 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h2200
  have _h2199 : Nonempty (sp28) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp28)))
private theorem fact966 : ¬(T2Space (sp16)) :=
  have h2204 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h2204
  have _h2203 : Nonempty (sp28) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp28)))
private theorem fact967 : TopologyByExample.DSpace (sp16) :=
  propLogic12 _ _ fact355 («conditional_rule.closed-extension-d-space» (X := (sp28)))
private theorem fact968 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic44 _ _ fact356 («conditional_rule.closed-extension-well-filtered» (X := (sp28)))
private theorem fact969 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic44 _ _ fact357 («conditional_rule.closed-extension-sober» (X := (sp28)))
private theorem fact970 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic93 _ _ fact358 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp28)))
private theorem fact971 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic94 _ _ _ fact359 («conditional_rule.closed-extension-scott» (X := (sp28)))
private theorem fact972 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic44 _ _ fact360 («conditional_rule.closed-extension-b-space» (X := (sp28)))
private theorem fact973 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic44 _ _ fact361 («conditional_rule.closed-extension-c-space» (X := (sp28)))
private theorem fact974 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic12 _ _ fact362 («conditional_rule.closed-extension-core-compact» (X := (sp28)))
private theorem fact975 : ¬(CompactSpace (sp16)) :=
  propLogic44 _ _ fact363 («conditional_rule.closed-extension-compact» (X := (sp28)))
private theorem fact976 : LocallyCompactSpace (sp16) :=
  propLogic12 _ _ fact364 («conditional_rule.closed-extension-locally-compact» (X := (sp28)))
private theorem fact977 : PrespectralSpace (sp16) :=
  propLogic12 _ _ fact365 («conditional_rule.closed-extension-compact-open-basis» (X := (sp28)))
private theorem fact978 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic44 _ _ fact366 («conditional_rule.closed-extension-coherent» (X := (sp28)))
private theorem fact979 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic44 _ _ fact367 («conditional_rule.closed-extension-noetherian» (X := (sp28)))
private theorem fact980 : ¬(ZeroDimensionalSpace (sp16)) :=
  have h2234 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h2234
  have _h2233 : Nonempty (sp28) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp28)))
private theorem fact981 : ¬(Finite (sp16)) :=
  propLogic44 _ _ fact369 («conditional_rule.closed-extension-finite» (X := (sp28)))
private theorem fact982 : Countable (sp16) :=
  propLogic12 _ _ fact370 («conditional_rule.closed-extension-countable» (X := (sp28)))
private theorem fact983 : ¬(FirstCountableTopology (sp16)) :=
  propLogic44 _ _ fact371 («conditional_rule.closed-extension-first-countable» (X := (sp28)))
private theorem fact984 : ¬(SecondCountableTopology (sp16)) :=
  propLogic44 _ _ fact372 («conditional_rule.closed-extension-second-countable» (X := (sp28)))
private theorem fact985 : BaireSpace (sp16) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp28)))
private theorem fact986 : T0Space (sp16) :=
  propLogic12 _ _ fact374 («conditional_rule.closed-extension-t0» (X := (sp28)))
private theorem fact987 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic44 _ _ fact375 («conditional_rule.closed-extension-t-d» (X := (sp9)))
private theorem fact988 : ¬(T1Space (sp4)) :=
  have h2253 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  let : Nonempty TopologyByExample.PosetTwoZeros := h2253
  have h2254 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h2254
  have h2252 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  let : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := h2252
  have _h2251 : Nonempty (sp9) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp9)))
private theorem fact989 : ¬(TopologyByExample.KCSpace (sp4)) :=
  have h2259 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  let : Nonempty TopologyByExample.PosetTwoZeros := h2259
  have h2260 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h2260
  have h2258 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  let : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := h2258
  have _h2257 : Nonempty (sp9) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp9)))
private theorem fact990 : ¬(T2Space (sp4)) :=
  have h2265 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  let : Nonempty TopologyByExample.PosetTwoZeros := h2265
  have h2266 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h2266
  have h2264 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  let : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := h2264
  have _h2263 : Nonempty (sp9) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp9)))
private theorem fact991 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic44 _ _ fact379 («conditional_rule.closed-extension-d-space» (X := (sp9)))
private theorem fact992 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic44 _ _ fact380 («conditional_rule.closed-extension-well-filtered» (X := (sp9)))
private theorem fact993 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic44 _ _ fact381 («conditional_rule.closed-extension-sober» (X := (sp9)))
private theorem fact994 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic93 _ _ fact382 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp9)))
private theorem fact995 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic94 _ _ _ fact383 («conditional_rule.closed-extension-scott» (X := (sp9)))
private theorem fact996 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic44 _ _ fact384 («conditional_rule.closed-extension-b-space» (X := (sp9)))
private theorem fact997 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic44 _ _ fact385 («conditional_rule.closed-extension-c-space» (X := (sp9)))
private theorem fact998 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic12 _ _ fact386 («conditional_rule.closed-extension-core-compact» (X := (sp9)))
private theorem fact999 : CompactSpace (sp4) :=
  propLogic12 _ _ fact388 («conditional_rule.closed-extension-compact» (X := (sp9)))
private theorem fact1000 : LocallyCompactSpace (sp4) :=
  propLogic12 _ _ fact389 («conditional_rule.closed-extension-locally-compact» (X := (sp9)))
private theorem fact1001 : PrespectralSpace (sp4) :=
  propLogic12 _ _ fact390 («conditional_rule.closed-extension-compact-open-basis» (X := (sp9)))
private theorem fact1002 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic44 _ _ fact391 («conditional_rule.closed-extension-coherent» (X := (sp9)))
private theorem fact1003 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic44 _ _ fact392 («conditional_rule.closed-extension-noetherian» (X := (sp9)))
private theorem fact1004 : ¬(ZeroDimensionalSpace (sp4)) :=
  have h2297 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  let : Nonempty TopologyByExample.PosetTwoZeros := h2297
  have h2298 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h2298
  have h2296 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  let : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := h2296
  have _h2295 : Nonempty (sp9) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp9)))
private theorem fact1005 : ¬(Finite (sp4)) :=
  propLogic44 _ _ fact394 («conditional_rule.closed-extension-finite» (X := (sp9)))
private theorem fact1006 : Countable (sp4) :=
  propLogic12 _ _ fact395 («conditional_rule.closed-extension-countable» (X := (sp9)))
private theorem fact1007 : ¬(FirstCountableTopology (sp4)) :=
  propLogic44 _ _ fact396 («conditional_rule.closed-extension-first-countable» (X := (sp9)))
private theorem fact1008 : ¬(SecondCountableTopology (sp4)) :=
  propLogic44 _ _ fact397 («conditional_rule.closed-extension-second-countable» (X := (sp9)))
private theorem fact1009 : BaireSpace (sp4) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp9)))
private theorem fact1010 : T0Space (sp4) :=
  propLogic12 _ _ fact399 («conditional_rule.closed-extension-t0» (X := (sp9)))
private theorem fact1011 : TopologyByExample.TDSpace (sp17) :=
  propLogic12 _ _ fact400 («conditional_rule.closed-extension-t-d» (X := (sp29)))
private theorem fact1012 : ¬(T1Space (sp17)) :=
  have h2316 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  let : Nonempty TopologyByExample.PosetTwoZeros := h2316
  have _h2315 : Nonempty (sp29) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp29)))
private theorem fact1013 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have h2320 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  let : Nonempty TopologyByExample.PosetTwoZeros := h2320
  have _h2319 : Nonempty (sp29) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp29)))
private theorem fact1014 : ¬(T2Space (sp17)) :=
  have h2324 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  let : Nonempty TopologyByExample.PosetTwoZeros := h2324
  have _h2323 : Nonempty (sp29) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp29)))
private theorem fact1015 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic44 _ _ fact404 («conditional_rule.closed-extension-d-space» (X := (sp29)))
private theorem fact1016 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic44 _ _ fact405 («conditional_rule.closed-extension-well-filtered» (X := (sp29)))
private theorem fact1017 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic44 _ _ fact406 («conditional_rule.closed-extension-sober» (X := (sp29)))
private theorem fact1018 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic93 _ _ fact407 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp29)))
private theorem fact1019 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic94 _ _ _ fact408 («conditional_rule.closed-extension-scott» (X := (sp29)))
private theorem fact1020 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic44 _ _ fact409 («conditional_rule.closed-extension-b-space» (X := (sp29)))
private theorem fact1021 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic44 _ _ fact410 («conditional_rule.closed-extension-c-space» (X := (sp29)))
private theorem fact1022 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic12 _ _ fact411 («conditional_rule.closed-extension-core-compact» (X := (sp29)))
private theorem fact1023 : CompactSpace (sp17) :=
  propLogic12 _ _ fact412 («conditional_rule.closed-extension-compact» (X := (sp29)))
private theorem fact1024 : LocallyCompactSpace (sp17) :=
  propLogic12 _ _ fact413 («conditional_rule.closed-extension-locally-compact» (X := (sp29)))
private theorem fact1025 : PrespectralSpace (sp17) :=
  propLogic12 _ _ fact414 («conditional_rule.closed-extension-compact-open-basis» (X := (sp29)))
private theorem fact1026 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic44 _ _ fact415 («conditional_rule.closed-extension-coherent» (X := (sp29)))
private theorem fact1027 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic44 _ _ fact416 («conditional_rule.closed-extension-noetherian» (X := (sp29)))
private theorem fact1028 : ¬(ZeroDimensionalSpace (sp17)) :=
  have h2354 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  let : Nonempty TopologyByExample.PosetTwoZeros := h2354
  have _h2353 : Nonempty (sp29) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp29)))
private theorem fact1029 : ¬(Finite (sp17)) :=
  propLogic44 _ _ fact418 («conditional_rule.closed-extension-finite» (X := (sp29)))
private theorem fact1030 : Countable (sp17) :=
  propLogic12 _ _ fact419 («conditional_rule.closed-extension-countable» (X := (sp29)))
private theorem fact1031 : ¬(FirstCountableTopology (sp17)) :=
  propLogic44 _ _ fact420 («conditional_rule.closed-extension-first-countable» (X := (sp29)))
private theorem fact1032 : ¬(SecondCountableTopology (sp17)) :=
  propLogic44 _ _ fact421 («conditional_rule.closed-extension-second-countable» (X := (sp29)))
private theorem fact1033 : BaireSpace (sp17) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp29)))
private theorem fact1034 : T0Space (sp17) :=
  propLogic12 _ _ fact423 («conditional_rule.closed-extension-t0» (X := (sp29)))
private theorem fact1035 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic44 _ _ fact424 («conditional_rule.closed-extension-t-d» (X := (sp25)))
private theorem fact1036 : ¬(T1Space (sp13)) :=
  have h2372 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h2372
  have _h2371 : Nonempty (sp25) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp25)))
private theorem fact1037 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have h2376 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h2376
  have _h2375 : Nonempty (sp25) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp25)))
private theorem fact1038 : ¬(T2Space (sp13)) :=
  have h2380 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h2380
  have _h2379 : Nonempty (sp25) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp25)))
private theorem fact1039 : TopologyByExample.DSpace (sp13) :=
  propLogic12 _ _ fact428 («conditional_rule.closed-extension-d-space» (X := (sp25)))
private theorem fact1040 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic44 _ _ fact429 («conditional_rule.closed-extension-well-filtered» (X := (sp25)))
private theorem fact1041 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic44 _ _ fact430 («conditional_rule.closed-extension-sober» (X := (sp25)))
private theorem fact1042 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic93 _ _ fact431 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp25)))
private theorem fact1043 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic94 _ _ _ fact432 («conditional_rule.closed-extension-scott» (X := (sp25)))
private theorem fact1044 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic44 _ _ fact433 («conditional_rule.closed-extension-b-space» (X := (sp25)))
private theorem fact1045 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic44 _ _ fact434 («conditional_rule.closed-extension-c-space» (X := (sp25)))
private theorem fact1046 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic12 _ _ fact435 («conditional_rule.closed-extension-core-compact» (X := (sp25)))
private theorem fact1047 : CompactSpace (sp13) :=
  propLogic12 _ _ fact437 («conditional_rule.closed-extension-compact» (X := (sp25)))
private theorem fact1048 : LocallyCompactSpace (sp13) :=
  propLogic12 _ _ fact438 («conditional_rule.closed-extension-locally-compact» (X := (sp25)))
private theorem fact1049 : PrespectralSpace (sp13) :=
  propLogic12 _ _ fact439 («conditional_rule.closed-extension-compact-open-basis» (X := (sp25)))
private theorem fact1050 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic44 _ _ fact440 («conditional_rule.closed-extension-coherent» (X := (sp25)))
private theorem fact1051 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic44 _ _ fact441 («conditional_rule.closed-extension-noetherian» (X := (sp25)))
private theorem fact1052 : ¬(ZeroDimensionalSpace (sp13)) :=
  have h2410 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h2410
  have _h2409 : Nonempty (sp25) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp25)))
private theorem fact1053 : ¬(Finite (sp13)) :=
  propLogic44 _ _ fact443 («conditional_rule.closed-extension-finite» (X := (sp25)))
private theorem fact1054 : Countable (sp13) :=
  propLogic12 _ _ fact444 («conditional_rule.closed-extension-countable» (X := (sp25)))
private theorem fact1055 : ¬(FirstCountableTopology (sp13)) :=
  propLogic44 _ _ fact445 («conditional_rule.closed-extension-first-countable» (X := (sp25)))
private theorem fact1056 : ¬(SecondCountableTopology (sp13)) :=
  propLogic44 _ _ fact446 («conditional_rule.closed-extension-second-countable» (X := (sp25)))
private theorem fact1057 : BaireSpace (sp13) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp25)))
private theorem fact1058 : T0Space (sp13) :=
  propLogic12 _ _ fact448 («conditional_rule.closed-extension-t0» (X := (sp25)))
private theorem fact1059 : TopologyByExample.TDSpace (sp32) :=
  propLogic12 _ _ Shared01.fact691 («conditional_rule.closed-extension-t-d» (X := (sp48)))
private theorem fact1060 : ¬(T1Space (sp32)) :=
  have h2428 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  let : Nonempty TopologyByExample.PosetTwoZeros := h2428
  have h2429 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h2429
  have _h2427 : Nonempty (sp48) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp48)))
private theorem fact1061 : ¬(TopologyByExample.KCSpace (sp32)) :=
  have h2433 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  let : Nonempty TopologyByExample.PosetTwoZeros := h2433
  have h2434 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h2434
  have _h2432 : Nonempty (sp48) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp48)))
private theorem fact1062 : ¬(T2Space (sp32)) :=
  have h2438 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  let : Nonempty TopologyByExample.PosetTwoZeros := h2438
  have h2439 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h2439
  have _h2437 : Nonempty (sp48) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp48)))
private theorem fact1063 : TopologyByExample.DSpace (sp32) :=
  propLogic12 _ _ Shared01.fact682 («conditional_rule.closed-extension-d-space» (X := (sp48)))
private theorem fact1064 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic44 _ _ Shared01.fact700 («conditional_rule.closed-extension-well-filtered» (X := (sp48)))
private theorem fact1065 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic44 _ _ Shared01.fact687 («conditional_rule.closed-extension-sober» (X := (sp48)))
private theorem fact1066 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic93 _ _ fact112 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp48)))
private theorem fact1067 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic94 _ _ _ fact114 («conditional_rule.closed-extension-scott» (X := (sp48)))
private theorem fact1068 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic44 _ _ fact116 («conditional_rule.closed-extension-b-space» (X := (sp48)))
private theorem fact1069 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic44 _ _ fact118 («conditional_rule.closed-extension-c-space» (X := (sp48)))
private theorem fact1070 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic12 _ _ Shared01.fact680 («conditional_rule.closed-extension-core-compact» (X := (sp48)))
private theorem fact1071 : CompactSpace (sp32) :=
  propLogic12 _ _ fact436 («conditional_rule.closed-extension-compact» (X := (sp48)))
private theorem fact1072 : LocallyCompactSpace (sp32) :=
  propLogic12 _ _ Shared01.fact685 («conditional_rule.closed-extension-locally-compact» (X := (sp48)))
private theorem fact1073 : PrespectralSpace (sp32) :=
  propLogic12 _ _ Shared01.fact677 («conditional_rule.closed-extension-compact-open-basis» (X := (sp48)))
private theorem fact1074 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic44 _ _ Shared01.fact673 («conditional_rule.closed-extension-coherent» (X := (sp48)))
private theorem fact1075 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic44 _ _ fact125 («conditional_rule.closed-extension-noetherian» (X := (sp48)))
private theorem fact1076 : ¬(ZeroDimensionalSpace (sp32)) :=
  have h2469 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  let : Nonempty TopologyByExample.PosetTwoZeros := h2469
  have h2470 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h2470
  have _h2468 : Nonempty (sp48) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp48)))
private theorem fact1077 : ¬(Finite (sp32)) :=
  propLogic44 _ _ fact128 («conditional_rule.closed-extension-finite» (X := (sp48)))
private theorem fact1078 : Countable (sp32) :=
  propLogic12 _ _ fact130 («conditional_rule.closed-extension-countable» (X := (sp48)))
private theorem fact1079 : ¬(FirstCountableTopology (sp32)) :=
  propLogic44 _ _ Shared01.fact683 («conditional_rule.closed-extension-first-countable» (X := (sp48)))
private theorem fact1080 : ¬(SecondCountableTopology (sp32)) :=
  propLogic44 _ _ Shared01.fact686 («conditional_rule.closed-extension-second-countable» (X := (sp48)))
private theorem fact1081 : BaireSpace (sp32) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp48)))
private theorem fact1082 : T0Space (sp32) :=
  propLogic12 _ _ Shared01.fact692 («conditional_rule.closed-extension-t0» (X := (sp48)))
private theorem fact1083 : TopologyByExample.TDSpace (sp20) :=
  propLogic12 _ _ fact449 («conditional_rule.closed-extension-t-d» (X := (sp40)))
private theorem fact1084 : ¬(T1Space (sp20)) :=
  have h2488 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h2488
  have _h2487 : Nonempty (sp40) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp40)))
private theorem fact1085 : ¬(TopologyByExample.KCSpace (sp20)) :=
  have h2492 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h2492
  have _h2491 : Nonempty (sp40) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp40)))
private theorem fact1086 : ¬(T2Space (sp20)) :=
  have h2496 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h2496
  have _h2495 : Nonempty (sp40) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp40)))
private theorem fact1087 : ¬(TopologyByExample.DSpace (sp20)) :=
  propLogic44 _ _ fact453 («conditional_rule.closed-extension-d-space» (X := (sp40)))
private theorem fact1088 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic44 _ _ fact454 («conditional_rule.closed-extension-well-filtered» (X := (sp40)))
private theorem fact1089 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic44 _ _ fact455 («conditional_rule.closed-extension-sober» (X := (sp40)))
private theorem fact1090 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic93 _ _ fact456 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp40)))
private theorem fact1091 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic94 _ _ _ fact457 («conditional_rule.closed-extension-scott» (X := (sp40)))
private theorem fact1092 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic44 _ _ fact458 («conditional_rule.closed-extension-b-space» (X := (sp40)))
private theorem fact1093 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic44 _ _ fact459 («conditional_rule.closed-extension-c-space» (X := (sp40)))
private theorem fact1094 : ¬(TopologyByExample.CoreCompactSpace (sp20)) :=
  propLogic44 _ _ fact460 («conditional_rule.closed-extension-core-compact» (X := (sp40)))
private theorem fact1095 : ¬(CompactSpace (sp20)) :=
  propLogic44 _ _ fact461 («conditional_rule.closed-extension-compact» (X := (sp40)))
private theorem fact1096 : ¬(LocallyCompactSpace (sp20)) :=
  propLogic44 _ _ fact462 («conditional_rule.closed-extension-locally-compact» (X := (sp40)))
private theorem fact1097 : ¬(PrespectralSpace (sp20)) :=
  propLogic44 _ _ fact463 («conditional_rule.closed-extension-compact-open-basis» (X := (sp40)))
private theorem fact1098 : TopologyByExample.CoherentSpace (sp20) :=
  propLogic12 _ _ fact466 («conditional_rule.closed-extension-coherent» (X := (sp40)))
private theorem fact1099 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic44 _ _ fact467 («conditional_rule.closed-extension-noetherian» (X := (sp40)))
private theorem fact1100 : ¬(ZeroDimensionalSpace (sp20)) :=
  have h2526 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h2526
  have _h2525 : Nonempty (sp40) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp40)))
private theorem fact1101 : ¬(Finite (sp20)) :=
  propLogic44 _ _ fact469 («conditional_rule.closed-extension-finite» (X := (sp40)))
private theorem fact1102 : Countable (sp20) :=
  propLogic12 _ _ fact470 («conditional_rule.closed-extension-countable» (X := (sp40)))
private theorem fact1103 : ¬(FirstCountableTopology (sp20)) :=
  propLogic44 _ _ fact471 («conditional_rule.closed-extension-first-countable» (X := (sp40)))
private theorem fact1104 : ¬(SecondCountableTopology (sp20)) :=
  propLogic44 _ _ fact472 («conditional_rule.closed-extension-second-countable» (X := (sp40)))
private theorem fact1105 : BaireSpace (sp20) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp40)))
private theorem fact1106 : T0Space (sp20) :=
  propLogic12 _ _ fact474 («conditional_rule.closed-extension-t0» (X := (sp40)))
private theorem fact1107 : TopologyByExample.TDSpace (sp42) :=
  propLogic12 _ _ fact500 («conditional_rule.closed-extension-t-d» (X := (sp61)))
private theorem fact1108 : ¬(T1Space (sp42)) :=
  have h2544 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h2544
  have _h2543 : Nonempty (sp61) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp61)))
private theorem fact1109 : ¬(TopologyByExample.KCSpace (sp42)) :=
  have h2548 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h2548
  have _h2547 : Nonempty (sp61) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp61)))
private theorem fact1110 : ¬(T2Space (sp42)) :=
  have h2552 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h2552
  have _h2551 : Nonempty (sp61) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp61)))
private theorem fact1111 : TopologyByExample.DSpace (sp42) :=
  propLogic12 _ _ fact504 («conditional_rule.closed-extension-d-space» (X := (sp61)))
private theorem fact1112 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic44 _ _ fact505 («conditional_rule.closed-extension-well-filtered» (X := (sp61)))
private theorem fact1113 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic44 _ _ fact506 («conditional_rule.closed-extension-sober» (X := (sp61)))
private theorem fact1114 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic93 _ _ fact507 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp61)))
private theorem fact1115 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic94 _ _ _ fact508 («conditional_rule.closed-extension-scott» (X := (sp61)))
private theorem fact1116 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic44 _ _ fact509 («conditional_rule.closed-extension-b-space» (X := (sp61)))
private theorem fact1117 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic44 _ _ fact510 («conditional_rule.closed-extension-c-space» (X := (sp61)))
private theorem fact1118 : ¬(TopologyByExample.CoreCompactSpace (sp42)) :=
  propLogic44 _ _ fact511 («conditional_rule.closed-extension-core-compact» (X := (sp61)))
private theorem fact1119 : ¬(CompactSpace (sp42)) :=
  propLogic44 _ _ fact512 («conditional_rule.closed-extension-compact» (X := (sp61)))
private theorem fact1120 : ¬(LocallyCompactSpace (sp42)) :=
  propLogic44 _ _ fact513 («conditional_rule.closed-extension-locally-compact» (X := (sp61)))
private theorem fact1121 : ¬(PrespectralSpace (sp42)) :=
  propLogic44 _ _ fact514 («conditional_rule.closed-extension-compact-open-basis» (X := (sp61)))
private theorem fact1122 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic12 _ _ fact515 («conditional_rule.closed-extension-coherent» (X := (sp61)))
private theorem fact1123 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic44 _ _ fact516 («conditional_rule.closed-extension-noetherian» (X := (sp61)))
private theorem fact1124 : ¬(ZeroDimensionalSpace (sp42)) :=
  have h2582 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h2582
  have _h2581 : Nonempty (sp61) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp61)))
private theorem fact1125 : ¬(Finite (sp42)) :=
  propLogic44 _ _ fact518 («conditional_rule.closed-extension-finite» (X := (sp61)))
private theorem fact1126 : Countable (sp42) :=
  propLogic12 _ _ fact519 («conditional_rule.closed-extension-countable» (X := (sp61)))
private theorem fact1127 : ¬(FirstCountableTopology (sp42)) :=
  propLogic44 _ _ fact520 («conditional_rule.closed-extension-first-countable» (X := (sp61)))
private theorem fact1128 : ¬(SecondCountableTopology (sp42)) :=
  propLogic44 _ _ fact521 («conditional_rule.closed-extension-second-countable» (X := (sp61)))
private theorem fact1129 : BaireSpace (sp42) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp61)))
private theorem fact1130 : T0Space (sp42) :=
  propLogic12 _ _ fact523 («conditional_rule.closed-extension-t0» (X := (sp61)))
private theorem fact1131 : ¬(TopologyByExample.TDSpace (sp56)) :=
  propLogic61 _ _ _ Shared03.fact979 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1132 : ¬(T1Space (sp56)) :=
  propLogic61 _ _ _ Shared03.fact983 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1133 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic61 _ _ _ Shared03.fact975 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1134 : ¬(T2Space (sp56)) :=
  propLogic61 _ _ _ Shared03.fact985 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1135 : TopologyByExample.DSpace (sp56) :=
  propLogic77 _ _ _ Shared00.fact24 Shared03.fact959 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1136 : TopologyByExample.WellFilteredSpace (sp56) :=
  propLogic77 _ _ _ Shared00.fact29 Shared03.fact961 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1137 : TopologyByExample.SoberSpace (sp56) :=
  propLogic77 _ _ _ Shared00.fact21 Shared03.fact960 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1138 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic56 _ _ _ Shared00.fact2 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1139 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic56 _ _ _ Shared00.fact28 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1140 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic56 _ _ _ Shared00.fact6 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1141 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic56 _ _ _ Shared00.fact5 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1142 : ¬(TopologyByExample.CoreCompactSpace (sp56)) :=
  propLogic56 _ _ _ Shared00.fact22 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1143 : ¬(CompactSpace (sp56)) :=
  propLogic56 _ _ _ Shared00.fact18 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1144 : ¬(LocallyCompactSpace (sp56)) :=
  propLogic56 _ _ _ Shared00.fact19 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1145 : ¬(PrespectralSpace (sp56)) :=
  propLogic56 _ _ _ Shared00.fact20 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1146 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic77 _ _ _ Shared00.fact14 Shared03.fact965 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1147 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic56 _ _ _ Shared00.fact26 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1148 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic61 _ _ _ Shared03.fact989 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1149 : ¬(Finite (sp56)) :=
  propLogic56 _ _ _ Shared00.fact25 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1150 : Countable (sp56) :=
  propLogic77 _ _ _ Shared00.fact3 Shared03.fact968 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1151 : ¬(FirstCountableTopology (sp56)) :=
  propLogic56 _ _ _ Shared00.fact1 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1152 : ¬(SecondCountableTopology (sp56)) :=
  propLogic56 _ _ _ Shared00.fact4 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1153 : BaireSpace (sp56) :=
  propLogic77 _ _ _ Shared00.fact8 Shared03.fact962 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1154 : T0Space (sp56) :=
  propLogic77 _ _ _ Shared00.fact10 Shared03.fact981 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1155 : TopologyByExample.TDSpace (sp58) :=
  propLogic12 _ _ Shared00.fact27 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.ArensSpace)))
private theorem fact1156 : ¬(T1Space (sp58)) :=
  have _h2647 : Nonempty TopologyByExample.ArensSpace := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.ArensSpace)))
private theorem fact1157 : ¬(TopologyByExample.KCSpace (sp58)) :=
  have _h2650 : Nonempty TopologyByExample.ArensSpace := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.ArensSpace)))
private theorem fact1158 : ¬(T2Space (sp58)) :=
  have _h2653 : Nonempty TopologyByExample.ArensSpace := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.ArensSpace)))
private theorem fact1159 : TopologyByExample.DSpace (sp58) :=
  propLogic12 _ _ Shared00.fact24 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.ArensSpace)))
private theorem fact1160 : TopologyByExample.WellFilteredSpace (sp58) :=
  propLogic12 _ _ Shared00.fact29 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.ArensSpace)))
private theorem fact1161 : TopologyByExample.SoberSpace (sp58) :=
  propLogic12 _ _ Shared00.fact21 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.ArensSpace)))
private theorem fact1162 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic93 _ _ Shared00.fact2 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.ArensSpace)))
private theorem fact1163 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic94 _ _ _ Shared00.fact28 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.ArensSpace)))
private theorem fact1164 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic44 _ _ Shared00.fact6 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.ArensSpace)))
private theorem fact1165 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic44 _ _ Shared00.fact5 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.ArensSpace)))
private theorem fact1166 : ¬(TopologyByExample.CoreCompactSpace (sp58)) :=
  propLogic44 _ _ Shared00.fact22 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.ArensSpace)))
private theorem fact1167 : ¬(CompactSpace (sp58)) :=
  propLogic44 _ _ Shared00.fact18 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.ArensSpace)))
private theorem fact1168 : ¬(LocallyCompactSpace (sp58)) :=
  propLogic44 _ _ Shared00.fact19 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.ArensSpace)))
private theorem fact1169 : ¬(PrespectralSpace (sp58)) :=
  propLogic44 _ _ Shared00.fact20 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.ArensSpace)))
private theorem fact1170 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic12 _ _ Shared00.fact14 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.ArensSpace)))
private theorem fact1171 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic44 _ _ Shared00.fact26 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.ArensSpace)))
private theorem fact1172 : ¬(ZeroDimensionalSpace (sp58)) :=
  have _h2682 : Nonempty TopologyByExample.ArensSpace := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.ArensSpace)))
private theorem fact1173 : ¬(Finite (sp58)) :=
  propLogic44 _ _ Shared00.fact25 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.ArensSpace)))
private theorem fact1174 : Countable (sp58) :=
  propLogic12 _ _ Shared00.fact3 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.ArensSpace)))
private theorem fact1175 : ¬(FirstCountableTopology (sp58)) :=
  propLogic44 _ _ Shared00.fact1 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.ArensSpace)))
private theorem fact1176 : ¬(SecondCountableTopology (sp58)) :=
  propLogic44 _ _ Shared00.fact4 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.ArensSpace)))
private theorem fact1177 : BaireSpace (sp58) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.ArensSpace)))
private theorem fact1178 : T0Space (sp58) :=
  propLogic12 _ _ Shared00.fact10 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.ArensSpace)))
private theorem fact1179 : CompactSpace (sp59) :=
  propLogic21 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.ArensSpace)))
private theorem fact1180 : BaireSpace (sp59) :=
  propLogic12 _ _ Shared00.fact8 («conditional_rule.open-extension-baire» (X := (TopologyByExample.ArensSpace)))
private theorem fact1181 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic44 _ _ fact597 («conditional_rule.closed-extension-t-d» (X := (sp10)))
private theorem fact1182 : ¬(T1Space (sp5)) :=
  have h2704 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h2704
  have _h2703 : Nonempty (sp10) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp10)))
private theorem fact1183 : ¬(TopologyByExample.KCSpace (sp5)) :=
  have h2708 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h2708
  have _h2707 : Nonempty (sp10) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp10)))
private theorem fact1184 : ¬(T2Space (sp5)) :=
  have h2712 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h2712
  have _h2711 : Nonempty (sp10) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp10)))
private theorem fact1185 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic44 _ _ fact602 («conditional_rule.closed-extension-d-space» (X := (sp10)))
private theorem fact1186 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic44 _ _ fact604 («conditional_rule.closed-extension-well-filtered» (X := (sp10)))
private theorem fact1187 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic44 _ _ fact606 («conditional_rule.closed-extension-sober» (X := (sp10)))
private theorem fact1188 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic93 _ _ fact607 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp10)))
private theorem fact1189 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic94 _ _ _ fact609 («conditional_rule.closed-extension-scott» (X := (sp10)))
private theorem fact1190 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic44 _ _ fact611 («conditional_rule.closed-extension-b-space» (X := (sp10)))
private theorem fact1191 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic44 _ _ fact613 («conditional_rule.closed-extension-c-space» (X := (sp10)))
private theorem fact1192 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic12 _ _ fact615 («conditional_rule.closed-extension-core-compact» (X := (sp10)))
private theorem fact1193 : ¬(CompactSpace (sp5)) :=
  propLogic44 _ _ fact617 («conditional_rule.closed-extension-compact» (X := (sp10)))
private theorem fact1194 : LocallyCompactSpace (sp5) :=
  propLogic12 _ _ fact619 («conditional_rule.closed-extension-locally-compact» (X := (sp10)))
private theorem fact1195 : PrespectralSpace (sp5) :=
  propLogic12 _ _ fact621 («conditional_rule.closed-extension-compact-open-basis» (X := (sp10)))
private theorem fact1196 : TopologyByExample.CoherentSpace (sp5) :=
  propLogic12 _ _ fact623 («conditional_rule.closed-extension-coherent» (X := (sp10)))
private theorem fact1197 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic44 _ _ fact625 («conditional_rule.closed-extension-noetherian» (X := (sp10)))
private theorem fact1198 : ¬(ZeroDimensionalSpace (sp5)) :=
  have h2742 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h2742
  have _h2741 : Nonempty (sp10) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp10)))
private theorem fact1199 : ¬(Finite (sp5)) :=
  propLogic44 _ _ fact627 («conditional_rule.closed-extension-finite» (X := (sp10)))
private theorem fact1200 : Countable (sp5) :=
  propLogic12 _ _ fact629 («conditional_rule.closed-extension-countable» (X := (sp10)))
private theorem fact1201 : ¬(FirstCountableTopology (sp5)) :=
  propLogic44 _ _ fact631 («conditional_rule.closed-extension-first-countable» (X := (sp10)))
private theorem fact1202 : ¬(SecondCountableTopology (sp5)) :=
  propLogic44 _ _ fact633 («conditional_rule.closed-extension-second-countable» (X := (sp10)))
private theorem fact1203 : BaireSpace (sp5) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp10)))
private theorem fact1204 : T0Space (sp5) :=
  propLogic12 _ _ fact637 («conditional_rule.closed-extension-t0» (X := (sp10)))
private theorem fact1205 : TopologyByExample.TDSpace (sp15) :=
  propLogic12 _ _ fact638 («conditional_rule.closed-extension-t-d» (X := (sp27)))
private theorem fact1206 : ¬(T1Space (sp15)) :=
  have h2760 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h2760
  have _h2759 : Nonempty (sp27) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp27)))
private theorem fact1207 : ¬(TopologyByExample.KCSpace (sp15)) :=
  have h2764 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h2764
  have _h2763 : Nonempty (sp27) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp27)))
private theorem fact1208 : ¬(T2Space (sp15)) :=
  have h2768 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h2768
  have _h2767 : Nonempty (sp27) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp27)))
private theorem fact1209 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic44 _ _ fact601 («conditional_rule.closed-extension-d-space» (X := (sp27)))
private theorem fact1210 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic44 _ _ fact603 («conditional_rule.closed-extension-well-filtered» (X := (sp27)))
private theorem fact1211 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic44 _ _ fact605 («conditional_rule.closed-extension-sober» (X := (sp27)))
private theorem fact1212 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic93 _ _ fact642 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp27)))
private theorem fact1213 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic94 _ _ _ fact608 («conditional_rule.closed-extension-scott» (X := (sp27)))
private theorem fact1214 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic44 _ _ fact610 («conditional_rule.closed-extension-b-space» (X := (sp27)))
private theorem fact1215 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic44 _ _ fact612 («conditional_rule.closed-extension-c-space» (X := (sp27)))
private theorem fact1216 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic12 _ _ fact614 («conditional_rule.closed-extension-core-compact» (X := (sp27)))
private theorem fact1217 : ¬(CompactSpace (sp15)) :=
  propLogic44 _ _ fact616 («conditional_rule.closed-extension-compact» (X := (sp27)))
private theorem fact1218 : LocallyCompactSpace (sp15) :=
  propLogic12 _ _ fact618 («conditional_rule.closed-extension-locally-compact» (X := (sp27)))
private theorem fact1219 : PrespectralSpace (sp15) :=
  propLogic12 _ _ fact620 («conditional_rule.closed-extension-compact-open-basis» (X := (sp27)))
private theorem fact1220 : TopologyByExample.CoherentSpace (sp15) :=
  propLogic12 _ _ fact622 («conditional_rule.closed-extension-coherent» (X := (sp27)))
private theorem fact1221 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic44 _ _ fact624 («conditional_rule.closed-extension-noetherian» (X := (sp27)))
private theorem fact1222 : ¬(ZeroDimensionalSpace (sp15)) :=
  have h2798 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h2798
  have _h2797 : Nonempty (sp27) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp27)))
private theorem fact1223 : ¬(Finite (sp15)) :=
  propLogic44 _ _ fact644 («conditional_rule.closed-extension-finite» (X := (sp27)))
private theorem fact1224 : Countable (sp15) :=
  propLogic12 _ _ fact628 («conditional_rule.closed-extension-countable» (X := (sp27)))
private theorem fact1225 : ¬(FirstCountableTopology (sp15)) :=
  propLogic44 _ _ fact630 («conditional_rule.closed-extension-first-countable» (X := (sp27)))
private theorem fact1226 : ¬(SecondCountableTopology (sp15)) :=
  propLogic44 _ _ fact632 («conditional_rule.closed-extension-second-countable» (X := (sp27)))
private theorem fact1227 : BaireSpace (sp15) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp27)))
private theorem fact1228 : T0Space (sp15) :=
  propLogic12 _ _ fact636 («conditional_rule.closed-extension-t0» (X := (sp27)))
private theorem fact1229 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic44 _ _ fact645 («conditional_rule.closed-extension-t-d» (X := (sp23)))
private theorem fact1230 : ¬(T1Space (sp11)) :=
  have h2816 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h2816
  have _h2815 : Nonempty (sp23) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp23)))
private theorem fact1231 : ¬(TopologyByExample.KCSpace (sp11)) :=
  have h2820 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h2820
  have _h2819 : Nonempty (sp23) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp23)))
private theorem fact1232 : ¬(T2Space (sp11)) :=
  have h2824 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h2824
  have _h2823 : Nonempty (sp23) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp23)))
private theorem fact1233 : TopologyByExample.DSpace (sp11) :=
  propLogic12 _ _ fact649 («conditional_rule.closed-extension-d-space» (X := (sp23)))
private theorem fact1234 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic44 _ _ fact650 («conditional_rule.closed-extension-well-filtered» (X := (sp23)))
private theorem fact1235 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic44 _ _ fact651 («conditional_rule.closed-extension-sober» (X := (sp23)))
private theorem fact1236 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic93 _ _ fact652 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp23)))
private theorem fact1237 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic94 _ _ _ fact653 («conditional_rule.closed-extension-scott» (X := (sp23)))
private theorem fact1238 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic44 _ _ fact654 («conditional_rule.closed-extension-b-space» (X := (sp23)))
private theorem fact1239 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic44 _ _ fact655 («conditional_rule.closed-extension-c-space» (X := (sp23)))
private theorem fact1240 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic12 _ _ fact656 («conditional_rule.closed-extension-core-compact» (X := (sp23)))
private theorem fact1241 : ¬(CompactSpace (sp11)) :=
  propLogic44 _ _ fact657 («conditional_rule.closed-extension-compact» (X := (sp23)))
private theorem fact1242 : LocallyCompactSpace (sp11) :=
  propLogic12 _ _ fact658 («conditional_rule.closed-extension-locally-compact» (X := (sp23)))
private theorem fact1243 : PrespectralSpace (sp11) :=
  propLogic12 _ _ fact659 («conditional_rule.closed-extension-compact-open-basis» (X := (sp23)))
private theorem fact1244 : TopologyByExample.CoherentSpace (sp11) :=
  propLogic12 _ _ fact660 («conditional_rule.closed-extension-coherent» (X := (sp23)))
private theorem fact1245 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic44 _ _ fact661 («conditional_rule.closed-extension-noetherian» (X := (sp23)))
private theorem fact1246 : ¬(ZeroDimensionalSpace (sp11)) :=
  have h2854 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h2854
  have _h2853 : Nonempty (sp23) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp23)))
private theorem fact1247 : ¬(Finite (sp11)) :=
  propLogic44 _ _ fact663 («conditional_rule.closed-extension-finite» (X := (sp23)))
private theorem fact1248 : Countable (sp11) :=
  propLogic12 _ _ fact664 («conditional_rule.closed-extension-countable» (X := (sp23)))
private theorem fact1249 : ¬(FirstCountableTopology (sp11)) :=
  propLogic44 _ _ fact665 («conditional_rule.closed-extension-first-countable» (X := (sp23)))
private theorem fact1250 : ¬(SecondCountableTopology (sp11)) :=
  propLogic44 _ _ fact666 («conditional_rule.closed-extension-second-countable» (X := (sp23)))
private theorem fact1251 : BaireSpace (sp11) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp23)))
private theorem fact1252 : T0Space (sp11) :=
  propLogic12 _ _ fact668 («conditional_rule.closed-extension-t0» (X := (sp23)))
private theorem fact1253 : TopologyByExample.TDSpace (sp31) :=
  propLogic12 _ _ fact669 («conditional_rule.closed-extension-t-d» (X := (sp47)))
private theorem fact1254 : ¬(T1Space (sp31)) :=
  have h2872 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h2872
  have _h2871 : Nonempty (sp47) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp47)))
private theorem fact1255 : ¬(TopologyByExample.KCSpace (sp31)) :=
  have h2876 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h2876
  have _h2875 : Nonempty (sp47) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp47)))
private theorem fact1256 : ¬(T2Space (sp31)) :=
  have h2880 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h2880
  have _h2879 : Nonempty (sp47) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp47)))
private theorem fact1257 : TopologyByExample.DSpace (sp31) :=
  propLogic12 _ _ fact673 («conditional_rule.closed-extension-d-space» (X := (sp47)))
private theorem fact1258 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic44 _ _ fact674 («conditional_rule.closed-extension-well-filtered» (X := (sp47)))
private theorem fact1259 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic44 _ _ fact675 («conditional_rule.closed-extension-sober» (X := (sp47)))
private theorem fact1260 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic93 _ _ fact676 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp47)))
private theorem fact1261 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic94 _ _ _ fact677 («conditional_rule.closed-extension-scott» (X := (sp47)))
private theorem fact1262 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic44 _ _ fact678 («conditional_rule.closed-extension-b-space» (X := (sp47)))
private theorem fact1263 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic44 _ _ fact679 («conditional_rule.closed-extension-c-space» (X := (sp47)))
private theorem fact1264 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic12 _ _ fact680 («conditional_rule.closed-extension-core-compact» (X := (sp47)))
private theorem fact1265 : ¬(CompactSpace (sp31)) :=
  propLogic44 _ _ fact681 («conditional_rule.closed-extension-compact» (X := (sp47)))
private theorem fact1266 : LocallyCompactSpace (sp31) :=
  propLogic12 _ _ fact682 («conditional_rule.closed-extension-locally-compact» (X := (sp47)))
private theorem fact1267 : PrespectralSpace (sp31) :=
  propLogic12 _ _ fact683 («conditional_rule.closed-extension-compact-open-basis» (X := (sp47)))
private theorem fact1268 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic12 _ _ fact684 («conditional_rule.closed-extension-coherent» (X := (sp47)))
private theorem fact1269 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic44 _ _ fact685 («conditional_rule.closed-extension-noetherian» (X := (sp47)))
private theorem fact1270 : ¬(ZeroDimensionalSpace (sp31)) :=
  have h2910 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h2910
  have _h2909 : Nonempty (sp47) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp47)))
private theorem fact1271 : ¬(Finite (sp31)) :=
  propLogic44 _ _ fact687 («conditional_rule.closed-extension-finite» (X := (sp47)))
private theorem fact1272 : Countable (sp31) :=
  propLogic12 _ _ fact688 («conditional_rule.closed-extension-countable» (X := (sp47)))
private theorem fact1273 : ¬(FirstCountableTopology (sp31)) :=
  propLogic44 _ _ fact689 («conditional_rule.closed-extension-first-countable» (X := (sp47)))
private theorem fact1274 : ¬(SecondCountableTopology (sp31)) :=
  propLogic44 _ _ fact690 («conditional_rule.closed-extension-second-countable» (X := (sp47)))
private theorem fact1275 : BaireSpace (sp31) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp47)))
private theorem fact1276 : T0Space (sp31) :=
  propLogic12 _ _ fact692 («conditional_rule.closed-extension-t0» (X := (sp47)))
private theorem fact1277 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic20 _ _ fact693 («conditional_rule.closed-extension-t-d» (X := (sp14)))
private theorem fact1278 : ¬(T1Space (sp6)) :=
  propLogic1 _ _ fact1277 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp6)))
private theorem fact1279 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic20 _ _ fact698 («conditional_rule.closed-extension-well-filtered» (X := (sp14)))
private theorem fact1280 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic0 _ _ fact1279 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp6)))
private theorem fact1281 : TopologyByExample.PathPreconnectedSpace (sp6) :=
  propLogic21 _ («conditional_rule.closed-extension-path-connected» (X := (sp14)))
private theorem fact1282 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp14)) :=
  have h2938 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h2938
  have _h2937 : Nonempty (sp23) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp23)))
private theorem fact1283 : ¬(TopologyByExample.ArcConnectedSpace (sp6)) :=
  propLogic19 _ _ fact1282 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp14)))
private theorem fact1284 : ¬(T2Space (sp6)) :=
  propLogic28 _ _ _ fact1281 fact1283 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp6)))
private theorem fact1285 : TopologyByExample.DSpace (sp6) :=
  propLogic22 _ _ fact697 («conditional_rule.closed-extension-d-space» (X := (sp14)))
private theorem fact1286 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic20 _ _ fact699 («conditional_rule.closed-extension-sober» (X := (sp14)))
private theorem fact1287 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic19 _ _ fact700 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp14)))
private theorem fact1288 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic95 _ _ _ fact701 («conditional_rule.closed-extension-scott» (X := (sp14)))
private theorem fact1289 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic20 _ _ fact702 («conditional_rule.closed-extension-b-space» (X := (sp14)))
private theorem fact1290 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic20 _ _ fact703 («conditional_rule.closed-extension-c-space» (X := (sp14)))
private theorem fact1291 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic22 _ _ fact704 («conditional_rule.closed-extension-core-compact» (X := (sp14)))
private theorem fact1292 : CompactSpace (sp6) :=
  propLogic22 _ _ fact705 («conditional_rule.closed-extension-compact» (X := (sp14)))
private theorem fact1293 : LocallyCompactSpace (sp6) :=
  propLogic22 _ _ fact706 («conditional_rule.closed-extension-locally-compact» (X := (sp14)))
private theorem fact1294 : PrespectralSpace (sp6) :=
  propLogic22 _ _ fact707 («conditional_rule.closed-extension-compact-open-basis» (X := (sp14)))
private theorem fact1295 : TopologyByExample.CoherentSpace (sp6) :=
  propLogic22 _ _ fact708 («conditional_rule.closed-extension-coherent» (X := (sp14)))
private theorem fact1296 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic20 _ _ fact709 («conditional_rule.closed-extension-noetherian» (X := (sp14)))
private theorem fact1297 : LocallyPathConnectedSpace (sp6) :=
  propLogic21 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp14)))
private theorem fact1298 : LocallyConnectedSpace (sp6) :=
  propLogic3 _ _ fact1297 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp6)))
private theorem fact1299 : CountablyCompactSpace (sp14) :=
  propLogic21 _ («conditional_rule.open-extension-countably-compact» (X := (sp23)))
private theorem fact1300 : CountablyCompactSpace (sp6) :=
  propLogic22 _ _ fact1299 («conditional_rule.closed-extension-countably-compact» (X := (sp14)))
private theorem fact1301 : ¬(FirstCountableTopology (sp6)) :=
  propLogic20 _ _ fact713 («conditional_rule.closed-extension-first-countable» (X := (sp14)))
private theorem fact1302 : ¬(PerfectlyNormalSpace (sp6)) :=
  propLogic31 _ _ _ fact1300 fact1301 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp6)))
private theorem fact1303 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic31 _ _ _ fact1298 fact1302 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp6)))
private theorem fact1304 : ¬(Finite (sp6)) :=
  propLogic20 _ _ fact711 («conditional_rule.closed-extension-finite» (X := (sp14)))
private theorem fact1305 : Countable (sp6) :=
  propLogic22 _ _ fact712 («conditional_rule.closed-extension-countable» (X := (sp14)))
private theorem fact1306 : ¬(SecondCountableTopology (sp6)) :=
  propLogic20 _ _ fact714 («conditional_rule.closed-extension-second-countable» (X := (sp14)))
private theorem fact1307 : BaireSpace (sp6) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp14)))
private theorem fact1308 : T0Space (sp6) :=
  propLogic22 _ _ fact716 («conditional_rule.closed-extension-t0» (X := (sp14)))
private theorem fact1309 : TopologyByExample.TDSpace (sp18) :=
  propLogic22 _ _ fact717 («conditional_rule.closed-extension-t-d» (X := (sp33)))
private theorem fact1310 : Countable (sp18) :=
  propLogic22 _ _ fact736 («conditional_rule.closed-extension-countable» (X := (sp33)))
private theorem fact1311 : TopologyByExample.UltraconnectedSpace (sp33) :=
  propLogic21 _ («conditional_rule.open-extension-ultraconnected» (X := (sp47)))
private theorem fact1312 : TopologyByExample.UltraconnectedSpace (sp18) :=
  propLogic22 _ _ fact1311 («conditional_rule.closed-extension-ultraconnected» (X := (sp33)))
private theorem fact1313 : NormalSpace (sp18) :=
  propLogic3 _ _ fact1312 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (sp18)))
private theorem fact1314 : CountablyCompactSpace (sp33) :=
  propLogic21 _ («conditional_rule.open-extension-countably-compact» (X := (sp47)))
private theorem fact1315 : CountablyCompactSpace (sp18) :=
  propLogic22 _ _ fact1314 («conditional_rule.closed-extension-countably-compact» (X := (sp33)))
private theorem fact1316 : ¬(FirstCountableTopology (sp18)) :=
  propLogic20 _ _ fact737 («conditional_rule.closed-extension-first-countable» (X := (sp33)))
private theorem fact1317 : ¬(PerfectlyNormalSpace (sp18)) :=
  propLogic31 _ _ _ fact1315 fact1316 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp18)))
private theorem fact1318 : ¬(T1Space (sp18)) :=
  propLogic57 _ _ _ _ fact1310 fact1313 fact1317 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (sp18)))
private theorem fact1319 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic20 _ _ fact722 («conditional_rule.closed-extension-well-filtered» (X := (sp33)))
private theorem fact1320 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic0 _ _ fact1319 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp18)))
private theorem fact1321 : TopologyByExample.PathPreconnectedSpace (sp18) :=
  propLogic21 _ («conditional_rule.closed-extension-path-connected» (X := (sp33)))
private theorem fact1322 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp33)) :=
  have h3020 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h3020
  have _h3019 : Nonempty (sp47) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp47)))
private theorem fact1323 : ¬(TopologyByExample.ArcConnectedSpace (sp18)) :=
  propLogic19 _ _ fact1322 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp33)))
private theorem fact1324 : ¬(T2Space (sp18)) :=
  propLogic28 _ _ _ fact1321 fact1323 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp18)))
private theorem fact1325 : TopologyByExample.DSpace (sp18) :=
  propLogic22 _ _ fact721 («conditional_rule.closed-extension-d-space» (X := (sp33)))
private theorem fact1326 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic20 _ _ fact723 («conditional_rule.closed-extension-sober» (X := (sp33)))
private theorem fact1327 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic19 _ _ fact724 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp33)))
private theorem fact1328 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic95 _ _ _ fact725 («conditional_rule.closed-extension-scott» (X := (sp33)))
private theorem fact1329 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic20 _ _ fact726 («conditional_rule.closed-extension-b-space» (X := (sp33)))
private theorem fact1330 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic20 _ _ fact727 («conditional_rule.closed-extension-c-space» (X := (sp33)))
private theorem fact1331 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic22 _ _ fact728 («conditional_rule.closed-extension-core-compact» (X := (sp33)))
private theorem fact1332 : CompactSpace (sp18) :=
  propLogic22 _ _ fact729 («conditional_rule.closed-extension-compact» (X := (sp33)))
private theorem fact1333 : LocallyCompactSpace (sp18) :=
  propLogic22 _ _ fact730 («conditional_rule.closed-extension-locally-compact» (X := (sp33)))
private theorem fact1334 : PrespectralSpace (sp18) :=
  propLogic22 _ _ fact731 («conditional_rule.closed-extension-compact-open-basis» (X := (sp33)))
private theorem fact1335 : TopologyByExample.CoherentSpace (sp18) :=
  propLogic22 _ _ fact732 («conditional_rule.closed-extension-coherent» (X := (sp33)))
private theorem fact1336 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic20 _ _ fact733 («conditional_rule.closed-extension-noetherian» (X := (sp33)))
private theorem fact1337 : LocallyPathConnectedSpace (sp18) :=
  propLogic21 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp33)))
private theorem fact1338 : LocallyConnectedSpace (sp18) :=
  propLogic3 _ _ fact1337 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp18)))
private theorem fact1339 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic31 _ _ _ fact1338 fact1317 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp18)))
private theorem fact1340 : ¬(Finite (sp18)) :=
  propLogic20 _ _ fact735 («conditional_rule.closed-extension-finite» (X := (sp33)))
private theorem fact1341 : ¬(SecondCountableTopology (sp18)) :=
  propLogic20 _ _ fact738 («conditional_rule.closed-extension-second-countable» (X := (sp33)))
private theorem fact1342 : BaireSpace (sp18) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp33)))
private theorem fact1343 : T0Space (sp18) :=
  propLogic22 _ _ fact740 («conditional_rule.closed-extension-t0» (X := (sp33)))
private theorem fact1344 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic44 _ _ fact741 («conditional_rule.closed-extension-t-d» (X := (sp24)))
private theorem fact1345 : ¬(T1Space (sp12)) :=
  have h3066 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3066
  have _h3065 : Nonempty (sp24) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp24)))
private theorem fact1346 : ¬(TopologyByExample.KCSpace (sp12)) :=
  have h3070 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3070
  have _h3069 : Nonempty (sp24) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp24)))
private theorem fact1347 : ¬(T2Space (sp12)) :=
  have h3074 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3074
  have _h3073 : Nonempty (sp24) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp24)))
private theorem fact1348 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic44 _ _ fact745 («conditional_rule.closed-extension-d-space» (X := (sp24)))
private theorem fact1349 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic44 _ _ fact746 («conditional_rule.closed-extension-well-filtered» (X := (sp24)))
private theorem fact1350 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic44 _ _ fact747 («conditional_rule.closed-extension-sober» (X := (sp24)))
private theorem fact1351 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic93 _ _ fact748 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp24)))
private theorem fact1352 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic94 _ _ _ fact749 («conditional_rule.closed-extension-scott» (X := (sp24)))
private theorem fact1353 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic44 _ _ fact750 («conditional_rule.closed-extension-b-space» (X := (sp24)))
private theorem fact1354 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic44 _ _ fact751 («conditional_rule.closed-extension-c-space» (X := (sp24)))
private theorem fact1355 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic12 _ _ fact752 («conditional_rule.closed-extension-core-compact» (X := (sp24)))
private theorem fact1356 : CompactSpace (sp12) :=
  propLogic12 _ _ fact753 («conditional_rule.closed-extension-compact» (X := (sp24)))
private theorem fact1357 : LocallyCompactSpace (sp12) :=
  propLogic12 _ _ fact754 («conditional_rule.closed-extension-locally-compact» (X := (sp24)))
private theorem fact1358 : PrespectralSpace (sp12) :=
  propLogic12 _ _ fact755 («conditional_rule.closed-extension-compact-open-basis» (X := (sp24)))
private theorem fact1359 : TopologyByExample.CoherentSpace (sp12) :=
  propLogic12 _ _ fact756 («conditional_rule.closed-extension-coherent» (X := (sp24)))
private theorem fact1360 : TopologicalSpace.NoetherianSpace (sp12) :=
  propLogic12 _ _ fact757 («conditional_rule.closed-extension-noetherian» (X := (sp24)))
private theorem fact1361 : ¬(ZeroDimensionalSpace (sp12)) :=
  have h3104 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3104
  have _h3103 : Nonempty (sp24) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp24)))
private theorem fact1362 : ¬(Finite (sp12)) :=
  propLogic44 _ _ fact759 («conditional_rule.closed-extension-finite» (X := (sp24)))
private theorem fact1363 : Countable (sp12) :=
  propLogic12 _ _ fact760 («conditional_rule.closed-extension-countable» (X := (sp24)))
private theorem fact1364 : ¬(FirstCountableTopology (sp12)) :=
  propLogic44 _ _ fact761 («conditional_rule.closed-extension-first-countable» (X := (sp24)))
private theorem fact1365 : ¬(SecondCountableTopology (sp12)) :=
  propLogic44 _ _ fact762 («conditional_rule.closed-extension-second-countable» (X := (sp24)))
private theorem fact1366 : BaireSpace (sp12) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp24)))
private theorem fact1367 : T0Space (sp12) :=
  propLogic12 _ _ fact764 («conditional_rule.closed-extension-t0» (X := (sp24)))
private theorem fact1368 : TopologyByExample.TDSpace (sp30) :=
  propLogic12 _ _ fact304 («conditional_rule.closed-extension-t-d» (X := (sp46)))
private theorem fact1369 : ¬(T1Space (sp30)) :=
  have h3122 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h3122
  have h3123 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  let : Nonempty TopologyByExample.NatUpperSpace := h3123
  have _h3121 : Nonempty (sp46) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp46)))
private theorem fact1370 : ¬(TopologyByExample.KCSpace (sp30)) :=
  have h3127 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h3127
  have h3128 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  let : Nonempty TopologyByExample.NatUpperSpace := h3128
  have _h3126 : Nonempty (sp46) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp46)))
private theorem fact1371 : ¬(T2Space (sp30)) :=
  have h3132 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h3132
  have h3133 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  let : Nonempty TopologyByExample.NatUpperSpace := h3133
  have _h3131 : Nonempty (sp46) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp46)))
private theorem fact1372 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic44 _ _ fact253 («conditional_rule.closed-extension-d-space» (X := (sp46)))
private theorem fact1373 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic44 _ _ fact256 («conditional_rule.closed-extension-well-filtered» (X := (sp46)))
private theorem fact1374 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic44 _ _ fact259 («conditional_rule.closed-extension-sober» (X := (sp46)))
private theorem fact1375 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic93 _ _ fact312 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp46)))
private theorem fact1376 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic94 _ _ _ fact263 («conditional_rule.closed-extension-scott» (X := (sp46)))
private theorem fact1377 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic44 _ _ fact266 («conditional_rule.closed-extension-b-space» (X := (sp46)))
private theorem fact1378 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic44 _ _ fact269 («conditional_rule.closed-extension-c-space» (X := (sp46)))
private theorem fact1379 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic12 _ _ fact272 («conditional_rule.closed-extension-core-compact» (X := (sp46)))
private theorem fact1380 : CompactSpace (sp30) :=
  propLogic12 _ _ fact387 («conditional_rule.closed-extension-compact» (X := (sp46)))
private theorem fact1381 : LocallyCompactSpace (sp30) :=
  propLogic12 _ _ fact277 («conditional_rule.closed-extension-locally-compact» (X := (sp46)))
private theorem fact1382 : PrespectralSpace (sp30) :=
  propLogic12 _ _ fact280 («conditional_rule.closed-extension-compact-open-basis» (X := (sp46)))
private theorem fact1383 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic12 _ _ fact465 («conditional_rule.closed-extension-coherent» (X := (sp46)))
private theorem fact1384 : TopologicalSpace.NoetherianSpace (sp30) :=
  propLogic12 _ _ fact464 («conditional_rule.closed-extension-noetherian» (X := (sp46)))
private theorem fact1385 : ¬(ZeroDimensionalSpace (sp30)) :=
  have h3163 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h3163
  have h3164 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  let : Nonempty TopologyByExample.NatUpperSpace := h3164
  have _h3162 : Nonempty (sp46) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp46)))
private theorem fact1386 : ¬(Finite (sp30)) :=
  propLogic44 _ _ fact316 («conditional_rule.closed-extension-finite» (X := (sp46)))
private theorem fact1387 : Countable (sp30) :=
  propLogic12 _ _ fact289 («conditional_rule.closed-extension-countable» (X := (sp46)))
private theorem fact1388 : ¬(FirstCountableTopology (sp30)) :=
  propLogic44 _ _ fact292 («conditional_rule.closed-extension-first-countable» (X := (sp46)))
private theorem fact1389 : ¬(SecondCountableTopology (sp30)) :=
  propLogic44 _ _ fact295 («conditional_rule.closed-extension-second-countable» (X := (sp46)))
private theorem fact1390 : BaireSpace (sp30) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp46)))
private theorem fact1391 : T0Space (sp30) :=
  propLogic12 _ _ fact301 («conditional_rule.closed-extension-t0» (X := (sp46)))
private theorem fact1392 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic44 _ _ Shared01.fact436 («conditional_rule.closed-extension-t-d» (X := (sp45)))
private theorem fact1393 : ¬(T1Space (sp26)) :=
  have h3182 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h3182
  have h3183 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3183
  have _h3181 : Nonempty (sp45) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp45)))
private theorem fact1394 : ¬(TopologyByExample.KCSpace (sp26)) :=
  have h3187 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h3187
  have h3188 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3188
  have _h3186 : Nonempty (sp45) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp45)))
private theorem fact1395 : ¬(T2Space (sp26)) :=
  have h3192 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h3192
  have h3193 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3193
  have _h3191 : Nonempty (sp45) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp45)))
private theorem fact1396 : TopologyByExample.DSpace (sp26) :=
  propLogic12 _ _ fact325 («conditional_rule.closed-extension-d-space» (X := (sp45)))
private theorem fact1397 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic44 _ _ fact327 («conditional_rule.closed-extension-well-filtered» (X := (sp45)))
private theorem fact1398 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic44 _ _ fact329 («conditional_rule.closed-extension-sober» (X := (sp45)))
private theorem fact1399 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic93 _ _ Shared01.fact419 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp45)))
private theorem fact1400 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic94 _ _ _ fact332 («conditional_rule.closed-extension-scott» (X := (sp45)))
private theorem fact1401 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic44 _ _ Shared01.fact420 («conditional_rule.closed-extension-b-space» (X := (sp45)))
private theorem fact1402 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic44 _ _ Shared01.fact422 («conditional_rule.closed-extension-c-space» (X := (sp45)))
private theorem fact1403 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic12 _ _ Shared01.fact431 («conditional_rule.closed-extension-core-compact» (X := (sp45)))
private theorem fact1404 : CompactSpace (sp26) :=
  propLogic12 _ _ Shared01.fact426 («conditional_rule.closed-extension-compact» (X := (sp45)))
private theorem fact1405 : LocallyCompactSpace (sp26) :=
  propLogic12 _ _ Shared01.fact434 («conditional_rule.closed-extension-locally-compact» (X := (sp45)))
private theorem fact1406 : PrespectralSpace (sp26) :=
  propLogic12 _ _ Shared01.fact428 («conditional_rule.closed-extension-compact-open-basis» (X := (sp45)))
private theorem fact1407 : TopologyByExample.CoherentSpace (sp26) :=
  propLogic12 _ _ Shared01.fact424 («conditional_rule.closed-extension-coherent» (X := (sp45)))
private theorem fact1408 : TopologicalSpace.NoetherianSpace (sp26) :=
  propLogic12 _ _ Shared01.fact423 («conditional_rule.closed-extension-noetherian» (X := (sp45)))
private theorem fact1409 : ¬(ZeroDimensionalSpace (sp26)) :=
  have h3223 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h3223
  have h3224 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3224
  have _h3222 : Nonempty (sp45) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp45)))
private theorem fact1410 : ¬(Finite (sp26)) :=
  propLogic44 _ _ fact344 («conditional_rule.closed-extension-finite» (X := (sp45)))
private theorem fact1411 : Countable (sp26) :=
  propLogic12 _ _ Shared01.fact432 («conditional_rule.closed-extension-countable» (X := (sp45)))
private theorem fact1412 : ¬(FirstCountableTopology (sp26)) :=
  propLogic44 _ _ Shared01.fact433 («conditional_rule.closed-extension-first-countable» (X := (sp45)))
private theorem fact1413 : ¬(SecondCountableTopology (sp26)) :=
  propLogic44 _ _ Shared01.fact435 («conditional_rule.closed-extension-second-countable» (X := (sp45)))
private theorem fact1414 : BaireSpace (sp26) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp45)))
private theorem fact1415 : T0Space (sp26) :=
  propLogic12 _ _ Shared01.fact437 («conditional_rule.closed-extension-t0» (X := (sp45)))
private theorem fact1416 : TopologyByExample.TDSpace (sp49) :=
  propLogic12 _ _ Shared02.fact267 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1417 : ¬(T1Space (sp49)) :=
  have _h3241 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1418 : ¬(TopologyByExample.KCSpace (sp49)) :=
  have _h3244 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1419 : ¬(T2Space (sp49)) :=
  have _h3247 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1420 : TopologyByExample.DSpace (sp49) :=
  propLogic12 _ _ Shared02.fact253 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1421 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic44 _ _ Shared02.fact264 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1422 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic44 _ _ Shared02.fact265 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1423 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic93 _ _ Shared02.fact236 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1424 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic94 _ _ _ Shared02.fact260 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1425 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic44 _ _ Shared02.fact239 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1426 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic44 _ _ Shared02.fact238 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1427 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic12 _ _ Shared02.fact250 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1428 : CompactSpace (sp49) :=
  propLogic12 _ _ Shared02.fact753 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1429 : LocallyCompactSpace (sp49) :=
  propLogic12 _ _ Shared02.fact249 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1430 : PrespectralSpace (sp49) :=
  propLogic12 _ _ Shared02.fact247 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1431 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic12 _ _ Shared02.fact245 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1432 : TopologicalSpace.NoetherianSpace (sp49) :=
  propLogic12 _ _ Shared02.fact244 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1433 : ¬(ZeroDimensionalSpace (sp49)) :=
  have _h3276 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1434 : ¬(Finite (sp49)) :=
  propLogic44 _ _ Shared02.fact255 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1435 : Countable (sp49) :=
  propLogic12 _ _ Shared02.fact763 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1436 : ¬(FirstCountableTopology (sp49)) :=
  propLogic44 _ _ Shared02.fact235 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1437 : ¬(SecondCountableTopology (sp49)) :=
  propLogic44 _ _ Shared02.fact262 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1438 : BaireSpace (sp49) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1439 : T0Space (sp49) :=
  propLogic12 _ _ Shared02.fact269 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1440 : T1Space (ℕ → ℕ) :=
  propLogic12 _ _ Shared03.fact41 («conditional_rule.countable-power-t1» (X := (ℕ)))
private theorem fact1441 : TopologyByExample.TDSpace (ℕ → ℕ) :=
  propLogic3 _ _ fact1440 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (ℕ → ℕ)))
private theorem fact1442 : TopologyByExample.TDSpace (sp60) :=
  propLogic15 _ _ _ fact1441 Shared03.fact527 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1443 : ¬(T1Space (sp60)) :=
  have _h3297 : Nonempty (ℕ → ℕ) := inferInstance
  have _h3298 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic46 _ _ _ Shared03.fact579 («conditional_rule.product-t1» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1444 : ¬(TopologyByExample.KCSpace (sp60)) :=
  have _h3301 : Nonempty (ℕ → ℕ) := inferInstance
  have _h3302 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic69 _ _ _ Shared01.fact213 («conditional_rule.product-kc-space-factors» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1445 : ¬(T2Space (sp60)) :=
  have _h3305 : Nonempty (ℕ → ℕ) := inferInstance
  have _h3306 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic46 _ _ _ Shared01.fact220 («conditional_rule.product-t2» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1446 : TopologyByExample.DSpace (ℕ → ℕ) :=
  propLogic3 _ _ fact1440 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℕ → ℕ)))
private theorem fact1447 : TopologyByExample.DSpace (sp60) :=
  propLogic15 _ _ _ fact1446 Shared03.fact496 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1448 : T2Space (ℕ → ℕ) :=
  propLogic12 _ _ Shared03.fact40 («conditional_rule.countable-power-t2» (X := (ℕ)))
private theorem fact1449 : TopologyByExample.SoberSpace (ℕ → ℕ) :=
  propLogic3 _ _ fact1448 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (ℕ → ℕ)))
private theorem fact1450 : TopologyByExample.SoberSpace (sp60) :=
  propLogic15 _ _ _ fact1449 Shared03.fact497 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1451 : TopologyByExample.WellFilteredSpace (sp60) :=
  propLogic4 _ _ fact1450 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp60)))
private theorem fact1452 : ¬(Subsingleton ℕ) :=
  propLogic1 _ _ Shared03.fact33 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
private theorem fact1453 : ¬(PreconnectedSpace ℕ) :=
  propLogic2 _ _ _ Shared03.fact27 fact1452 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
private theorem fact1454 : ¬(TopologyByExample.PathPreconnectedSpace ℕ) :=
  propLogic1 _ _ fact1453 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℕ)))
private theorem fact1455 : ¬(LocallyPathConnectedSpace (ℕ → ℕ)) :=
  propLogic11 _ _ _ fact1454 («conditional_rule.countable-power-locally-path-connected» (X := (ℕ)))
private theorem fact1456 : ¬(AlexandrovDiscrete (ℕ → ℕ)) :=
  propLogic0 _ _ fact1455 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (ℕ → ℕ)))
private theorem fact1457 : ¬(AlexandrovDiscrete (sp60)) :=
  have _h3331 : Nonempty (ℕ → ℕ) := inferInstance
  have _h3332 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic43 _ _ _ fact1456 («conditional_rule.product-alexandrov» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1458 : ¬(TopologyByExample.ScottTopologySpace (ℕ → ℕ)) :=
  propLogic10 _ _ _ fact1441 fact1456 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (ℕ → ℕ)))
private theorem fact1459 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  have _h3337 : Nonempty (ℕ → ℕ) := inferInstance
  have _h3338 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic51 _ _ _ _ _ fact1458 («conditional_rule.product-scott-transfers» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1460 : ¬(WeaklyLocallyCompactSpace (ℕ → ℕ)) :=
  propLogic96 _ _ Shared03.fact34 («conditional_rule.countable-power-weakly-locally-compact» (X := (ℕ)))
private theorem fact1461 : ¬(LocallyCompactSpace (ℕ → ℕ)) :=
  propLogic0 _ _ fact1460 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℕ → ℕ)))
private theorem fact1462 : ¬(TopologyByExample.CSpace (ℕ → ℕ)) :=
  propLogic0 _ _ fact1461 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (ℕ → ℕ)))
private theorem fact1463 : ¬(TopologyByExample.BSpace (ℕ → ℕ)) :=
  propLogic0 _ _ fact1462 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (ℕ → ℕ)))
private theorem fact1464 : ¬(TopologyByExample.BSpace (sp60)) :=
  have _h3349 : Nonempty (ℕ → ℕ) := inferInstance
  have _h3350 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic43 _ _ _ fact1463 («conditional_rule.product-b-space» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1465 : ¬(TopologyByExample.CSpace (sp60)) :=
  have _h3353 : Nonempty (ℕ → ℕ) := inferInstance
  have _h3354 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic43 _ _ _ fact1462 («conditional_rule.product-c-space» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1466 : ¬(TopologyByExample.CoreCompactSpace (ℕ → ℕ)) :=
  propLogic9 _ _ _ fact1449 fact1461 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (ℕ → ℕ)))
private theorem fact1467 : ¬(TopologyByExample.CoreCompactSpace (sp60)) :=
  have _h3359 : Nonempty (ℕ → ℕ) := inferInstance
  have _h3360 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic43 _ _ _ fact1466 («conditional_rule.product-core-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1468 : ¬(CompactSpace (ℕ → ℕ)) :=
  propLogic44 _ _ Shared03.fact34 («conditional_rule.countable-power-compact» (X := (ℕ)))
private theorem fact1469 : ¬(CompactSpace (sp60)) :=
  have _h3365 : Nonempty (ℕ → ℕ) := inferInstance
  have _h3366 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic43 _ _ _ fact1468 («conditional_rule.product-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1470 : ¬(LocallyCompactSpace (sp60)) :=
  have _h3369 : Nonempty (ℕ → ℕ) := inferInstance
  have _h3370 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic97 _ _ _ fact1461 («conditional_rule.product-locally-compact-factors» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1471 : ¬(PrespectralSpace (ℕ → ℕ)) :=
  propLogic0 _ _ fact1461 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (ℕ → ℕ)))
private theorem fact1472 : ¬(PrespectralSpace (sp60)) :=
  have _h3375 : Nonempty (ℕ → ℕ) := inferInstance
  have _h3376 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic43 _ _ _ fact1471 («conditional_rule.product-compact-open-basis» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1473 : ¬(TopologyByExample.CoherentSpace (sp60)) :=
  have _h3379 : Nonempty (ℕ → ℕ) := inferInstance
  have _h3380 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic45 _ _ _ _ _ Shared03.fact502 («conditional_rule.product-coherent-transfers» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1474 : ¬(TopologicalSpace.NoetherianSpace (ℕ → ℕ)) :=
  propLogic1 _ _ fact1468 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (ℕ → ℕ)))
private theorem fact1475 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  have _h3385 : Nonempty (ℕ → ℕ) := inferInstance
  have _h3386 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic43 _ _ _ fact1474 («conditional_rule.product-noetherian» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1476 : ¬(ZeroDimensionalSpace (sp60)) :=
  have _h3389 : Nonempty (ℕ → ℕ) := inferInstance
  have _h3390 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic46 _ _ _ Shared01.fact223 («conditional_rule.product-zero-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1477 : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → ℕ)) := TopologyByExample.HomeoGroups.baire_not_compactOpenHomeoGroup
private theorem fact1478 : ¬(Finite (ℕ → ℕ)) :=
  propLogic1 _ _ fact1477 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (ℕ → ℕ)))
private theorem fact1479 : ¬(Finite (sp60)) :=
  have _h3395 : Nonempty (ℕ → ℕ) := inferInstance
  have _h3396 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic43 _ _ _ fact1478 («conditional_rule.product-finite» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1480 : ¬(SigmaCompactSpace (ℕ → ℕ)) :=
  propLogic96 _ _ Shared03.fact34 («conditional_rule.countable-power-sigma-compact» (X := (ℕ)))
private theorem fact1481 : ¬(Countable (ℕ → ℕ)) :=
  propLogic0 _ _ fact1480 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ → ℕ)))
private theorem fact1482 : ¬(Countable (sp60)) :=
  have _h3403 : Nonempty (ℕ → ℕ) := inferInstance
  have _h3404 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic43 _ _ _ fact1481 («conditional_rule.product-countable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1483 : FirstCountableTopology (ℕ → ℕ) :=
  propLogic12 _ _ Shared03.fact44 («conditional_rule.countable-power-first-countable» (X := (ℕ)))
private theorem fact1484 : FirstCountableTopology (sp60) :=
  propLogic15 _ _ _ fact1483 Shared03.fact516 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1485 : SecondCountableTopology (ℕ → ℕ) :=
  propLogic12 _ _ Shared03.fact43 («conditional_rule.countable-power-second-countable» (X := (ℕ)))
private theorem fact1486 : SecondCountableTopology (sp60) :=
  propLogic15 _ _ _ fact1485 Shared03.fact574 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1487 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℕ) :=
  propLogic12 _ _ Shared03.fact31 («conditional_rule.countable-power-completely-metrizable» (X := (ℕ)))
private theorem fact1488 : BaireSpace (ℕ → ℕ) :=
  propLogic3 _ _ fact1487 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → ℕ)))
private theorem fact1489 : BaireSpace (sp60) :=
  have _h3419 : Nonempty (ℕ → ℕ) := inferInstance
  have _h3420 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic71 _ _ _ _ _ _ _ fact1488 Shared03.fact494 Shared03.fact498 («conditional_rule.product-baire-transfers» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1490 : T0Space (ℕ → ℕ) :=
  propLogic12 _ _ Shared03.fact47 («conditional_rule.countable-power-t0» (X := (ℕ)))
private theorem fact1491 : T0Space (sp60) :=
  propLogic15 _ _ _ fact1490 Shared03.fact526 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1492 : TopologyByExample.TDSpace (sp63) :=
  propLogic22 _ _ fact1441 («conditional_rule.closed-extension-t-d» (X := (ℕ → ℕ)))
private theorem fact1493 : ¬(T1Space (sp63)) :=
  have _h3429 : Nonempty (ℕ → ℕ) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (ℕ → ℕ)))
private theorem fact1494 : ¬(TopologyByExample.KCSpace (sp63)) :=
  have _h3432 : Nonempty (ℕ → ℕ) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (ℕ → ℕ)))
private theorem fact1495 : ¬(T2Space (sp63)) :=
  have _h3435 : Nonempty (ℕ → ℕ) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (ℕ → ℕ)))
private theorem fact1496 : TopologyByExample.DSpace (sp63) :=
  propLogic22 _ _ fact1446 («conditional_rule.closed-extension-d-space» (X := (ℕ → ℕ)))
private theorem fact1497 : TopologyByExample.KCSpace (ℕ → ℕ) :=
  propLogic3 _ _ fact1448 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℕ → ℕ)))
private theorem fact1498 : TopologyByExample.WellFilteredSpace (ℕ → ℕ) :=
  propLogic4 _ _ fact1497 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (ℕ → ℕ)))
private theorem fact1499 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic22 _ _ fact1498 («conditional_rule.closed-extension-well-filtered» (X := (ℕ → ℕ)))
private theorem fact1500 : TopologyByExample.SoberSpace (sp63) :=
  propLogic22 _ _ fact1449 («conditional_rule.closed-extension-sober» (X := (ℕ → ℕ)))
private theorem fact1501 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic19 _ _ fact1456 («conditional_rule.closed-extension-alexandrov-reflection» (X := (ℕ → ℕ)))
private theorem fact1502 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic95 _ _ _ fact1458 («conditional_rule.closed-extension-scott» (X := (ℕ → ℕ)))
private theorem fact1503 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic20 _ _ fact1463 («conditional_rule.closed-extension-b-space» (X := (ℕ → ℕ)))
private theorem fact1504 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic20 _ _ fact1462 («conditional_rule.closed-extension-c-space» (X := (ℕ → ℕ)))
private theorem fact1505 : ¬(TopologyByExample.CoreCompactSpace (sp63)) :=
  propLogic20 _ _ fact1466 («conditional_rule.closed-extension-core-compact» (X := (ℕ → ℕ)))
private theorem fact1506 : ¬(CompactSpace (sp63)) :=
  propLogic20 _ _ fact1468 («conditional_rule.closed-extension-compact» (X := (ℕ → ℕ)))
private theorem fact1507 : ¬(LocallyCompactSpace (sp63)) :=
  propLogic20 _ _ fact1461 («conditional_rule.closed-extension-locally-compact» (X := (ℕ → ℕ)))
private theorem fact1508 : ¬(PrespectralSpace (sp63)) :=
  propLogic20 _ _ fact1471 («conditional_rule.closed-extension-compact-open-basis» (X := (ℕ → ℕ)))
private theorem fact1509 : TopologyByExample.CoherentSpace (ℕ → ℕ) :=
  propLogic3 _ _ fact1497 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℕ → ℕ)))
private theorem fact1510 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic22 _ _ fact1509 («conditional_rule.closed-extension-coherent» (X := (ℕ → ℕ)))
private theorem fact1511 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic20 _ _ fact1474 («conditional_rule.closed-extension-noetherian» (X := (ℕ → ℕ)))
private theorem fact1512 : ¬(ZeroDimensionalSpace (sp63)) :=
  have _h3470 : Nonempty (ℕ → ℕ) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (ℕ → ℕ)))
private theorem fact1513 : ¬(Finite (sp63)) :=
  propLogic20 _ _ fact1478 («conditional_rule.closed-extension-finite» (X := (ℕ → ℕ)))
private theorem fact1514 : ¬(Countable (sp63)) :=
  propLogic20 _ _ fact1481 («conditional_rule.closed-extension-countable» (X := (ℕ → ℕ)))
private theorem fact1515 : FirstCountableTopology (sp63) :=
  propLogic22 _ _ fact1483 («conditional_rule.closed-extension-first-countable» (X := (ℕ → ℕ)))
private theorem fact1516 : SecondCountableTopology (sp63) :=
  propLogic22 _ _ fact1485 («conditional_rule.closed-extension-second-countable» (X := (ℕ → ℕ)))
private theorem fact1517 : BaireSpace (sp63) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (ℕ → ℕ)))
private theorem fact1518 : T0Space (sp63) :=
  propLogic22 _ _ fact1490 («conditional_rule.closed-extension-t0» (X := (ℕ → ℕ)))
private theorem fact1519 : TopologyByExample.TDSpace (sp62) :=
  propLogic22 _ _ Shared00.fact40 («conditional_rule.open-extension-t-d» (X := (ℕ → Bool)))
private theorem fact1520 : ¬(T1Space (sp62)) :=
  have _h3487 : Nonempty (ℕ → Bool) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (ℕ → Bool)))
private theorem fact1521 : ¬(TopologyByExample.KCSpace (sp62)) :=
  have _h3490 : Nonempty (ℕ → Bool) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (ℕ → Bool)))
private theorem fact1522 : ¬(T2Space (sp62)) :=
  have _h3493 : Nonempty (ℕ → Bool) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (ℕ → Bool)))
private theorem fact1523 : TopologyByExample.DSpace (sp62) :=
  propLogic22 _ _ Shared00.fact61 («conditional_rule.open-extension-d-space» (X := (ℕ → Bool)))
private theorem fact1524 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic22 _ _ Shared00.fact74 («conditional_rule.open-extension-well-filtered» (X := (ℕ → Bool)))
private theorem fact1525 : TopologyByExample.SoberSpace (sp62) :=
  propLogic22 _ _ Shared00.fact73 («conditional_rule.open-extension-sober» (X := (ℕ → Bool)))
private theorem fact1526 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic20 _ _ Shared00.fact35 («conditional_rule.open-extension-alexandrov» (X := (ℕ → Bool)))
private theorem fact1527 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic20 _ _ Shared00.fact72 («conditional_rule.open-extension-scott» (X := (ℕ → Bool)))
private theorem fact1528 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic20 _ _ Shared00.fact42 («conditional_rule.open-extension-b-space» (X := (ℕ → Bool)))
private theorem fact1529 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic20 _ _ Shared00.fact41 («conditional_rule.open-extension-c-space» (X := (ℕ → Bool)))
private theorem fact1530 : TopologyByExample.CoreCompactSpace (sp62) :=
  propLogic22 _ _ Shared00.fact59 («conditional_rule.open-extension-core-compact» (X := (ℕ → Bool)))
private theorem fact1531 : CompactSpace (sp62) :=
  propLogic21 _ («conditional_rule.open-extension-compact» (X := (ℕ → Bool)))
private theorem fact1532 : LocallyCompactSpace (sp62) :=
  propLogic22 _ _ Shared00.fact57 («conditional_rule.open-extension-locally-compact» (X := (ℕ → Bool)))
private theorem fact1533 : PrespectralSpace (sp62) :=
  propLogic22 _ _ Shared00.fact58 («conditional_rule.open-extension-compact-open-basis» (X := (ℕ → Bool)))
private theorem fact1534 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic22 _ _ Shared00.fact48 («conditional_rule.open-extension-coherent» (X := (ℕ → Bool)))
private theorem fact1535 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic20 _ _ Shared00.fact71 («conditional_rule.open-extension-noetherian» (X := (ℕ → Bool)))
private theorem fact1536 : ¬(ZeroDimensionalSpace (sp62)) :=
  have _h3522 : Nonempty (ℕ → Bool) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (ℕ → Bool)))
private theorem fact1537 : ¬(Finite (sp62)) :=
  propLogic20 _ _ Shared00.fact62 («conditional_rule.open-extension-finite» (X := (ℕ → Bool)))
private theorem fact1538 : ¬(Countable (sp62)) :=
  propLogic20 _ _ Shared00.fact60 («conditional_rule.open-extension-countable» (X := (ℕ → Bool)))
private theorem fact1539 : FirstCountableTopology (sp62) :=
  propLogic22 _ _ Shared00.fact66 («conditional_rule.open-extension-first-countable» (X := (ℕ → Bool)))
private theorem fact1540 : SecondCountableTopology (sp62) :=
  propLogic22 _ _ Shared00.fact70 («conditional_rule.open-extension-second-countable» (X := (ℕ → Bool)))
private theorem fact1541 : BaireSpace (sp62) :=
  propLogic22 _ _ Shared00.fact45 («conditional_rule.open-extension-baire» (X := (ℕ → Bool)))
private theorem fact1542 : T0Space (sp62) :=
  propLogic22 _ _ Shared00.fact69 («conditional_rule.open-extension-t0» (X := (ℕ → Bool)))
private theorem fact1543 : ZeroDimensionalSpace (ℕ → ℕ) :=
  propLogic12 _ _ Shared03.fact29 («conditional_rule.countable-power-zero-dimensional» (X := (ℕ)))
-- 10001000000111000000000: open-extension(product(telophase, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness38 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact1, fact2, fact3, fact4, fact6, fact8, fact10, fact12, fact14, fact16, fact18, fact20, fact21, fact23, fact25, fact27, fact29, fact30, fact32, fact34, fact36, fact38, fact40⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises38 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (14353 : Nat).testBit i.val) :=
  Core.mk_realises 14353 (dec_true fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_true fact6) (dec_false fact8) (dec_false fact10) (dec_false fact12) (dec_false fact14) (dec_false fact16) (dec_false fact18) (dec_true fact20) (dec_true fact21) (dec_true fact23) (dec_false fact25) (dec_false fact27) (dec_false fact29) (dec_false fact30) (dec_false fact32) (dec_false fact34) (dec_false fact36) (dec_false fact38) (dec_false fact40)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow38 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (14353 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact42, realises38⟩
-- 11001000000111000000000: product(telophase, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness39 : (TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (T1Space ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact0, fact43, fact44, fact45, fact5, fact7, fact9, fact11, fact13, fact15, fact17, fact19, fact46, fact22, fact24, fact26, fact28, fact47, fact31, fact33, fact35, fact37, fact39⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises39 : Core.studyRow ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (14355 : Nat).testBit i.val) :=
  Core.mk_realises 14355 (dec_true fact0) (dec_true fact43) (dec_false fact44) (dec_false fact45) (dec_true fact5) (dec_false fact7) (dec_false fact9) (dec_false fact11) (dec_false fact13) (dec_false fact15) (dec_false fact17) (dec_true fact19) (dec_true fact46) (dec_true fact22) (dec_false fact24) (dec_false fact26) (dec_false fact28) (dec_false fact47) (dec_false fact31) (dec_false fact33) (dec_false fact35) (dec_false fact37) (dec_false fact39)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow39 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (14355 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact41, realises39⟩
-- 10001000000111100000000: open-extension(product(almost-disjoint-noetherian-nat, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness54 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact48, fact49, fact50, fact51, fact52, fact53, fact54, fact56, fact58, fact60, fact62, fact63, fact64, fact65, fact66, fact67, fact69, fact70, fact72, fact74, fact75, fact77, fact78⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises54 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (30737 : Nat).testBit i.val) :=
  Core.mk_realises 30737 (dec_true fact48) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_true fact52) (dec_false fact53) (dec_false fact54) (dec_false fact56) (dec_false fact58) (dec_false fact60) (dec_false fact62) (dec_true fact63) (dec_true fact64) (dec_true fact65) (dec_true fact66) (dec_false fact67) (dec_false fact69) (dec_false fact70) (dec_false fact72) (dec_false fact74) (dec_false fact75) (dec_false fact77) (dec_false fact78)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow54 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (30737 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact79, realises54⟩
-- 11001000000111100000000: product(almost-disjoint-noetherian-nat, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness55 : (TopologyByExample.TDSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨Shared00.fact442, Shared00.fact445, Shared00.fact437, Shared00.fact451, Shared00.fact432, Shared00.fact452, Shared00.fact440, fact55, fact57, fact59, fact61, Shared00.fact429, fact80, Shared00.fact438, Shared00.fact426, Shared00.fact424, fact68, Shared00.fact455, fact71, fact73, Shared00.fact434, fact76, Shared00.fact423⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises55 : Core.studyRow ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (30739 : Nat).testBit i.val) :=
  Core.mk_realises 30739 (dec_true Shared00.fact442) (dec_true Shared00.fact445) (dec_false Shared00.fact437) (dec_false Shared00.fact451) (dec_true Shared00.fact432) (dec_false Shared00.fact452) (dec_false Shared00.fact440) (dec_false fact55) (dec_false fact57) (dec_false fact59) (dec_false fact61) (dec_true Shared00.fact429) (dec_true fact80) (dec_true Shared00.fact438) (dec_true Shared00.fact426) (dec_false Shared00.fact424) (dec_false fact68) (dec_false Shared00.fact455) (dec_false fact71) (dec_false fact73) (dec_false Shared00.fact434) (dec_false fact76) (dec_false Shared00.fact423)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow55 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (30739 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, Shared00.fact444, realises55⟩
-- 10000000000000000001000: sum(arens-space, product(two-limit-sequence, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness132 : (TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) := ⟨fact81, fact82, fact83, fact84, fact85, fact86, fact87, fact88, fact89, fact90, fact91, fact92, fact93, fact94, fact95, fact96, fact97, fact98, fact99, fact100, fact101, fact102, fact103⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises132 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (524289 : Nat).testBit i.val) :=
  Core.mk_realises 524289 (dec_true fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_false fact96) (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_true fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow132 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524289 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))), inferInstance, fact104, realises132⟩
-- 10001000000000000001000: sum(rationals, product(poset-two-zeros, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness134 : (TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact113, fact115, fact117, fact119, fact120, fact121, fact122, fact123, fact124, fact126, fact127, fact129, fact131, fact132, fact133, fact134⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises134 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (524305 : Nat).testBit i.val) :=
  Core.mk_realises 524305 (dec_true fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_true fact109) (dec_false fact110) (dec_false fact111) (dec_false fact113) (dec_false fact115) (dec_false fact117) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_false fact126) (dec_false fact127) (dec_false fact129) (dec_true fact131) (dec_false fact132) (dec_false fact133) (dec_false fact134)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow134 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524305 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact135, realises134⟩
-- 00001110000000000001000: sum(product(arens-space, rationals), product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness139 : (¬(TopologyByExample.TDSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(FirstCountableTopology (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact136, fact137, fact138, fact139, fact141, fact144, fact145, fact147, fact149, fact151, fact153, fact155, fact157, fact159, fact161, fact162, fact164, fact165, fact167, fact169, fact171, fact173, fact175⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises139 : Core.studyRow (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (524400 : Nat).testBit i.val) :=
  Core.mk_realises 524400 (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_true fact141) (dec_true fact144) (dec_true fact145) (dec_false fact147) (dec_false fact149) (dec_false fact151) (dec_false fact153) (dec_false fact155) (dec_false fact157) (dec_false fact159) (dec_false fact161) (dec_false fact162) (dec_false fact164) (dec_false fact165) (dec_false fact167) (dec_true fact169) (dec_false fact171) (dec_false fact173) (dec_false fact175)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow139 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524400 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact177, realises139⟩
-- 10001110000000000001000: sum(rationals, product(arens-space, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness140 : (TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact179, fact181, fact183, fact185, fact187, fact190, fact191, fact193, fact195, fact197, fact199, fact201, fact203, fact205, fact207, fact209, fact211, fact213, fact215, fact217, fact219, fact221, fact222⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises140 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (524401 : Nat).testBit i.val) :=
  Core.mk_realises 524401 (dec_true fact179) (dec_false fact181) (dec_false fact183) (dec_false fact185) (dec_true fact187) (dec_true fact190) (dec_true fact191) (dec_false fact193) (dec_false fact195) (dec_false fact197) (dec_false fact199) (dec_false fact201) (dec_false fact203) (dec_false fact205) (dec_false fact207) (dec_false fact209) (dec_false fact211) (dec_false fact213) (dec_false fact215) (dec_true fact217) (dec_false fact219) (dec_false fact221) (dec_false fact222)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow140 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524401 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact224, realises140⟩
-- 11001110000000000001000: sum(arens-space, product(two-limit-sequence, rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness141 : (TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (T1Space ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(T2Space ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (Countable ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(BaireSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) := ⟨fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises141 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))) = (fun i ↦ (524403 : Nat).testBit i.val) :=
  Core.mk_realises 524403 (dec_true fact225) (dec_true fact226) (dec_false fact227) (dec_false fact228) (dec_true fact229) (dec_true fact230) (dec_true fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_true fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow141 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524403 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))), inferInstance, fact248, realises141⟩
-- 00000000000101100001000: sum(nat-top-scott, sum(product(khalimsky-line, non-coherent-alexandrov), product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness156 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact249, fact250, fact251, fact252, fact255, fact258, fact261, fact262, fact265, fact268, fact271, fact274, fact276, fact279, fact282, fact284, fact286, fact287, fact288, fact291, fact294, fact297, fact300⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises156 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (550912 : Nat).testBit i.val) :=
  Core.mk_realises 550912 (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact255) (dec_false fact258) (dec_false fact261) (dec_false fact262) (dec_false fact265) (dec_false fact268) (dec_false fact271) (dec_true fact274) (dec_false fact276) (dec_true fact279) (dec_true fact282) (dec_false fact284) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_true fact291) (dec_false fact294) (dec_false fact297) (dec_false fact300)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow156 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (550912 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact303, realises156⟩
-- 10000000000101100001000: sum(product(khalimsky-line, non-coherent-alexandrov), product(almost-disjoint-noetherian-nat, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness157 : (TopologyByExample.TDSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact305, fact307, fact309, fact311, fact254, fact257, fact260, fact313, fact264, fact267, fact270, fact273, fact275, fact278, fact281, fact283, fact285, fact315, fact317, fact290, fact293, fact296, fact299⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises157 : Core.studyRow (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (550913 : Nat).testBit i.val) :=
  Core.mk_realises 550913 (dec_true fact305) (dec_false fact307) (dec_false fact309) (dec_false fact311) (dec_false fact254) (dec_false fact257) (dec_false fact260) (dec_false fact313) (dec_false fact264) (dec_false fact267) (dec_false fact270) (dec_true fact273) (dec_false fact275) (dec_true fact278) (dec_true fact281) (dec_false fact283) (dec_false fact285) (dec_false fact315) (dec_false fact317) (dec_true fact290) (dec_false fact293) (dec_false fact296) (dec_false fact299)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow157 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (550913 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))), inferInstance, fact302, realises157⟩
-- 00001000000101100001000: sum(product(khalimsky-line, non-coherent-alexandrov), product(almost-disjoint-noetherian-nat, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness158 : (¬(TopologyByExample.TDSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(FirstCountableTopology (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact318, fact320, fact322, fact324, fact326, fact328, fact330, fact331, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact343, fact345, fact346, fact347, fact348, fact349⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises158 : Core.studyRow (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (550928 : Nat).testBit i.val) :=
  Core.mk_realises 550928 (dec_false fact318) (dec_false fact320) (dec_false fact322) (dec_false fact324) (dec_true fact326) (dec_false fact328) (dec_false fact330) (dec_false fact331) (dec_false fact333) (dec_false fact334) (dec_false fact335) (dec_true fact336) (dec_false fact337) (dec_true fact338) (dec_true fact339) (dec_false fact340) (dec_false fact341) (dec_false fact343) (dec_false fact345) (dec_true fact346) (dec_false fact347) (dec_false fact348) (dec_false fact349)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow158 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (550928 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact350, realises158⟩
-- 10001000000101100001000: sum(khalimsky-line, product(poset-two-zeros, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness159 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises159 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (550929 : Nat).testBit i.val) :=
  Core.mk_realises 550929 (dec_true fact351) (dec_false fact352) (dec_false fact353) (dec_false fact354) (dec_true fact355) (dec_false fact356) (dec_false fact357) (dec_false fact358) (dec_false fact359) (dec_false fact360) (dec_false fact361) (dec_true fact362) (dec_false fact363) (dec_true fact364) (dec_true fact365) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_true fact370) (dec_false fact371) (dec_false fact372) (dec_false fact373)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow159 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (550929 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact374, realises159⟩
-- 00000000000111100001000: sum(product(poset-two-zeros, nat-top-scott), product(almost-disjoint-noetherian-nat, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness161 : (¬(TopologyByExample.TDSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact385, fact386, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises161 : Core.studyRow (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (555008 : Nat).testBit i.val) :=
  Core.mk_realises 555008 (dec_false fact375) (dec_false fact376) (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_false fact382) (dec_false fact383) (dec_false fact384) (dec_false fact385) (dec_true fact386) (dec_true fact388) (dec_true fact389) (dec_true fact390) (dec_false fact391) (dec_false fact392) (dec_false fact393) (dec_false fact394) (dec_true fact395) (dec_false fact396) (dec_false fact397) (dec_false fact398)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow161 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (555008 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))), inferInstance, fact399, realises161⟩
-- 10000000000111100001000: sum(poset-two-zeros, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness162 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact413, fact414, fact415, fact416, fact417, fact418, fact419, fact420, fact421, fact422⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises162 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (555009 : Nat).testBit i.val) :=
  Core.mk_realises 555009 (dec_true fact400) (dec_false fact401) (dec_false fact402) (dec_false fact403) (dec_false fact404) (dec_false fact405) (dec_false fact406) (dec_false fact407) (dec_false fact408) (dec_false fact409) (dec_false fact410) (dec_true fact411) (dec_true fact412) (dec_true fact413) (dec_true fact414) (dec_false fact415) (dec_false fact416) (dec_false fact417) (dec_false fact418) (dec_true fact419) (dec_false fact420) (dec_false fact421) (dec_false fact422)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow162 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (555009 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))), inferInstance, fact423, realises162⟩
-- 00001000000111100001000: sum(nat-top-scott, product(poset-two-zeros, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness163 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact447⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises163 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (555024 : Nat).testBit i.val) :=
  Core.mk_realises 555024 (dec_false fact424) (dec_false fact425) (dec_false fact426) (dec_false fact427) (dec_true fact428) (dec_false fact429) (dec_false fact430) (dec_false fact431) (dec_false fact432) (dec_false fact433) (dec_false fact434) (dec_true fact435) (dec_true fact437) (dec_true fact438) (dec_true fact439) (dec_false fact440) (dec_false fact441) (dec_false fact442) (dec_false fact443) (dec_true fact444) (dec_false fact445) (dec_false fact446) (dec_false fact447)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow163 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (555024 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact448, realises163⟩
-- 10001000000111100001000: product(poset-two-zeros, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness164 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨Shared01.fact691, Shared01.fact698, Shared01.fact684, Shared01.fact699, Shared01.fact682, Shared01.fact700, Shared01.fact687, fact112, fact114, fact116, fact118, Shared01.fact680, fact436, Shared01.fact685, Shared01.fact677, Shared01.fact673, fact125, Shared01.fact701, fact128, fact130, Shared01.fact683, Shared01.fact686, Shared01.fact671⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises164 : Core.studyRow ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (555025 : Nat).testBit i.val) :=
  Core.mk_realises 555025 (dec_true Shared01.fact691) (dec_false Shared01.fact698) (dec_false Shared01.fact684) (dec_false Shared01.fact699) (dec_true Shared01.fact682) (dec_false Shared01.fact700) (dec_false Shared01.fact687) (dec_false fact112) (dec_false fact114) (dec_false fact116) (dec_false fact118) (dec_true Shared01.fact680) (dec_true fact436) (dec_true Shared01.fact685) (dec_true Shared01.fact677) (dec_false Shared01.fact673) (dec_false fact125) (dec_false Shared01.fact701) (dec_false fact128) (dec_true fact130) (dec_false Shared01.fact683) (dec_false Shared01.fact686) (dec_false Shared01.fact671)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow164 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (555025 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, Shared01.fact692, realises164⟩
-- 10000000000000010001000: sum(rationals, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness167 : (TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact449, fact450, fact451, fact452, fact453, fact454, fact455, fact456, fact457, fact458, fact459, fact460, fact461, fact462, fact463, fact466, fact467, fact468, fact469, fact470, fact471, fact472, fact473⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises167 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (557057 : Nat).testBit i.val) :=
  Core.mk_realises 557057 (dec_true fact449) (dec_false fact450) (dec_false fact451) (dec_false fact452) (dec_false fact453) (dec_false fact454) (dec_false fact455) (dec_false fact456) (dec_false fact457) (dec_false fact458) (dec_false fact459) (dec_false fact460) (dec_false fact461) (dec_false fact462) (dec_false fact463) (dec_true fact466) (dec_false fact467) (dec_false fact468) (dec_false fact469) (dec_true fact470) (dec_false fact471) (dec_false fact472) (dec_false fact473)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow167 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557057 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))), inferInstance, fact474, realises167⟩
-- 10001000000000010001000: sum(rationals, open-extension(almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness169 : (TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact475, fact476, fact477, fact478, fact479, fact480, fact481, fact482, fact483, fact484, fact485, fact486, fact487, fact488, fact489, fact490, fact491, fact492, fact493, fact495, fact496, fact497, fact498⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises169 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (557073 : Nat).testBit i.val) :=
  Core.mk_realises 557073 (dec_true fact475) (dec_false fact476) (dec_false fact477) (dec_false fact478) (dec_true fact479) (dec_false fact480) (dec_false fact481) (dec_false fact482) (dec_false fact483) (dec_false fact484) (dec_false fact485) (dec_false fact486) (dec_false fact487) (dec_false fact488) (dec_false fact489) (dec_true fact490) (dec_false fact491) (dec_false fact492) (dec_false fact493) (dec_true fact495) (dec_false fact496) (dec_false fact497) (dec_false fact498)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow169 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557073 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact499, realises169⟩
-- 11001000000000010001000: sum(rationals, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness170 : (TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (T1Space ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact500, fact501, fact502, fact503, fact504, fact505, fact506, fact507, fact508, fact509, fact510, fact511, fact512, fact513, fact514, fact515, fact516, fact517, fact518, fact519, fact520, fact521, fact522⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises170 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (557075 : Nat).testBit i.val) :=
  Core.mk_realises 557075 (dec_true fact500) (dec_true fact501) (dec_false fact502) (dec_false fact503) (dec_true fact504) (dec_false fact505) (dec_false fact506) (dec_false fact507) (dec_false fact508) (dec_false fact509) (dec_false fact510) (dec_false fact511) (dec_false fact512) (dec_false fact513) (dec_false fact514) (dec_true fact515) (dec_false fact516) (dec_false fact517) (dec_false fact518) (dec_true fact519) (dec_false fact520) (dec_false fact521) (dec_false fact522)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow170 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557075 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact523, realises170⟩
-- 00001110000000010001000: sum(nat-top-scott, product(arens-space, rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness175 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) := ⟨fact524, fact525, fact526, fact527, fact528, fact529, fact530, fact531, fact532, fact533, fact534, fact535, fact536, fact537, fact538, fact542, fact543, fact544, fact545, fact546, fact547, fact548, fact549⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises175 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))) = (fun i ↦ (557168 : Nat).testBit i.val) :=
  Core.mk_realises 557168 (dec_false fact524) (dec_false fact525) (dec_false fact526) (dec_false fact527) (dec_true fact528) (dec_true fact529) (dec_true fact530) (dec_false fact531) (dec_false fact532) (dec_false fact533) (dec_false fact534) (dec_false fact535) (dec_false fact536) (dec_false fact537) (dec_false fact538) (dec_true fact542) (dec_false fact543) (dec_false fact544) (dec_false fact545) (dec_true fact546) (dec_false fact547) (dec_false fact548) (dec_false fact549)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow175 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557168 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))), inferInstance, fact550, realises175⟩
-- 10001110000000010001000: sum(rationals, open-extension(arens-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness176 : (TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) := ⟨fact552, fact554, fact556, fact558, fact560, fact562, fact564, fact566, fact568, fact570, fact572, fact574, fact575, fact577, fact579, fact581, fact583, fact585, fact587, fact589, fact591, fact593, fact594⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises176 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))) = (fun i ↦ (557169 : Nat).testBit i.val) :=
  Core.mk_realises 557169 (dec_true fact552) (dec_false fact554) (dec_false fact556) (dec_false fact558) (dec_true fact560) (dec_true fact562) (dec_true fact564) (dec_false fact566) (dec_false fact568) (dec_false fact570) (dec_false fact572) (dec_false fact574) (dec_false fact575) (dec_false fact577) (dec_false fact579) (dec_true fact581) (dec_false fact583) (dec_false fact585) (dec_false fact587) (dec_true fact589) (dec_false fact591) (dec_false fact593) (dec_false fact594)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow176 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557169 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))), inferInstance, fact596, realises176⟩
-- 00000000000101110001000: sum(nat-top-scott, sum(khalimsky-line, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness195 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact597, fact598, fact599, fact600, fact602, fact604, fact606, fact607, fact609, fact611, fact613, fact615, fact617, fact619, fact621, fact623, fact625, fact626, fact627, fact629, fact631, fact633, fact635⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises195 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (583680 : Nat).testBit i.val) :=
  Core.mk_realises 583680 (dec_false fact597) (dec_false fact598) (dec_false fact599) (dec_false fact600) (dec_false fact602) (dec_false fact604) (dec_false fact606) (dec_false fact607) (dec_false fact609) (dec_false fact611) (dec_false fact613) (dec_true fact615) (dec_false fact617) (dec_true fact619) (dec_true fact621) (dec_true fact623) (dec_false fact625) (dec_false fact626) (dec_false fact627) (dec_true fact629) (dec_false fact631) (dec_false fact633) (dec_false fact635)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow195 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (583680 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact637, realises195⟩
-- 10000000000101110001000: sum(khalimsky-line, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness196 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact638, fact639, fact640, fact641, fact601, fact603, fact605, fact642, fact608, fact610, fact612, fact614, fact616, fact618, fact620, fact622, fact624, fact643, fact644, fact628, fact630, fact632, fact634⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises196 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (583681 : Nat).testBit i.val) :=
  Core.mk_realises 583681 (dec_true fact638) (dec_false fact639) (dec_false fact640) (dec_false fact641) (dec_false fact601) (dec_false fact603) (dec_false fact605) (dec_false fact642) (dec_false fact608) (dec_false fact610) (dec_false fact612) (dec_true fact614) (dec_false fact616) (dec_true fact618) (dec_true fact620) (dec_true fact622) (dec_false fact624) (dec_false fact643) (dec_false fact644) (dec_true fact628) (dec_false fact630) (dec_false fact632) (dec_false fact634)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow196 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (583681 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))), inferInstance, fact636, realises196⟩
-- 00001000000101110001000: sum(khalimsky-line, product(almost-disjoint-noetherian-nat, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness197 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact645, fact646, fact647, fact648, fact649, fact650, fact651, fact652, fact653, fact654, fact655, fact656, fact657, fact658, fact659, fact660, fact661, fact662, fact663, fact664, fact665, fact666, fact667⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises197 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (583696 : Nat).testBit i.val) :=
  Core.mk_realises 583696 (dec_false fact645) (dec_false fact646) (dec_false fact647) (dec_false fact648) (dec_true fact649) (dec_false fact650) (dec_false fact651) (dec_false fact652) (dec_false fact653) (dec_false fact654) (dec_false fact655) (dec_true fact656) (dec_false fact657) (dec_true fact658) (dec_true fact659) (dec_true fact660) (dec_false fact661) (dec_false fact662) (dec_false fact663) (dec_true fact664) (dec_false fact665) (dec_false fact666) (dec_false fact667)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow197 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (583696 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact668, realises197⟩
-- 10001000000101110001000: sum(khalimsky-line, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness198 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact669, fact670, fact671, fact672, fact673, fact674, fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises198 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (583697 : Nat).testBit i.val) :=
  Core.mk_realises 583697 (dec_true fact669) (dec_false fact670) (dec_false fact671) (dec_false fact672) (dec_true fact673) (dec_false fact674) (dec_false fact675) (dec_false fact676) (dec_false fact677) (dec_false fact678) (dec_false fact679) (dec_true fact680) (dec_false fact681) (dec_true fact682) (dec_true fact683) (dec_true fact684) (dec_false fact685) (dec_false fact686) (dec_false fact687) (dec_true fact688) (dec_false fact689) (dec_false fact690) (dec_false fact691)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow198 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (583697 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact692, realises198⟩
-- 00001000000111110001000: open-extension(sum(khalimsky-line, product(almost-disjoint-noetherian-nat, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness202 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact693, fact694, fact695, fact696, fact697, fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises202 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (587792 : Nat).testBit i.val) :=
  Core.mk_realises 587792 (dec_false fact693) (dec_false fact694) (dec_false fact695) (dec_false fact696) (dec_true fact697) (dec_false fact698) (dec_false fact699) (dec_false fact700) (dec_false fact701) (dec_false fact702) (dec_false fact703) (dec_true fact704) (dec_true fact705) (dec_true fact706) (dec_true fact707) (dec_true fact708) (dec_false fact709) (dec_false fact710) (dec_false fact711) (dec_true fact712) (dec_false fact713) (dec_false fact714) (dec_false fact715)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow202 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (587792 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact716, realises202⟩
-- 10001000000111110001000: open-extension(sum(khalimsky-line, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness203 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact717, fact718, fact719, fact720, fact721, fact722, fact723, fact724, fact725, fact726, fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact736, fact737, fact738, fact739⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises203 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (587793 : Nat).testBit i.val) :=
  Core.mk_realises 587793 (dec_true fact717) (dec_false fact718) (dec_false fact719) (dec_false fact720) (dec_true fact721) (dec_false fact722) (dec_false fact723) (dec_false fact724) (dec_false fact725) (dec_false fact726) (dec_false fact727) (dec_true fact728) (dec_true fact729) (dec_true fact730) (dec_true fact731) (dec_true fact732) (dec_false fact733) (dec_false fact734) (dec_false fact735) (dec_true fact736) (dec_false fact737) (dec_false fact738) (dec_false fact739)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow203 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (587793 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact740, realises203⟩
-- 00000000000111111001000: sum(nat-top-scott, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness205 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact741, fact742, fact743, fact744, fact745, fact746, fact747, fact748, fact749, fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises205 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (653312 : Nat).testBit i.val) :=
  Core.mk_realises 653312 (dec_false fact741) (dec_false fact742) (dec_false fact743) (dec_false fact744) (dec_false fact745) (dec_false fact746) (dec_false fact747) (dec_false fact748) (dec_false fact749) (dec_false fact750) (dec_false fact751) (dec_true fact752) (dec_true fact753) (dec_true fact754) (dec_true fact755) (dec_true fact756) (dec_true fact757) (dec_false fact758) (dec_false fact759) (dec_true fact760) (dec_false fact761) (dec_false fact762) (dec_false fact763)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow205 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (653312 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))), inferInstance, fact764, realises205⟩
-- 10000000000111111001000: product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness206 : (TopologyByExample.TDSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := ⟨fact304, fact306, fact308, fact310, fact253, fact256, fact259, fact312, fact263, fact266, fact269, fact272, fact387, fact277, fact280, fact465, fact464, fact314, fact316, fact289, fact292, fact295, fact298⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises206 : Core.studyRow ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (653313 : Nat).testBit i.val) :=
  Core.mk_realises 653313 (dec_true fact304) (dec_false fact306) (dec_false fact308) (dec_false fact310) (dec_false fact253) (dec_false fact256) (dec_false fact259) (dec_false fact312) (dec_false fact263) (dec_false fact266) (dec_false fact269) (dec_true fact272) (dec_true fact387) (dec_true fact277) (dec_true fact280) (dec_true fact465) (dec_true fact464) (dec_false fact314) (dec_false fact316) (dec_true fact289) (dec_false fact292) (dec_false fact295) (dec_false fact298)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow206 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (653313 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)), inferInstance, fact301, realises206⟩
-- 00001000000111111001000: product(almost-disjoint-noetherian-nat, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness207 : (¬(TopologyByExample.TDSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) := ⟨Shared01.fact436, fact319, fact321, fact323, fact325, fact327, fact329, Shared01.fact419, fact332, Shared01.fact420, Shared01.fact422, Shared01.fact431, Shared01.fact426, Shared01.fact434, Shared01.fact428, Shared01.fact424, Shared01.fact423, fact342, fact344, Shared01.fact432, Shared01.fact433, Shared01.fact435, Shared01.fact421⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises207 : Core.studyRow ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (653328 : Nat).testBit i.val) :=
  Core.mk_realises 653328 (dec_false Shared01.fact436) (dec_false fact319) (dec_false fact321) (dec_false fact323) (dec_true fact325) (dec_false fact327) (dec_false fact329) (dec_false Shared01.fact419) (dec_false fact332) (dec_false Shared01.fact420) (dec_false Shared01.fact422) (dec_true Shared01.fact431) (dec_true Shared01.fact426) (dec_true Shared01.fact434) (dec_true Shared01.fact428) (dec_true Shared01.fact424) (dec_true Shared01.fact423) (dec_false fact342) (dec_false fact344) (dec_true Shared01.fact432) (dec_false Shared01.fact433) (dec_false Shared01.fact435) (dec_false Shared01.fact421)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow207 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (653328 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)), inferInstance, Shared01.fact437, realises207⟩
-- 10001000000111111001000: open-extension(almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness208 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨Shared02.fact268, Shared02.fact271, Shared02.fact258, Shared02.fact272, Shared02.fact254, Shared02.fact273, Shared02.fact266, Shared02.fact237, Shared02.fact261, Shared02.fact240, Shared02.fact243, Shared02.fact251, fact765, Shared02.fact259, Shared02.fact248, Shared02.fact246, fact766, Shared02.fact274, Shared02.fact256, fact494, Shared02.fact257, Shared02.fact263, Shared02.fact242⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises208 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (653329 : Nat).testBit i.val) :=
  Core.mk_realises 653329 (dec_true Shared02.fact268) (dec_false Shared02.fact271) (dec_false Shared02.fact258) (dec_false Shared02.fact272) (dec_true Shared02.fact254) (dec_false Shared02.fact273) (dec_false Shared02.fact266) (dec_false Shared02.fact237) (dec_false Shared02.fact261) (dec_false Shared02.fact240) (dec_false Shared02.fact243) (dec_true Shared02.fact251) (dec_true fact765) (dec_true Shared02.fact259) (dec_true Shared02.fact248) (dec_true Shared02.fact246) (dec_true fact766) (dec_false Shared02.fact274) (dec_false Shared02.fact256) (dec_true fact494) (dec_false Shared02.fact257) (dec_false Shared02.fact263) (dec_false Shared02.fact242)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow208 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (653329 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, Shared02.fact270, realises208⟩
-- 11001000000111111001000: almost-disjoint-noetherian-nat
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness209 : (TopologyByExample.TDSpace TopologyByExample.AlmostDisjointNoetherianNat) ∧ (T1Space TopologyByExample.AlmostDisjointNoetherianNat) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.AlmostDisjointNoetherianNat)) ∧ (¬(T2Space TopologyByExample.AlmostDisjointNoetherianNat)) ∧ (TopologyByExample.DSpace TopologyByExample.AlmostDisjointNoetherianNat) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.AlmostDisjointNoetherianNat)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.AlmostDisjointNoetherianNat)) ∧ (¬(AlexandrovDiscrete TopologyByExample.AlmostDisjointNoetherianNat)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.AlmostDisjointNoetherianNat)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.AlmostDisjointNoetherianNat)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.AlmostDisjointNoetherianNat)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.AlmostDisjointNoetherianNat) ∧ (CompactSpace TopologyByExample.AlmostDisjointNoetherianNat) ∧ (LocallyCompactSpace TopologyByExample.AlmostDisjointNoetherianNat) ∧ (PrespectralSpace TopologyByExample.AlmostDisjointNoetherianNat) ∧ (TopologyByExample.CoherentSpace TopologyByExample.AlmostDisjointNoetherianNat) ∧ (TopologicalSpace.NoetherianSpace TopologyByExample.AlmostDisjointNoetherianNat) ∧ (¬(ZeroDimensionalSpace TopologyByExample.AlmostDisjointNoetherianNat)) ∧ (¬(Finite TopologyByExample.AlmostDisjointNoetherianNat)) ∧ (Countable TopologyByExample.AlmostDisjointNoetherianNat) ∧ (¬(FirstCountableTopology TopologyByExample.AlmostDisjointNoetherianNat)) ∧ (¬(SecondCountableTopology TopologyByExample.AlmostDisjointNoetherianNat)) ∧ (¬(BaireSpace TopologyByExample.AlmostDisjointNoetherianNat)) := ⟨Shared02.fact267, Shared02.fact252, Shared02.fact769, Shared02.fact781, Shared02.fact253, Shared02.fact264, Shared02.fact265, Shared02.fact236, Shared02.fact260, Shared02.fact239, Shared02.fact238, Shared02.fact250, Shared02.fact753, Shared02.fact249, Shared02.fact247, Shared02.fact245, Shared02.fact244, Shared02.fact785, Shared02.fact255, Shared02.fact763, Shared02.fact235, Shared02.fact262, Shared02.fact241⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises209 : Core.studyRow (TopologyByExample.AlmostDisjointNoetherianNat) = (fun i ↦ (653331 : Nat).testBit i.val) :=
  Core.mk_realises 653331 (dec_true Shared02.fact267) (dec_true Shared02.fact252) (dec_false Shared02.fact769) (dec_false Shared02.fact781) (dec_true Shared02.fact253) (dec_false Shared02.fact264) (dec_false Shared02.fact265) (dec_false Shared02.fact236) (dec_false Shared02.fact260) (dec_false Shared02.fact239) (dec_false Shared02.fact238) (dec_true Shared02.fact250) (dec_true Shared02.fact753) (dec_true Shared02.fact249) (dec_true Shared02.fact247) (dec_true Shared02.fact245) (dec_true Shared02.fact244) (dec_false Shared02.fact785) (dec_false Shared02.fact255) (dec_true Shared02.fact763) (dec_false Shared02.fact235) (dec_false Shared02.fact262) (dec_false Shared02.fact241)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow209 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (653331 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.AlmostDisjointNoetherianNat), inferInstance, Shared02.fact269, realises209⟩
-- 11111110000000010101000: product(arens-space, rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness210 : (TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) × (ℚ))) ∧ (T1Space ((TopologyByExample.ArensSpace) × (ℚ))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) × (ℚ))) ∧ (T2Space ((TopologyByExample.ArensSpace) × (ℚ))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ArensSpace) × (ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) × (ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) × (ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) × (ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.ArensSpace) × (ℚ))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (Countable ((TopologyByExample.ArensSpace) × (ℚ))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(BaireSpace ((TopologyByExample.ArensSpace) × (ℚ)))) := ⟨fact767, fact768, fact540, fact539, fact140, fact143, fact142, fact146, fact148, fact150, fact152, fact154, fact156, fact158, fact160, fact541, fact163, fact769, fact166, fact168, fact170, fact172, fact174⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises210 : Core.studyRow ((TopologyByExample.ArensSpace) × (ℚ)) = (fun i ↦ (688255 : Nat).testBit i.val) :=
  Core.mk_realises 688255 (dec_true fact767) (dec_true fact768) (dec_true fact540) (dec_true fact539) (dec_true fact140) (dec_true fact143) (dec_true fact142) (dec_false fact146) (dec_false fact148) (dec_false fact150) (dec_false fact152) (dec_false fact154) (dec_false fact156) (dec_false fact158) (dec_false fact160) (dec_true fact541) (dec_false fact163) (dec_true fact769) (dec_false fact166) (dec_true fact168) (dec_false fact170) (dec_false fact172) (dec_false fact174)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow210 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (688255 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) × (ℚ)), inferInstance, fact176, realises210⟩
-- 10001000000111000000001: closed-extension(product(telophase, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness542 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises542 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (4208657 : Nat).testBit i.val) :=
  Core.mk_realises 4208657 (dec_true fact770) (dec_false fact771) (dec_false fact772) (dec_false fact773) (dec_true fact774) (dec_false fact775) (dec_false fact776) (dec_false fact777) (dec_false fact778) (dec_false fact779) (dec_false fact780) (dec_true fact781) (dec_true fact782) (dec_true fact783) (dec_false fact784) (dec_false fact785) (dec_false fact786) (dec_false fact787) (dec_false fact788) (dec_false fact789) (dec_false fact790) (dec_false fact791) (dec_true fact792)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow542 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208657 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact793, realises542⟩
-- 10000000000000000001001: sum(arens-space, product(closed-ray-bounded-rationals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness674 : (TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact806, fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises674 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (4718593 : Nat).testBit i.val) :=
  Core.mk_realises 4718593 (dec_true fact794) (dec_false fact795) (dec_false fact796) (dec_false fact797) (dec_false fact798) (dec_false fact799) (dec_false fact800) (dec_false fact801) (dec_false fact802) (dec_false fact803) (dec_false fact804) (dec_false fact805) (dec_false fact806) (dec_false fact807) (dec_false fact808) (dec_false fact809) (dec_false fact810) (dec_false fact811) (dec_false fact812) (dec_true fact813) (dec_false fact814) (dec_false fact815) (dec_true fact816)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow674 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718593 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact817, realises674⟩
-- 10001000000000000001001: closed-extension(sum(rationals, product(poset-two-zeros, almost-disjoint-noetherian-nat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness676 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises676 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) = (fun i ↦ (4718609 : Nat).testBit i.val) :=
  Core.mk_realises 4718609 (dec_true fact818) (dec_false fact819) (dec_false fact820) (dec_false fact821) (dec_true fact822) (dec_false fact823) (dec_false fact824) (dec_false fact825) (dec_false fact826) (dec_false fact827) (dec_false fact828) (dec_false fact829) (dec_false fact830) (dec_false fact831) (dec_false fact832) (dec_false fact833) (dec_false fact834) (dec_false fact835) (dec_false fact836) (dec_true fact837) (dec_false fact838) (dec_false fact839) (dec_true fact840)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow676 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718609 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))), inferInstance, fact841, realises676⟩
-- 00001110000000000001001: sum(arens-space, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness679 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856, fact857, fact858, fact859, fact860, fact861, fact862, fact863, fact864⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises679 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (4718704 : Nat).testBit i.val) :=
  Core.mk_realises 4718704 (dec_false fact842) (dec_false fact843) (dec_false fact844) (dec_false fact845) (dec_true fact846) (dec_true fact847) (dec_true fact848) (dec_false fact849) (dec_false fact850) (dec_false fact851) (dec_false fact852) (dec_false fact853) (dec_false fact854) (dec_false fact855) (dec_false fact856) (dec_false fact857) (dec_false fact858) (dec_false fact859) (dec_false fact860) (dec_true fact861) (dec_false fact862) (dec_false fact863) (dec_true fact864)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow679 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718704 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact865, realises679⟩
-- 10001110000000000001001: product(arens-space, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness680 : (TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact178, fact180, fact182, fact184, fact186, fact189, fact188, fact192, fact194, fact196, fact198, fact200, fact202, fact204, fact206, fact208, fact210, fact212, fact214, fact216, fact218, fact220, fact866⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises680 : Core.studyRow ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4718705 : Nat).testBit i.val) :=
  Core.mk_realises 4718705 (dec_true fact178) (dec_false fact180) (dec_false fact182) (dec_false fact184) (dec_true fact186) (dec_true fact189) (dec_true fact188) (dec_false fact192) (dec_false fact194) (dec_false fact196) (dec_false fact198) (dec_false fact200) (dec_false fact202) (dec_false fact204) (dec_false fact206) (dec_false fact208) (dec_false fact210) (dec_false fact212) (dec_false fact214) (dec_true fact216) (dec_false fact218) (dec_false fact220) (dec_true fact866)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow680 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718705 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact223, realises680⟩
-- 11001110000000000001001: sum(arens-space, two-limit-sequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness681 : (TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (T1Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T2Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (Countable ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (BaireSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence))) := ⟨fact867, fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises681 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)) = (fun i ↦ (4718707 : Nat).testBit i.val) :=
  Core.mk_realises 4718707 (dec_true fact867) (dec_true fact868) (dec_false fact869) (dec_false fact870) (dec_true fact871) (dec_true fact872) (dec_true fact873) (dec_false fact874) (dec_false fact875) (dec_false fact876) (dec_false fact877) (dec_false fact878) (dec_false fact879) (dec_false fact880) (dec_false fact881) (dec_false fact882) (dec_false fact883) (dec_false fact884) (dec_false fact885) (dec_true fact886) (dec_false fact887) (dec_false fact888) (dec_true fact889)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow681 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718707 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)), inferInstance, fact890, realises681⟩
-- 00000000000101100001001: closed-extension(sum(nat-top-scott, sum(product(khalimsky-line, non-coherent-alexandrov), product(almost-disjoint-noetherian-nat, nat-upper-alexandrov))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness695 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact901, fact902, fact903, fact904, fact905, fact906, fact907, fact908, fact909, fact910, fact911, fact912, fact913⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises695 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) = (fun i ↦ (4745216 : Nat).testBit i.val) :=
  Core.mk_realises 4745216 (dec_false fact891) (dec_false fact892) (dec_false fact893) (dec_false fact894) (dec_false fact895) (dec_false fact896) (dec_false fact897) (dec_false fact898) (dec_false fact899) (dec_false fact900) (dec_false fact901) (dec_true fact902) (dec_false fact903) (dec_true fact904) (dec_true fact905) (dec_false fact906) (dec_false fact907) (dec_false fact908) (dec_false fact909) (dec_true fact910) (dec_false fact911) (dec_false fact912) (dec_true fact913)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow695 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4745216 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))), inferInstance, fact914, realises695⟩
-- 10000000000101100001001: closed-extension(sum(product(khalimsky-line, non-coherent-alexandrov), product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness696 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact915, fact916, fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact931, fact932, fact933, fact934, fact935, fact936, fact937⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises696 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4745217 : Nat).testBit i.val) :=
  Core.mk_realises 4745217 (dec_true fact915) (dec_false fact916) (dec_false fact917) (dec_false fact918) (dec_false fact919) (dec_false fact920) (dec_false fact921) (dec_false fact922) (dec_false fact923) (dec_false fact924) (dec_false fact925) (dec_true fact926) (dec_false fact927) (dec_true fact928) (dec_true fact929) (dec_false fact930) (dec_false fact931) (dec_false fact932) (dec_false fact933) (dec_true fact934) (dec_false fact935) (dec_false fact936) (dec_true fact937)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow696 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4745217 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact938, realises696⟩
-- 00001000000101100001001: closed-extension(sum(product(khalimsky-line, non-coherent-alexandrov), product(almost-disjoint-noetherian-nat, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness697 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact939, fact940, fact941, fact942, fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955, fact956, fact957, fact958, fact959, fact960, fact961⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises697 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (4745232 : Nat).testBit i.val) :=
  Core.mk_realises 4745232 (dec_false fact939) (dec_false fact940) (dec_false fact941) (dec_false fact942) (dec_true fact943) (dec_false fact944) (dec_false fact945) (dec_false fact946) (dec_false fact947) (dec_false fact948) (dec_false fact949) (dec_true fact950) (dec_false fact951) (dec_true fact952) (dec_true fact953) (dec_false fact954) (dec_false fact955) (dec_false fact956) (dec_false fact957) (dec_true fact958) (dec_false fact959) (dec_false fact960) (dec_true fact961)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow697 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4745232 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact962, realises697⟩
-- 10001000000101100001001: closed-extension(sum(khalimsky-line, product(poset-two-zeros, almost-disjoint-noetherian-nat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness698 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact963, fact964, fact965, fact966, fact967, fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980, fact981, fact982, fact983, fact984, fact985⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises698 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) = (fun i ↦ (4745233 : Nat).testBit i.val) :=
  Core.mk_realises 4745233 (dec_true fact963) (dec_false fact964) (dec_false fact965) (dec_false fact966) (dec_true fact967) (dec_false fact968) (dec_false fact969) (dec_false fact970) (dec_false fact971) (dec_false fact972) (dec_false fact973) (dec_true fact974) (dec_false fact975) (dec_true fact976) (dec_true fact977) (dec_false fact978) (dec_false fact979) (dec_false fact980) (dec_false fact981) (dec_true fact982) (dec_false fact983) (dec_false fact984) (dec_true fact985)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow698 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4745233 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))), inferInstance, fact986, realises698⟩
-- 00000000000111100001001: closed-extension(sum(product(poset-two-zeros, nat-top-scott), product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness699 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact987, fact988, fact989, fact990, fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises699 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4749312 : Nat).testBit i.val) :=
  Core.mk_realises 4749312 (dec_false fact987) (dec_false fact988) (dec_false fact989) (dec_false fact990) (dec_false fact991) (dec_false fact992) (dec_false fact993) (dec_false fact994) (dec_false fact995) (dec_false fact996) (dec_false fact997) (dec_true fact998) (dec_true fact999) (dec_true fact1000) (dec_true fact1001) (dec_false fact1002) (dec_false fact1003) (dec_false fact1004) (dec_false fact1005) (dec_true fact1006) (dec_false fact1007) (dec_false fact1008) (dec_true fact1009)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow699 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4749312 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1010, realises699⟩
-- 10000000000111100001001: closed-extension(sum(poset-two-zeros, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness700 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1011, fact1012, fact1013, fact1014, fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises700 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4749313 : Nat).testBit i.val) :=
  Core.mk_realises 4749313 (dec_true fact1011) (dec_false fact1012) (dec_false fact1013) (dec_false fact1014) (dec_false fact1015) (dec_false fact1016) (dec_false fact1017) (dec_false fact1018) (dec_false fact1019) (dec_false fact1020) (dec_false fact1021) (dec_true fact1022) (dec_true fact1023) (dec_true fact1024) (dec_true fact1025) (dec_false fact1026) (dec_false fact1027) (dec_false fact1028) (dec_false fact1029) (dec_true fact1030) (dec_false fact1031) (dec_false fact1032) (dec_true fact1033)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow700 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4749313 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1034, realises700⟩
-- 00001000000111100001001: closed-extension(sum(nat-top-scott, product(poset-two-zeros, almost-disjoint-noetherian-nat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness701 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises701 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) = (fun i ↦ (4749328 : Nat).testBit i.val) :=
  Core.mk_realises 4749328 (dec_false fact1035) (dec_false fact1036) (dec_false fact1037) (dec_false fact1038) (dec_true fact1039) (dec_false fact1040) (dec_false fact1041) (dec_false fact1042) (dec_false fact1043) (dec_false fact1044) (dec_false fact1045) (dec_true fact1046) (dec_true fact1047) (dec_true fact1048) (dec_true fact1049) (dec_false fact1050) (dec_false fact1051) (dec_false fact1052) (dec_false fact1053) (dec_true fact1054) (dec_false fact1055) (dec_false fact1056) (dec_true fact1057)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow701 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4749328 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))), inferInstance, fact1058, realises701⟩
-- 10001000000111100001001: closed-extension(product(poset-two-zeros, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness702 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact1059, fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises702 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (4749329 : Nat).testBit i.val) :=
  Core.mk_realises 4749329 (dec_true fact1059) (dec_false fact1060) (dec_false fact1061) (dec_false fact1062) (dec_true fact1063) (dec_false fact1064) (dec_false fact1065) (dec_false fact1066) (dec_false fact1067) (dec_false fact1068) (dec_false fact1069) (dec_true fact1070) (dec_true fact1071) (dec_true fact1072) (dec_true fact1073) (dec_false fact1074) (dec_false fact1075) (dec_false fact1076) (dec_false fact1077) (dec_true fact1078) (dec_false fact1079) (dec_false fact1080) (dec_true fact1081)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow702 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4749329 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact1082, realises702⟩
-- 10000000000000010001001: closed-extension(sum(rationals, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness704 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1083, fact1084, fact1085, fact1086, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises704 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4751361 : Nat).testBit i.val) :=
  Core.mk_realises 4751361 (dec_true fact1083) (dec_false fact1084) (dec_false fact1085) (dec_false fact1086) (dec_false fact1087) (dec_false fact1088) (dec_false fact1089) (dec_false fact1090) (dec_false fact1091) (dec_false fact1092) (dec_false fact1093) (dec_false fact1094) (dec_false fact1095) (dec_false fact1096) (dec_false fact1097) (dec_true fact1098) (dec_false fact1099) (dec_false fact1100) (dec_false fact1101) (dec_true fact1102) (dec_false fact1103) (dec_false fact1104) (dec_true fact1105)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow704 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751361 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1106, realises704⟩
-- 10001000000000010001001: closed-extension(sum(rationals, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness706 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact1107, fact1108, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises706 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (4751377 : Nat).testBit i.val) :=
  Core.mk_realises 4751377 (dec_true fact1107) (dec_false fact1108) (dec_false fact1109) (dec_false fact1110) (dec_true fact1111) (dec_false fact1112) (dec_false fact1113) (dec_false fact1114) (dec_false fact1115) (dec_false fact1116) (dec_false fact1117) (dec_false fact1118) (dec_false fact1119) (dec_false fact1120) (dec_false fact1121) (dec_true fact1122) (dec_false fact1123) (dec_false fact1124) (dec_false fact1125) (dec_true fact1126) (dec_false fact1127) (dec_false fact1128) (dec_true fact1129)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow706 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751377 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact1130, realises706⟩
-- 00001110000000010001001: sum(arens-space, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness709 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises709 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (4751472 : Nat).testBit i.val) :=
  Core.mk_realises 4751472 (dec_false fact1131) (dec_false fact1132) (dec_false fact1133) (dec_false fact1134) (dec_true fact1135) (dec_true fact1136) (dec_true fact1137) (dec_false fact1138) (dec_false fact1139) (dec_false fact1140) (dec_false fact1141) (dec_false fact1142) (dec_false fact1143) (dec_false fact1144) (dec_false fact1145) (dec_true fact1146) (dec_false fact1147) (dec_false fact1148) (dec_false fact1149) (dec_true fact1150) (dec_false fact1151) (dec_false fact1152) (dec_true fact1153)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow709 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751472 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1154, realises709⟩
-- 10001110000000010001001: closed-extension(arens-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness710 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace))) := ⟨fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises710 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)) = (fun i ↦ (4751473 : Nat).testBit i.val) :=
  Core.mk_realises 4751473 (dec_true fact1155) (dec_false fact1156) (dec_false fact1157) (dec_false fact1158) (dec_true fact1159) (dec_true fact1160) (dec_true fact1161) (dec_false fact1162) (dec_false fact1163) (dec_false fact1164) (dec_false fact1165) (dec_false fact1166) (dec_false fact1167) (dec_false fact1168) (dec_false fact1169) (dec_true fact1170) (dec_false fact1171) (dec_false fact1172) (dec_false fact1173) (dec_true fact1174) (dec_false fact1175) (dec_false fact1176) (dec_true fact1177)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow710 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751473 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)), inferInstance, fact1178, realises710⟩
-- 10001110000010010001001: open-extension(arens-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness723 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))) := ⟨fact551, fact553, fact555, fact557, fact559, fact561, fact563, fact565, fact567, fact569, fact571, fact573, fact1179, fact576, fact578, fact580, fact582, fact584, fact586, fact588, fact590, fact592, fact1180⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises723 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)) = (fun i ↦ (4755569 : Nat).testBit i.val) :=
  Core.mk_realises 4755569 (dec_true fact551) (dec_false fact553) (dec_false fact555) (dec_false fact557) (dec_true fact559) (dec_true fact561) (dec_true fact563) (dec_false fact565) (dec_false fact567) (dec_false fact569) (dec_false fact571) (dec_false fact573) (dec_true fact1179) (dec_false fact576) (dec_false fact578) (dec_true fact580) (dec_false fact582) (dec_false fact584) (dec_false fact586) (dec_true fact588) (dec_false fact590) (dec_false fact592) (dec_true fact1180)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow723 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755569 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)), inferInstance, fact595, realises723⟩
-- 00000000000101110001001: closed-extension(sum(nat-top-scott, sum(khalimsky-line, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness728 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises728 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) = (fun i ↦ (4777984 : Nat).testBit i.val) :=
  Core.mk_realises 4777984 (dec_false fact1181) (dec_false fact1182) (dec_false fact1183) (dec_false fact1184) (dec_false fact1185) (dec_false fact1186) (dec_false fact1187) (dec_false fact1188) (dec_false fact1189) (dec_false fact1190) (dec_false fact1191) (dec_true fact1192) (dec_false fact1193) (dec_true fact1194) (dec_true fact1195) (dec_true fact1196) (dec_false fact1197) (dec_false fact1198) (dec_false fact1199) (dec_true fact1200) (dec_false fact1201) (dec_false fact1202) (dec_true fact1203)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow728 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4777984 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))), inferInstance, fact1204, realises728⟩
-- 10000000000101110001001: closed-extension(sum(khalimsky-line, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness729 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises729 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4777985 : Nat).testBit i.val) :=
  Core.mk_realises 4777985 (dec_true fact1205) (dec_false fact1206) (dec_false fact1207) (dec_false fact1208) (dec_false fact1209) (dec_false fact1210) (dec_false fact1211) (dec_false fact1212) (dec_false fact1213) (dec_false fact1214) (dec_false fact1215) (dec_true fact1216) (dec_false fact1217) (dec_true fact1218) (dec_true fact1219) (dec_true fact1220) (dec_false fact1221) (dec_false fact1222) (dec_false fact1223) (dec_true fact1224) (dec_false fact1225) (dec_false fact1226) (dec_true fact1227)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow729 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4777985 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1228, realises729⟩
-- 00001000000101110001001: closed-extension(sum(khalimsky-line, product(almost-disjoint-noetherian-nat, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness730 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises730 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (4778000 : Nat).testBit i.val) :=
  Core.mk_realises 4778000 (dec_false fact1229) (dec_false fact1230) (dec_false fact1231) (dec_false fact1232) (dec_true fact1233) (dec_false fact1234) (dec_false fact1235) (dec_false fact1236) (dec_false fact1237) (dec_false fact1238) (dec_false fact1239) (dec_true fact1240) (dec_false fact1241) (dec_true fact1242) (dec_true fact1243) (dec_true fact1244) (dec_false fact1245) (dec_false fact1246) (dec_false fact1247) (dec_true fact1248) (dec_false fact1249) (dec_false fact1250) (dec_true fact1251)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow730 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4778000 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1252, realises730⟩
-- 10001000000101110001001: closed-extension(sum(khalimsky-line, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness731 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises731 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (4778001 : Nat).testBit i.val) :=
  Core.mk_realises 4778001 (dec_true fact1253) (dec_false fact1254) (dec_false fact1255) (dec_false fact1256) (dec_true fact1257) (dec_false fact1258) (dec_false fact1259) (dec_false fact1260) (dec_false fact1261) (dec_false fact1262) (dec_false fact1263) (dec_true fact1264) (dec_false fact1265) (dec_true fact1266) (dec_true fact1267) (dec_true fact1268) (dec_false fact1269) (dec_false fact1270) (dec_false fact1271) (dec_true fact1272) (dec_false fact1273) (dec_false fact1274) (dec_true fact1275)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow731 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4778001 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact1276, realises731⟩
-- 00001000000111110001001: closed-extension(open-extension(sum(khalimsky-line, product(almost-disjoint-noetherian-nat, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness734 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1277, fact1278, fact1280, fact1284, fact1285, fact1279, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1303, fact1304, fact1305, fact1301, fact1306, fact1307⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises734 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (4782096 : Nat).testBit i.val) :=
  Core.mk_realises 4782096 (dec_false fact1277) (dec_false fact1278) (dec_false fact1280) (dec_false fact1284) (dec_true fact1285) (dec_false fact1279) (dec_false fact1286) (dec_false fact1287) (dec_false fact1288) (dec_false fact1289) (dec_false fact1290) (dec_true fact1291) (dec_true fact1292) (dec_true fact1293) (dec_true fact1294) (dec_true fact1295) (dec_false fact1296) (dec_false fact1303) (dec_false fact1304) (dec_true fact1305) (dec_false fact1301) (dec_false fact1306) (dec_true fact1307)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow734 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4782096 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1308, realises734⟩
-- 10001000000111110001001: closed-extension(open-extension(sum(khalimsky-line, almost-disjoint-noetherian-nat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness735 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact1309, fact1318, fact1320, fact1324, fact1325, fact1319, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331, fact1332, fact1333, fact1334, fact1335, fact1336, fact1339, fact1340, fact1310, fact1316, fact1341, fact1342⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises735 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) = (fun i ↦ (4782097 : Nat).testBit i.val) :=
  Core.mk_realises 4782097 (dec_true fact1309) (dec_false fact1318) (dec_false fact1320) (dec_false fact1324) (dec_true fact1325) (dec_false fact1319) (dec_false fact1326) (dec_false fact1327) (dec_false fact1328) (dec_false fact1329) (dec_false fact1330) (dec_true fact1331) (dec_true fact1332) (dec_true fact1333) (dec_true fact1334) (dec_true fact1335) (dec_false fact1336) (dec_false fact1339) (dec_false fact1340) (dec_true fact1310) (dec_false fact1316) (dec_false fact1341) (dec_true fact1342)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow735 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4782097 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))), inferInstance, fact1343, realises735⟩
-- 00000000000111111001001: closed-extension(sum(nat-top-scott, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness736 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357, fact1358, fact1359, fact1360, fact1361, fact1362, fact1363, fact1364, fact1365, fact1366⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises736 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4847616 : Nat).testBit i.val) :=
  Core.mk_realises 4847616 (dec_false fact1344) (dec_false fact1345) (dec_false fact1346) (dec_false fact1347) (dec_false fact1348) (dec_false fact1349) (dec_false fact1350) (dec_false fact1351) (dec_false fact1352) (dec_false fact1353) (dec_false fact1354) (dec_true fact1355) (dec_true fact1356) (dec_true fact1357) (dec_true fact1358) (dec_true fact1359) (dec_true fact1360) (dec_false fact1361) (dec_false fact1362) (dec_true fact1363) (dec_false fact1364) (dec_false fact1365) (dec_true fact1366)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow736 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4847616 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1367, realises736⟩
-- 10000000000111111001001: closed-extension(product(almost-disjoint-noetherian-nat, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness737 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := ⟨fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386, fact1387, fact1388, fact1389, fact1390⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises737 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (4847617 : Nat).testBit i.val) :=
  Core.mk_realises 4847617 (dec_true fact1368) (dec_false fact1369) (dec_false fact1370) (dec_false fact1371) (dec_false fact1372) (dec_false fact1373) (dec_false fact1374) (dec_false fact1375) (dec_false fact1376) (dec_false fact1377) (dec_false fact1378) (dec_true fact1379) (dec_true fact1380) (dec_true fact1381) (dec_true fact1382) (dec_true fact1383) (dec_true fact1384) (dec_false fact1385) (dec_false fact1386) (dec_true fact1387) (dec_false fact1388) (dec_false fact1389) (dec_true fact1390)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow737 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4847617 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))), inferInstance, fact1391, realises737⟩
-- 00001000000111111001001: closed-extension(product(almost-disjoint-noetherian-nat, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness738 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1392, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413, fact1414⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises738 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (4847632 : Nat).testBit i.val) :=
  Core.mk_realises 4847632 (dec_false fact1392) (dec_false fact1393) (dec_false fact1394) (dec_false fact1395) (dec_true fact1396) (dec_false fact1397) (dec_false fact1398) (dec_false fact1399) (dec_false fact1400) (dec_false fact1401) (dec_false fact1402) (dec_true fact1403) (dec_true fact1404) (dec_true fact1405) (dec_true fact1406) (dec_true fact1407) (dec_true fact1408) (dec_false fact1409) (dec_false fact1410) (dec_true fact1411) (dec_false fact1412) (dec_false fact1413) (dec_true fact1414)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow738 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4847632 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1415, realises738⟩
-- 10001000000111111001001: closed-extension(almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness739 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat))) := ⟨fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises739 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (4847633 : Nat).testBit i.val) :=
  Core.mk_realises 4847633 (dec_true fact1416) (dec_false fact1417) (dec_false fact1418) (dec_false fact1419) (dec_true fact1420) (dec_false fact1421) (dec_false fact1422) (dec_false fact1423) (dec_false fact1424) (dec_false fact1425) (dec_false fact1426) (dec_true fact1427) (dec_true fact1428) (dec_true fact1429) (dec_true fact1430) (dec_true fact1431) (dec_true fact1432) (dec_false fact1433) (dec_false fact1434) (dec_true fact1435) (dec_false fact1436) (dec_false fact1437) (dec_true fact1438)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow739 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4847633 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact1439, realises739⟩
-- 11111110000000010101001: arens-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness740 : (TopologyByExample.TDSpace TopologyByExample.ArensSpace) ∧ (T1Space TopologyByExample.ArensSpace) ∧ (TopologyByExample.KCSpace TopologyByExample.ArensSpace) ∧ (T2Space TopologyByExample.ArensSpace) ∧ (TopologyByExample.DSpace TopologyByExample.ArensSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.ArensSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.ArensSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.ArensSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.ArensSpace)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.ArensSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.ArensSpace)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.ArensSpace)) ∧ (¬(CompactSpace TopologyByExample.ArensSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.ArensSpace)) ∧ (¬(PrespectralSpace TopologyByExample.ArensSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.ArensSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.ArensSpace)) ∧ (ZeroDimensionalSpace TopologyByExample.ArensSpace) ∧ (¬(Finite TopologyByExample.ArensSpace)) ∧ (Countable TopologyByExample.ArensSpace) ∧ (¬(FirstCountableTopology TopologyByExample.ArensSpace)) ∧ (¬(SecondCountableTopology TopologyByExample.ArensSpace)) ∧ (BaireSpace TopologyByExample.ArensSpace) := ⟨Shared00.fact27, Shared00.fact23, Shared00.fact13, Shared00.fact12, Shared00.fact24, Shared00.fact29, Shared00.fact21, Shared00.fact2, Shared00.fact28, Shared00.fact6, Shared00.fact5, Shared00.fact22, Shared00.fact18, Shared00.fact19, Shared00.fact20, Shared00.fact14, Shared00.fact26, Shared00.fact9, Shared00.fact25, Shared00.fact3, Shared00.fact1, Shared00.fact4, Shared00.fact8⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises740 : Core.studyRow (TopologyByExample.ArensSpace) = (fun i ↦ (4882559 : Nat).testBit i.val) :=
  Core.mk_realises 4882559 (dec_true Shared00.fact27) (dec_true Shared00.fact23) (dec_true Shared00.fact13) (dec_true Shared00.fact12) (dec_true Shared00.fact24) (dec_true Shared00.fact29) (dec_true Shared00.fact21) (dec_false Shared00.fact2) (dec_false Shared00.fact28) (dec_false Shared00.fact6) (dec_false Shared00.fact5) (dec_false Shared00.fact22) (dec_false Shared00.fact18) (dec_false Shared00.fact19) (dec_false Shared00.fact20) (dec_true Shared00.fact14) (dec_false Shared00.fact26) (dec_true Shared00.fact9) (dec_false Shared00.fact25) (dec_true Shared00.fact3) (dec_false Shared00.fact1) (dec_false Shared00.fact4) (dec_true Shared00.fact8)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow740 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4882559 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ArensSpace), inferInstance, Shared00.fact10, realises740⟩
-- 10001110000000000000111: product(baire-space, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness893 : (TopologyByExample.TDSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (SecondCountableTopology ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (BaireSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact1442, fact1443, fact1444, fact1445, fact1447, fact1451, fact1450, fact1457, fact1459, fact1464, fact1465, fact1467, fact1469, fact1470, fact1472, fact1473, fact1475, fact1476, fact1479, fact1482, fact1484, fact1486, fact1489⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises893 : Core.studyRow ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (7340145 : Nat).testBit i.val) :=
  Core.mk_realises 7340145 (dec_true fact1442) (dec_false fact1443) (dec_false fact1444) (dec_false fact1445) (dec_true fact1447) (dec_true fact1451) (dec_true fact1450) (dec_false fact1457) (dec_false fact1459) (dec_false fact1464) (dec_false fact1465) (dec_false fact1467) (dec_false fact1469) (dec_false fact1470) (dec_false fact1472) (dec_false fact1473) (dec_false fact1475) (dec_false fact1476) (dec_false fact1479) (dec_false fact1482) (dec_true fact1484) (dec_true fact1486) (dec_true fact1489)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow893 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340145 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1491, realises893⟩
-- 10001110000000010000111: closed-extension(baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness956 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (ℕ → ℕ))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (ℕ → ℕ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (ℕ → ℕ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (ℕ → ℕ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (ℕ → ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (ℕ → ℕ))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (ℕ → ℕ))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (ℕ → ℕ))) := ⟨fact1492, fact1493, fact1494, fact1495, fact1496, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises956 : Core.studyRow (TopologyByExample.ClosedExtension (ℕ → ℕ)) = (fun i ↦ (7372913 : Nat).testBit i.val) :=
  Core.mk_realises 7372913 (dec_true fact1492) (dec_false fact1493) (dec_false fact1494) (dec_false fact1495) (dec_true fact1496) (dec_true fact1499) (dec_true fact1500) (dec_false fact1501) (dec_false fact1502) (dec_false fact1503) (dec_false fact1504) (dec_false fact1505) (dec_false fact1506) (dec_false fact1507) (dec_false fact1508) (dec_true fact1510) (dec_false fact1511) (dec_false fact1512) (dec_false fact1513) (dec_false fact1514) (dec_true fact1515) (dec_true fact1516) (dec_true fact1517)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow956 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372913 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (ℕ → ℕ)), inferInstance, fact1518, realises956⟩
-- 10001110000111110000111: open-extension(cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1006 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (CompactSpace (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (BaireSpace (TopologyByExample.OpenExtension (ℕ → Bool))) := ⟨fact1519, fact1520, fact1521, fact1522, fact1523, fact1524, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1006 : Core.studyRow (TopologyByExample.OpenExtension (ℕ → Bool)) = (fun i ↦ (7403633 : Nat).testBit i.val) :=
  Core.mk_realises 7403633 (dec_true fact1519) (dec_false fact1520) (dec_false fact1521) (dec_false fact1522) (dec_true fact1523) (dec_true fact1524) (dec_true fact1525) (dec_false fact1526) (dec_false fact1527) (dec_false fact1528) (dec_false fact1529) (dec_true fact1530) (dec_true fact1531) (dec_true fact1532) (dec_true fact1533) (dec_true fact1534) (dec_false fact1535) (dec_false fact1536) (dec_false fact1537) (dec_false fact1538) (dec_true fact1539) (dec_true fact1540) (dec_true fact1541)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1006 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7403633 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (ℕ → Bool)), inferInstance, fact1542, realises1006⟩
-- 11111110000000010100111: baire-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1012 : (TopologyByExample.TDSpace (ℕ → ℕ)) ∧ (T1Space (ℕ → ℕ)) ∧ (TopologyByExample.KCSpace (ℕ → ℕ)) ∧ (T2Space (ℕ → ℕ)) ∧ (TopologyByExample.DSpace (ℕ → ℕ)) ∧ (TopologyByExample.WellFilteredSpace (ℕ → ℕ)) ∧ (TopologyByExample.SoberSpace (ℕ → ℕ)) ∧ (¬(AlexandrovDiscrete (ℕ → ℕ))) ∧ (¬(TopologyByExample.ScottTopologySpace (ℕ → ℕ))) ∧ (¬(TopologyByExample.BSpace (ℕ → ℕ))) ∧ (¬(TopologyByExample.CSpace (ℕ → ℕ))) ∧ (¬(TopologyByExample.CoreCompactSpace (ℕ → ℕ))) ∧ (¬(CompactSpace (ℕ → ℕ))) ∧ (¬(LocallyCompactSpace (ℕ → ℕ))) ∧ (¬(PrespectralSpace (ℕ → ℕ))) ∧ (TopologyByExample.CoherentSpace (ℕ → ℕ)) ∧ (¬(TopologicalSpace.NoetherianSpace (ℕ → ℕ))) ∧ (ZeroDimensionalSpace (ℕ → ℕ)) ∧ (¬(Finite (ℕ → ℕ))) ∧ (¬(Countable (ℕ → ℕ))) ∧ (FirstCountableTopology (ℕ → ℕ)) ∧ (SecondCountableTopology (ℕ → ℕ)) ∧ (BaireSpace (ℕ → ℕ)) := ⟨fact1441, fact1440, fact1497, fact1448, fact1446, fact1498, fact1449, fact1456, fact1458, fact1463, fact1462, fact1466, fact1468, fact1461, fact1471, fact1509, fact1474, fact1543, fact1478, fact1481, fact1483, fact1485, fact1488⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1012 : Core.studyRow (ℕ → ℕ) = (fun i ↦ (7503999 : Nat).testBit i.val) :=
  Core.mk_realises 7503999 (dec_true fact1441) (dec_true fact1440) (dec_true fact1497) (dec_true fact1448) (dec_true fact1446) (dec_true fact1498) (dec_true fact1449) (dec_false fact1456) (dec_false fact1458) (dec_false fact1463) (dec_false fact1462) (dec_false fact1466) (dec_false fact1468) (dec_false fact1461) (dec_false fact1471) (dec_true fact1509) (dec_false fact1474) (dec_true fact1543) (dec_false fact1478) (dec_false fact1481) (dec_true fact1483) (dec_true fact1485) (dec_true fact1488)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1012 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7503999 : Nat).testBit i.val) :=
  ⟨(ℕ → ℕ), inferInstance, fact1490, realises1012⟩
-- 11111110000111110100111: cantor-set
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1014 : (TopologyByExample.TDSpace (ℕ → Bool)) ∧ (T1Space (ℕ → Bool)) ∧ (TopologyByExample.KCSpace (ℕ → Bool)) ∧ (T2Space (ℕ → Bool)) ∧ (TopologyByExample.DSpace (ℕ → Bool)) ∧ (TopologyByExample.WellFilteredSpace (ℕ → Bool)) ∧ (TopologyByExample.SoberSpace (ℕ → Bool)) ∧ (¬(AlexandrovDiscrete (ℕ → Bool))) ∧ (¬(TopologyByExample.ScottTopologySpace (ℕ → Bool))) ∧ (¬(TopologyByExample.BSpace (ℕ → Bool))) ∧ (¬(TopologyByExample.CSpace (ℕ → Bool))) ∧ (TopologyByExample.CoreCompactSpace (ℕ → Bool)) ∧ (CompactSpace (ℕ → Bool)) ∧ (LocallyCompactSpace (ℕ → Bool)) ∧ (PrespectralSpace (ℕ → Bool)) ∧ (TopologyByExample.CoherentSpace (ℕ → Bool)) ∧ (¬(TopologicalSpace.NoetherianSpace (ℕ → Bool))) ∧ (ZeroDimensionalSpace (ℕ → Bool)) ∧ (¬(Finite (ℕ → Bool))) ∧ (¬(Countable (ℕ → Bool))) ∧ (FirstCountableTopology (ℕ → Bool)) ∧ (SecondCountableTopology (ℕ → Bool)) ∧ (BaireSpace (ℕ → Bool)) := ⟨Shared00.fact40, Shared00.fact39, Shared00.fact47, Shared00.fact46, Shared00.fact61, Shared00.fact74, Shared00.fact73, Shared00.fact35, Shared00.fact72, Shared00.fact42, Shared00.fact41, Shared00.fact59, Shared00.fact51, Shared00.fact57, Shared00.fact58, Shared00.fact48, Shared00.fact71, Shared00.fact53, Shared00.fact62, Shared00.fact60, Shared00.fact66, Shared00.fact70, Shared00.fact45⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1014 : Core.studyRow (ℕ → Bool) = (fun i ↦ (7534719 : Nat).testBit i.val) :=
  Core.mk_realises 7534719 (dec_true Shared00.fact40) (dec_true Shared00.fact39) (dec_true Shared00.fact47) (dec_true Shared00.fact46) (dec_true Shared00.fact61) (dec_true Shared00.fact74) (dec_true Shared00.fact73) (dec_false Shared00.fact35) (dec_false Shared00.fact72) (dec_false Shared00.fact42) (dec_false Shared00.fact41) (dec_true Shared00.fact59) (dec_true Shared00.fact51) (dec_true Shared00.fact57) (dec_true Shared00.fact58) (dec_true Shared00.fact48) (dec_false Shared00.fact71) (dec_true Shared00.fact53) (dec_false Shared00.fact62) (dec_false Shared00.fact60) (dec_true Shared00.fact66) (dec_true Shared00.fact70) (dec_true Shared00.fact45)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1014 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7534719 : Nat).testBit i.val) :=
  ⟨(ℕ → Bool), inferInstance, Shared00.fact69, realises1014⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
