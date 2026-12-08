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
import TopologyByExample.Theorems.CardinalitySpaceCoverage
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
  propLogic26 _ _ _ Shared02.fact241 Shared01.fact21 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1 : TopologyByExample.TDSpace (sp36) :=
  propLogic37 _ _ fact0 («conditional_rule.open-extension-t-d» (X := (sp51)))
private theorem fact2 : ¬(T1Space (sp36)) :=
  have h7 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h7
  have h8 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h8
  have _h6 : Nonempty (sp51) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-t1» (X := (sp51)))
private theorem fact3 : ¬(TopologyByExample.KCSpace (sp36)) :=
  have h12 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h12
  have h13 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h13
  have _h11 : Nonempty (sp51) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-kc-space» (X := (sp51)))
private theorem fact4 : ¬(T2Space (sp36)) :=
  have h17 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h17
  have h18 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h18
  have _h16 : Nonempty (sp51) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-t2» (X := (sp51)))
private theorem fact5 : TopologyByExample.DSpace (sp51) :=
  propLogic26 _ _ _ Shared02.fact251 Shared01.fact13 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact6 : TopologyByExample.DSpace (sp36) :=
  propLogic37 _ _ fact5 («conditional_rule.open-extension-d-space» (X := (sp51)))
private theorem fact7 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  have _h26 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h27 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic39 _ _ _ _ _ Shared01.fact15 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact8 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic40 _ _ fact7 («conditional_rule.open-extension-well-filtered» (X := (sp51)))
private theorem fact9 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  have _h32 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h33 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic41 _ _ _ Shared01.fact20 («conditional_rule.product-sober» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact10 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic40 _ _ fact9 («conditional_rule.open-extension-sober» (X := (sp51)))
private theorem fact11 : ¬(AlexandrovDiscrete (sp51)) :=
  have _h38 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h39 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic41 _ _ _ Shared01.fact1 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact12 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic40 _ _ fact11 («conditional_rule.open-extension-alexandrov» (X := (sp51)))
private theorem fact13 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  have _h44 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h45 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic39 _ _ _ _ _ Shared01.fact18 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact14 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic40 _ _ fact13 («conditional_rule.open-extension-scott» (X := (sp51)))
private theorem fact15 : ¬(TopologyByExample.BSpace (sp51)) :=
  have _h50 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h51 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic41 _ _ _ Shared01.fact3 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact16 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic40 _ _ fact15 («conditional_rule.open-extension-b-space» (X := (sp51)))
private theorem fact17 : ¬(TopologyByExample.CSpace (sp51)) :=
  have _h56 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h57 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic41 _ _ _ Shared01.fact2 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact18 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic40 _ _ fact17 («conditional_rule.open-extension-c-space» (X := (sp51)))
private theorem fact19 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic26 _ _ _ Shared02.fact248 Shared01.fact10 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact20 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic37 _ _ fact19 («conditional_rule.open-extension-core-compact» (X := (sp51)))
private theorem fact21 : CompactSpace (sp36) :=
  propLogic42 _ («conditional_rule.open-extension-compact» (X := (sp51)))
private theorem fact22 : LocallyCompactSpace (sp51) :=
  propLogic26 _ _ _ Shared02.fact247 Shared01.fact9 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact23 : LocallyCompactSpace (sp36) :=
  propLogic37 _ _ fact22 («conditional_rule.open-extension-locally-compact» (X := (sp51)))
private theorem fact24 : ¬(PrespectralSpace (sp51)) :=
  have _h72 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h73 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic43 _ _ _ Shared02.fact235 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact25 : ¬(PrespectralSpace (sp36)) :=
  propLogic40 _ _ fact24 («conditional_rule.open-extension-compact-open-basis» (X := (sp51)))
private theorem fact26 : ¬(TopologyByExample.CoherentSpace (sp51)) :=
  have _h78 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h79 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic44 _ _ _ _ _ Shared02.fact243 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact27 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  propLogic40 _ _ fact26 («conditional_rule.open-extension-coherent» (X := (sp51)))
private theorem fact28 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  have _h84 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h85 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic43 _ _ _ Shared02.fact255 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact29 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic40 _ _ fact28 («conditional_rule.open-extension-noetherian» (X := (sp51)))
private theorem fact30 : ¬(ZeroDimensionalSpace (sp36)) :=
  have h90 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h90
  have h91 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h91
  have _h89 : Nonempty (sp51) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp51)))
private theorem fact31 : ¬(Finite (sp51)) :=
  have _h95 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h96 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic41 _ _ _ Shared01.fact14 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact32 : ¬(Finite (sp36)) :=
  propLogic40 _ _ fact31 («conditional_rule.open-extension-finite» (X := (sp51)))
private theorem fact33 : ¬(Countable (sp51)) :=
  have _h101 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h102 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic43 _ _ _ Shared02.fact250 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact34 : ¬(Countable (sp36)) :=
  propLogic40 _ _ fact33 («conditional_rule.open-extension-countable» (X := (sp51)))
private theorem fact35 : ¬(FirstCountableTopology (sp51)) :=
  have _h107 : Nonempty TopologyByExample.Telophase := inferInstance
  propLogic45 _ _ Shared01.fact0 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact36 : ¬(FirstCountableTopology (sp36)) :=
  propLogic40 _ _ fact35 («conditional_rule.open-extension-first-countable» (X := (sp51)))
private theorem fact37 : ¬(SecondCountableTopology (sp51)) :=
  have _h112 : Nonempty TopologyByExample.Telophase := inferInstance
  propLogic45 _ _ Shared01.fact19 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact38 : ¬(SecondCountableTopology (sp36)) :=
  propLogic40 _ _ fact37 («conditional_rule.open-extension-second-countable» (X := (sp51)))
private theorem fact39 : ¬(BaireSpace (sp51)) :=
  have _h117 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h118 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic46 _ _ _ _ _ _ _ Shared01.fact4 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact40 : ¬(BaireSpace (sp36)) :=
  propLogic40 _ _ fact39 («conditional_rule.open-extension-baire» (X := (sp51)))
private theorem fact41 : T0Space (sp51) :=
  propLogic26 _ _ _ Shared02.fact258 Shared01.fact22 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact42 : T0Space (sp36) :=
  propLogic37 _ _ fact41 («conditional_rule.open-extension-t0» (X := (sp51)))
private theorem fact43 : T1Space (sp51) :=
  propLogic26 _ _ _ Shared02.fact240 Shared01.fact12 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact44 : ¬(TopologyByExample.KCSpace (sp51)) :=
  have _h128 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h129 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic47 _ _ _ Shared01.fact16 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact45 : ¬(T2Space (sp51)) :=
  have _h132 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h133 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic41 _ _ _ Shared01.fact23 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact46 : CompactSpace (sp51) :=
  propLogic26 _ _ _ Shared02.fact244 Shared01.fact7 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact47 : ¬(ZeroDimensionalSpace (sp51)) :=
  have _h138 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h139 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic41 _ _ _ Shared01.fact25 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact48 : TopologyByExample.TDSpace (sp39) :=
  propLogic1 _ _ _ Shared01.fact21 Shared01.fact61 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact49 : TopologyByExample.TDSpace (sp22) :=
  propLogic37 _ _ fact48 («conditional_rule.open-extension-t-d» (X := (sp39)))
private theorem fact50 : ¬(T1Space (sp22)) :=
  have h147 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h147
  have h148 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h148
  have _h146 : Nonempty (sp39) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-t1» (X := (sp39)))
private theorem fact51 : ¬(TopologyByExample.KCSpace (sp22)) :=
  have h152 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h152
  have h153 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h153
  have _h151 : Nonempty (sp39) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-kc-space» (X := (sp39)))
private theorem fact52 : ¬(T2Space (sp22)) :=
  have h157 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h157
  have h158 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h158
  have _h156 : Nonempty (sp39) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-t2» (X := (sp39)))
private theorem fact53 : TopologyByExample.DSpace (sp39) :=
  propLogic1 _ _ _ Shared01.fact13 Shared01.fact54 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact54 : TopologyByExample.DSpace (sp22) :=
  propLogic37 _ _ fact53 («conditional_rule.open-extension-d-space» (X := (sp39)))
private theorem fact55 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  have _h166 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h167 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic48 _ _ _ _ _ Shared01.fact15 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact56 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic40 _ _ fact55 («conditional_rule.open-extension-well-filtered» (X := (sp39)))
private theorem fact57 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  have _h172 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h173 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic49 _ _ _ Shared01.fact20 («conditional_rule.product-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact58 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic40 _ _ fact57 («conditional_rule.open-extension-sober» (X := (sp39)))
private theorem fact59 : ¬(AlexandrovDiscrete (sp39)) :=
  have _h178 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h179 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic49 _ _ _ Shared01.fact1 («conditional_rule.product-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact60 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic40 _ _ fact59 («conditional_rule.open-extension-alexandrov» (X := (sp39)))
private theorem fact61 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  have _h184 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h185 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic48 _ _ _ _ _ Shared01.fact18 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact62 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic40 _ _ fact61 («conditional_rule.open-extension-scott» (X := (sp39)))
private theorem fact63 : ¬(TopologyByExample.BSpace (sp39)) :=
  have _h190 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h191 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic49 _ _ _ Shared01.fact3 («conditional_rule.product-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact64 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic40 _ _ fact63 («conditional_rule.open-extension-b-space» (X := (sp39)))
private theorem fact65 : ¬(TopologyByExample.CSpace (sp39)) :=
  have _h196 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h197 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic49 _ _ _ Shared01.fact2 («conditional_rule.product-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact66 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic40 _ _ fact65 («conditional_rule.open-extension-c-space» (X := (sp39)))
private theorem fact67 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic1 _ _ _ Shared01.fact10 Shared01.fact52 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact68 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic37 _ _ fact67 («conditional_rule.open-extension-core-compact» (X := (sp39)))
private theorem fact69 : CompactSpace (sp22) :=
  propLogic42 _ («conditional_rule.open-extension-compact» (X := (sp39)))
private theorem fact70 : LocallyCompactSpace (sp39) :=
  propLogic1 _ _ _ Shared01.fact9 Shared01.fact46 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact71 : LocallyCompactSpace (sp22) :=
  propLogic37 _ _ fact70 («conditional_rule.open-extension-locally-compact» (X := (sp39)))
private theorem fact72 : PrespectralSpace (sp39) :=
  propLogic1 _ _ _ Shared01.fact8 Shared01.fact45 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact73 : PrespectralSpace (sp22) :=
  propLogic37 _ _ fact72 («conditional_rule.open-extension-compact-open-basis» (X := (sp39)))
private theorem fact74 : ¬(TopologyByExample.CoherentSpace (sp39)) :=
  have _h216 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h217 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic50 _ _ _ _ _ Shared01.fact50 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact75 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic40 _ _ fact74 («conditional_rule.open-extension-coherent» (X := (sp39)))
private theorem fact76 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  have _h222 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h223 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic51 _ _ _ Shared01.fact59 («conditional_rule.product-noetherian» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact77 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic40 _ _ fact76 («conditional_rule.open-extension-noetherian» (X := (sp39)))
private theorem fact78 : ¬(ZeroDimensionalSpace (sp22)) :=
  have h228 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h228
  have h229 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h229
  have _h227 : Nonempty (sp39) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp39)))
private theorem fact79 : ¬(Finite (sp39)) :=
  have _h233 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h234 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic49 _ _ _ Shared01.fact14 («conditional_rule.product-finite» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact80 : ¬(Finite (sp22)) :=
  propLogic40 _ _ fact79 («conditional_rule.open-extension-finite» (X := (sp39)))
private theorem fact81 : ¬(Countable (sp39)) :=
  have _h239 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h240 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic51 _ _ _ Shared01.fact53 («conditional_rule.product-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact82 : ¬(Countable (sp22)) :=
  propLogic40 _ _ fact81 («conditional_rule.open-extension-countable» (X := (sp39)))
private theorem fact83 : ¬(FirstCountableTopology (sp39)) :=
  have _h245 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic45 _ _ Shared01.fact0 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact84 : ¬(FirstCountableTopology (sp22)) :=
  propLogic40 _ _ fact83 («conditional_rule.open-extension-first-countable» (X := (sp39)))
private theorem fact85 : ¬(SecondCountableTopology (sp39)) :=
  have _h250 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic45 _ _ Shared01.fact19 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact86 : ¬(SecondCountableTopology (sp22)) :=
  propLogic40 _ _ fact85 («conditional_rule.open-extension-second-countable» (X := (sp39)))
private theorem fact87 : ¬(BaireSpace (sp39)) :=
  have _h255 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h256 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic52 _ _ _ _ _ _ _ Shared01.fact4 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact88 : ¬(BaireSpace (sp22)) :=
  propLogic40 _ _ fact87 («conditional_rule.open-extension-baire» (X := (sp39)))
private theorem fact89 : T0Space (sp39) :=
  propLogic1 _ _ _ Shared01.fact22 Shared01.fact62 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact90 : T0Space (sp22) :=
  propLogic37 _ _ fact89 («conditional_rule.open-extension-t0» (X := (sp39)))
private theorem fact91 : T1Space (sp39) :=
  propLogic1 _ _ _ Shared01.fact12 Shared01.fact39 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact92 : ¬(TopologyByExample.KCSpace (sp39)) :=
  have _h266 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h267 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic53 _ _ _ Shared01.fact16 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact93 : ¬(T2Space (sp39)) :=
  have _h270 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h271 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic49 _ _ _ Shared01.fact23 («conditional_rule.product-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact94 : CompactSpace (sp39) :=
  propLogic1 _ _ _ Shared01.fact7 Shared01.fact51 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact95 : ¬(ZeroDimensionalSpace (sp39)) :=
  have _h276 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h277 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic49 _ _ _ Shared01.fact25 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact96 : TopologyByExample.TDSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) :=
  propLogic26 _ _ _ Shared03.fact262 Shared03.fact178 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact97 : TopologyByExample.TDSpace (sp38) :=
  propLogic54 _ _ _ Shared03.fact27 fact96 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact98 : ¬(T1Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  have _h285 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h286 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic41 _ _ _ Shared03.fact179 («conditional_rule.product-t1» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact99 : ¬(T1Space (sp38)) :=
  propLogic41 _ _ _ fact98 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact100 : ¬(TopologyByExample.KCSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  have _h291 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h292 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic47 _ _ _ Shared03.fact172 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact101 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic41 _ _ _ fact100 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact102 : ¬(T2Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  have _h297 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h298 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic41 _ _ _ Shared03.fact180 («conditional_rule.product-t2» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact103 : ¬(T2Space (sp38)) :=
  propLogic41 _ _ _ fact102 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact104 : ¬(TopologyByExample.DSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  have _h303 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h304 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic41 _ _ _ Shared03.fact169 («conditional_rule.product-d-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact105 : ¬(TopologyByExample.DSpace (sp38)) :=
  propLogic41 _ _ _ fact104 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact106 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  have _h309 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h310 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic39 _ _ _ _ _ Shared03.fact176 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact107 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic41 _ _ _ fact106 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact108 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  have _h315 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h316 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic41 _ _ _ Shared03.fact177 («conditional_rule.product-sober» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact109 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic41 _ _ _ fact108 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact110 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic43 _ _ _ Shared03.fact2 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact111 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic43 _ _ _ Shared03.fact28 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact112 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic43 _ _ _ Shared03.fact6 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact113 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic43 _ _ _ Shared03.fact5 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact114 : ¬(TopologyByExample.CoreCompactSpace (sp38)) :=
  propLogic43 _ _ _ Shared03.fact22 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact115 : ¬(CompactSpace (sp38)) :=
  propLogic43 _ _ _ Shared03.fact18 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact116 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic43 _ _ _ Shared03.fact19 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact117 : ¬(PrespectralSpace (sp38)) :=
  propLogic43 _ _ _ Shared03.fact20 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact118 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  have _h337 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h338 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic44 _ _ _ _ _ Shared03.fact267 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact119 : ¬(TopologyByExample.CoherentSpace (sp38)) :=
  propLogic41 _ _ _ fact118 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact120 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic43 _ _ _ Shared03.fact26 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact121 : ¬(ZeroDimensionalSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  have _h345 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h346 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic41 _ _ _ Shared03.fact182 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact122 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic41 _ _ _ fact121 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact123 : ¬(Finite (sp38)) :=
  propLogic43 _ _ _ Shared03.fact25 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact124 : Countable ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) :=
  propLogic26 _ _ _ Shared03.fact273 Shared03.fact168 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact125 : Countable (sp38) :=
  propLogic54 _ _ _ Shared03.fact3 fact124 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact126 : ¬(FirstCountableTopology (sp38)) :=
  propLogic43 _ _ _ Shared03.fact1 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact127 : ¬(SecondCountableTopology (sp38)) :=
  propLogic43 _ _ _ Shared03.fact4 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact128 : ¬(BaireSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  have _h361 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h362 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic46 _ _ _ _ _ _ _ Shared03.fact160 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact129 : ¬(BaireSpace (sp38)) :=
  propLogic41 _ _ _ fact128 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact130 : T0Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) :=
  propLogic26 _ _ _ Shared03.fact280 Shared03.fact175 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact131 : T0Space (sp38) :=
  propLogic54 _ _ _ Shared03.fact10 fact130 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact132 : TopologyByExample.TDSpace (sp48) :=
  propLogic26 _ _ _ Shared02.fact230 Shared01.fact21 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact133 : TopologyByExample.TDSpace (sp41) :=
  propLogic55 _ _ _ Shared00.fact227 fact132 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp48)))
private theorem fact134 : ¬(T1Space (sp48)) :=
  have _h375 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h376 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic43 _ _ _ Shared02.fact231 («conditional_rule.product-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact135 : ¬(T1Space (sp41)) :=
  propLogic56 _ _ _ fact134 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp48)))
private theorem fact136 : ¬(TopologyByExample.KCSpace (sp48)) :=
  have _h381 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h382 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic47 _ _ _ Shared01.fact16 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact137 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic56 _ _ _ fact136 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp48)))
private theorem fact138 : ¬(T2Space (sp48)) :=
  have _h387 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h388 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic41 _ _ _ Shared01.fact23 («conditional_rule.product-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact139 : ¬(T2Space (sp41)) :=
  propLogic56 _ _ _ fact138 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp48)))
private theorem fact140 : TopologyByExample.DSpace (sp48) :=
  propLogic26 _ _ _ Shared02.fact217 Shared01.fact13 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact141 : TopologyByExample.DSpace (sp41) :=
  propLogic55 _ _ _ Shared00.fact223 fact140 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp48)))
private theorem fact142 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  have _h397 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h398 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic39 _ _ _ _ _ Shared01.fact15 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact143 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic56 _ _ _ fact142 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp48)))
private theorem fact144 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  have _h403 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h404 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic41 _ _ _ Shared01.fact20 («conditional_rule.product-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact145 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic56 _ _ _ fact144 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp48)))
private theorem fact146 : ¬(AlexandrovDiscrete (sp48)) :=
  have _h409 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h410 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic41 _ _ _ Shared01.fact1 («conditional_rule.product-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact147 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic56 _ _ _ fact146 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp48)))
private theorem fact148 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  have _h415 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h416 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic39 _ _ _ _ _ Shared01.fact18 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact149 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic56 _ _ _ fact148 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp48)))
private theorem fact150 : ¬(TopologyByExample.BSpace (sp48)) :=
  have _h421 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h422 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic41 _ _ _ Shared01.fact3 («conditional_rule.product-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact151 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic56 _ _ _ fact150 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp48)))
private theorem fact152 : ¬(TopologyByExample.CSpace (sp48)) :=
  have _h427 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h428 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic41 _ _ _ Shared01.fact2 («conditional_rule.product-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact153 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic56 _ _ _ fact152 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp48)))
private theorem fact154 : ¬(TopologyByExample.CoreCompactSpace (sp41)) :=
  propLogic57 _ _ _ Shared00.fact222 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp48)))
private theorem fact155 : ¬(CompactSpace (sp41)) :=
  propLogic57 _ _ _ Shared00.fact214 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp48)))
private theorem fact156 : ¬(LocallyCompactSpace (sp41)) :=
  propLogic57 _ _ _ Shared00.fact201 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp48)))
private theorem fact157 : ¬(PrespectralSpace (sp41)) :=
  propLogic57 _ _ _ Shared00.fact215 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp48)))
private theorem fact158 : ¬(TopologyByExample.CoherentSpace (sp48)) :=
  have _h441 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h442 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic44 _ _ _ _ _ Shared02.fact210 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact159 : ¬(TopologyByExample.CoherentSpace (sp41)) :=
  propLogic56 _ _ _ fact158 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp48)))
private theorem fact160 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  have _h447 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h448 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic43 _ _ _ Shared02.fact223 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact161 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic56 _ _ _ fact160 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp48)))
private theorem fact162 : ¬(ZeroDimensionalSpace (sp48)) :=
  have _h453 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h454 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic41 _ _ _ Shared01.fact25 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact163 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic56 _ _ _ fact162 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp48)))
private theorem fact164 : ¬(Finite (sp48)) :=
  have _h459 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h460 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic41 _ _ _ Shared01.fact14 («conditional_rule.product-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact165 : ¬(Finite (sp41)) :=
  propLogic56 _ _ _ fact164 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp48)))
private theorem fact166 : Countable (sp48) :=
  propLogic26 _ _ _ Shared02.fact216 Shared01.fact11 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact167 : Countable (sp41) :=
  propLogic55 _ _ _ Shared00.fact205 fact166 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp48)))
private theorem fact168 : ¬(FirstCountableTopology (sp48)) :=
  have _h469 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  propLogic45 _ _ Shared01.fact0 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact169 : ¬(FirstCountableTopology (sp41)) :=
  propLogic56 _ _ _ fact168 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp48)))
private theorem fact170 : ¬(SecondCountableTopology (sp48)) :=
  have _h474 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  propLogic45 _ _ Shared01.fact19 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact171 : ¬(SecondCountableTopology (sp41)) :=
  propLogic56 _ _ _ fact170 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp48)))
private theorem fact172 : ¬(BaireSpace (sp48)) :=
  have _h479 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h480 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic46 _ _ _ _ _ _ _ Shared01.fact4 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact173 : ¬(BaireSpace (sp41)) :=
  propLogic56 _ _ _ fact172 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp48)))
private theorem fact174 : T0Space (sp48) :=
  propLogic26 _ _ _ Shared02.fact229 Shared01.fact22 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact175 : T0Space (sp41) :=
  propLogic55 _ _ _ Shared00.fact230 fact174 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp48)))
private theorem fact176 : ¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  have _h489 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h490 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic41 _ _ _ Shared01.fact193 («conditional_rule.product-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact177 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic51 _ _ _ fact176 («conditional_rule.sum-t-d» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact178 : ¬(T1Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  have _h495 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h496 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic41 _ _ _ Shared01.fact213 («conditional_rule.product-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact179 : ¬(T1Space (sp34)) :=
  propLogic51 _ _ _ fact178 («conditional_rule.sum-t1» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact180 : ¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  have _h501 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h502 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic47 _ _ _ Shared01.fact211 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact181 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic51 _ _ _ fact180 («conditional_rule.sum-kc-space» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact182 : ¬(T2Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  have _h507 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h508 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic41 _ _ _ Shared01.fact214 («conditional_rule.product-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact183 : ¬(T2Space (sp34)) :=
  propLogic51 _ _ _ fact182 («conditional_rule.sum-t2» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact184 : TopologyByExample.DSpace (sp64) :=
  propLogic1 _ _ _ Shared03.fact24 Shared00.fact223 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact185 : TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic26 _ _ _ Shared02.fact217 Shared01.fact198 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact186 : TopologyByExample.DSpace (sp34) :=
  propLogic58 _ _ _ fact184 fact185 («conditional_rule.sum-d-space» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact187 : TopologyByExample.SoberSpace (sp64) :=
  propLogic1 _ _ _ Shared03.fact21 Shared00.fact221 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact188 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic0 _ _ fact187 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp64)))
private theorem fact189 : TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic26 _ _ _ Shared02.fact228 Shared01.fact199 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact190 : TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic0 _ _ fact189 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact191 : TopologyByExample.WellFilteredSpace (sp34) :=
  propLogic58 _ _ _ fact188 fact190 («conditional_rule.sum-well-filtered» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact192 : TopologyByExample.SoberSpace (sp34) :=
  propLogic58 _ _ _ fact187 fact189 («conditional_rule.sum-sober» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact193 : ¬(AlexandrovDiscrete (sp64)) :=
  have _h531 : Nonempty TopologyByExample.ArensSpace := inferInstance
  have _h532 : Nonempty ℚ := inferInstance
  propLogic49 _ _ _ Shared03.fact2 («conditional_rule.product-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact194 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic49 _ _ _ fact193 («conditional_rule.sum-alexandrov» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact195 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  have _h537 : Nonempty TopologyByExample.ArensSpace := inferInstance
  have _h538 : Nonempty ℚ := inferInstance
  propLogic48 _ _ _ _ _ Shared03.fact28 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact196 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic49 _ _ _ fact195 («conditional_rule.sum-scott» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact197 : ¬(TopologyByExample.BSpace (sp64)) :=
  have _h543 : Nonempty TopologyByExample.ArensSpace := inferInstance
  have _h544 : Nonempty ℚ := inferInstance
  propLogic49 _ _ _ Shared03.fact6 («conditional_rule.product-b-space» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact198 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic49 _ _ _ fact197 («conditional_rule.sum-b-space» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact199 : ¬(TopologyByExample.CSpace (sp64)) :=
  have _h549 : Nonempty TopologyByExample.ArensSpace := inferInstance
  have _h550 : Nonempty ℚ := inferInstance
  propLogic49 _ _ _ Shared03.fact5 («conditional_rule.product-c-space» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact200 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic49 _ _ _ fact199 («conditional_rule.sum-c-space» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact201 : ¬(TopologyByExample.CoreCompactSpace (sp64)) :=
  have _h555 : Nonempty TopologyByExample.ArensSpace := inferInstance
  have _h556 : Nonempty ℚ := inferInstance
  propLogic49 _ _ _ Shared03.fact22 («conditional_rule.product-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact202 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic49 _ _ _ fact201 («conditional_rule.sum-core-compact» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact203 : ¬(CompactSpace (sp64)) :=
  have _h561 : Nonempty TopologyByExample.ArensSpace := inferInstance
  have _h562 : Nonempty ℚ := inferInstance
  propLogic49 _ _ _ Shared03.fact18 («conditional_rule.product-compact» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact204 : ¬(CompactSpace (sp34)) :=
  propLogic49 _ _ _ fact203 («conditional_rule.sum-compact» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact205 : ¬(LocallyCompactSpace (sp64)) :=
  have _h567 : Nonempty TopologyByExample.ArensSpace := inferInstance
  have _h568 : Nonempty ℚ := inferInstance
  propLogic53 _ _ _ Shared03.fact19 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact206 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic49 _ _ _ fact205 («conditional_rule.sum-locally-compact» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact207 : ¬(PrespectralSpace (sp64)) :=
  have _h573 : Nonempty TopologyByExample.ArensSpace := inferInstance
  have _h574 : Nonempty ℚ := inferInstance
  propLogic49 _ _ _ Shared03.fact20 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact208 : ¬(PrespectralSpace (sp34)) :=
  propLogic49 _ _ _ fact207 («conditional_rule.sum-compact-open-basis» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact209 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  have _h579 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h580 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic44 _ _ _ _ _ Shared02.fact210 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact210 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic51 _ _ _ fact209 («conditional_rule.sum-coherent» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact211 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  have _h585 : Nonempty TopologyByExample.ArensSpace := inferInstance
  have _h586 : Nonempty ℚ := inferInstance
  propLogic49 _ _ _ Shared03.fact26 («conditional_rule.product-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact212 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic49 _ _ _ fact211 («conditional_rule.sum-noetherian» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact213 : ¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  have _h591 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h592 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic41 _ _ _ Shared01.fact216 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact214 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic51 _ _ _ fact213 («conditional_rule.sum-zero-dimensional» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact215 : ¬(Finite (sp64)) :=
  have _h597 : Nonempty TopologyByExample.ArensSpace := inferInstance
  have _h598 : Nonempty ℚ := inferInstance
  propLogic49 _ _ _ Shared03.fact25 («conditional_rule.product-finite» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact216 : ¬(Finite (sp34)) :=
  propLogic49 _ _ _ fact215 («conditional_rule.sum-finite» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact217 : Countable (sp64) :=
  propLogic1 _ _ _ Shared03.fact3 Shared00.fact205 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact218 : Countable ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic26 _ _ _ Shared02.fact216 Shared01.fact207 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact219 : Countable (sp34) :=
  propLogic58 _ _ _ fact217 fact218 («conditional_rule.sum-countable» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact220 : ¬(FirstCountableTopology (sp64)) :=
  have _h609 : Nonempty ℚ := inferInstance
  propLogic45 _ _ Shared03.fact1 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact221 : ¬(FirstCountableTopology (sp34)) :=
  propLogic49 _ _ _ fact220 («conditional_rule.sum-first-countable» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact222 : ¬(SecondCountableTopology (sp64)) :=
  have _h614 : Nonempty ℚ := inferInstance
  propLogic45 _ _ Shared03.fact4 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact223 : ¬(SecondCountableTopology (sp34)) :=
  propLogic49 _ _ _ fact222 («conditional_rule.sum-second-countable» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact224 : ¬(BaireSpace (sp64)) :=
  have _h619 : Nonempty TopologyByExample.ArensSpace := inferInstance
  have _h620 : Nonempty ℚ := inferInstance
  propLogic59 _ _ _ _ _ _ _ Shared00.fact211 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact225 : ¬(BaireSpace (sp34)) :=
  propLogic49 _ _ _ fact224 («conditional_rule.sum-baire» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact226 : T0Space (sp64) :=
  propLogic1 _ _ _ Shared03.fact10 Shared00.fact230 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact227 : T0Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic26 _ _ _ Shared02.fact229 Shared01.fact192 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact228 : T0Space (sp34) :=
  propLogic58 _ _ _ fact226 fact227 («conditional_rule.sum-t0» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact229 : TopologyByExample.TDSpace (sp50) :=
  propLogic1 _ _ _ Shared03.fact27 Shared03.fact200 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact230 : TopologyByExample.TDSpace (sp43) :=
  propLogic55 _ _ _ Shared00.fact227 fact229 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp50)))
private theorem fact231 : ¬(T1Space (sp50)) :=
  have _h635 : Nonempty TopologyByExample.ArensSpace := inferInstance
  have _h636 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic51 _ _ _ Shared03.fact201 («conditional_rule.product-t1» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact232 : ¬(T1Space (sp43)) :=
  propLogic56 _ _ _ fact231 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp50)))
private theorem fact233 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have _h641 : Nonempty TopologyByExample.ArensSpace := inferInstance
  have _h642 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic60 _ _ _ Shared03.fact195 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact234 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic56 _ _ _ fact233 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp50)))
private theorem fact235 : ¬(T2Space (sp50)) :=
  have _h647 : Nonempty TopologyByExample.ArensSpace := inferInstance
  have _h648 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic51 _ _ _ Shared03.fact202 («conditional_rule.product-t2» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact236 : ¬(T2Space (sp43)) :=
  propLogic56 _ _ _ fact235 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp50)))
private theorem fact237 : TopologyByExample.DSpace (sp50) :=
  propLogic1 _ _ _ Shared03.fact24 Shared03.fact192 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact238 : TopologyByExample.DSpace (sp43) :=
  propLogic55 _ _ _ Shared00.fact223 fact237 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp50)))
private theorem fact239 : TopologyByExample.SoberSpace (sp50) :=
  propLogic1 _ _ _ Shared03.fact21 Shared03.fact198 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact240 : TopologyByExample.WellFilteredSpace (sp50) :=
  propLogic0 _ _ fact239 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp50)))
private theorem fact241 : TopologyByExample.WellFilteredSpace (sp43) :=
  propLogic55 _ _ _ Shared00.fact231 fact240 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp50)))
private theorem fact242 : TopologyByExample.SoberSpace (sp43) :=
  propLogic55 _ _ _ Shared00.fact221 fact239 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp50)))
private theorem fact243 : ¬(AlexandrovDiscrete (sp50)) :=
  have _h665 : Nonempty TopologyByExample.ArensSpace := inferInstance
  have _h666 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic49 _ _ _ Shared03.fact2 («conditional_rule.product-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact244 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic56 _ _ _ fact243 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp50)))
private theorem fact245 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  have _h671 : Nonempty TopologyByExample.ArensSpace := inferInstance
  have _h672 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic48 _ _ _ _ _ Shared03.fact28 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact246 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic56 _ _ _ fact245 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp50)))
private theorem fact247 : ¬(TopologyByExample.BSpace (sp50)) :=
  have _h677 : Nonempty TopologyByExample.ArensSpace := inferInstance
  have _h678 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic49 _ _ _ Shared03.fact6 («conditional_rule.product-b-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact248 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic56 _ _ _ fact247 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp50)))
private theorem fact249 : ¬(TopologyByExample.CSpace (sp50)) :=
  have _h683 : Nonempty TopologyByExample.ArensSpace := inferInstance
  have _h684 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic49 _ _ _ Shared03.fact5 («conditional_rule.product-c-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact250 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic56 _ _ _ fact249 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp50)))
private theorem fact251 : ¬(TopologyByExample.CoreCompactSpace (sp50)) :=
  have _h689 : Nonempty TopologyByExample.ArensSpace := inferInstance
  have _h690 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic49 _ _ _ Shared03.fact22 («conditional_rule.product-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact252 : ¬(TopologyByExample.CoreCompactSpace (sp43)) :=
  propLogic56 _ _ _ fact251 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp50)))
private theorem fact253 : ¬(CompactSpace (sp50)) :=
  have _h695 : Nonempty TopologyByExample.ArensSpace := inferInstance
  have _h696 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic49 _ _ _ Shared03.fact18 («conditional_rule.product-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact254 : ¬(CompactSpace (sp43)) :=
  propLogic56 _ _ _ fact253 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp50)))
private theorem fact255 : ¬(LocallyCompactSpace (sp50)) :=
  have _h701 : Nonempty TopologyByExample.ArensSpace := inferInstance
  have _h702 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic53 _ _ _ Shared03.fact19 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact256 : ¬(LocallyCompactSpace (sp43)) :=
  propLogic56 _ _ _ fact255 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp50)))
private theorem fact257 : ¬(PrespectralSpace (sp50)) :=
  have _h707 : Nonempty TopologyByExample.ArensSpace := inferInstance
  have _h708 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic49 _ _ _ Shared03.fact20 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact258 : ¬(PrespectralSpace (sp43)) :=
  propLogic56 _ _ _ fact257 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp50)))
private theorem fact259 : ¬(TopologyByExample.CoherentSpace (sp50)) :=
  have _h713 : Nonempty TopologyByExample.ArensSpace := inferInstance
  have _h714 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic50 _ _ _ _ _ Shared03.fact186 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact260 : ¬(TopologyByExample.CoherentSpace (sp43)) :=
  propLogic56 _ _ _ fact259 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp50)))
private theorem fact261 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  have _h719 : Nonempty TopologyByExample.ArensSpace := inferInstance
  have _h720 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic49 _ _ _ Shared03.fact26 («conditional_rule.product-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact262 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic56 _ _ _ fact261 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp50)))
private theorem fact263 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h725 : Nonempty TopologyByExample.ArensSpace := inferInstance
  have _h726 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic51 _ _ _ Shared03.fact205 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact264 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic56 _ _ _ fact263 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp50)))
private theorem fact265 : ¬(Finite (sp50)) :=
  have _h731 : Nonempty TopologyByExample.ArensSpace := inferInstance
  have _h732 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic49 _ _ _ Shared03.fact25 («conditional_rule.product-finite» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact266 : ¬(Finite (sp43)) :=
  propLogic56 _ _ _ fact265 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp50)))
private theorem fact267 : Countable (sp50) :=
  propLogic1 _ _ _ Shared03.fact3 Shared03.fact191 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact268 : Countable (sp43) :=
  propLogic55 _ _ _ Shared00.fact205 fact267 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp50)))
private theorem fact269 : ¬(FirstCountableTopology (sp50)) :=
  have _h741 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic45 _ _ Shared03.fact1 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact270 : ¬(FirstCountableTopology (sp43)) :=
  propLogic56 _ _ _ fact269 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp50)))
private theorem fact271 : ¬(SecondCountableTopology (sp50)) :=
  have _h746 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic45 _ _ Shared03.fact4 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact272 : ¬(SecondCountableTopology (sp43)) :=
  propLogic56 _ _ _ fact271 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp50)))
private theorem fact273 : ¬(BaireSpace (sp43)) :=
  propLogic57 _ _ _ Shared00.fact211 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp50)))
private theorem fact274 : T0Space (sp50) :=
  propLogic1 _ _ _ Shared03.fact10 Shared03.fact199 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact275 : T0Space (sp43) :=
  propLogic55 _ _ _ Shared00.fact230 fact274 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp50)))
private theorem fact276 : TopologyByExample.TDSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)) :=
  propLogic1 _ _ _ Shared03.fact262 Shared00.fact227 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact277 : TopologyByExample.TDSpace (sp53) :=
  propLogic54 _ _ _ Shared03.fact27 fact276 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact278 : T1Space ((TopologyByExample.TwoLimitSequence) × (ℚ)) :=
  propLogic1 _ _ _ Shared03.fact258 Shared00.fact208 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact279 : T1Space (sp53) :=
  propLogic54 _ _ _ Shared03.fact23 fact278 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact280 : ¬(TopologyByExample.KCSpace ((TopologyByExample.TwoLimitSequence) × (ℚ))) :=
  have _h765 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h766 : Nonempty ℚ := inferInstance
  propLogic53 _ _ _ Shared03.fact276 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact281 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic41 _ _ _ fact280 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact282 : ¬(T2Space ((TopologyByExample.TwoLimitSequence) × (ℚ))) :=
  have _h771 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h772 : Nonempty ℚ := inferInstance
  propLogic49 _ _ _ Shared03.fact281 («conditional_rule.product-t2» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact283 : ¬(T2Space (sp53)) :=
  propLogic41 _ _ _ fact282 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact284 : TopologyByExample.DSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)) :=
  propLogic1 _ _ _ Shared03.fact274 Shared00.fact223 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact285 : TopologyByExample.DSpace (sp53) :=
  propLogic54 _ _ _ Shared03.fact24 fact284 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact286 : TopologyByExample.SoberSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)) :=
  propLogic1 _ _ _ Shared03.fact279 Shared00.fact221 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact287 : TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)) :=
  propLogic0 _ _ fact286 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact288 : TopologyByExample.WellFilteredSpace (sp53) :=
  propLogic54 _ _ _ Shared03.fact29 fact287 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact289 : TopologyByExample.SoberSpace (sp53) :=
  propLogic54 _ _ _ Shared03.fact21 fact286 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact290 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic43 _ _ _ Shared03.fact2 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact291 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic43 _ _ _ Shared03.fact28 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact292 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic43 _ _ _ Shared03.fact6 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact293 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic43 _ _ _ Shared03.fact5 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact294 : ¬(TopologyByExample.CoreCompactSpace (sp53)) :=
  propLogic43 _ _ _ Shared03.fact22 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact295 : ¬(CompactSpace (sp53)) :=
  propLogic43 _ _ _ Shared03.fact18 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact296 : ¬(LocallyCompactSpace (sp53)) :=
  propLogic43 _ _ _ Shared03.fact19 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact297 : ¬(PrespectralSpace (sp53)) :=
  propLogic43 _ _ _ Shared03.fact20 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact298 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoLimitSequence) × (ℚ))) :=
  have _h805 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h806 : Nonempty ℚ := inferInstance
  propLogic61 _ _ _ _ _ Shared03.fact267 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact299 : ¬(TopologyByExample.CoherentSpace (sp53)) :=
  propLogic41 _ _ _ fact298 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact300 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic43 _ _ _ Shared03.fact26 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact301 : ¬(ZeroDimensionalSpace ((TopologyByExample.TwoLimitSequence) × (ℚ))) :=
  have _h813 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h814 : Nonempty ℚ := inferInstance
  propLogic49 _ _ _ Shared03.fact284 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact302 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic41 _ _ _ fact301 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact303 : ¬(Finite (sp53)) :=
  propLogic43 _ _ _ Shared03.fact25 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact304 : Countable ((TopologyByExample.TwoLimitSequence) × (ℚ)) :=
  propLogic1 _ _ _ Shared03.fact273 Shared00.fact205 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact305 : Countable (sp53) :=
  propLogic54 _ _ _ Shared03.fact3 fact304 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact306 : ¬(FirstCountableTopology (sp53)) :=
  propLogic43 _ _ _ Shared03.fact1 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact307 : ¬(SecondCountableTopology (sp53)) :=
  propLogic43 _ _ _ Shared03.fact4 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact308 : ¬(BaireSpace ((TopologyByExample.TwoLimitSequence) × (ℚ))) :=
  have _h829 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h830 : Nonempty ℚ := inferInstance
  propLogic59 _ _ _ _ _ _ _ Shared00.fact211 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact309 : ¬(BaireSpace (sp53)) :=
  propLogic41 _ _ _ fact308 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact310 : T0Space ((TopologyByExample.TwoLimitSequence) × (ℚ)) :=
  propLogic1 _ _ _ Shared03.fact280 Shared00.fact230 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact311 : T0Space (sp53) :=
  propLogic54 _ _ _ Shared03.fact10 fact310 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact312 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic57 _ _ _ Shared01.fact193 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact313 : ¬(T1Space (sp1)) :=
  propLogic57 _ _ _ Shared01.fact213 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact314 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic57 _ _ _ Shared01.fact211 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact315 : ¬(T2Space (sp1)) :=
  propLogic57 _ _ _ Shared01.fact214 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact316 : ¬(TopologyByExample.DSpace (sp46)) :=
  have _h848 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h849 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic51 _ _ _ Shared03.fact169 («conditional_rule.product-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact317 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic41 _ _ _ fact316 («conditional_rule.sum-d-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact318 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic56 _ _ _ fact317 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact319 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  have _h856 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h857 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic48 _ _ _ _ _ Shared01.fact15 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact320 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic41 _ _ _ fact319 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact321 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic56 _ _ _ fact320 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact322 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  have _h864 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h865 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic49 _ _ _ Shared01.fact20 («conditional_rule.product-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact323 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic41 _ _ _ fact322 («conditional_rule.sum-sober» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact324 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic56 _ _ _ fact323 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact325 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic57 _ _ _ Shared01.fact194 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact326 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  have _h874 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h875 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic48 _ _ _ _ _ Shared01.fact18 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact327 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic41 _ _ _ fact326 («conditional_rule.sum-scott» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact328 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic56 _ _ _ fact327 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact329 : ¬(TopologyByExample.BSpace (sp46)) :=
  have _h882 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h883 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic49 _ _ _ Shared01.fact3 («conditional_rule.product-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact330 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic41 _ _ _ fact329 («conditional_rule.sum-b-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact331 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic56 _ _ _ fact330 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact332 : ¬(TopologyByExample.CSpace (sp46)) :=
  have _h890 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h891 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic49 _ _ _ Shared01.fact2 («conditional_rule.product-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact333 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic41 _ _ _ fact332 («conditional_rule.sum-c-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact334 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic56 _ _ _ fact333 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact335 : TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic1 _ _ _ Shared03.fact98 Shared03.fact190 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact336 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic1 _ _ _ Shared01.fact10 Shared03.fact167 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact337 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic54 _ _ _ fact335 fact336 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact338 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic55 _ _ _ Shared01.fact206 fact337 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact339 : ¬(CompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h906 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  have _h907 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic49 _ _ _ Shared03.fact94 («conditional_rule.product-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact340 : ¬(CompactSpace (sp8)) :=
  propLogic43 _ _ _ fact339 («conditional_rule.sum-compact» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact341 : ¬(CompactSpace (sp1)) :=
  propLogic56 _ _ _ fact340 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact342 : LocallyCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic1 _ _ _ Shared03.fact97 Shared03.fact189 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact343 : LocallyCompactSpace (sp46) :=
  propLogic1 _ _ _ Shared01.fact9 Shared03.fact166 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact344 : LocallyCompactSpace (sp8) :=
  propLogic54 _ _ _ fact342 fact343 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact345 : LocallyCompactSpace (sp1) :=
  propLogic55 _ _ _ Shared01.fact197 fact344 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact346 : PrespectralSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic1 _ _ _ Shared03.fact95 Shared03.fact188 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact347 : PrespectralSpace (sp46) :=
  propLogic1 _ _ _ Shared01.fact8 Shared03.fact165 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact348 : PrespectralSpace (sp8) :=
  propLogic54 _ _ _ fact346 fact347 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact349 : PrespectralSpace (sp1) :=
  propLogic55 _ _ _ Shared01.fact205 fact348 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact350 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h930 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  have _h931 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic50 _ _ _ _ _ Shared03.fact186 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact351 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic43 _ _ _ fact350 («conditional_rule.sum-coherent» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact352 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic56 _ _ _ fact351 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact353 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h938 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  have _h939 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic49 _ _ _ Shared03.fact107 («conditional_rule.product-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact354 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic43 _ _ _ fact353 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact355 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic56 _ _ _ fact354 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact356 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic57 _ _ _ Shared01.fact216 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact357 : ¬(Finite (sp1)) :=
  propLogic57 _ _ _ Shared01.fact208 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact358 : Countable ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic1 _ _ _ Shared03.fact99 Shared03.fact191 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact359 : Countable (sp46) :=
  propLogic1 _ _ _ Shared01.fact11 Shared03.fact168 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact360 : Countable (sp8) :=
  propLogic54 _ _ _ fact358 fact359 («conditional_rule.sum-countable» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact361 : Countable (sp1) :=
  propLogic55 _ _ _ Shared01.fact207 fact360 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact362 : ¬(FirstCountableTopology (sp46)) :=
  have _h958 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic45 _ _ Shared01.fact0 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact363 : ¬(FirstCountableTopology (sp8)) :=
  propLogic41 _ _ _ fact362 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact364 : ¬(FirstCountableTopology (sp1)) :=
  propLogic56 _ _ _ fact363 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact365 : ¬(SecondCountableTopology (sp46)) :=
  have _h965 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic45 _ _ Shared01.fact19 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact366 : ¬(SecondCountableTopology (sp8)) :=
  propLogic41 _ _ _ fact365 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact367 : ¬(SecondCountableTopology (sp1)) :=
  propLogic56 _ _ _ fact366 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact368 : ¬(BaireSpace (sp46)) :=
  have _h972 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h973 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic52 _ _ _ _ _ _ _ Shared01.fact4 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact369 : ¬(BaireSpace (sp8)) :=
  propLogic41 _ _ _ fact368 («conditional_rule.sum-baire» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact370 : ¬(BaireSpace (sp1)) :=
  propLogic56 _ _ _ fact369 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact371 : T0Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic1 _ _ _ Shared03.fact115 Shared03.fact199 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact372 : T0Space (sp46) :=
  propLogic1 _ _ _ Shared01.fact22 Shared03.fact175 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact373 : T0Space (sp8) :=
  propLogic54 _ _ _ fact371 fact372 («conditional_rule.sum-t0» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact374 : T0Space (sp1) :=
  propLogic55 _ _ _ Shared01.fact192 fact373 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact375 : TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic1 _ _ _ Shared03.fact116 Shared03.fact200 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact376 : TopologyByExample.TDSpace (sp46) :=
  propLogic1 _ _ _ Shared01.fact21 Shared03.fact178 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact377 : TopologyByExample.TDSpace (sp8) :=
  propLogic54 _ _ _ fact375 fact376 («conditional_rule.sum-t-d» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact378 : ¬(T1Space (sp46)) :=
  have _h993 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h994 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic51 _ _ _ Shared03.fact179 («conditional_rule.product-t1» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact379 : ¬(T1Space (sp8)) :=
  propLogic41 _ _ _ fact378 («conditional_rule.sum-t1» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact380 : ¬(TopologyByExample.KCSpace (sp46)) :=
  have _h999 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h1000 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic53 _ _ _ Shared01.fact16 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact381 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic41 _ _ _ fact380 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact382 : ¬(T2Space (sp46)) :=
  have _h1005 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h1006 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic49 _ _ _ Shared01.fact23 («conditional_rule.product-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact383 : ¬(T2Space (sp8)) :=
  propLogic41 _ _ _ fact382 («conditional_rule.sum-t2» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact384 : ¬(AlexandrovDiscrete (sp46)) :=
  have _h1011 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h1012 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic49 _ _ _ Shared01.fact1 («conditional_rule.product-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact385 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic41 _ _ _ fact384 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact386 : ¬(ZeroDimensionalSpace (sp46)) :=
  have _h1017 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h1018 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic49 _ _ _ Shared01.fact25 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact387 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic41 _ _ _ fact386 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact388 : ¬(Finite (sp46)) :=
  have _h1023 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h1024 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic49 _ _ _ Shared01.fact14 («conditional_rule.product-finite» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact389 : ¬(Finite (sp8)) :=
  propLogic41 _ _ _ fact388 («conditional_rule.sum-finite» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact390 : ¬(TopologyByExample.TDSpace (sp45)) :=
  have _h1029 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h1030 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic51 _ _ _ Shared01.fact193 («conditional_rule.product-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact391 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic41 _ _ _ fact390 («conditional_rule.sum-t-d» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact392 : ¬(T1Space (sp45)) :=
  have _h1035 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h1036 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic51 _ _ _ Shared01.fact213 («conditional_rule.product-t1» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact393 : ¬(T1Space (sp7)) :=
  propLogic41 _ _ _ fact392 («conditional_rule.sum-t1» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact394 : ¬(TopologyByExample.KCSpace (sp45)) :=
  have _h1041 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h1042 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic53 _ _ _ Shared01.fact16 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact395 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic41 _ _ _ fact394 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact396 : ¬(T2Space (sp45)) :=
  have _h1047 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h1048 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic49 _ _ _ Shared01.fact23 («conditional_rule.product-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact397 : ¬(T2Space (sp7)) :=
  propLogic41 _ _ _ fact396 («conditional_rule.sum-t2» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact398 : TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic1 _ _ _ Shared03.fact100 Shared03.fact192 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact399 : TopologyByExample.DSpace (sp45) :=
  propLogic1 _ _ _ Shared01.fact13 Shared01.fact198 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact400 : TopologyByExample.DSpace (sp7) :=
  propLogic54 _ _ _ fact398 fact399 («conditional_rule.sum-d-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact401 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  have _h1059 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h1060 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic48 _ _ _ _ _ Shared01.fact15 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact402 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic41 _ _ _ fact401 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact403 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  have _h1065 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h1066 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic49 _ _ _ Shared01.fact20 («conditional_rule.product-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact404 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic41 _ _ _ fact403 («conditional_rule.sum-sober» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact405 : ¬(AlexandrovDiscrete (sp45)) :=
  have _h1071 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h1072 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic49 _ _ _ Shared01.fact1 («conditional_rule.product-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact406 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic41 _ _ _ fact405 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact407 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  have _h1077 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h1078 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic48 _ _ _ _ _ Shared01.fact18 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact408 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic41 _ _ _ fact407 («conditional_rule.sum-scott» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact409 : ¬(TopologyByExample.BSpace (sp45)) :=
  have _h1083 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h1084 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic49 _ _ _ Shared01.fact3 («conditional_rule.product-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact410 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic41 _ _ _ fact409 («conditional_rule.sum-b-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact411 : ¬(TopologyByExample.CSpace (sp45)) :=
  have _h1089 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h1090 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic49 _ _ _ Shared01.fact2 («conditional_rule.product-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact412 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic41 _ _ _ fact411 («conditional_rule.sum-c-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact413 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic1 _ _ _ Shared01.fact10 Shared01.fact206 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact414 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic54 _ _ _ fact335 fact413 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact415 : ¬(CompactSpace (sp7)) :=
  propLogic43 _ _ _ fact339 («conditional_rule.sum-compact» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact416 : LocallyCompactSpace (sp45) :=
  propLogic1 _ _ _ Shared01.fact9 Shared01.fact197 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact417 : LocallyCompactSpace (sp7) :=
  propLogic54 _ _ _ fact342 fact416 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact418 : PrespectralSpace (sp45) :=
  propLogic1 _ _ _ Shared01.fact8 Shared01.fact205 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact419 : PrespectralSpace (sp7) :=
  propLogic54 _ _ _ fact346 fact418 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact420 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic43 _ _ _ fact350 («conditional_rule.sum-coherent» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact421 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic43 _ _ _ fact353 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact422 : ¬(ZeroDimensionalSpace (sp45)) :=
  have _h1113 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h1114 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic49 _ _ _ Shared01.fact25 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact423 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic41 _ _ _ fact422 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact424 : ¬(Finite (sp45)) :=
  have _h1119 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h1120 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic49 _ _ _ Shared01.fact14 («conditional_rule.product-finite» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact425 : ¬(Finite (sp7)) :=
  propLogic41 _ _ _ fact424 («conditional_rule.sum-finite» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact426 : Countable (sp45) :=
  propLogic1 _ _ _ Shared01.fact11 Shared01.fact207 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact427 : Countable (sp7) :=
  propLogic54 _ _ _ fact358 fact426 («conditional_rule.sum-countable» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact428 : ¬(FirstCountableTopology (sp45)) :=
  have _h1129 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic45 _ _ Shared01.fact0 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact429 : ¬(FirstCountableTopology (sp7)) :=
  propLogic41 _ _ _ fact428 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact430 : ¬(SecondCountableTopology (sp45)) :=
  have _h1134 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic45 _ _ Shared01.fact19 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact431 : ¬(SecondCountableTopology (sp7)) :=
  propLogic41 _ _ _ fact430 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact432 : ¬(BaireSpace (sp45)) :=
  have _h1139 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h1140 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic52 _ _ _ _ _ _ _ Shared01.fact4 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact433 : ¬(BaireSpace (sp7)) :=
  propLogic41 _ _ _ fact432 («conditional_rule.sum-baire» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact434 : T0Space (sp45) :=
  propLogic1 _ _ _ Shared01.fact22 Shared01.fact192 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact435 : T0Space (sp7) :=
  propLogic54 _ _ _ fact371 fact434 («conditional_rule.sum-t0» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact436 : TopologyByExample.TDSpace (sp28) :=
  propLogic54 _ _ _ Shared03.fact116 fact132 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact437 : ¬(T1Space (sp28)) :=
  propLogic43 _ _ _ Shared03.fact118 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact438 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic43 _ _ _ Shared03.fact106 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact439 : ¬(T2Space (sp28)) :=
  propLogic43 _ _ _ Shared03.fact119 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact440 : TopologyByExample.DSpace (sp28) :=
  propLogic54 _ _ _ Shared03.fact100 fact140 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact441 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic41 _ _ _ fact142 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact442 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic41 _ _ _ fact144 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact443 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic41 _ _ _ fact146 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact444 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic41 _ _ _ fact148 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact445 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic41 _ _ _ fact150 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact446 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic41 _ _ _ fact152 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact447 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic26 _ _ _ Shared02.fact215 Shared01.fact10 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact448 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic54 _ _ _ Shared03.fact98 fact447 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact449 : ¬(CompactSpace (sp28)) :=
  propLogic43 _ _ _ Shared03.fact94 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact450 : LocallyCompactSpace (sp48) :=
  propLogic26 _ _ _ Shared02.fact214 Shared01.fact9 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact451 : LocallyCompactSpace (sp28) :=
  propLogic54 _ _ _ Shared03.fact97 fact450 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact452 : PrespectralSpace (sp48) :=
  propLogic26 _ _ _ Shared02.fact212 Shared01.fact8 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact453 : PrespectralSpace (sp28) :=
  propLogic54 _ _ _ Shared03.fact95 fact452 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact454 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic41 _ _ _ fact158 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact455 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic43 _ _ _ Shared03.fact107 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact456 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic43 _ _ _ Shared03.fact105 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact457 : ¬(Finite (sp28)) :=
  propLogic43 _ _ _ Shared03.fact101 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact458 : Countable (sp28) :=
  propLogic54 _ _ _ Shared03.fact99 fact166 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact459 : ¬(FirstCountableTopology (sp28)) :=
  propLogic41 _ _ _ fact168 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact460 : ¬(SecondCountableTopology (sp28)) :=
  propLogic41 _ _ _ fact170 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact461 : ¬(BaireSpace (sp28)) :=
  propLogic41 _ _ _ fact172 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact462 : T0Space (sp28) :=
  propLogic54 _ _ _ Shared03.fact115 fact174 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact463 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic43 _ _ _ fact176 («conditional_rule.sum-t-d» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact464 : ¬(T1Space (sp9)) :=
  propLogic41 _ _ _ fact378 («conditional_rule.sum-t1» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact465 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic41 _ _ _ fact380 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact466 : ¬(T2Space (sp9)) :=
  propLogic41 _ _ _ fact382 («conditional_rule.sum-t2» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact467 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic41 _ _ _ fact316 («conditional_rule.sum-d-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact468 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic41 _ _ _ fact319 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact469 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic41 _ _ _ fact322 («conditional_rule.sum-sober» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact470 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic41 _ _ _ fact384 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact471 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic41 _ _ _ fact326 («conditional_rule.sum-scott» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact472 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic41 _ _ _ fact329 («conditional_rule.sum-b-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact473 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic41 _ _ _ fact332 («conditional_rule.sum-c-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact474 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic26 _ _ _ Shared02.fact215 Shared01.fact206 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact475 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic54 _ _ _ fact474 fact336 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact476 : CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic26 _ _ _ Shared02.fact211 Shared01.fact204 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact477 : CompactSpace (sp46) :=
  propLogic1 _ _ _ Shared01.fact7 Shared03.fact164 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact478 : CompactSpace (sp9) :=
  propLogic54 _ _ _ fact476 fact477 («conditional_rule.sum-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact479 : LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic26 _ _ _ Shared02.fact214 Shared01.fact197 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact480 : LocallyCompactSpace (sp9) :=
  propLogic54 _ _ _ fact479 fact343 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact481 : PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic26 _ _ _ Shared02.fact212 Shared01.fact205 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact482 : PrespectralSpace (sp9) :=
  propLogic54 _ _ _ fact481 fact347 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact483 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic43 _ _ _ fact209 («conditional_rule.sum-coherent» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact484 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1245 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h1246 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic43 _ _ _ Shared02.fact223 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact485 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic43 _ _ _ fact484 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact486 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic41 _ _ _ fact386 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact487 : ¬(Finite (sp9)) :=
  propLogic41 _ _ _ fact388 («conditional_rule.sum-finite» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact488 : Countable (sp9) :=
  propLogic54 _ _ _ fact218 fact359 («conditional_rule.sum-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact489 : ¬(FirstCountableTopology (sp9)) :=
  propLogic41 _ _ _ fact362 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact490 : ¬(SecondCountableTopology (sp9)) :=
  propLogic41 _ _ _ fact365 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact491 : ¬(BaireSpace (sp9)) :=
  propLogic41 _ _ _ fact368 («conditional_rule.sum-baire» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact492 : T0Space (sp9) :=
  propLogic54 _ _ _ fact227 fact372 («conditional_rule.sum-t0» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact493 : TopologyByExample.TDSpace (sp29) :=
  propLogic55 _ _ _ Shared02.fact230 fact376 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact494 : ¬(T1Space (sp29)) :=
  propLogic57 _ _ _ Shared02.fact231 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact495 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic57 _ _ _ Shared02.fact221 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact496 : ¬(T2Space (sp29)) :=
  propLogic57 _ _ _ Shared02.fact232 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact497 : ¬(TopologyByExample.DSpace (sp29)) :=
  propLogic56 _ _ _ fact316 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact498 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic56 _ _ _ fact319 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact499 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic56 _ _ _ fact322 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact500 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic56 _ _ _ fact384 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact501 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic56 _ _ _ fact326 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact502 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic56 _ _ _ fact329 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact503 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic56 _ _ _ fact332 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact504 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic55 _ _ _ Shared02.fact215 fact336 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact505 : CompactSpace (sp29) :=
  propLogic55 _ _ _ Shared02.fact211 fact477 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact506 : LocallyCompactSpace (sp29) :=
  propLogic55 _ _ _ Shared02.fact214 fact343 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact507 : PrespectralSpace (sp29) :=
  propLogic55 _ _ _ Shared02.fact212 fact347 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact508 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic57 _ _ _ Shared02.fact210 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact509 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic57 _ _ _ Shared02.fact223 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact510 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic57 _ _ _ Shared02.fact234 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact511 : ¬(Finite (sp29)) :=
  propLogic57 _ _ _ Shared02.fact218 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact512 : Countable (sp29) :=
  propLogic55 _ _ _ Shared02.fact216 fact359 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact513 : ¬(FirstCountableTopology (sp29)) :=
  propLogic56 _ _ _ fact362 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact514 : ¬(SecondCountableTopology (sp29)) :=
  propLogic56 _ _ _ fact365 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact515 : ¬(BaireSpace (sp29)) :=
  propLogic56 _ _ _ fact368 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact516 : T0Space (sp29) :=
  propLogic55 _ _ _ Shared02.fact229 fact372 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact517 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic43 _ _ _ Shared01.fact193 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact518 : ¬(T1Space (sp25)) :=
  propLogic43 _ _ _ Shared01.fact213 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact519 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic43 _ _ _ Shared01.fact211 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact520 : ¬(T2Space (sp25)) :=
  propLogic43 _ _ _ Shared01.fact214 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact521 : TopologyByExample.DSpace (sp25) :=
  propLogic54 _ _ _ Shared01.fact198 fact140 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact522 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic41 _ _ _ fact142 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact523 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic41 _ _ _ fact144 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact524 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic43 _ _ _ Shared01.fact194 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact525 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic41 _ _ _ fact148 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact526 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic41 _ _ _ fact150 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact527 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic41 _ _ _ fact152 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact528 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic54 _ _ _ Shared01.fact206 fact447 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact529 : CompactSpace (sp48) :=
  propLogic26 _ _ _ Shared02.fact211 Shared01.fact7 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact530 : CompactSpace (sp25) :=
  propLogic54 _ _ _ Shared01.fact204 fact529 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact531 : LocallyCompactSpace (sp25) :=
  propLogic54 _ _ _ Shared01.fact197 fact450 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact532 : PrespectralSpace (sp25) :=
  propLogic54 _ _ _ Shared01.fact205 fact452 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact533 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic41 _ _ _ fact158 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact534 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic41 _ _ _ fact160 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact535 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic43 _ _ _ Shared01.fact216 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact536 : ¬(Finite (sp25)) :=
  propLogic43 _ _ _ Shared01.fact208 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact537 : Countable (sp25) :=
  propLogic54 _ _ _ Shared01.fact207 fact166 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact538 : ¬(FirstCountableTopology (sp25)) :=
  propLogic41 _ _ _ fact168 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact539 : ¬(SecondCountableTopology (sp25)) :=
  propLogic41 _ _ _ fact170 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact540 : ¬(BaireSpace (sp25)) :=
  propLogic41 _ _ _ fact172 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact541 : T0Space (sp25) :=
  propLogic54 _ _ _ Shared01.fact192 fact174 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact542 : TopologyByExample.TDSpace (sp40) :=
  propLogic55 _ _ _ Shared00.fact227 fact376 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp46)))
private theorem fact543 : ¬(T1Space (sp40)) :=
  propLogic56 _ _ _ fact378 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp46)))
private theorem fact544 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic56 _ _ _ fact380 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp46)))
private theorem fact545 : ¬(T2Space (sp40)) :=
  propLogic56 _ _ _ fact382 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp46)))
private theorem fact546 : ¬(TopologyByExample.DSpace (sp40)) :=
  propLogic56 _ _ _ fact316 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp46)))
private theorem fact547 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic56 _ _ _ fact319 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp46)))
private theorem fact548 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic56 _ _ _ fact322 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp46)))
private theorem fact549 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic56 _ _ _ fact384 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp46)))
private theorem fact550 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic56 _ _ _ fact326 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp46)))
private theorem fact551 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic56 _ _ _ fact329 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp46)))
private theorem fact552 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic56 _ _ _ fact332 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp46)))
private theorem fact553 : ¬(TopologyByExample.CoreCompactSpace (sp40)) :=
  propLogic57 _ _ _ Shared00.fact222 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp46)))
private theorem fact554 : ¬(CompactSpace (sp40)) :=
  propLogic57 _ _ _ Shared00.fact214 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp46)))
private theorem fact555 : ¬(LocallyCompactSpace (sp40)) :=
  propLogic57 _ _ _ Shared00.fact201 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp46)))
private theorem fact556 : ¬(PrespectralSpace (sp40)) :=
  propLogic57 _ _ _ Shared00.fact215 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp46)))
private theorem fact557 : TopologicalSpace.NoetherianSpace (sp46) :=
  propLogic1 _ _ _ Shared01.fact5 Shared03.fact162 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact558 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic4 _ _ fact557 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (sp46)))
private theorem fact559 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic55 _ _ _ Shared00.fact213 fact558 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp46)))
private theorem fact560 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic57 _ _ _ Shared00.fact226 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp46)))
private theorem fact561 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic56 _ _ _ fact386 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp46)))
private theorem fact562 : ¬(Finite (sp40)) :=
  propLogic56 _ _ _ fact388 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp46)))
private theorem fact563 : Countable (sp40) :=
  propLogic55 _ _ _ Shared00.fact205 fact359 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp46)))
private theorem fact564 : ¬(FirstCountableTopology (sp40)) :=
  propLogic56 _ _ _ fact362 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp46)))
private theorem fact565 : ¬(SecondCountableTopology (sp40)) :=
  propLogic56 _ _ _ fact365 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp46)))
private theorem fact566 : ¬(BaireSpace (sp40)) :=
  propLogic56 _ _ _ fact368 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp46)))
private theorem fact567 : T0Space (sp40) :=
  propLogic55 _ _ _ Shared00.fact230 fact372 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp46)))
private theorem fact568 : TopologyByExample.TDSpace (sp52) :=
  propLogic37 _ _ Shared01.fact21 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact569 : TopologyByExample.TDSpace (sp44) :=
  propLogic54 _ _ _ Shared00.fact227 fact568 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp52)))
private theorem fact570 : ¬(T1Space (sp52)) :=
  have _h1419 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact571 : ¬(T1Space (sp44)) :=
  propLogic41 _ _ _ fact570 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp52)))
private theorem fact572 : ¬(TopologyByExample.KCSpace (sp52)) :=
  have _h1424 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact573 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic41 _ _ _ fact572 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp52)))
private theorem fact574 : ¬(T2Space (sp52)) :=
  have _h1429 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact575 : ¬(T2Space (sp44)) :=
  propLogic41 _ _ _ fact574 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp52)))
private theorem fact576 : TopologyByExample.DSpace (sp52) :=
  propLogic37 _ _ Shared01.fact13 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact577 : TopologyByExample.DSpace (sp44) :=
  propLogic54 _ _ _ Shared00.fact223 fact576 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp52)))
private theorem fact578 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic40 _ _ Shared01.fact15 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact579 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic41 _ _ _ fact578 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp52)))
private theorem fact580 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic40 _ _ Shared01.fact20 («conditional_rule.open-extension-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact581 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic41 _ _ _ fact580 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp52)))
private theorem fact582 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic40 _ _ Shared01.fact1 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact583 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic41 _ _ _ fact582 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp52)))
private theorem fact584 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic40 _ _ Shared01.fact18 («conditional_rule.open-extension-scott» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact585 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic41 _ _ _ fact584 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp52)))
private theorem fact586 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic40 _ _ Shared01.fact3 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact587 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic41 _ _ _ fact586 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp52)))
private theorem fact588 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic40 _ _ Shared01.fact2 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact589 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic41 _ _ _ fact588 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp52)))
private theorem fact590 : ¬(TopologyByExample.CoreCompactSpace (sp44)) :=
  propLogic43 _ _ _ Shared00.fact222 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp52)))
private theorem fact591 : ¬(CompactSpace (sp44)) :=
  propLogic43 _ _ _ Shared00.fact214 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp52)))
private theorem fact592 : ¬(LocallyCompactSpace (sp44)) :=
  propLogic43 _ _ _ Shared00.fact201 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp52)))
private theorem fact593 : ¬(PrespectralSpace (sp44)) :=
  propLogic43 _ _ _ Shared00.fact215 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp52)))
private theorem fact594 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic37 _ _ Shared01.fact6 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact595 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic54 _ _ _ Shared00.fact213 fact594 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp52)))
private theorem fact596 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic43 _ _ _ Shared00.fact226 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp52)))
private theorem fact597 : ¬(ZeroDimensionalSpace (sp52)) :=
  have _h1476 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact598 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic41 _ _ _ fact597 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp52)))
private theorem fact599 : ¬(Finite (sp52)) :=
  propLogic40 _ _ Shared01.fact14 («conditional_rule.open-extension-finite» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact600 : ¬(Finite (sp44)) :=
  propLogic41 _ _ _ fact599 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp52)))
private theorem fact601 : Countable (sp52) :=
  propLogic37 _ _ Shared01.fact11 («conditional_rule.open-extension-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact602 : Countable (sp44) :=
  propLogic54 _ _ _ Shared00.fact205 fact601 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp52)))
private theorem fact603 : ¬(FirstCountableTopology (sp52)) :=
  propLogic40 _ _ Shared01.fact0 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact604 : ¬(FirstCountableTopology (sp44)) :=
  propLogic41 _ _ _ fact603 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp52)))
private theorem fact605 : ¬(SecondCountableTopology (sp52)) :=
  propLogic40 _ _ Shared01.fact19 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact606 : ¬(SecondCountableTopology (sp44)) :=
  propLogic41 _ _ _ fact605 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp52)))
private theorem fact607 : ¬(BaireSpace (sp52)) :=
  propLogic40 _ _ Shared01.fact4 («conditional_rule.open-extension-baire» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact608 : ¬(BaireSpace (sp44)) :=
  propLogic41 _ _ _ fact607 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp52)))
private theorem fact609 : T0Space (sp52) :=
  propLogic37 _ _ Shared01.fact22 («conditional_rule.open-extension-t0» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact610 : T0Space (sp44) :=
  propLogic54 _ _ _ Shared00.fact230 fact609 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp52)))
private theorem fact611 : TopologyByExample.TDSpace (sp61) :=
  propLogic54 _ _ _ Shared00.fact227 Shared01.fact21 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact612 : T1Space (sp61) :=
  propLogic54 _ _ _ Shared00.fact208 Shared01.fact12 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact613 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic41 _ _ _ Shared01.fact16 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact614 : ¬(T2Space (sp61)) :=
  propLogic41 _ _ _ Shared01.fact23 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact615 : TopologyByExample.DSpace (sp61) :=
  propLogic54 _ _ _ Shared00.fact223 Shared01.fact13 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact616 : ¬(TopologyByExample.WellFilteredSpace (sp61)) :=
  propLogic41 _ _ _ Shared01.fact15 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact617 : ¬(TopologyByExample.SoberSpace (sp61)) :=
  propLogic41 _ _ _ Shared01.fact20 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact618 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic41 _ _ _ Shared01.fact1 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact619 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic41 _ _ _ Shared01.fact18 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact620 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic41 _ _ _ Shared01.fact3 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact621 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic41 _ _ _ Shared01.fact2 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact622 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  propLogic43 _ _ _ Shared00.fact222 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact623 : ¬(CompactSpace (sp61)) :=
  propLogic43 _ _ _ Shared00.fact214 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact624 : ¬(LocallyCompactSpace (sp61)) :=
  propLogic43 _ _ _ Shared00.fact201 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact625 : ¬(PrespectralSpace (sp61)) :=
  propLogic43 _ _ _ Shared00.fact215 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact626 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic54 _ _ _ Shared00.fact213 Shared01.fact6 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact627 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic43 _ _ _ Shared00.fact226 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact628 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic41 _ _ _ Shared01.fact25 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact629 : ¬(Finite (sp61)) :=
  propLogic41 _ _ _ Shared01.fact14 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact630 : Countable (sp61) :=
  propLogic54 _ _ _ Shared00.fact205 Shared01.fact11 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact631 : ¬(FirstCountableTopology (sp61)) :=
  propLogic41 _ _ _ Shared01.fact0 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact632 : ¬(SecondCountableTopology (sp61)) :=
  propLogic41 _ _ _ Shared01.fact19 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact633 : ¬(BaireSpace (sp61)) :=
  propLogic41 _ _ _ Shared01.fact4 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact634 : T0Space (sp61) :=
  propLogic54 _ _ _ Shared00.fact230 Shared01.fact22 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact635 : ¬(TopologyByExample.TDSpace (sp54)) :=
  propLogic57 _ _ _ Shared01.fact193 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact636 : ¬(T1Space (sp54)) :=
  propLogic57 _ _ _ Shared01.fact213 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact637 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic57 _ _ _ Shared01.fact211 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact638 : ¬(T2Space (sp54)) :=
  propLogic57 _ _ _ Shared01.fact214 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact639 : TopologyByExample.DSpace (sp54) :=
  propLogic55 _ _ _ Shared01.fact198 fact184 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact640 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic55 _ _ _ Shared01.fact200 fact188 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact641 : TopologyByExample.SoberSpace (sp54) :=
  propLogic55 _ _ _ Shared01.fact199 fact187 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact642 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic57 _ _ _ Shared01.fact194 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact643 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic56 _ _ _ fact195 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact644 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic56 _ _ _ fact197 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact645 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic56 _ _ _ fact199 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact646 : ¬(TopologyByExample.CoreCompactSpace (sp54)) :=
  propLogic56 _ _ _ fact201 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact647 : ¬(CompactSpace (sp54)) :=
  propLogic56 _ _ _ fact203 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact648 : ¬(LocallyCompactSpace (sp54)) :=
  propLogic56 _ _ _ fact205 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact649 : ¬(PrespectralSpace (sp54)) :=
  propLogic56 _ _ _ fact207 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact650 : T2Space (sp64) :=
  propLogic1 _ _ _ Shared03.fact12 Shared00.fact207 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact651 : TopologyByExample.KCSpace (sp64) :=
  propLogic4 _ _ fact650 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (sp64)))
private theorem fact652 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic4 _ _ fact651 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp64)))
private theorem fact653 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic55 _ _ _ Shared01.fact203 fact652 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact654 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic56 _ _ _ fact211 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact655 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic57 _ _ _ Shared01.fact216 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact656 : ¬(Finite (sp54)) :=
  propLogic57 _ _ _ Shared01.fact208 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact657 : Countable (sp54) :=
  propLogic55 _ _ _ Shared01.fact207 fact217 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact658 : ¬(FirstCountableTopology (sp54)) :=
  propLogic56 _ _ _ fact220 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact659 : ¬(SecondCountableTopology (sp54)) :=
  propLogic56 _ _ _ fact222 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact660 : ¬(BaireSpace (sp54)) :=
  propLogic56 _ _ _ fact224 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact661 : T0Space (sp54) :=
  propLogic55 _ _ _ Shared01.fact192 fact226 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact662 : TopologyByExample.TDSpace (sp59) :=
  propLogic37 _ _ Shared03.fact27 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.ArensSpace)))
private theorem fact663 : TopologyByExample.TDSpace (sp55) :=
  propLogic54 _ _ _ Shared00.fact227 fact662 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp59)))
private theorem fact664 : ¬(T1Space (sp59)) :=
  have _h1611 : Nonempty TopologyByExample.ArensSpace := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.ArensSpace)))
private theorem fact665 : ¬(T1Space (sp55)) :=
  propLogic41 _ _ _ fact664 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp59)))
private theorem fact666 : ¬(TopologyByExample.KCSpace (sp59)) :=
  have _h1616 : Nonempty TopologyByExample.ArensSpace := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.ArensSpace)))
private theorem fact667 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic41 _ _ _ fact666 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp59)))
private theorem fact668 : ¬(T2Space (sp59)) :=
  have _h1621 : Nonempty TopologyByExample.ArensSpace := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.ArensSpace)))
private theorem fact669 : ¬(T2Space (sp55)) :=
  propLogic41 _ _ _ fact668 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp59)))
private theorem fact670 : TopologyByExample.DSpace (sp59) :=
  propLogic37 _ _ Shared03.fact24 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.ArensSpace)))
private theorem fact671 : TopologyByExample.DSpace (sp55) :=
  propLogic54 _ _ _ Shared00.fact223 fact670 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp59)))
private theorem fact672 : TopologyByExample.WellFilteredSpace (sp59) :=
  propLogic37 _ _ Shared03.fact29 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.ArensSpace)))
private theorem fact673 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic54 _ _ _ Shared00.fact231 fact672 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp59)))
private theorem fact674 : TopologyByExample.SoberSpace (sp59) :=
  propLogic37 _ _ Shared03.fact21 («conditional_rule.open-extension-sober» (X := (TopologyByExample.ArensSpace)))
private theorem fact675 : TopologyByExample.SoberSpace (sp55) :=
  propLogic54 _ _ _ Shared00.fact221 fact674 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp59)))
private theorem fact676 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic40 _ _ Shared03.fact2 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.ArensSpace)))
private theorem fact677 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic41 _ _ _ fact676 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp59)))
private theorem fact678 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic40 _ _ Shared03.fact28 («conditional_rule.open-extension-scott» (X := (TopologyByExample.ArensSpace)))
private theorem fact679 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic41 _ _ _ fact678 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp59)))
private theorem fact680 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic40 _ _ Shared03.fact6 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.ArensSpace)))
private theorem fact681 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic41 _ _ _ fact680 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp59)))
private theorem fact682 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic40 _ _ Shared03.fact5 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.ArensSpace)))
private theorem fact683 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic41 _ _ _ fact682 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp59)))
private theorem fact684 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  propLogic40 _ _ Shared03.fact22 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.ArensSpace)))
private theorem fact685 : ¬(TopologyByExample.CoreCompactSpace (sp55)) :=
  propLogic41 _ _ _ fact684 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp59)))
private theorem fact686 : ¬(CompactSpace (sp55)) :=
  propLogic43 _ _ _ Shared00.fact214 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp59)))
private theorem fact687 : ¬(LocallyCompactSpace (sp59)) :=
  propLogic40 _ _ Shared03.fact19 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.ArensSpace)))
private theorem fact688 : ¬(LocallyCompactSpace (sp55)) :=
  propLogic41 _ _ _ fact687 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp59)))
private theorem fact689 : ¬(PrespectralSpace (sp59)) :=
  propLogic40 _ _ Shared03.fact20 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.ArensSpace)))
private theorem fact690 : ¬(PrespectralSpace (sp55)) :=
  propLogic41 _ _ _ fact689 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp59)))
private theorem fact691 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic37 _ _ Shared03.fact14 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.ArensSpace)))
private theorem fact692 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic54 _ _ _ Shared00.fact213 fact691 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp59)))
private theorem fact693 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic40 _ _ Shared03.fact26 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.ArensSpace)))
private theorem fact694 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic41 _ _ _ fact693 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp59)))
private theorem fact695 : ¬(ZeroDimensionalSpace (sp59)) :=
  have _h1676 : Nonempty TopologyByExample.ArensSpace := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.ArensSpace)))
private theorem fact696 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic41 _ _ _ fact695 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp59)))
private theorem fact697 : ¬(Finite (sp59)) :=
  propLogic40 _ _ Shared03.fact25 («conditional_rule.open-extension-finite» (X := (TopologyByExample.ArensSpace)))
private theorem fact698 : ¬(Finite (sp55)) :=
  propLogic41 _ _ _ fact697 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp59)))
private theorem fact699 : Countable (sp59) :=
  propLogic37 _ _ Shared03.fact3 («conditional_rule.open-extension-countable» (X := (TopologyByExample.ArensSpace)))
private theorem fact700 : Countable (sp55) :=
  propLogic54 _ _ _ Shared00.fact205 fact699 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp59)))
private theorem fact701 : ¬(FirstCountableTopology (sp59)) :=
  propLogic40 _ _ Shared03.fact1 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.ArensSpace)))
private theorem fact702 : ¬(FirstCountableTopology (sp55)) :=
  propLogic41 _ _ _ fact701 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp59)))
private theorem fact703 : ¬(SecondCountableTopology (sp59)) :=
  propLogic40 _ _ Shared03.fact4 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.ArensSpace)))
private theorem fact704 : ¬(SecondCountableTopology (sp55)) :=
  propLogic41 _ _ _ fact703 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp59)))
private theorem fact705 : ¬(BaireSpace (sp55)) :=
  propLogic43 _ _ _ Shared00.fact211 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp59)))
private theorem fact706 : T0Space (sp59) :=
  propLogic37 _ _ Shared03.fact10 («conditional_rule.open-extension-t0» (X := (TopologyByExample.ArensSpace)))
private theorem fact707 : T0Space (sp55) :=
  propLogic54 _ _ _ Shared00.fact230 fact706 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp59)))
private theorem fact708 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic57 _ _ _ Shared01.fact193 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact709 : ¬(T1Space (sp10)) :=
  propLogic57 _ _ _ Shared01.fact213 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact710 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic57 _ _ _ Shared01.fact211 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact711 : ¬(T2Space (sp10)) :=
  propLogic57 _ _ _ Shared01.fact214 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact712 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic56 _ _ _ fact316 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact713 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic56 _ _ _ fact712 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact714 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic56 _ _ _ fact319 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact715 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic56 _ _ _ fact714 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact716 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic56 _ _ _ fact322 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact717 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic56 _ _ _ fact716 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact718 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic57 _ _ _ Shared01.fact194 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact719 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic56 _ _ _ fact326 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact720 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic56 _ _ _ fact719 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact721 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic56 _ _ _ fact329 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact722 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic56 _ _ _ fact721 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact723 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic56 _ _ _ fact332 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact724 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic56 _ _ _ fact723 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact725 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic55 _ _ _ Shared03.fact98 fact336 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact726 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic55 _ _ _ Shared01.fact206 fact725 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact727 : ¬(CompactSpace (sp27)) :=
  propLogic57 _ _ _ Shared03.fact94 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact728 : ¬(CompactSpace (sp10)) :=
  propLogic56 _ _ _ fact727 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact729 : LocallyCompactSpace (sp27) :=
  propLogic55 _ _ _ Shared03.fact97 fact343 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact730 : LocallyCompactSpace (sp10) :=
  propLogic55 _ _ _ Shared01.fact197 fact729 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact731 : PrespectralSpace (sp27) :=
  propLogic55 _ _ _ Shared03.fact95 fact347 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact732 : PrespectralSpace (sp10) :=
  propLogic55 _ _ _ Shared01.fact205 fact731 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact733 : TopologyByExample.CoherentSpace (sp27) :=
  propLogic55 _ _ _ Shared03.fact91 fact558 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact734 : TopologyByExample.CoherentSpace (sp10) :=
  propLogic55 _ _ _ Shared01.fact203 fact733 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact735 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic57 _ _ _ Shared03.fact107 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact736 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic56 _ _ _ fact735 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact737 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic57 _ _ _ Shared01.fact216 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact738 : ¬(Finite (sp10)) :=
  propLogic57 _ _ _ Shared01.fact208 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact739 : Countable (sp27) :=
  propLogic55 _ _ _ Shared03.fact99 fact359 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact740 : Countable (sp10) :=
  propLogic55 _ _ _ Shared01.fact207 fact739 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact741 : ¬(FirstCountableTopology (sp27)) :=
  propLogic56 _ _ _ fact362 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact742 : ¬(FirstCountableTopology (sp10)) :=
  propLogic56 _ _ _ fact741 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact743 : ¬(SecondCountableTopology (sp27)) :=
  propLogic56 _ _ _ fact365 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact744 : ¬(SecondCountableTopology (sp10)) :=
  propLogic56 _ _ _ fact743 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact745 : ¬(BaireSpace (sp27)) :=
  propLogic56 _ _ _ fact368 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact746 : ¬(BaireSpace (sp10)) :=
  propLogic56 _ _ _ fact745 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact747 : T0Space (sp27) :=
  propLogic55 _ _ _ Shared03.fact115 fact372 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact748 : T0Space (sp10) :=
  propLogic55 _ _ _ Shared01.fact192 fact747 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact749 : TopologyByExample.TDSpace (sp27) :=
  propLogic55 _ _ _ Shared03.fact116 fact376 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact750 : ¬(T1Space (sp27)) :=
  propLogic57 _ _ _ Shared03.fact118 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact751 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic57 _ _ _ Shared03.fact106 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact752 : ¬(T2Space (sp27)) :=
  propLogic57 _ _ _ Shared03.fact119 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact753 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic56 _ _ _ fact384 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact754 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic57 _ _ _ Shared03.fact105 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact755 : ¬(Finite (sp27)) :=
  propLogic57 _ _ _ Shared03.fact101 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact756 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic56 _ _ _ fact390 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact757 : ¬(T1Space (sp23)) :=
  propLogic57 _ _ _ Shared03.fact118 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact758 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic57 _ _ _ Shared03.fact106 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact759 : ¬(T2Space (sp23)) :=
  propLogic57 _ _ _ Shared03.fact119 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact760 : TopologyByExample.DSpace (sp23) :=
  propLogic55 _ _ _ Shared03.fact100 fact399 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact761 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic56 _ _ _ fact401 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact762 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic56 _ _ _ fact403 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact763 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic56 _ _ _ fact405 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact764 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic56 _ _ _ fact407 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact765 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic56 _ _ _ fact409 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact766 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic56 _ _ _ fact411 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact767 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic55 _ _ _ Shared03.fact98 fact413 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact768 : ¬(CompactSpace (sp23)) :=
  propLogic57 _ _ _ Shared03.fact94 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact769 : LocallyCompactSpace (sp23) :=
  propLogic55 _ _ _ Shared03.fact97 fact416 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact770 : PrespectralSpace (sp23) :=
  propLogic55 _ _ _ Shared03.fact95 fact418 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact771 : TopologicalSpace.NoetherianSpace (sp45) :=
  propLogic1 _ _ _ Shared01.fact5 Shared01.fact202 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact772 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic4 _ _ fact771 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (sp45)))
private theorem fact773 : TopologyByExample.CoherentSpace (sp23) :=
  propLogic55 _ _ _ Shared03.fact91 fact772 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact774 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic57 _ _ _ Shared03.fact107 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact775 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic57 _ _ _ Shared03.fact105 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact776 : ¬(Finite (sp23)) :=
  propLogic57 _ _ _ Shared03.fact101 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact777 : Countable (sp23) :=
  propLogic55 _ _ _ Shared03.fact99 fact426 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact778 : ¬(FirstCountableTopology (sp23)) :=
  propLogic56 _ _ _ fact428 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact779 : ¬(SecondCountableTopology (sp23)) :=
  propLogic56 _ _ _ fact430 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact780 : ¬(BaireSpace (sp23)) :=
  propLogic56 _ _ _ fact432 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact781 : T0Space (sp23) :=
  propLogic55 _ _ _ Shared03.fact115 fact434 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact782 : TopologyByExample.TDSpace (sp47) :=
  propLogic54 _ _ _ Shared03.fact116 Shared01.fact21 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact783 : ¬(T1Space (sp47)) :=
  propLogic43 _ _ _ Shared03.fact118 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact784 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic41 _ _ _ Shared01.fact16 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact785 : ¬(T2Space (sp47)) :=
  propLogic41 _ _ _ Shared01.fact23 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact786 : TopologyByExample.DSpace (sp47) :=
  propLogic54 _ _ _ Shared03.fact100 Shared01.fact13 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact787 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic41 _ _ _ Shared01.fact15 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact788 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic41 _ _ _ Shared01.fact20 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact789 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic41 _ _ _ Shared01.fact1 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact790 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic41 _ _ _ Shared01.fact18 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact791 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic41 _ _ _ Shared01.fact3 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact792 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic41 _ _ _ Shared01.fact2 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact793 : TopologyByExample.CoreCompactSpace (sp47) :=
  propLogic54 _ _ _ Shared03.fact98 Shared01.fact10 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact794 : ¬(CompactSpace (sp47)) :=
  propLogic43 _ _ _ Shared03.fact94 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact795 : LocallyCompactSpace (sp47) :=
  propLogic54 _ _ _ Shared03.fact97 Shared01.fact9 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact796 : PrespectralSpace (sp47) :=
  propLogic54 _ _ _ Shared03.fact95 Shared01.fact8 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact797 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic54 _ _ _ Shared03.fact91 Shared01.fact6 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact798 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic43 _ _ _ Shared03.fact107 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact799 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic41 _ _ _ Shared01.fact25 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact800 : ¬(Finite (sp47)) :=
  propLogic41 _ _ _ Shared01.fact14 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact801 : Countable (sp47) :=
  propLogic54 _ _ _ Shared03.fact99 Shared01.fact11 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact802 : ¬(FirstCountableTopology (sp47)) :=
  propLogic41 _ _ _ Shared01.fact0 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact803 : ¬(SecondCountableTopology (sp47)) :=
  propLogic41 _ _ _ Shared01.fact19 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact804 : ¬(BaireSpace (sp47)) :=
  propLogic41 _ _ _ Shared01.fact4 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact805 : T0Space (sp47) :=
  propLogic54 _ _ _ Shared03.fact115 Shared01.fact22 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact806 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic40 _ _ fact756 («conditional_rule.open-extension-t-d» (X := (sp23)))
private theorem fact807 : ¬(T1Space (sp14)) :=
  have h1901 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h1901
  have _h1900 : Nonempty (sp23) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-t1» (X := (sp23)))
private theorem fact808 : ¬(TopologyByExample.KCSpace (sp14)) :=
  have h1905 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h1905
  have _h1904 : Nonempty (sp23) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-kc-space» (X := (sp23)))
private theorem fact809 : ¬(T2Space (sp14)) :=
  have h1909 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h1909
  have _h1908 : Nonempty (sp23) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-t2» (X := (sp23)))
private theorem fact810 : TopologyByExample.DSpace (sp14) :=
  propLogic37 _ _ fact760 («conditional_rule.open-extension-d-space» (X := (sp23)))
private theorem fact811 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic40 _ _ fact761 («conditional_rule.open-extension-well-filtered» (X := (sp23)))
private theorem fact812 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic40 _ _ fact762 («conditional_rule.open-extension-sober» (X := (sp23)))
private theorem fact813 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic40 _ _ fact763 («conditional_rule.open-extension-alexandrov» (X := (sp23)))
private theorem fact814 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic40 _ _ fact764 («conditional_rule.open-extension-scott» (X := (sp23)))
private theorem fact815 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic40 _ _ fact765 («conditional_rule.open-extension-b-space» (X := (sp23)))
private theorem fact816 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic40 _ _ fact766 («conditional_rule.open-extension-c-space» (X := (sp23)))
private theorem fact817 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic37 _ _ fact767 («conditional_rule.open-extension-core-compact» (X := (sp23)))
private theorem fact818 : CompactSpace (sp14) :=
  propLogic42 _ («conditional_rule.open-extension-compact» (X := (sp23)))
private theorem fact819 : LocallyCompactSpace (sp14) :=
  propLogic37 _ _ fact769 («conditional_rule.open-extension-locally-compact» (X := (sp23)))
private theorem fact820 : PrespectralSpace (sp14) :=
  propLogic37 _ _ fact770 («conditional_rule.open-extension-compact-open-basis» (X := (sp23)))
private theorem fact821 : TopologyByExample.CoherentSpace (sp14) :=
  propLogic37 _ _ fact773 («conditional_rule.open-extension-coherent» (X := (sp23)))
private theorem fact822 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic40 _ _ fact774 («conditional_rule.open-extension-noetherian» (X := (sp23)))
private theorem fact823 : ¬(ZeroDimensionalSpace (sp14)) :=
  have h1939 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h1939
  have _h1938 : Nonempty (sp23) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp23)))
private theorem fact824 : ¬(Finite (sp14)) :=
  propLogic40 _ _ fact776 («conditional_rule.open-extension-finite» (X := (sp23)))
private theorem fact825 : Countable (sp14) :=
  propLogic37 _ _ fact777 («conditional_rule.open-extension-countable» (X := (sp23)))
private theorem fact826 : ¬(FirstCountableTopology (sp14)) :=
  propLogic40 _ _ fact778 («conditional_rule.open-extension-first-countable» (X := (sp23)))
private theorem fact827 : ¬(SecondCountableTopology (sp14)) :=
  propLogic40 _ _ fact779 («conditional_rule.open-extension-second-countable» (X := (sp23)))
private theorem fact828 : ¬(BaireSpace (sp14)) :=
  propLogic40 _ _ fact780 («conditional_rule.open-extension-baire» (X := (sp23)))
private theorem fact829 : T0Space (sp14) :=
  propLogic37 _ _ fact781 («conditional_rule.open-extension-t0» (X := (sp23)))
private theorem fact830 : TopologyByExample.TDSpace (sp33) :=
  propLogic37 _ _ fact782 («conditional_rule.open-extension-t-d» (X := (sp47)))
private theorem fact831 : ¬(T1Space (sp33)) :=
  have h1957 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h1957
  have _h1956 : Nonempty (sp47) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-t1» (X := (sp47)))
private theorem fact832 : ¬(TopologyByExample.KCSpace (sp33)) :=
  have h1961 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h1961
  have _h1960 : Nonempty (sp47) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-kc-space» (X := (sp47)))
private theorem fact833 : ¬(T2Space (sp33)) :=
  have h1965 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h1965
  have _h1964 : Nonempty (sp47) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-t2» (X := (sp47)))
private theorem fact834 : TopologyByExample.DSpace (sp33) :=
  propLogic37 _ _ fact786 («conditional_rule.open-extension-d-space» (X := (sp47)))
private theorem fact835 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic40 _ _ fact787 («conditional_rule.open-extension-well-filtered» (X := (sp47)))
private theorem fact836 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic40 _ _ fact788 («conditional_rule.open-extension-sober» (X := (sp47)))
private theorem fact837 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic40 _ _ fact789 («conditional_rule.open-extension-alexandrov» (X := (sp47)))
private theorem fact838 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic40 _ _ fact790 («conditional_rule.open-extension-scott» (X := (sp47)))
private theorem fact839 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic40 _ _ fact791 («conditional_rule.open-extension-b-space» (X := (sp47)))
private theorem fact840 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic40 _ _ fact792 («conditional_rule.open-extension-c-space» (X := (sp47)))
private theorem fact841 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic37 _ _ fact793 («conditional_rule.open-extension-core-compact» (X := (sp47)))
private theorem fact842 : CompactSpace (sp33) :=
  propLogic42 _ («conditional_rule.open-extension-compact» (X := (sp47)))
private theorem fact843 : LocallyCompactSpace (sp33) :=
  propLogic37 _ _ fact795 («conditional_rule.open-extension-locally-compact» (X := (sp47)))
private theorem fact844 : PrespectralSpace (sp33) :=
  propLogic37 _ _ fact796 («conditional_rule.open-extension-compact-open-basis» (X := (sp47)))
private theorem fact845 : TopologyByExample.CoherentSpace (sp33) :=
  propLogic37 _ _ fact797 («conditional_rule.open-extension-coherent» (X := (sp47)))
private theorem fact846 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic40 _ _ fact798 («conditional_rule.open-extension-noetherian» (X := (sp47)))
private theorem fact847 : ¬(ZeroDimensionalSpace (sp33)) :=
  have h1995 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h1995
  have _h1994 : Nonempty (sp47) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp47)))
private theorem fact848 : ¬(Finite (sp33)) :=
  propLogic40 _ _ fact800 («conditional_rule.open-extension-finite» (X := (sp47)))
private theorem fact849 : Countable (sp33) :=
  propLogic37 _ _ fact801 («conditional_rule.open-extension-countable» (X := (sp47)))
private theorem fact850 : ¬(FirstCountableTopology (sp33)) :=
  propLogic40 _ _ fact802 («conditional_rule.open-extension-first-countable» (X := (sp47)))
private theorem fact851 : ¬(SecondCountableTopology (sp33)) :=
  propLogic40 _ _ fact803 («conditional_rule.open-extension-second-countable» (X := (sp47)))
private theorem fact852 : ¬(BaireSpace (sp33)) :=
  propLogic40 _ _ fact804 («conditional_rule.open-extension-baire» (X := (sp47)))
private theorem fact853 : T0Space (sp33) :=
  propLogic37 _ _ fact805 («conditional_rule.open-extension-t0» (X := (sp47)))
private theorem fact854 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic57 _ _ _ Shared01.fact193 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact855 : ¬(T1Space (sp24)) :=
  propLogic57 _ _ _ Shared01.fact213 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact856 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic57 _ _ _ Shared01.fact211 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact857 : ¬(T2Space (sp24)) :=
  propLogic57 _ _ _ Shared01.fact214 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact858 : ¬(TopologyByExample.DSpace (sp24)) :=
  propLogic56 _ _ _ fact316 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact859 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic56 _ _ _ fact319 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact860 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic56 _ _ _ fact322 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact861 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic57 _ _ _ Shared01.fact194 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact862 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic56 _ _ _ fact326 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact863 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic56 _ _ _ fact329 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact864 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic56 _ _ _ fact332 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact865 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic55 _ _ _ Shared01.fact206 fact336 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact866 : CompactSpace (sp24) :=
  propLogic55 _ _ _ Shared01.fact204 fact477 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact867 : LocallyCompactSpace (sp24) :=
  propLogic55 _ _ _ Shared01.fact197 fact343 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact868 : PrespectralSpace (sp24) :=
  propLogic55 _ _ _ Shared01.fact205 fact347 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact869 : TopologyByExample.CoherentSpace (sp24) :=
  propLogic55 _ _ _ Shared01.fact203 fact558 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact870 : TopologicalSpace.NoetherianSpace (sp24) :=
  propLogic55 _ _ _ Shared01.fact202 fact557 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact871 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic57 _ _ _ Shared01.fact216 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact872 : ¬(Finite (sp24)) :=
  propLogic57 _ _ _ Shared01.fact208 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact873 : Countable (sp24) :=
  propLogic55 _ _ _ Shared01.fact207 fact359 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact874 : ¬(FirstCountableTopology (sp24)) :=
  propLogic56 _ _ _ fact362 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact875 : ¬(SecondCountableTopology (sp24)) :=
  propLogic56 _ _ _ fact365 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact876 : ¬(BaireSpace (sp24)) :=
  propLogic56 _ _ _ fact368 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact877 : T0Space (sp24) :=
  propLogic55 _ _ _ Shared01.fact192 fact372 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact878 : CompactSpace (sp45) :=
  propLogic1 _ _ _ Shared01.fact7 Shared01.fact204 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact879 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic37 _ _ Shared01.fact10 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact880 : CompactSpace (sp52) :=
  propLogic42 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact881 : LocallyCompactSpace (sp52) :=
  propLogic37 _ _ Shared01.fact9 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact882 : PrespectralSpace (sp52) :=
  propLogic37 _ _ Shared01.fact8 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact883 : TopologicalSpace.NoetherianSpace (sp52) :=
  propLogic37 _ _ Shared01.fact5 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact884 : TopologyByExample.TDSpace (sp64) :=
  propLogic1 _ _ _ Shared03.fact27 Shared00.fact227 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact885 : T1Space (sp64) :=
  propLogic1 _ _ _ Shared03.fact23 Shared00.fact208 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact886 : ZeroDimensionalSpace (sp64) :=
  propLogic1 _ _ _ Shared03.fact9 Shared00.fact232 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact887 : TopologyByExample.TDSpace (sp35) :=
  propLogic37 _ _ fact0 («conditional_rule.closed-extension-t-d» (X := (sp51)))
private theorem fact888 : ¬(T1Space (sp35)) :=
  have h2079 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h2079
  have h2080 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h2080
  have _h2078 : Nonempty (sp51) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t1» (X := (sp51)))
private theorem fact889 : ¬(TopologyByExample.KCSpace (sp35)) :=
  have h2084 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h2084
  have h2085 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h2085
  have _h2083 : Nonempty (sp51) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp51)))
private theorem fact890 : ¬(T2Space (sp35)) :=
  have h2089 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h2089
  have h2090 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h2090
  have _h2088 : Nonempty (sp51) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t2» (X := (sp51)))
private theorem fact891 : TopologyByExample.DSpace (sp35) :=
  propLogic37 _ _ fact5 («conditional_rule.closed-extension-d-space» (X := (sp51)))
private theorem fact892 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic40 _ _ fact7 («conditional_rule.closed-extension-well-filtered» (X := (sp51)))
private theorem fact893 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic40 _ _ fact9 («conditional_rule.closed-extension-sober» (X := (sp51)))
private theorem fact894 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic62 _ _ fact11 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp51)))
private theorem fact895 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic63 _ _ _ fact13 («conditional_rule.closed-extension-scott» (X := (sp51)))
private theorem fact896 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic40 _ _ fact15 («conditional_rule.closed-extension-b-space» (X := (sp51)))
private theorem fact897 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic40 _ _ fact17 («conditional_rule.closed-extension-c-space» (X := (sp51)))
private theorem fact898 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic37 _ _ fact19 («conditional_rule.closed-extension-core-compact» (X := (sp51)))
private theorem fact899 : CompactSpace (sp35) :=
  propLogic37 _ _ fact46 («conditional_rule.closed-extension-compact» (X := (sp51)))
private theorem fact900 : LocallyCompactSpace (sp35) :=
  propLogic37 _ _ fact22 («conditional_rule.closed-extension-locally-compact» (X := (sp51)))
private theorem fact901 : ¬(PrespectralSpace (sp35)) :=
  propLogic40 _ _ fact24 («conditional_rule.closed-extension-compact-open-basis» (X := (sp51)))
private theorem fact902 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic40 _ _ fact26 («conditional_rule.closed-extension-coherent» (X := (sp51)))
private theorem fact903 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic40 _ _ fact28 («conditional_rule.closed-extension-noetherian» (X := (sp51)))
private theorem fact904 : ¬(ZeroDimensionalSpace (sp35)) :=
  have h2120 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h2120
  have h2121 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h2121
  have _h2119 : Nonempty (sp51) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp51)))
private theorem fact905 : ¬(Finite (sp35)) :=
  propLogic40 _ _ fact31 («conditional_rule.closed-extension-finite» (X := (sp51)))
private theorem fact906 : ¬(Countable (sp35)) :=
  propLogic40 _ _ fact33 («conditional_rule.closed-extension-countable» (X := (sp51)))
private theorem fact907 : ¬(FirstCountableTopology (sp35)) :=
  propLogic40 _ _ fact35 («conditional_rule.closed-extension-first-countable» (X := (sp51)))
private theorem fact908 : ¬(SecondCountableTopology (sp35)) :=
  propLogic40 _ _ fact37 («conditional_rule.closed-extension-second-countable» (X := (sp51)))
private theorem fact909 : BaireSpace (sp35) :=
  propLogic42 _ («conditional_rule.closed-extension-baire» (X := (sp51)))
private theorem fact910 : T0Space (sp35) :=
  propLogic37 _ _ fact41 («conditional_rule.closed-extension-t0» (X := (sp51)))
private theorem fact911 : TopologyByExample.TDSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic1 _ _ _ Shared02.fact20 Shared03.fact200 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact912 : TopologyByExample.TDSpace (sp19) :=
  propLogic55 _ _ _ Shared03.fact27 fact911 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact913 : ¬(T1Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have h2142 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  have h2143 : Nonempty (Set.Icc (0 : ℚ) 1) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h2142
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Set.Icc (0 : ℚ) 1) := h2143
  have _h2141 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h2142
    let h_nonempty := h2143
    exact (inferInstance))
  have _h2144 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic49 _ _ _ Shared02.fact21 («conditional_rule.product-t1» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact914 : ¬(T1Space (sp19)) :=
  propLogic56 _ _ _ fact913 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact915 : ¬(TopologyByExample.KCSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have h2150 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  have h2151 : Nonempty (Set.Icc (0 : ℚ) 1) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h2150
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Set.Icc (0 : ℚ) 1) := h2151
  have _h2149 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h2150
    let h_nonempty := h2151
    exact (inferInstance))
  have _h2152 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic53 _ _ _ Shared02.fact16 («conditional_rule.product-kc-space-factors» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact916 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic56 _ _ _ fact915 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact917 : ¬(T2Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have h2158 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  have h2159 : Nonempty (Set.Icc (0 : ℚ) 1) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h2158
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Set.Icc (0 : ℚ) 1) := h2159
  have _h2157 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h2158
    let h_nonempty := h2159
    exact (inferInstance))
  have _h2160 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic49 _ _ _ Shared02.fact22 («conditional_rule.product-t2» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact918 : ¬(T2Space (sp19)) :=
  propLogic56 _ _ _ fact917 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact919 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have h2166 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  have h2167 : Nonempty (Set.Icc (0 : ℚ) 1) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h2166
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Set.Icc (0 : ℚ) 1) := h2167
  have _h2165 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h2166
    let h_nonempty := h2167
    exact (inferInstance))
  have _h2168 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic49 _ _ _ Shared02.fact11 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact920 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic56 _ _ _ fact919 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact921 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have h2174 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  have h2175 : Nonempty (Set.Icc (0 : ℚ) 1) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h2174
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Set.Icc (0 : ℚ) 1) := h2175
  have _h2173 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h2174
    let h_nonempty := h2175
    exact (inferInstance))
  have _h2176 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic48 _ _ _ _ _ Shared02.fact15 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact922 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic56 _ _ _ fact921 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact923 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have h2182 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  have h2183 : Nonempty (Set.Icc (0 : ℚ) 1) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h2182
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Set.Icc (0 : ℚ) 1) := h2183
  have _h2181 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h2182
    let h_nonempty := h2183
    exact (inferInstance))
  have _h2184 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic49 _ _ _ Shared02.fact19 («conditional_rule.product-sober» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact924 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic56 _ _ _ fact923 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact925 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic57 _ _ _ Shared03.fact2 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact926 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic57 _ _ _ Shared03.fact28 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact927 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic57 _ _ _ Shared03.fact6 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact928 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic57 _ _ _ Shared03.fact5 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact929 : ¬(TopologyByExample.CoreCompactSpace (sp19)) :=
  propLogic57 _ _ _ Shared03.fact22 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact930 : ¬(CompactSpace (sp19)) :=
  propLogic57 _ _ _ Shared03.fact18 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact931 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic57 _ _ _ Shared03.fact19 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact932 : ¬(PrespectralSpace (sp19)) :=
  propLogic57 _ _ _ Shared03.fact20 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact933 : ¬(TopologyByExample.CoherentSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have h2206 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  have h2207 : Nonempty (Set.Icc (0 : ℚ) 1) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h2206
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Set.Icc (0 : ℚ) 1) := h2207
  have _h2205 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h2206
    let h_nonempty := h2207
    exact (inferInstance))
  have _h2208 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic50 _ _ _ _ _ Shared03.fact186 («conditional_rule.product-coherent-transfers» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact934 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic56 _ _ _ fact933 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact935 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic57 _ _ _ Shared03.fact26 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact936 : ¬(ZeroDimensionalSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have h2216 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  have h2217 : Nonempty (Set.Icc (0 : ℚ) 1) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h2216
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Set.Icc (0 : ℚ) 1) := h2217
  have _h2215 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h2216
    let h_nonempty := h2217
    exact (inferInstance))
  have _h2218 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic49 _ _ _ Shared02.fact24 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact937 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic56 _ _ _ fact936 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact938 : ¬(Finite (sp19)) :=
  propLogic57 _ _ _ Shared03.fact25 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact939 : Countable ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic1 _ _ _ Shared02.fact10 Shared03.fact191 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact940 : Countable (sp19) :=
  propLogic55 _ _ _ Shared03.fact3 fact939 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact941 : ¬(FirstCountableTopology (sp19)) :=
  propLogic57 _ _ _ Shared03.fact1 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact942 : ¬(SecondCountableTopology (sp19)) :=
  propLogic57 _ _ _ Shared03.fact4 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact943 : BaireSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  have h2234 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  have h2235 : Nonempty (Set.Icc (0 : ℚ) 1) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h2234
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Set.Icc (0 : ℚ) 1) := h2235
  have _h2233 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h2234
    let h_nonempty := h2235
    exact (inferInstance))
  have _h2236 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic64 _ _ _ _ _ _ _ Shared02.fact2 Shared03.fact189 Shared03.fact204 («conditional_rule.product-baire-transfers» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact944 : BaireSpace (sp19) :=
  propLogic55 _ _ _ Shared03.fact8 fact943 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact945 : T0Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic1 _ _ _ Shared02.fact8 Shared03.fact199 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact946 : T0Space (sp19) :=
  propLogic55 _ _ _ Shared03.fact10 fact945 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact947 : TopologyByExample.TDSpace (sp21) :=
  propLogic37 _ _ fact133 («conditional_rule.closed-extension-t-d» (X := (sp41)))
private theorem fact948 : ¬(T1Space (sp21)) :=
  have h2247 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h2247
  have _h2246 : Nonempty (sp41) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t1» (X := (sp41)))
private theorem fact949 : ¬(TopologyByExample.KCSpace (sp21)) :=
  have h2251 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h2251
  have _h2250 : Nonempty (sp41) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp41)))
private theorem fact950 : ¬(T2Space (sp21)) :=
  have h2255 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h2255
  have _h2254 : Nonempty (sp41) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t2» (X := (sp41)))
private theorem fact951 : TopologyByExample.DSpace (sp21) :=
  propLogic37 _ _ fact141 («conditional_rule.closed-extension-d-space» (X := (sp41)))
private theorem fact952 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic40 _ _ fact143 («conditional_rule.closed-extension-well-filtered» (X := (sp41)))
private theorem fact953 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic40 _ _ fact145 («conditional_rule.closed-extension-sober» (X := (sp41)))
private theorem fact954 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic62 _ _ fact147 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp41)))
private theorem fact955 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic63 _ _ _ fact149 («conditional_rule.closed-extension-scott» (X := (sp41)))
private theorem fact956 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic40 _ _ fact151 («conditional_rule.closed-extension-b-space» (X := (sp41)))
private theorem fact957 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic40 _ _ fact153 («conditional_rule.closed-extension-c-space» (X := (sp41)))
private theorem fact958 : ¬(TopologyByExample.CoreCompactSpace (sp21)) :=
  propLogic40 _ _ fact154 («conditional_rule.closed-extension-core-compact» (X := (sp41)))
private theorem fact959 : ¬(CompactSpace (sp21)) :=
  propLogic40 _ _ fact155 («conditional_rule.closed-extension-compact» (X := (sp41)))
private theorem fact960 : ¬(LocallyCompactSpace (sp21)) :=
  propLogic40 _ _ fact156 («conditional_rule.closed-extension-locally-compact» (X := (sp41)))
private theorem fact961 : ¬(PrespectralSpace (sp21)) :=
  propLogic40 _ _ fact157 («conditional_rule.closed-extension-compact-open-basis» (X := (sp41)))
private theorem fact962 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic40 _ _ fact159 («conditional_rule.closed-extension-coherent» (X := (sp41)))
private theorem fact963 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic40 _ _ fact161 («conditional_rule.closed-extension-noetherian» (X := (sp41)))
private theorem fact964 : ¬(ZeroDimensionalSpace (sp21)) :=
  have h2285 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h2285
  have _h2284 : Nonempty (sp41) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp41)))
private theorem fact965 : ¬(Finite (sp21)) :=
  propLogic40 _ _ fact165 («conditional_rule.closed-extension-finite» (X := (sp41)))
private theorem fact966 : Countable (sp21) :=
  propLogic37 _ _ fact167 («conditional_rule.closed-extension-countable» (X := (sp41)))
private theorem fact967 : ¬(FirstCountableTopology (sp21)) :=
  propLogic40 _ _ fact169 («conditional_rule.closed-extension-first-countable» (X := (sp41)))
private theorem fact968 : ¬(SecondCountableTopology (sp21)) :=
  propLogic40 _ _ fact171 («conditional_rule.closed-extension-second-countable» (X := (sp41)))
private theorem fact969 : BaireSpace (sp21) :=
  propLogic42 _ («conditional_rule.closed-extension-baire» (X := (sp41)))
private theorem fact970 : T0Space (sp21) :=
  propLogic37 _ _ fact175 («conditional_rule.closed-extension-t0» (X := (sp41)))
private theorem fact971 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic41 _ _ _ fact176 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact972 : ¬(T1Space (sp37)) :=
  propLogic41 _ _ _ fact178 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact973 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic41 _ _ _ fact180 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact974 : ¬(T2Space (sp37)) :=
  propLogic41 _ _ _ fact182 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact975 : TopologyByExample.DSpace (sp37) :=
  propLogic54 _ _ _ Shared03.fact24 fact185 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact976 : TopologyByExample.WellFilteredSpace (sp37) :=
  propLogic54 _ _ _ Shared03.fact29 fact190 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact977 : TopologyByExample.SoberSpace (sp37) :=
  propLogic54 _ _ _ Shared03.fact21 fact189 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact978 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic43 _ _ _ Shared03.fact2 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact979 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic43 _ _ _ Shared03.fact28 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact980 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic43 _ _ _ Shared03.fact6 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact981 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic43 _ _ _ Shared03.fact5 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact982 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic43 _ _ _ Shared03.fact22 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact983 : ¬(CompactSpace (sp37)) :=
  propLogic43 _ _ _ Shared03.fact18 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact984 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic43 _ _ _ Shared03.fact19 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact985 : ¬(PrespectralSpace (sp37)) :=
  propLogic43 _ _ _ Shared03.fact20 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact986 : ¬(TopologyByExample.CoherentSpace (sp37)) :=
  propLogic41 _ _ _ fact209 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact987 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic43 _ _ _ Shared03.fact26 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact988 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic41 _ _ _ fact213 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact989 : ¬(Finite (sp37)) :=
  propLogic43 _ _ _ Shared03.fact25 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact990 : Countable (sp37) :=
  propLogic54 _ _ _ Shared03.fact3 fact218 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact991 : ¬(FirstCountableTopology (sp37)) :=
  propLogic43 _ _ _ Shared03.fact1 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact992 : ¬(SecondCountableTopology (sp37)) :=
  propLogic43 _ _ _ Shared03.fact4 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact993 : BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  have _h2345 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h2346 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic65 _ _ _ _ _ _ _ Shared02.fact208 Shared01.fact197 Shared01.fact200 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact994 : BaireSpace (sp37) :=
  propLogic54 _ _ _ Shared03.fact8 fact993 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact995 : T0Space (sp37) :=
  propLogic54 _ _ _ Shared03.fact10 fact227 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact996 : BaireSpace (sp50) :=
  have _h2352 : Nonempty TopologyByExample.ArensSpace := inferInstance
  have _h2353 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic64 _ _ _ _ _ _ _ Shared03.fact8 Shared03.fact189 Shared03.fact204 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact997 : TopologyByExample.TDSpace (sp57) :=
  propLogic58 _ _ _ Shared03.fact27 Shared03.fact262 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact998 : T1Space (sp57) :=
  propLogic58 _ _ _ Shared03.fact23 Shared03.fact258 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact999 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic51 _ _ _ Shared03.fact276 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1000 : ¬(T2Space (sp57)) :=
  propLogic51 _ _ _ Shared03.fact281 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1001 : TopologyByExample.DSpace (sp57) :=
  propLogic58 _ _ _ Shared03.fact24 Shared03.fact274 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1002 : TopologyByExample.WellFilteredSpace (sp57) :=
  propLogic58 _ _ _ Shared03.fact29 Shared03.fact283 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1003 : TopologyByExample.SoberSpace (sp57) :=
  propLogic58 _ _ _ Shared03.fact21 Shared03.fact279 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1004 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic49 _ _ _ Shared03.fact2 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1005 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic49 _ _ _ Shared03.fact28 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1006 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic49 _ _ _ Shared03.fact6 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1007 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic49 _ _ _ Shared03.fact5 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1008 : ¬(TopologyByExample.CoreCompactSpace (sp57)) :=
  propLogic49 _ _ _ Shared03.fact22 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1009 : ¬(CompactSpace (sp57)) :=
  propLogic49 _ _ _ Shared03.fact18 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1010 : ¬(LocallyCompactSpace (sp57)) :=
  propLogic49 _ _ _ Shared03.fact19 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1011 : ¬(PrespectralSpace (sp57)) :=
  propLogic49 _ _ _ Shared03.fact20 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1012 : ¬(TopologyByExample.CoherentSpace (sp57)) :=
  propLogic51 _ _ _ Shared03.fact267 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1013 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic49 _ _ _ Shared03.fact26 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1014 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic51 _ _ _ Shared03.fact284 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1015 : ¬(Finite (sp57)) :=
  propLogic49 _ _ _ Shared03.fact25 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1016 : Countable (sp57) :=
  propLogic58 _ _ _ Shared03.fact3 Shared03.fact273 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1017 : ¬(FirstCountableTopology (sp57)) :=
  propLogic49 _ _ _ Shared03.fact1 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1018 : ¬(SecondCountableTopology (sp57)) :=
  propLogic49 _ _ _ Shared03.fact4 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1019 : BaireSpace (sp57) :=
  propLogic58 _ _ _ Shared03.fact8 Shared03.fact266 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1020 : T0Space (sp57) :=
  propLogic58 _ _ _ Shared03.fact10 Shared03.fact280 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1021 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic40 _ _ fact312 («conditional_rule.closed-extension-t-d» (X := (sp1)))
private theorem fact1022 : ¬(T1Space (sp0)) :=
  have h2407 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h2407
  have _h2406 : Nonempty (sp1) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t1» (X := (sp1)))
private theorem fact1023 : ¬(TopologyByExample.KCSpace (sp0)) :=
  have h2411 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h2411
  have _h2410 : Nonempty (sp1) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp1)))
private theorem fact1024 : ¬(T2Space (sp0)) :=
  have h2415 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h2415
  have _h2414 : Nonempty (sp1) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t2» (X := (sp1)))
private theorem fact1025 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic40 _ _ fact318 («conditional_rule.closed-extension-d-space» (X := (sp1)))
private theorem fact1026 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic40 _ _ fact321 («conditional_rule.closed-extension-well-filtered» (X := (sp1)))
private theorem fact1027 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic40 _ _ fact324 («conditional_rule.closed-extension-sober» (X := (sp1)))
private theorem fact1028 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic62 _ _ fact325 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp1)))
private theorem fact1029 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic63 _ _ _ fact328 («conditional_rule.closed-extension-scott» (X := (sp1)))
private theorem fact1030 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic40 _ _ fact331 («conditional_rule.closed-extension-b-space» (X := (sp1)))
private theorem fact1031 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic40 _ _ fact334 («conditional_rule.closed-extension-c-space» (X := (sp1)))
private theorem fact1032 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic37 _ _ fact338 («conditional_rule.closed-extension-core-compact» (X := (sp1)))
private theorem fact1033 : ¬(CompactSpace (sp0)) :=
  propLogic40 _ _ fact341 («conditional_rule.closed-extension-compact» (X := (sp1)))
private theorem fact1034 : LocallyCompactSpace (sp0) :=
  propLogic37 _ _ fact345 («conditional_rule.closed-extension-locally-compact» (X := (sp1)))
private theorem fact1035 : PrespectralSpace (sp0) :=
  propLogic37 _ _ fact349 («conditional_rule.closed-extension-compact-open-basis» (X := (sp1)))
private theorem fact1036 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic40 _ _ fact352 («conditional_rule.closed-extension-coherent» (X := (sp1)))
private theorem fact1037 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic40 _ _ fact355 («conditional_rule.closed-extension-noetherian» (X := (sp1)))
private theorem fact1038 : ¬(ZeroDimensionalSpace (sp0)) :=
  have h2445 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h2445
  have _h2444 : Nonempty (sp1) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp1)))
private theorem fact1039 : ¬(Finite (sp0)) :=
  propLogic40 _ _ fact357 («conditional_rule.closed-extension-finite» (X := (sp1)))
private theorem fact1040 : Countable (sp0) :=
  propLogic37 _ _ fact361 («conditional_rule.closed-extension-countable» (X := (sp1)))
private theorem fact1041 : ¬(FirstCountableTopology (sp0)) :=
  propLogic40 _ _ fact364 («conditional_rule.closed-extension-first-countable» (X := (sp1)))
private theorem fact1042 : ¬(SecondCountableTopology (sp0)) :=
  propLogic40 _ _ fact367 («conditional_rule.closed-extension-second-countable» (X := (sp1)))
private theorem fact1043 : BaireSpace (sp0) :=
  propLogic42 _ («conditional_rule.closed-extension-baire» (X := (sp1)))
private theorem fact1044 : T0Space (sp0) :=
  propLogic37 _ _ fact374 («conditional_rule.closed-extension-t0» (X := (sp1)))
private theorem fact1045 : TopologyByExample.TDSpace (sp3) :=
  propLogic37 _ _ fact377 («conditional_rule.closed-extension-t-d» (X := (sp8)))
private theorem fact1046 : ¬(T1Space (sp3)) :=
  have h2464 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h2464
  have h2465 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  let : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := h2465
  have h2463 : Nonempty ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) := inferInstance
  let : Nonempty ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) := h2463
  have _h2462 : Nonempty (sp8) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t1» (X := (sp8)))
private theorem fact1047 : ¬(TopologyByExample.KCSpace (sp3)) :=
  have h2470 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h2470
  have h2471 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  let : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := h2471
  have h2469 : Nonempty ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) := inferInstance
  let : Nonempty ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) := h2469
  have _h2468 : Nonempty (sp8) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp8)))
private theorem fact1048 : ¬(T2Space (sp3)) :=
  have h2476 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h2476
  have h2477 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  let : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := h2477
  have h2475 : Nonempty ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) := inferInstance
  let : Nonempty ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) := h2475
  have _h2474 : Nonempty (sp8) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t2» (X := (sp8)))
private theorem fact1049 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic40 _ _ fact317 («conditional_rule.closed-extension-d-space» (X := (sp8)))
private theorem fact1050 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic40 _ _ fact320 («conditional_rule.closed-extension-well-filtered» (X := (sp8)))
private theorem fact1051 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic40 _ _ fact323 («conditional_rule.closed-extension-sober» (X := (sp8)))
private theorem fact1052 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic62 _ _ fact385 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp8)))
private theorem fact1053 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic63 _ _ _ fact327 («conditional_rule.closed-extension-scott» (X := (sp8)))
private theorem fact1054 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic40 _ _ fact330 («conditional_rule.closed-extension-b-space» (X := (sp8)))
private theorem fact1055 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic40 _ _ fact333 («conditional_rule.closed-extension-c-space» (X := (sp8)))
private theorem fact1056 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic37 _ _ fact337 («conditional_rule.closed-extension-core-compact» (X := (sp8)))
private theorem fact1057 : ¬(CompactSpace (sp3)) :=
  propLogic40 _ _ fact340 («conditional_rule.closed-extension-compact» (X := (sp8)))
private theorem fact1058 : LocallyCompactSpace (sp3) :=
  propLogic37 _ _ fact344 («conditional_rule.closed-extension-locally-compact» (X := (sp8)))
private theorem fact1059 : PrespectralSpace (sp3) :=
  propLogic37 _ _ fact348 («conditional_rule.closed-extension-compact-open-basis» (X := (sp8)))
private theorem fact1060 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic40 _ _ fact351 («conditional_rule.closed-extension-coherent» (X := (sp8)))
private theorem fact1061 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic40 _ _ fact354 («conditional_rule.closed-extension-noetherian» (X := (sp8)))
private theorem fact1062 : ¬(ZeroDimensionalSpace (sp3)) :=
  have h2508 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h2508
  have h2509 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  let : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := h2509
  have h2507 : Nonempty ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) := inferInstance
  let : Nonempty ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) := h2507
  have _h2506 : Nonempty (sp8) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp8)))
private theorem fact1063 : ¬(Finite (sp3)) :=
  propLogic40 _ _ fact389 («conditional_rule.closed-extension-finite» (X := (sp8)))
private theorem fact1064 : Countable (sp3) :=
  propLogic37 _ _ fact360 («conditional_rule.closed-extension-countable» (X := (sp8)))
private theorem fact1065 : ¬(FirstCountableTopology (sp3)) :=
  propLogic40 _ _ fact363 («conditional_rule.closed-extension-first-countable» (X := (sp8)))
private theorem fact1066 : ¬(SecondCountableTopology (sp3)) :=
  propLogic40 _ _ fact366 («conditional_rule.closed-extension-second-countable» (X := (sp8)))
private theorem fact1067 : BaireSpace (sp3) :=
  propLogic42 _ («conditional_rule.closed-extension-baire» (X := (sp8)))
private theorem fact1068 : T0Space (sp3) :=
  propLogic37 _ _ fact373 («conditional_rule.closed-extension-t0» (X := (sp8)))
private theorem fact1069 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic40 _ _ fact391 («conditional_rule.closed-extension-t-d» (X := (sp7)))
private theorem fact1070 : ¬(T1Space (sp2)) :=
  have h2528 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h2528
  have h2529 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  let : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := h2529
  have h2527 : Nonempty ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) := inferInstance
  let : Nonempty ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) := h2527
  have _h2526 : Nonempty (sp7) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t1» (X := (sp7)))
private theorem fact1071 : ¬(TopologyByExample.KCSpace (sp2)) :=
  have h2534 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h2534
  have h2535 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  let : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := h2535
  have h2533 : Nonempty ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) := inferInstance
  let : Nonempty ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) := h2533
  have _h2532 : Nonempty (sp7) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp7)))
private theorem fact1072 : ¬(T2Space (sp2)) :=
  have h2540 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h2540
  have h2541 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  let : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := h2541
  have h2539 : Nonempty ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) := inferInstance
  let : Nonempty ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) := h2539
  have _h2538 : Nonempty (sp7) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t2» (X := (sp7)))
private theorem fact1073 : TopologyByExample.DSpace (sp2) :=
  propLogic37 _ _ fact400 («conditional_rule.closed-extension-d-space» (X := (sp7)))
private theorem fact1074 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic40 _ _ fact402 («conditional_rule.closed-extension-well-filtered» (X := (sp7)))
private theorem fact1075 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic40 _ _ fact404 («conditional_rule.closed-extension-sober» (X := (sp7)))
private theorem fact1076 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic62 _ _ fact406 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp7)))
private theorem fact1077 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic63 _ _ _ fact408 («conditional_rule.closed-extension-scott» (X := (sp7)))
private theorem fact1078 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic40 _ _ fact410 («conditional_rule.closed-extension-b-space» (X := (sp7)))
private theorem fact1079 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic40 _ _ fact412 («conditional_rule.closed-extension-c-space» (X := (sp7)))
private theorem fact1080 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic37 _ _ fact414 («conditional_rule.closed-extension-core-compact» (X := (sp7)))
private theorem fact1081 : ¬(CompactSpace (sp2)) :=
  propLogic40 _ _ fact415 («conditional_rule.closed-extension-compact» (X := (sp7)))
private theorem fact1082 : LocallyCompactSpace (sp2) :=
  propLogic37 _ _ fact417 («conditional_rule.closed-extension-locally-compact» (X := (sp7)))
private theorem fact1083 : PrespectralSpace (sp2) :=
  propLogic37 _ _ fact419 («conditional_rule.closed-extension-compact-open-basis» (X := (sp7)))
private theorem fact1084 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic40 _ _ fact420 («conditional_rule.closed-extension-coherent» (X := (sp7)))
private theorem fact1085 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic40 _ _ fact421 («conditional_rule.closed-extension-noetherian» (X := (sp7)))
private theorem fact1086 : ¬(ZeroDimensionalSpace (sp2)) :=
  have h2572 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h2572
  have h2573 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  let : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := h2573
  have h2571 : Nonempty ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) := inferInstance
  let : Nonempty ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) := h2571
  have _h2570 : Nonempty (sp7) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp7)))
private theorem fact1087 : ¬(Finite (sp2)) :=
  propLogic40 _ _ fact425 («conditional_rule.closed-extension-finite» (X := (sp7)))
private theorem fact1088 : Countable (sp2) :=
  propLogic37 _ _ fact427 («conditional_rule.closed-extension-countable» (X := (sp7)))
private theorem fact1089 : ¬(FirstCountableTopology (sp2)) :=
  propLogic40 _ _ fact429 («conditional_rule.closed-extension-first-countable» (X := (sp7)))
private theorem fact1090 : ¬(SecondCountableTopology (sp2)) :=
  propLogic40 _ _ fact431 («conditional_rule.closed-extension-second-countable» (X := (sp7)))
private theorem fact1091 : BaireSpace (sp2) :=
  propLogic42 _ («conditional_rule.closed-extension-baire» (X := (sp7)))
private theorem fact1092 : T0Space (sp2) :=
  propLogic37 _ _ fact435 («conditional_rule.closed-extension-t0» (X := (sp7)))
private theorem fact1093 : TopologyByExample.TDSpace (sp16) :=
  propLogic37 _ _ fact436 («conditional_rule.closed-extension-t-d» (X := (sp28)))
private theorem fact1094 : ¬(T1Space (sp16)) :=
  have h2591 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h2591
  have _h2590 : Nonempty (sp28) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t1» (X := (sp28)))
private theorem fact1095 : ¬(TopologyByExample.KCSpace (sp16)) :=
  have h2595 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h2595
  have _h2594 : Nonempty (sp28) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp28)))
private theorem fact1096 : ¬(T2Space (sp16)) :=
  have h2599 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h2599
  have _h2598 : Nonempty (sp28) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t2» (X := (sp28)))
private theorem fact1097 : TopologyByExample.DSpace (sp16) :=
  propLogic37 _ _ fact440 («conditional_rule.closed-extension-d-space» (X := (sp28)))
private theorem fact1098 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic40 _ _ fact441 («conditional_rule.closed-extension-well-filtered» (X := (sp28)))
private theorem fact1099 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic40 _ _ fact442 («conditional_rule.closed-extension-sober» (X := (sp28)))
private theorem fact1100 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic62 _ _ fact443 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp28)))
private theorem fact1101 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic63 _ _ _ fact444 («conditional_rule.closed-extension-scott» (X := (sp28)))
private theorem fact1102 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic40 _ _ fact445 («conditional_rule.closed-extension-b-space» (X := (sp28)))
private theorem fact1103 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic40 _ _ fact446 («conditional_rule.closed-extension-c-space» (X := (sp28)))
private theorem fact1104 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic37 _ _ fact448 («conditional_rule.closed-extension-core-compact» (X := (sp28)))
private theorem fact1105 : ¬(CompactSpace (sp16)) :=
  propLogic40 _ _ fact449 («conditional_rule.closed-extension-compact» (X := (sp28)))
private theorem fact1106 : LocallyCompactSpace (sp16) :=
  propLogic37 _ _ fact451 («conditional_rule.closed-extension-locally-compact» (X := (sp28)))
private theorem fact1107 : PrespectralSpace (sp16) :=
  propLogic37 _ _ fact453 («conditional_rule.closed-extension-compact-open-basis» (X := (sp28)))
private theorem fact1108 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic40 _ _ fact454 («conditional_rule.closed-extension-coherent» (X := (sp28)))
private theorem fact1109 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic40 _ _ fact455 («conditional_rule.closed-extension-noetherian» (X := (sp28)))
private theorem fact1110 : ¬(ZeroDimensionalSpace (sp16)) :=
  have h2629 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h2629
  have _h2628 : Nonempty (sp28) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp28)))
private theorem fact1111 : ¬(Finite (sp16)) :=
  propLogic40 _ _ fact457 («conditional_rule.closed-extension-finite» (X := (sp28)))
private theorem fact1112 : Countable (sp16) :=
  propLogic37 _ _ fact458 («conditional_rule.closed-extension-countable» (X := (sp28)))
private theorem fact1113 : ¬(FirstCountableTopology (sp16)) :=
  propLogic40 _ _ fact459 («conditional_rule.closed-extension-first-countable» (X := (sp28)))
private theorem fact1114 : ¬(SecondCountableTopology (sp16)) :=
  propLogic40 _ _ fact460 («conditional_rule.closed-extension-second-countable» (X := (sp28)))
private theorem fact1115 : BaireSpace (sp16) :=
  propLogic42 _ («conditional_rule.closed-extension-baire» (X := (sp28)))
private theorem fact1116 : T0Space (sp16) :=
  propLogic37 _ _ fact462 («conditional_rule.closed-extension-t0» (X := (sp28)))
private theorem fact1117 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic40 _ _ fact463 («conditional_rule.closed-extension-t-d» (X := (sp9)))
private theorem fact1118 : ¬(T1Space (sp4)) :=
  have h2648 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  let : Nonempty TopologyByExample.PosetTwoZeros := h2648
  have h2649 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h2649
  have h2647 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  let : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := h2647
  have _h2646 : Nonempty (sp9) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t1» (X := (sp9)))
private theorem fact1119 : ¬(TopologyByExample.KCSpace (sp4)) :=
  have h2654 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  let : Nonempty TopologyByExample.PosetTwoZeros := h2654
  have h2655 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h2655
  have h2653 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  let : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := h2653
  have _h2652 : Nonempty (sp9) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp9)))
private theorem fact1120 : ¬(T2Space (sp4)) :=
  have h2660 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  let : Nonempty TopologyByExample.PosetTwoZeros := h2660
  have h2661 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h2661
  have h2659 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  let : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := h2659
  have _h2658 : Nonempty (sp9) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t2» (X := (sp9)))
private theorem fact1121 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic40 _ _ fact467 («conditional_rule.closed-extension-d-space» (X := (sp9)))
private theorem fact1122 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic40 _ _ fact468 («conditional_rule.closed-extension-well-filtered» (X := (sp9)))
private theorem fact1123 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic40 _ _ fact469 («conditional_rule.closed-extension-sober» (X := (sp9)))
private theorem fact1124 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic62 _ _ fact470 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp9)))
private theorem fact1125 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic63 _ _ _ fact471 («conditional_rule.closed-extension-scott» (X := (sp9)))
private theorem fact1126 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic40 _ _ fact472 («conditional_rule.closed-extension-b-space» (X := (sp9)))
private theorem fact1127 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic40 _ _ fact473 («conditional_rule.closed-extension-c-space» (X := (sp9)))
private theorem fact1128 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic37 _ _ fact475 («conditional_rule.closed-extension-core-compact» (X := (sp9)))
private theorem fact1129 : CompactSpace (sp4) :=
  propLogic37 _ _ fact478 («conditional_rule.closed-extension-compact» (X := (sp9)))
private theorem fact1130 : LocallyCompactSpace (sp4) :=
  propLogic37 _ _ fact480 («conditional_rule.closed-extension-locally-compact» (X := (sp9)))
private theorem fact1131 : PrespectralSpace (sp4) :=
  propLogic37 _ _ fact482 («conditional_rule.closed-extension-compact-open-basis» (X := (sp9)))
private theorem fact1132 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic40 _ _ fact483 («conditional_rule.closed-extension-coherent» (X := (sp9)))
private theorem fact1133 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic40 _ _ fact485 («conditional_rule.closed-extension-noetherian» (X := (sp9)))
private theorem fact1134 : ¬(ZeroDimensionalSpace (sp4)) :=
  have h2692 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  let : Nonempty TopologyByExample.PosetTwoZeros := h2692
  have h2693 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h2693
  have h2691 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  let : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := h2691
  have _h2690 : Nonempty (sp9) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp9)))
private theorem fact1135 : ¬(Finite (sp4)) :=
  propLogic40 _ _ fact487 («conditional_rule.closed-extension-finite» (X := (sp9)))
private theorem fact1136 : Countable (sp4) :=
  propLogic37 _ _ fact488 («conditional_rule.closed-extension-countable» (X := (sp9)))
private theorem fact1137 : ¬(FirstCountableTopology (sp4)) :=
  propLogic40 _ _ fact489 («conditional_rule.closed-extension-first-countable» (X := (sp9)))
private theorem fact1138 : ¬(SecondCountableTopology (sp4)) :=
  propLogic40 _ _ fact490 («conditional_rule.closed-extension-second-countable» (X := (sp9)))
private theorem fact1139 : BaireSpace (sp4) :=
  propLogic42 _ («conditional_rule.closed-extension-baire» (X := (sp9)))
private theorem fact1140 : T0Space (sp4) :=
  propLogic37 _ _ fact492 («conditional_rule.closed-extension-t0» (X := (sp9)))
private theorem fact1141 : TopologyByExample.TDSpace (sp17) :=
  propLogic37 _ _ fact493 («conditional_rule.closed-extension-t-d» (X := (sp29)))
private theorem fact1142 : ¬(T1Space (sp17)) :=
  have h2711 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  let : Nonempty TopologyByExample.PosetTwoZeros := h2711
  have _h2710 : Nonempty (sp29) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t1» (X := (sp29)))
private theorem fact1143 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have h2715 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  let : Nonempty TopologyByExample.PosetTwoZeros := h2715
  have _h2714 : Nonempty (sp29) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp29)))
private theorem fact1144 : ¬(T2Space (sp17)) :=
  have h2719 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  let : Nonempty TopologyByExample.PosetTwoZeros := h2719
  have _h2718 : Nonempty (sp29) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t2» (X := (sp29)))
private theorem fact1145 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic40 _ _ fact497 («conditional_rule.closed-extension-d-space» (X := (sp29)))
private theorem fact1146 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic40 _ _ fact498 («conditional_rule.closed-extension-well-filtered» (X := (sp29)))
private theorem fact1147 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic40 _ _ fact499 («conditional_rule.closed-extension-sober» (X := (sp29)))
private theorem fact1148 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic62 _ _ fact500 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp29)))
private theorem fact1149 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic63 _ _ _ fact501 («conditional_rule.closed-extension-scott» (X := (sp29)))
private theorem fact1150 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic40 _ _ fact502 («conditional_rule.closed-extension-b-space» (X := (sp29)))
private theorem fact1151 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic40 _ _ fact503 («conditional_rule.closed-extension-c-space» (X := (sp29)))
private theorem fact1152 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic37 _ _ fact504 («conditional_rule.closed-extension-core-compact» (X := (sp29)))
private theorem fact1153 : CompactSpace (sp17) :=
  propLogic37 _ _ fact505 («conditional_rule.closed-extension-compact» (X := (sp29)))
private theorem fact1154 : LocallyCompactSpace (sp17) :=
  propLogic37 _ _ fact506 («conditional_rule.closed-extension-locally-compact» (X := (sp29)))
private theorem fact1155 : PrespectralSpace (sp17) :=
  propLogic37 _ _ fact507 («conditional_rule.closed-extension-compact-open-basis» (X := (sp29)))
private theorem fact1156 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic40 _ _ fact508 («conditional_rule.closed-extension-coherent» (X := (sp29)))
private theorem fact1157 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic40 _ _ fact509 («conditional_rule.closed-extension-noetherian» (X := (sp29)))
private theorem fact1158 : ¬(ZeroDimensionalSpace (sp17)) :=
  have h2749 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  let : Nonempty TopologyByExample.PosetTwoZeros := h2749
  have _h2748 : Nonempty (sp29) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp29)))
private theorem fact1159 : ¬(Finite (sp17)) :=
  propLogic40 _ _ fact511 («conditional_rule.closed-extension-finite» (X := (sp29)))
private theorem fact1160 : Countable (sp17) :=
  propLogic37 _ _ fact512 («conditional_rule.closed-extension-countable» (X := (sp29)))
private theorem fact1161 : ¬(FirstCountableTopology (sp17)) :=
  propLogic40 _ _ fact513 («conditional_rule.closed-extension-first-countable» (X := (sp29)))
private theorem fact1162 : ¬(SecondCountableTopology (sp17)) :=
  propLogic40 _ _ fact514 («conditional_rule.closed-extension-second-countable» (X := (sp29)))
private theorem fact1163 : BaireSpace (sp17) :=
  propLogic42 _ («conditional_rule.closed-extension-baire» (X := (sp29)))
private theorem fact1164 : T0Space (sp17) :=
  propLogic37 _ _ fact516 («conditional_rule.closed-extension-t0» (X := (sp29)))
private theorem fact1165 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic40 _ _ fact517 («conditional_rule.closed-extension-t-d» (X := (sp25)))
private theorem fact1166 : ¬(T1Space (sp13)) :=
  have h2767 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h2767
  have _h2766 : Nonempty (sp25) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t1» (X := (sp25)))
private theorem fact1167 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have h2771 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h2771
  have _h2770 : Nonempty (sp25) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp25)))
private theorem fact1168 : ¬(T2Space (sp13)) :=
  have h2775 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h2775
  have _h2774 : Nonempty (sp25) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t2» (X := (sp25)))
private theorem fact1169 : TopologyByExample.DSpace (sp13) :=
  propLogic37 _ _ fact521 («conditional_rule.closed-extension-d-space» (X := (sp25)))
private theorem fact1170 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic40 _ _ fact522 («conditional_rule.closed-extension-well-filtered» (X := (sp25)))
private theorem fact1171 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic40 _ _ fact523 («conditional_rule.closed-extension-sober» (X := (sp25)))
private theorem fact1172 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic62 _ _ fact524 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp25)))
private theorem fact1173 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic63 _ _ _ fact525 («conditional_rule.closed-extension-scott» (X := (sp25)))
private theorem fact1174 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic40 _ _ fact526 («conditional_rule.closed-extension-b-space» (X := (sp25)))
private theorem fact1175 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic40 _ _ fact527 («conditional_rule.closed-extension-c-space» (X := (sp25)))
private theorem fact1176 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic37 _ _ fact528 («conditional_rule.closed-extension-core-compact» (X := (sp25)))
private theorem fact1177 : CompactSpace (sp13) :=
  propLogic37 _ _ fact530 («conditional_rule.closed-extension-compact» (X := (sp25)))
private theorem fact1178 : LocallyCompactSpace (sp13) :=
  propLogic37 _ _ fact531 («conditional_rule.closed-extension-locally-compact» (X := (sp25)))
private theorem fact1179 : PrespectralSpace (sp13) :=
  propLogic37 _ _ fact532 («conditional_rule.closed-extension-compact-open-basis» (X := (sp25)))
private theorem fact1180 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic40 _ _ fact533 («conditional_rule.closed-extension-coherent» (X := (sp25)))
private theorem fact1181 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic40 _ _ fact534 («conditional_rule.closed-extension-noetherian» (X := (sp25)))
private theorem fact1182 : ¬(ZeroDimensionalSpace (sp13)) :=
  have h2805 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h2805
  have _h2804 : Nonempty (sp25) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp25)))
private theorem fact1183 : ¬(Finite (sp13)) :=
  propLogic40 _ _ fact536 («conditional_rule.closed-extension-finite» (X := (sp25)))
private theorem fact1184 : Countable (sp13) :=
  propLogic37 _ _ fact537 («conditional_rule.closed-extension-countable» (X := (sp25)))
private theorem fact1185 : ¬(FirstCountableTopology (sp13)) :=
  propLogic40 _ _ fact538 («conditional_rule.closed-extension-first-countable» (X := (sp25)))
private theorem fact1186 : ¬(SecondCountableTopology (sp13)) :=
  propLogic40 _ _ fact539 («conditional_rule.closed-extension-second-countable» (X := (sp25)))
private theorem fact1187 : BaireSpace (sp13) :=
  propLogic42 _ («conditional_rule.closed-extension-baire» (X := (sp25)))
private theorem fact1188 : T0Space (sp13) :=
  propLogic37 _ _ fact541 («conditional_rule.closed-extension-t0» (X := (sp25)))
private theorem fact1189 : TopologyByExample.TDSpace (sp32) :=
  propLogic37 _ _ fact132 («conditional_rule.closed-extension-t-d» (X := (sp48)))
private theorem fact1190 : ¬(T1Space (sp32)) :=
  have h2823 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  let : Nonempty TopologyByExample.PosetTwoZeros := h2823
  have h2824 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h2824
  have _h2822 : Nonempty (sp48) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t1» (X := (sp48)))
private theorem fact1191 : ¬(TopologyByExample.KCSpace (sp32)) :=
  have h2828 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  let : Nonempty TopologyByExample.PosetTwoZeros := h2828
  have h2829 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h2829
  have _h2827 : Nonempty (sp48) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp48)))
private theorem fact1192 : ¬(T2Space (sp32)) :=
  have h2833 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  let : Nonempty TopologyByExample.PosetTwoZeros := h2833
  have h2834 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h2834
  have _h2832 : Nonempty (sp48) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t2» (X := (sp48)))
private theorem fact1193 : TopologyByExample.DSpace (sp32) :=
  propLogic37 _ _ fact140 («conditional_rule.closed-extension-d-space» (X := (sp48)))
private theorem fact1194 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic40 _ _ fact142 («conditional_rule.closed-extension-well-filtered» (X := (sp48)))
private theorem fact1195 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic40 _ _ fact144 («conditional_rule.closed-extension-sober» (X := (sp48)))
private theorem fact1196 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic62 _ _ fact146 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp48)))
private theorem fact1197 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic63 _ _ _ fact148 («conditional_rule.closed-extension-scott» (X := (sp48)))
private theorem fact1198 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic40 _ _ fact150 («conditional_rule.closed-extension-b-space» (X := (sp48)))
private theorem fact1199 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic40 _ _ fact152 («conditional_rule.closed-extension-c-space» (X := (sp48)))
private theorem fact1200 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic37 _ _ fact447 («conditional_rule.closed-extension-core-compact» (X := (sp48)))
private theorem fact1201 : CompactSpace (sp32) :=
  propLogic37 _ _ fact529 («conditional_rule.closed-extension-compact» (X := (sp48)))
private theorem fact1202 : LocallyCompactSpace (sp32) :=
  propLogic37 _ _ fact450 («conditional_rule.closed-extension-locally-compact» (X := (sp48)))
private theorem fact1203 : PrespectralSpace (sp32) :=
  propLogic37 _ _ fact452 («conditional_rule.closed-extension-compact-open-basis» (X := (sp48)))
private theorem fact1204 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic40 _ _ fact158 («conditional_rule.closed-extension-coherent» (X := (sp48)))
private theorem fact1205 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic40 _ _ fact160 («conditional_rule.closed-extension-noetherian» (X := (sp48)))
private theorem fact1206 : ¬(ZeroDimensionalSpace (sp32)) :=
  have h2864 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  let : Nonempty TopologyByExample.PosetTwoZeros := h2864
  have h2865 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h2865
  have _h2863 : Nonempty (sp48) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp48)))
private theorem fact1207 : ¬(Finite (sp32)) :=
  propLogic40 _ _ fact164 («conditional_rule.closed-extension-finite» (X := (sp48)))
private theorem fact1208 : Countable (sp32) :=
  propLogic37 _ _ fact166 («conditional_rule.closed-extension-countable» (X := (sp48)))
private theorem fact1209 : ¬(FirstCountableTopology (sp32)) :=
  propLogic40 _ _ fact168 («conditional_rule.closed-extension-first-countable» (X := (sp48)))
private theorem fact1210 : ¬(SecondCountableTopology (sp32)) :=
  propLogic40 _ _ fact170 («conditional_rule.closed-extension-second-countable» (X := (sp48)))
private theorem fact1211 : BaireSpace (sp32) :=
  propLogic42 _ («conditional_rule.closed-extension-baire» (X := (sp48)))
private theorem fact1212 : T0Space (sp32) :=
  propLogic37 _ _ fact174 («conditional_rule.closed-extension-t0» (X := (sp48)))
private theorem fact1213 : TopologyByExample.TDSpace (sp20) :=
  propLogic37 _ _ fact542 («conditional_rule.closed-extension-t-d» (X := (sp40)))
private theorem fact1214 : ¬(T1Space (sp20)) :=
  have h2883 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h2883
  have _h2882 : Nonempty (sp40) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t1» (X := (sp40)))
private theorem fact1215 : ¬(TopologyByExample.KCSpace (sp20)) :=
  have h2887 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h2887
  have _h2886 : Nonempty (sp40) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp40)))
private theorem fact1216 : ¬(T2Space (sp20)) :=
  have h2891 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h2891
  have _h2890 : Nonempty (sp40) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t2» (X := (sp40)))
private theorem fact1217 : ¬(TopologyByExample.DSpace (sp20)) :=
  propLogic40 _ _ fact546 («conditional_rule.closed-extension-d-space» (X := (sp40)))
private theorem fact1218 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic40 _ _ fact547 («conditional_rule.closed-extension-well-filtered» (X := (sp40)))
private theorem fact1219 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic40 _ _ fact548 («conditional_rule.closed-extension-sober» (X := (sp40)))
private theorem fact1220 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic62 _ _ fact549 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp40)))
private theorem fact1221 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic63 _ _ _ fact550 («conditional_rule.closed-extension-scott» (X := (sp40)))
private theorem fact1222 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic40 _ _ fact551 («conditional_rule.closed-extension-b-space» (X := (sp40)))
private theorem fact1223 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic40 _ _ fact552 («conditional_rule.closed-extension-c-space» (X := (sp40)))
private theorem fact1224 : ¬(TopologyByExample.CoreCompactSpace (sp20)) :=
  propLogic40 _ _ fact553 («conditional_rule.closed-extension-core-compact» (X := (sp40)))
private theorem fact1225 : ¬(CompactSpace (sp20)) :=
  propLogic40 _ _ fact554 («conditional_rule.closed-extension-compact» (X := (sp40)))
private theorem fact1226 : ¬(LocallyCompactSpace (sp20)) :=
  propLogic40 _ _ fact555 («conditional_rule.closed-extension-locally-compact» (X := (sp40)))
private theorem fact1227 : ¬(PrespectralSpace (sp20)) :=
  propLogic40 _ _ fact556 («conditional_rule.closed-extension-compact-open-basis» (X := (sp40)))
private theorem fact1228 : TopologyByExample.CoherentSpace (sp20) :=
  propLogic37 _ _ fact559 («conditional_rule.closed-extension-coherent» (X := (sp40)))
private theorem fact1229 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic40 _ _ fact560 («conditional_rule.closed-extension-noetherian» (X := (sp40)))
private theorem fact1230 : ¬(ZeroDimensionalSpace (sp20)) :=
  have h2921 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h2921
  have _h2920 : Nonempty (sp40) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp40)))
private theorem fact1231 : ¬(Finite (sp20)) :=
  propLogic40 _ _ fact562 («conditional_rule.closed-extension-finite» (X := (sp40)))
private theorem fact1232 : Countable (sp20) :=
  propLogic37 _ _ fact563 («conditional_rule.closed-extension-countable» (X := (sp40)))
private theorem fact1233 : ¬(FirstCountableTopology (sp20)) :=
  propLogic40 _ _ fact564 («conditional_rule.closed-extension-first-countable» (X := (sp40)))
private theorem fact1234 : ¬(SecondCountableTopology (sp20)) :=
  propLogic40 _ _ fact565 («conditional_rule.closed-extension-second-countable» (X := (sp40)))
private theorem fact1235 : BaireSpace (sp20) :=
  propLogic42 _ («conditional_rule.closed-extension-baire» (X := (sp40)))
private theorem fact1236 : T0Space (sp20) :=
  propLogic37 _ _ fact567 («conditional_rule.closed-extension-t0» (X := (sp40)))
private theorem fact1237 : TopologyByExample.TDSpace (sp42) :=
  propLogic37 _ _ fact611 («conditional_rule.closed-extension-t-d» (X := (sp61)))
private theorem fact1238 : ¬(T1Space (sp42)) :=
  have h2939 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h2939
  have _h2938 : Nonempty (sp61) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t1» (X := (sp61)))
private theorem fact1239 : ¬(TopologyByExample.KCSpace (sp42)) :=
  have h2943 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h2943
  have _h2942 : Nonempty (sp61) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp61)))
private theorem fact1240 : ¬(T2Space (sp42)) :=
  have h2947 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h2947
  have _h2946 : Nonempty (sp61) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t2» (X := (sp61)))
private theorem fact1241 : TopologyByExample.DSpace (sp42) :=
  propLogic37 _ _ fact615 («conditional_rule.closed-extension-d-space» (X := (sp61)))
private theorem fact1242 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic40 _ _ fact616 («conditional_rule.closed-extension-well-filtered» (X := (sp61)))
private theorem fact1243 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic40 _ _ fact617 («conditional_rule.closed-extension-sober» (X := (sp61)))
private theorem fact1244 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic62 _ _ fact618 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp61)))
private theorem fact1245 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic63 _ _ _ fact619 («conditional_rule.closed-extension-scott» (X := (sp61)))
private theorem fact1246 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic40 _ _ fact620 («conditional_rule.closed-extension-b-space» (X := (sp61)))
private theorem fact1247 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic40 _ _ fact621 («conditional_rule.closed-extension-c-space» (X := (sp61)))
private theorem fact1248 : ¬(TopologyByExample.CoreCompactSpace (sp42)) :=
  propLogic40 _ _ fact622 («conditional_rule.closed-extension-core-compact» (X := (sp61)))
private theorem fact1249 : ¬(CompactSpace (sp42)) :=
  propLogic40 _ _ fact623 («conditional_rule.closed-extension-compact» (X := (sp61)))
private theorem fact1250 : ¬(LocallyCompactSpace (sp42)) :=
  propLogic40 _ _ fact624 («conditional_rule.closed-extension-locally-compact» (X := (sp61)))
private theorem fact1251 : ¬(PrespectralSpace (sp42)) :=
  propLogic40 _ _ fact625 («conditional_rule.closed-extension-compact-open-basis» (X := (sp61)))
private theorem fact1252 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic37 _ _ fact626 («conditional_rule.closed-extension-coherent» (X := (sp61)))
private theorem fact1253 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic40 _ _ fact627 («conditional_rule.closed-extension-noetherian» (X := (sp61)))
private theorem fact1254 : ¬(ZeroDimensionalSpace (sp42)) :=
  have h2977 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h2977
  have _h2976 : Nonempty (sp61) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp61)))
private theorem fact1255 : ¬(Finite (sp42)) :=
  propLogic40 _ _ fact629 («conditional_rule.closed-extension-finite» (X := (sp61)))
private theorem fact1256 : Countable (sp42) :=
  propLogic37 _ _ fact630 («conditional_rule.closed-extension-countable» (X := (sp61)))
private theorem fact1257 : ¬(FirstCountableTopology (sp42)) :=
  propLogic40 _ _ fact631 («conditional_rule.closed-extension-first-countable» (X := (sp61)))
private theorem fact1258 : ¬(SecondCountableTopology (sp42)) :=
  propLogic40 _ _ fact632 («conditional_rule.closed-extension-second-countable» (X := (sp61)))
private theorem fact1259 : BaireSpace (sp42) :=
  propLogic42 _ («conditional_rule.closed-extension-baire» (X := (sp61)))
private theorem fact1260 : T0Space (sp42) :=
  propLogic37 _ _ fact634 («conditional_rule.closed-extension-t0» (X := (sp61)))
private theorem fact1261 : ¬(TopologyByExample.TDSpace (sp56)) :=
  propLogic51 _ _ _ Shared01.fact193 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1262 : ¬(T1Space (sp56)) :=
  propLogic51 _ _ _ Shared01.fact213 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1263 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic51 _ _ _ Shared01.fact211 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1264 : ¬(T2Space (sp56)) :=
  propLogic51 _ _ _ Shared01.fact214 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1265 : TopologyByExample.DSpace (sp56) :=
  propLogic58 _ _ _ Shared03.fact24 Shared01.fact198 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1266 : TopologyByExample.WellFilteredSpace (sp56) :=
  propLogic58 _ _ _ Shared03.fact29 Shared01.fact200 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1267 : TopologyByExample.SoberSpace (sp56) :=
  propLogic58 _ _ _ Shared03.fact21 Shared01.fact199 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1268 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic49 _ _ _ Shared03.fact2 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1269 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic49 _ _ _ Shared03.fact28 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1270 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic49 _ _ _ Shared03.fact6 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1271 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic49 _ _ _ Shared03.fact5 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1272 : ¬(TopologyByExample.CoreCompactSpace (sp56)) :=
  propLogic49 _ _ _ Shared03.fact22 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1273 : ¬(CompactSpace (sp56)) :=
  propLogic49 _ _ _ Shared03.fact18 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1274 : ¬(LocallyCompactSpace (sp56)) :=
  propLogic49 _ _ _ Shared03.fact19 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1275 : ¬(PrespectralSpace (sp56)) :=
  propLogic49 _ _ _ Shared03.fact20 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1276 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic58 _ _ _ Shared03.fact14 Shared01.fact203 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1277 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic49 _ _ _ Shared03.fact26 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1278 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic51 _ _ _ Shared01.fact216 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1279 : ¬(Finite (sp56)) :=
  propLogic49 _ _ _ Shared03.fact25 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1280 : Countable (sp56) :=
  propLogic58 _ _ _ Shared03.fact3 Shared01.fact207 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1281 : ¬(FirstCountableTopology (sp56)) :=
  propLogic49 _ _ _ Shared03.fact1 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1282 : ¬(SecondCountableTopology (sp56)) :=
  propLogic49 _ _ _ Shared03.fact4 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1283 : BaireSpace (sp56) :=
  propLogic58 _ _ _ Shared03.fact8 Shared01.fact201 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1284 : T0Space (sp56) :=
  propLogic58 _ _ _ Shared03.fact10 Shared01.fact192 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1285 : TopologyByExample.TDSpace (sp58) :=
  propLogic37 _ _ Shared03.fact27 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.ArensSpace)))
private theorem fact1286 : ¬(T1Space (sp58)) :=
  have _h3042 : Nonempty TopologyByExample.ArensSpace := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.ArensSpace)))
private theorem fact1287 : ¬(TopologyByExample.KCSpace (sp58)) :=
  have _h3045 : Nonempty TopologyByExample.ArensSpace := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.ArensSpace)))
private theorem fact1288 : ¬(T2Space (sp58)) :=
  have _h3048 : Nonempty TopologyByExample.ArensSpace := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.ArensSpace)))
private theorem fact1289 : TopologyByExample.DSpace (sp58) :=
  propLogic37 _ _ Shared03.fact24 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.ArensSpace)))
private theorem fact1290 : TopologyByExample.WellFilteredSpace (sp58) :=
  propLogic37 _ _ Shared03.fact29 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.ArensSpace)))
private theorem fact1291 : TopologyByExample.SoberSpace (sp58) :=
  propLogic37 _ _ Shared03.fact21 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.ArensSpace)))
private theorem fact1292 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic62 _ _ Shared03.fact2 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.ArensSpace)))
private theorem fact1293 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic63 _ _ _ Shared03.fact28 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.ArensSpace)))
private theorem fact1294 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic40 _ _ Shared03.fact6 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.ArensSpace)))
private theorem fact1295 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic40 _ _ Shared03.fact5 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.ArensSpace)))
private theorem fact1296 : ¬(TopologyByExample.CoreCompactSpace (sp58)) :=
  propLogic40 _ _ Shared03.fact22 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.ArensSpace)))
private theorem fact1297 : ¬(CompactSpace (sp58)) :=
  propLogic40 _ _ Shared03.fact18 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.ArensSpace)))
private theorem fact1298 : ¬(LocallyCompactSpace (sp58)) :=
  propLogic40 _ _ Shared03.fact19 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.ArensSpace)))
private theorem fact1299 : ¬(PrespectralSpace (sp58)) :=
  propLogic40 _ _ Shared03.fact20 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.ArensSpace)))
private theorem fact1300 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic37 _ _ Shared03.fact14 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.ArensSpace)))
private theorem fact1301 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic40 _ _ Shared03.fact26 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.ArensSpace)))
private theorem fact1302 : ¬(ZeroDimensionalSpace (sp58)) :=
  have _h3077 : Nonempty TopologyByExample.ArensSpace := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.ArensSpace)))
private theorem fact1303 : ¬(Finite (sp58)) :=
  propLogic40 _ _ Shared03.fact25 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.ArensSpace)))
private theorem fact1304 : Countable (sp58) :=
  propLogic37 _ _ Shared03.fact3 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.ArensSpace)))
private theorem fact1305 : ¬(FirstCountableTopology (sp58)) :=
  propLogic40 _ _ Shared03.fact1 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.ArensSpace)))
private theorem fact1306 : ¬(SecondCountableTopology (sp58)) :=
  propLogic40 _ _ Shared03.fact4 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.ArensSpace)))
private theorem fact1307 : BaireSpace (sp58) :=
  propLogic42 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.ArensSpace)))
private theorem fact1308 : T0Space (sp58) :=
  propLogic37 _ _ Shared03.fact10 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.ArensSpace)))
private theorem fact1309 : CompactSpace (sp59) :=
  propLogic42 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.ArensSpace)))
private theorem fact1310 : BaireSpace (sp59) :=
  propLogic37 _ _ Shared03.fact8 («conditional_rule.open-extension-baire» (X := (TopologyByExample.ArensSpace)))
private theorem fact1311 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic40 _ _ fact708 («conditional_rule.closed-extension-t-d» (X := (sp10)))
private theorem fact1312 : ¬(T1Space (sp5)) :=
  have h3099 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3099
  have _h3098 : Nonempty (sp10) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t1» (X := (sp10)))
private theorem fact1313 : ¬(TopologyByExample.KCSpace (sp5)) :=
  have h3103 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3103
  have _h3102 : Nonempty (sp10) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp10)))
private theorem fact1314 : ¬(T2Space (sp5)) :=
  have h3107 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3107
  have _h3106 : Nonempty (sp10) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t2» (X := (sp10)))
private theorem fact1315 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic40 _ _ fact713 («conditional_rule.closed-extension-d-space» (X := (sp10)))
private theorem fact1316 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic40 _ _ fact715 («conditional_rule.closed-extension-well-filtered» (X := (sp10)))
private theorem fact1317 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic40 _ _ fact717 («conditional_rule.closed-extension-sober» (X := (sp10)))
private theorem fact1318 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic62 _ _ fact718 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp10)))
private theorem fact1319 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic63 _ _ _ fact720 («conditional_rule.closed-extension-scott» (X := (sp10)))
private theorem fact1320 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic40 _ _ fact722 («conditional_rule.closed-extension-b-space» (X := (sp10)))
private theorem fact1321 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic40 _ _ fact724 («conditional_rule.closed-extension-c-space» (X := (sp10)))
private theorem fact1322 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic37 _ _ fact726 («conditional_rule.closed-extension-core-compact» (X := (sp10)))
private theorem fact1323 : ¬(CompactSpace (sp5)) :=
  propLogic40 _ _ fact728 («conditional_rule.closed-extension-compact» (X := (sp10)))
private theorem fact1324 : LocallyCompactSpace (sp5) :=
  propLogic37 _ _ fact730 («conditional_rule.closed-extension-locally-compact» (X := (sp10)))
private theorem fact1325 : PrespectralSpace (sp5) :=
  propLogic37 _ _ fact732 («conditional_rule.closed-extension-compact-open-basis» (X := (sp10)))
private theorem fact1326 : TopologyByExample.CoherentSpace (sp5) :=
  propLogic37 _ _ fact734 («conditional_rule.closed-extension-coherent» (X := (sp10)))
private theorem fact1327 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic40 _ _ fact736 («conditional_rule.closed-extension-noetherian» (X := (sp10)))
private theorem fact1328 : ¬(ZeroDimensionalSpace (sp5)) :=
  have h3137 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3137
  have _h3136 : Nonempty (sp10) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp10)))
private theorem fact1329 : ¬(Finite (sp5)) :=
  propLogic40 _ _ fact738 («conditional_rule.closed-extension-finite» (X := (sp10)))
private theorem fact1330 : Countable (sp5) :=
  propLogic37 _ _ fact740 («conditional_rule.closed-extension-countable» (X := (sp10)))
private theorem fact1331 : ¬(FirstCountableTopology (sp5)) :=
  propLogic40 _ _ fact742 («conditional_rule.closed-extension-first-countable» (X := (sp10)))
private theorem fact1332 : ¬(SecondCountableTopology (sp5)) :=
  propLogic40 _ _ fact744 («conditional_rule.closed-extension-second-countable» (X := (sp10)))
private theorem fact1333 : BaireSpace (sp5) :=
  propLogic42 _ («conditional_rule.closed-extension-baire» (X := (sp10)))
private theorem fact1334 : T0Space (sp5) :=
  propLogic37 _ _ fact748 («conditional_rule.closed-extension-t0» (X := (sp10)))
private theorem fact1335 : TopologyByExample.TDSpace (sp15) :=
  propLogic37 _ _ fact749 («conditional_rule.closed-extension-t-d» (X := (sp27)))
private theorem fact1336 : ¬(T1Space (sp15)) :=
  have h3155 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h3155
  have _h3154 : Nonempty (sp27) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t1» (X := (sp27)))
private theorem fact1337 : ¬(TopologyByExample.KCSpace (sp15)) :=
  have h3159 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h3159
  have _h3158 : Nonempty (sp27) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp27)))
private theorem fact1338 : ¬(T2Space (sp15)) :=
  have h3163 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h3163
  have _h3162 : Nonempty (sp27) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t2» (X := (sp27)))
private theorem fact1339 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic40 _ _ fact712 («conditional_rule.closed-extension-d-space» (X := (sp27)))
private theorem fact1340 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic40 _ _ fact714 («conditional_rule.closed-extension-well-filtered» (X := (sp27)))
private theorem fact1341 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic40 _ _ fact716 («conditional_rule.closed-extension-sober» (X := (sp27)))
private theorem fact1342 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic62 _ _ fact753 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp27)))
private theorem fact1343 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic63 _ _ _ fact719 («conditional_rule.closed-extension-scott» (X := (sp27)))
private theorem fact1344 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic40 _ _ fact721 («conditional_rule.closed-extension-b-space» (X := (sp27)))
private theorem fact1345 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic40 _ _ fact723 («conditional_rule.closed-extension-c-space» (X := (sp27)))
private theorem fact1346 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic37 _ _ fact725 («conditional_rule.closed-extension-core-compact» (X := (sp27)))
private theorem fact1347 : ¬(CompactSpace (sp15)) :=
  propLogic40 _ _ fact727 («conditional_rule.closed-extension-compact» (X := (sp27)))
private theorem fact1348 : LocallyCompactSpace (sp15) :=
  propLogic37 _ _ fact729 («conditional_rule.closed-extension-locally-compact» (X := (sp27)))
private theorem fact1349 : PrespectralSpace (sp15) :=
  propLogic37 _ _ fact731 («conditional_rule.closed-extension-compact-open-basis» (X := (sp27)))
private theorem fact1350 : TopologyByExample.CoherentSpace (sp15) :=
  propLogic37 _ _ fact733 («conditional_rule.closed-extension-coherent» (X := (sp27)))
private theorem fact1351 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic40 _ _ fact735 («conditional_rule.closed-extension-noetherian» (X := (sp27)))
private theorem fact1352 : ¬(ZeroDimensionalSpace (sp15)) :=
  have h3193 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h3193
  have _h3192 : Nonempty (sp27) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp27)))
private theorem fact1353 : ¬(Finite (sp15)) :=
  propLogic40 _ _ fact755 («conditional_rule.closed-extension-finite» (X := (sp27)))
private theorem fact1354 : Countable (sp15) :=
  propLogic37 _ _ fact739 («conditional_rule.closed-extension-countable» (X := (sp27)))
private theorem fact1355 : ¬(FirstCountableTopology (sp15)) :=
  propLogic40 _ _ fact741 («conditional_rule.closed-extension-first-countable» (X := (sp27)))
private theorem fact1356 : ¬(SecondCountableTopology (sp15)) :=
  propLogic40 _ _ fact743 («conditional_rule.closed-extension-second-countable» (X := (sp27)))
private theorem fact1357 : BaireSpace (sp15) :=
  propLogic42 _ («conditional_rule.closed-extension-baire» (X := (sp27)))
private theorem fact1358 : T0Space (sp15) :=
  propLogic37 _ _ fact747 («conditional_rule.closed-extension-t0» (X := (sp27)))
private theorem fact1359 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic40 _ _ fact756 («conditional_rule.closed-extension-t-d» (X := (sp23)))
private theorem fact1360 : ¬(T1Space (sp11)) :=
  have h3211 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h3211
  have _h3210 : Nonempty (sp23) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t1» (X := (sp23)))
private theorem fact1361 : ¬(TopologyByExample.KCSpace (sp11)) :=
  have h3215 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h3215
  have _h3214 : Nonempty (sp23) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp23)))
private theorem fact1362 : ¬(T2Space (sp11)) :=
  have h3219 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h3219
  have _h3218 : Nonempty (sp23) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t2» (X := (sp23)))
private theorem fact1363 : TopologyByExample.DSpace (sp11) :=
  propLogic37 _ _ fact760 («conditional_rule.closed-extension-d-space» (X := (sp23)))
private theorem fact1364 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic40 _ _ fact761 («conditional_rule.closed-extension-well-filtered» (X := (sp23)))
private theorem fact1365 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic40 _ _ fact762 («conditional_rule.closed-extension-sober» (X := (sp23)))
private theorem fact1366 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic62 _ _ fact763 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp23)))
private theorem fact1367 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic63 _ _ _ fact764 («conditional_rule.closed-extension-scott» (X := (sp23)))
private theorem fact1368 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic40 _ _ fact765 («conditional_rule.closed-extension-b-space» (X := (sp23)))
private theorem fact1369 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic40 _ _ fact766 («conditional_rule.closed-extension-c-space» (X := (sp23)))
private theorem fact1370 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic37 _ _ fact767 («conditional_rule.closed-extension-core-compact» (X := (sp23)))
private theorem fact1371 : ¬(CompactSpace (sp11)) :=
  propLogic40 _ _ fact768 («conditional_rule.closed-extension-compact» (X := (sp23)))
private theorem fact1372 : LocallyCompactSpace (sp11) :=
  propLogic37 _ _ fact769 («conditional_rule.closed-extension-locally-compact» (X := (sp23)))
private theorem fact1373 : PrespectralSpace (sp11) :=
  propLogic37 _ _ fact770 («conditional_rule.closed-extension-compact-open-basis» (X := (sp23)))
private theorem fact1374 : TopologyByExample.CoherentSpace (sp11) :=
  propLogic37 _ _ fact773 («conditional_rule.closed-extension-coherent» (X := (sp23)))
private theorem fact1375 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic40 _ _ fact774 («conditional_rule.closed-extension-noetherian» (X := (sp23)))
private theorem fact1376 : ¬(ZeroDimensionalSpace (sp11)) :=
  have h3249 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h3249
  have _h3248 : Nonempty (sp23) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp23)))
private theorem fact1377 : ¬(Finite (sp11)) :=
  propLogic40 _ _ fact776 («conditional_rule.closed-extension-finite» (X := (sp23)))
private theorem fact1378 : Countable (sp11) :=
  propLogic37 _ _ fact777 («conditional_rule.closed-extension-countable» (X := (sp23)))
private theorem fact1379 : ¬(FirstCountableTopology (sp11)) :=
  propLogic40 _ _ fact778 («conditional_rule.closed-extension-first-countable» (X := (sp23)))
private theorem fact1380 : ¬(SecondCountableTopology (sp11)) :=
  propLogic40 _ _ fact779 («conditional_rule.closed-extension-second-countable» (X := (sp23)))
private theorem fact1381 : BaireSpace (sp11) :=
  propLogic42 _ («conditional_rule.closed-extension-baire» (X := (sp23)))
private theorem fact1382 : T0Space (sp11) :=
  propLogic37 _ _ fact781 («conditional_rule.closed-extension-t0» (X := (sp23)))
private theorem fact1383 : TopologyByExample.TDSpace (sp31) :=
  propLogic37 _ _ fact782 («conditional_rule.closed-extension-t-d» (X := (sp47)))
private theorem fact1384 : ¬(T1Space (sp31)) :=
  have h3267 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h3267
  have _h3266 : Nonempty (sp47) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t1» (X := (sp47)))
private theorem fact1385 : ¬(TopologyByExample.KCSpace (sp31)) :=
  have h3271 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h3271
  have _h3270 : Nonempty (sp47) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp47)))
private theorem fact1386 : ¬(T2Space (sp31)) :=
  have h3275 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h3275
  have _h3274 : Nonempty (sp47) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t2» (X := (sp47)))
private theorem fact1387 : TopologyByExample.DSpace (sp31) :=
  propLogic37 _ _ fact786 («conditional_rule.closed-extension-d-space» (X := (sp47)))
private theorem fact1388 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic40 _ _ fact787 («conditional_rule.closed-extension-well-filtered» (X := (sp47)))
private theorem fact1389 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic40 _ _ fact788 («conditional_rule.closed-extension-sober» (X := (sp47)))
private theorem fact1390 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic62 _ _ fact789 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp47)))
private theorem fact1391 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic63 _ _ _ fact790 («conditional_rule.closed-extension-scott» (X := (sp47)))
private theorem fact1392 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic40 _ _ fact791 («conditional_rule.closed-extension-b-space» (X := (sp47)))
private theorem fact1393 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic40 _ _ fact792 («conditional_rule.closed-extension-c-space» (X := (sp47)))
private theorem fact1394 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic37 _ _ fact793 («conditional_rule.closed-extension-core-compact» (X := (sp47)))
private theorem fact1395 : ¬(CompactSpace (sp31)) :=
  propLogic40 _ _ fact794 («conditional_rule.closed-extension-compact» (X := (sp47)))
private theorem fact1396 : LocallyCompactSpace (sp31) :=
  propLogic37 _ _ fact795 («conditional_rule.closed-extension-locally-compact» (X := (sp47)))
private theorem fact1397 : PrespectralSpace (sp31) :=
  propLogic37 _ _ fact796 («conditional_rule.closed-extension-compact-open-basis» (X := (sp47)))
private theorem fact1398 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic37 _ _ fact797 («conditional_rule.closed-extension-coherent» (X := (sp47)))
private theorem fact1399 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic40 _ _ fact798 («conditional_rule.closed-extension-noetherian» (X := (sp47)))
private theorem fact1400 : ¬(ZeroDimensionalSpace (sp31)) :=
  have h3305 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h3305
  have _h3304 : Nonempty (sp47) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp47)))
private theorem fact1401 : ¬(Finite (sp31)) :=
  propLogic40 _ _ fact800 («conditional_rule.closed-extension-finite» (X := (sp47)))
private theorem fact1402 : Countable (sp31) :=
  propLogic37 _ _ fact801 («conditional_rule.closed-extension-countable» (X := (sp47)))
private theorem fact1403 : ¬(FirstCountableTopology (sp31)) :=
  propLogic40 _ _ fact802 («conditional_rule.closed-extension-first-countable» (X := (sp47)))
private theorem fact1404 : ¬(SecondCountableTopology (sp31)) :=
  propLogic40 _ _ fact803 («conditional_rule.closed-extension-second-countable» (X := (sp47)))
private theorem fact1405 : BaireSpace (sp31) :=
  propLogic42 _ («conditional_rule.closed-extension-baire» (X := (sp47)))
private theorem fact1406 : T0Space (sp31) :=
  propLogic37 _ _ fact805 («conditional_rule.closed-extension-t0» (X := (sp47)))
private theorem fact1407 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic66 _ _ fact806 («conditional_rule.closed-extension-t-d» (X := (sp14)))
private theorem fact1408 : ¬(T1Space (sp6)) :=
  propLogic2 _ _ fact1407 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp6)))
private theorem fact1409 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic66 _ _ fact811 («conditional_rule.closed-extension-well-filtered» (X := (sp14)))
private theorem fact1410 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic5 _ _ fact1409 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp6)))
private theorem fact1411 : TopologyByExample.PathPreconnectedSpace (sp6) :=
  propLogic42 _ («conditional_rule.closed-extension-path-connected» (X := (sp14)))
private theorem fact1412 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp14)) :=
  have h3333 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h3333
  have _h3332 : Nonempty (sp23) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp23)))
private theorem fact1413 : ¬(TopologyByExample.ArcConnectedSpace (sp6)) :=
  propLogic45 _ _ fact1412 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp14)))
private theorem fact1414 : ¬(T2Space (sp6)) :=
  propLogic14 _ _ _ fact1411 fact1413 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp6)))
private theorem fact1415 : TopologyByExample.DSpace (sp6) :=
  propLogic67 _ _ fact810 («conditional_rule.closed-extension-d-space» (X := (sp14)))
private theorem fact1416 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic66 _ _ fact812 («conditional_rule.closed-extension-sober» (X := (sp14)))
private theorem fact1417 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic45 _ _ fact813 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp14)))
private theorem fact1418 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic68 _ _ _ fact814 («conditional_rule.closed-extension-scott» (X := (sp14)))
private theorem fact1419 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic66 _ _ fact815 («conditional_rule.closed-extension-b-space» (X := (sp14)))
private theorem fact1420 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic66 _ _ fact816 («conditional_rule.closed-extension-c-space» (X := (sp14)))
private theorem fact1421 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic67 _ _ fact817 («conditional_rule.closed-extension-core-compact» (X := (sp14)))
private theorem fact1422 : CompactSpace (sp6) :=
  propLogic67 _ _ fact818 («conditional_rule.closed-extension-compact» (X := (sp14)))
private theorem fact1423 : LocallyCompactSpace (sp6) :=
  propLogic67 _ _ fact819 («conditional_rule.closed-extension-locally-compact» (X := (sp14)))
private theorem fact1424 : PrespectralSpace (sp6) :=
  propLogic67 _ _ fact820 («conditional_rule.closed-extension-compact-open-basis» (X := (sp14)))
private theorem fact1425 : TopologyByExample.CoherentSpace (sp6) :=
  propLogic67 _ _ fact821 («conditional_rule.closed-extension-coherent» (X := (sp14)))
private theorem fact1426 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic66 _ _ fact822 («conditional_rule.closed-extension-noetherian» (X := (sp14)))
private theorem fact1427 : LocallyPathConnectedSpace (sp6) :=
  propLogic42 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp14)))
private theorem fact1428 : LocallyConnectedSpace (sp6) :=
  propLogic4 _ _ fact1427 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp6)))
private theorem fact1429 : CountablyCompactSpace (sp14) :=
  propLogic42 _ («conditional_rule.open-extension-countably-compact» (X := (sp23)))
private theorem fact1430 : CountablyCompactSpace (sp6) :=
  propLogic67 _ _ fact1429 («conditional_rule.closed-extension-countably-compact» (X := (sp14)))
private theorem fact1431 : ¬(FirstCountableTopology (sp6)) :=
  propLogic66 _ _ fact826 («conditional_rule.closed-extension-first-countable» (X := (sp14)))
private theorem fact1432 : ¬(PerfectlyNormalSpace (sp6)) :=
  propLogic17 _ _ _ fact1430 fact1431 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp6)))
private theorem fact1433 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic17 _ _ _ fact1428 fact1432 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp6)))
private theorem fact1434 : ¬(Finite (sp6)) :=
  propLogic66 _ _ fact824 («conditional_rule.closed-extension-finite» (X := (sp14)))
private theorem fact1435 : Countable (sp6) :=
  propLogic67 _ _ fact825 («conditional_rule.closed-extension-countable» (X := (sp14)))
private theorem fact1436 : ¬(SecondCountableTopology (sp6)) :=
  propLogic66 _ _ fact827 («conditional_rule.closed-extension-second-countable» (X := (sp14)))
private theorem fact1437 : BaireSpace (sp6) :=
  propLogic42 _ («conditional_rule.closed-extension-baire» (X := (sp14)))
private theorem fact1438 : T0Space (sp6) :=
  propLogic67 _ _ fact829 («conditional_rule.closed-extension-t0» (X := (sp14)))
private theorem fact1439 : TopologyByExample.TDSpace (sp18) :=
  propLogic67 _ _ fact830 («conditional_rule.closed-extension-t-d» (X := (sp33)))
private theorem fact1440 : Countable (sp18) :=
  propLogic67 _ _ fact849 («conditional_rule.closed-extension-countable» (X := (sp33)))
private theorem fact1441 : TopologyByExample.UltraconnectedSpace (sp33) :=
  propLogic42 _ («conditional_rule.open-extension-ultraconnected» (X := (sp47)))
private theorem fact1442 : TopologyByExample.UltraconnectedSpace (sp18) :=
  propLogic67 _ _ fact1441 («conditional_rule.closed-extension-ultraconnected» (X := (sp33)))
private theorem fact1443 : NormalSpace (sp18) :=
  propLogic4 _ _ fact1442 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (sp18)))
private theorem fact1444 : CountablyCompactSpace (sp33) :=
  propLogic42 _ («conditional_rule.open-extension-countably-compact» (X := (sp47)))
private theorem fact1445 : CountablyCompactSpace (sp18) :=
  propLogic67 _ _ fact1444 («conditional_rule.closed-extension-countably-compact» (X := (sp33)))
private theorem fact1446 : ¬(FirstCountableTopology (sp18)) :=
  propLogic66 _ _ fact850 («conditional_rule.closed-extension-first-countable» (X := (sp33)))
private theorem fact1447 : ¬(PerfectlyNormalSpace (sp18)) :=
  propLogic17 _ _ _ fact1445 fact1446 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp18)))
private theorem fact1448 : ¬(T1Space (sp18)) :=
  propLogic24 _ _ _ _ fact1440 fact1443 fact1447 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (sp18)))
private theorem fact1449 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic66 _ _ fact835 («conditional_rule.closed-extension-well-filtered» (X := (sp33)))
private theorem fact1450 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic5 _ _ fact1449 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp18)))
private theorem fact1451 : TopologyByExample.PathPreconnectedSpace (sp18) :=
  propLogic42 _ («conditional_rule.closed-extension-path-connected» (X := (sp33)))
private theorem fact1452 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp33)) :=
  have h3415 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h3415
  have _h3414 : Nonempty (sp47) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp47)))
private theorem fact1453 : ¬(TopologyByExample.ArcConnectedSpace (sp18)) :=
  propLogic45 _ _ fact1452 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp33)))
private theorem fact1454 : ¬(T2Space (sp18)) :=
  propLogic14 _ _ _ fact1451 fact1453 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp18)))
private theorem fact1455 : TopologyByExample.DSpace (sp18) :=
  propLogic67 _ _ fact834 («conditional_rule.closed-extension-d-space» (X := (sp33)))
private theorem fact1456 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic66 _ _ fact836 («conditional_rule.closed-extension-sober» (X := (sp33)))
private theorem fact1457 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic45 _ _ fact837 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp33)))
private theorem fact1458 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic68 _ _ _ fact838 («conditional_rule.closed-extension-scott» (X := (sp33)))
private theorem fact1459 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic66 _ _ fact839 («conditional_rule.closed-extension-b-space» (X := (sp33)))
private theorem fact1460 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic66 _ _ fact840 («conditional_rule.closed-extension-c-space» (X := (sp33)))
private theorem fact1461 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic67 _ _ fact841 («conditional_rule.closed-extension-core-compact» (X := (sp33)))
private theorem fact1462 : CompactSpace (sp18) :=
  propLogic67 _ _ fact842 («conditional_rule.closed-extension-compact» (X := (sp33)))
private theorem fact1463 : LocallyCompactSpace (sp18) :=
  propLogic67 _ _ fact843 («conditional_rule.closed-extension-locally-compact» (X := (sp33)))
private theorem fact1464 : PrespectralSpace (sp18) :=
  propLogic67 _ _ fact844 («conditional_rule.closed-extension-compact-open-basis» (X := (sp33)))
private theorem fact1465 : TopologyByExample.CoherentSpace (sp18) :=
  propLogic67 _ _ fact845 («conditional_rule.closed-extension-coherent» (X := (sp33)))
private theorem fact1466 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic66 _ _ fact846 («conditional_rule.closed-extension-noetherian» (X := (sp33)))
private theorem fact1467 : LocallyPathConnectedSpace (sp18) :=
  propLogic42 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp33)))
private theorem fact1468 : LocallyConnectedSpace (sp18) :=
  propLogic4 _ _ fact1467 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp18)))
private theorem fact1469 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic17 _ _ _ fact1468 fact1447 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp18)))
private theorem fact1470 : ¬(Finite (sp18)) :=
  propLogic66 _ _ fact848 («conditional_rule.closed-extension-finite» (X := (sp33)))
private theorem fact1471 : ¬(SecondCountableTopology (sp18)) :=
  propLogic66 _ _ fact851 («conditional_rule.closed-extension-second-countable» (X := (sp33)))
private theorem fact1472 : BaireSpace (sp18) :=
  propLogic42 _ («conditional_rule.closed-extension-baire» (X := (sp33)))
private theorem fact1473 : T0Space (sp18) :=
  propLogic67 _ _ fact853 («conditional_rule.closed-extension-t0» (X := (sp33)))
private theorem fact1474 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic40 _ _ fact854 («conditional_rule.closed-extension-t-d» (X := (sp24)))
private theorem fact1475 : ¬(T1Space (sp12)) :=
  have h3461 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3461
  have _h3460 : Nonempty (sp24) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t1» (X := (sp24)))
private theorem fact1476 : ¬(TopologyByExample.KCSpace (sp12)) :=
  have h3465 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3465
  have _h3464 : Nonempty (sp24) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp24)))
private theorem fact1477 : ¬(T2Space (sp12)) :=
  have h3469 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3469
  have _h3468 : Nonempty (sp24) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t2» (X := (sp24)))
private theorem fact1478 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic40 _ _ fact858 («conditional_rule.closed-extension-d-space» (X := (sp24)))
private theorem fact1479 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic40 _ _ fact859 («conditional_rule.closed-extension-well-filtered» (X := (sp24)))
private theorem fact1480 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic40 _ _ fact860 («conditional_rule.closed-extension-sober» (X := (sp24)))
private theorem fact1481 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic62 _ _ fact861 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp24)))
private theorem fact1482 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic63 _ _ _ fact862 («conditional_rule.closed-extension-scott» (X := (sp24)))
private theorem fact1483 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic40 _ _ fact863 («conditional_rule.closed-extension-b-space» (X := (sp24)))
private theorem fact1484 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic40 _ _ fact864 («conditional_rule.closed-extension-c-space» (X := (sp24)))
private theorem fact1485 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic37 _ _ fact865 («conditional_rule.closed-extension-core-compact» (X := (sp24)))
private theorem fact1486 : CompactSpace (sp12) :=
  propLogic37 _ _ fact866 («conditional_rule.closed-extension-compact» (X := (sp24)))
private theorem fact1487 : LocallyCompactSpace (sp12) :=
  propLogic37 _ _ fact867 («conditional_rule.closed-extension-locally-compact» (X := (sp24)))
private theorem fact1488 : PrespectralSpace (sp12) :=
  propLogic37 _ _ fact868 («conditional_rule.closed-extension-compact-open-basis» (X := (sp24)))
private theorem fact1489 : TopologyByExample.CoherentSpace (sp12) :=
  propLogic37 _ _ fact869 («conditional_rule.closed-extension-coherent» (X := (sp24)))
private theorem fact1490 : TopologicalSpace.NoetherianSpace (sp12) :=
  propLogic37 _ _ fact870 («conditional_rule.closed-extension-noetherian» (X := (sp24)))
private theorem fact1491 : ¬(ZeroDimensionalSpace (sp12)) :=
  have h3499 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3499
  have _h3498 : Nonempty (sp24) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp24)))
private theorem fact1492 : ¬(Finite (sp12)) :=
  propLogic40 _ _ fact872 («conditional_rule.closed-extension-finite» (X := (sp24)))
private theorem fact1493 : Countable (sp12) :=
  propLogic37 _ _ fact873 («conditional_rule.closed-extension-countable» (X := (sp24)))
private theorem fact1494 : ¬(FirstCountableTopology (sp12)) :=
  propLogic40 _ _ fact874 («conditional_rule.closed-extension-first-countable» (X := (sp24)))
private theorem fact1495 : ¬(SecondCountableTopology (sp12)) :=
  propLogic40 _ _ fact875 («conditional_rule.closed-extension-second-countable» (X := (sp24)))
private theorem fact1496 : BaireSpace (sp12) :=
  propLogic42 _ («conditional_rule.closed-extension-baire» (X := (sp24)))
private theorem fact1497 : T0Space (sp12) :=
  propLogic37 _ _ fact877 («conditional_rule.closed-extension-t0» (X := (sp24)))
private theorem fact1498 : TopologyByExample.TDSpace (sp30) :=
  propLogic37 _ _ fact376 («conditional_rule.closed-extension-t-d» (X := (sp46)))
private theorem fact1499 : ¬(T1Space (sp30)) :=
  have h3517 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h3517
  have h3518 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  let : Nonempty TopologyByExample.NatUpperSpace := h3518
  have _h3516 : Nonempty (sp46) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t1» (X := (sp46)))
private theorem fact1500 : ¬(TopologyByExample.KCSpace (sp30)) :=
  have h3522 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h3522
  have h3523 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  let : Nonempty TopologyByExample.NatUpperSpace := h3523
  have _h3521 : Nonempty (sp46) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp46)))
private theorem fact1501 : ¬(T2Space (sp30)) :=
  have h3527 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h3527
  have h3528 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  let : Nonempty TopologyByExample.NatUpperSpace := h3528
  have _h3526 : Nonempty (sp46) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t2» (X := (sp46)))
private theorem fact1502 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic40 _ _ fact316 («conditional_rule.closed-extension-d-space» (X := (sp46)))
private theorem fact1503 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic40 _ _ fact319 («conditional_rule.closed-extension-well-filtered» (X := (sp46)))
private theorem fact1504 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic40 _ _ fact322 («conditional_rule.closed-extension-sober» (X := (sp46)))
private theorem fact1505 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic62 _ _ fact384 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp46)))
private theorem fact1506 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic63 _ _ _ fact326 («conditional_rule.closed-extension-scott» (X := (sp46)))
private theorem fact1507 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic40 _ _ fact329 («conditional_rule.closed-extension-b-space» (X := (sp46)))
private theorem fact1508 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic40 _ _ fact332 («conditional_rule.closed-extension-c-space» (X := (sp46)))
private theorem fact1509 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic37 _ _ fact336 («conditional_rule.closed-extension-core-compact» (X := (sp46)))
private theorem fact1510 : CompactSpace (sp30) :=
  propLogic37 _ _ fact477 («conditional_rule.closed-extension-compact» (X := (sp46)))
private theorem fact1511 : LocallyCompactSpace (sp30) :=
  propLogic37 _ _ fact343 («conditional_rule.closed-extension-locally-compact» (X := (sp46)))
private theorem fact1512 : PrespectralSpace (sp30) :=
  propLogic37 _ _ fact347 («conditional_rule.closed-extension-compact-open-basis» (X := (sp46)))
private theorem fact1513 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic37 _ _ fact558 («conditional_rule.closed-extension-coherent» (X := (sp46)))
private theorem fact1514 : TopologicalSpace.NoetherianSpace (sp30) :=
  propLogic37 _ _ fact557 («conditional_rule.closed-extension-noetherian» (X := (sp46)))
private theorem fact1515 : ¬(ZeroDimensionalSpace (sp30)) :=
  have h3558 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h3558
  have h3559 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  let : Nonempty TopologyByExample.NatUpperSpace := h3559
  have _h3557 : Nonempty (sp46) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp46)))
private theorem fact1516 : ¬(Finite (sp30)) :=
  propLogic40 _ _ fact388 («conditional_rule.closed-extension-finite» (X := (sp46)))
private theorem fact1517 : Countable (sp30) :=
  propLogic37 _ _ fact359 («conditional_rule.closed-extension-countable» (X := (sp46)))
private theorem fact1518 : ¬(FirstCountableTopology (sp30)) :=
  propLogic40 _ _ fact362 («conditional_rule.closed-extension-first-countable» (X := (sp46)))
private theorem fact1519 : ¬(SecondCountableTopology (sp30)) :=
  propLogic40 _ _ fact365 («conditional_rule.closed-extension-second-countable» (X := (sp46)))
private theorem fact1520 : BaireSpace (sp30) :=
  propLogic42 _ («conditional_rule.closed-extension-baire» (X := (sp46)))
private theorem fact1521 : T0Space (sp30) :=
  propLogic37 _ _ fact372 («conditional_rule.closed-extension-t0» (X := (sp46)))
private theorem fact1522 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic40 _ _ fact390 («conditional_rule.closed-extension-t-d» (X := (sp45)))
private theorem fact1523 : ¬(T1Space (sp26)) :=
  have h3577 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h3577
  have h3578 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3578
  have _h3576 : Nonempty (sp45) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t1» (X := (sp45)))
private theorem fact1524 : ¬(TopologyByExample.KCSpace (sp26)) :=
  have h3582 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h3582
  have h3583 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3583
  have _h3581 : Nonempty (sp45) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp45)))
private theorem fact1525 : ¬(T2Space (sp26)) :=
  have h3587 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h3587
  have h3588 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3588
  have _h3586 : Nonempty (sp45) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t2» (X := (sp45)))
private theorem fact1526 : TopologyByExample.DSpace (sp26) :=
  propLogic37 _ _ fact399 («conditional_rule.closed-extension-d-space» (X := (sp45)))
private theorem fact1527 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic40 _ _ fact401 («conditional_rule.closed-extension-well-filtered» (X := (sp45)))
private theorem fact1528 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic40 _ _ fact403 («conditional_rule.closed-extension-sober» (X := (sp45)))
private theorem fact1529 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic62 _ _ fact405 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp45)))
private theorem fact1530 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic63 _ _ _ fact407 («conditional_rule.closed-extension-scott» (X := (sp45)))
private theorem fact1531 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic40 _ _ fact409 («conditional_rule.closed-extension-b-space» (X := (sp45)))
private theorem fact1532 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic40 _ _ fact411 («conditional_rule.closed-extension-c-space» (X := (sp45)))
private theorem fact1533 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic37 _ _ fact413 («conditional_rule.closed-extension-core-compact» (X := (sp45)))
private theorem fact1534 : CompactSpace (sp26) :=
  propLogic37 _ _ fact878 («conditional_rule.closed-extension-compact» (X := (sp45)))
private theorem fact1535 : LocallyCompactSpace (sp26) :=
  propLogic37 _ _ fact416 («conditional_rule.closed-extension-locally-compact» (X := (sp45)))
private theorem fact1536 : PrespectralSpace (sp26) :=
  propLogic37 _ _ fact418 («conditional_rule.closed-extension-compact-open-basis» (X := (sp45)))
private theorem fact1537 : TopologyByExample.CoherentSpace (sp26) :=
  propLogic37 _ _ fact772 («conditional_rule.closed-extension-coherent» (X := (sp45)))
private theorem fact1538 : TopologicalSpace.NoetherianSpace (sp26) :=
  propLogic37 _ _ fact771 («conditional_rule.closed-extension-noetherian» (X := (sp45)))
private theorem fact1539 : ¬(ZeroDimensionalSpace (sp26)) :=
  have h3618 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h3618
  have h3619 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3619
  have _h3617 : Nonempty (sp45) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp45)))
private theorem fact1540 : ¬(Finite (sp26)) :=
  propLogic40 _ _ fact424 («conditional_rule.closed-extension-finite» (X := (sp45)))
private theorem fact1541 : Countable (sp26) :=
  propLogic37 _ _ fact426 («conditional_rule.closed-extension-countable» (X := (sp45)))
private theorem fact1542 : ¬(FirstCountableTopology (sp26)) :=
  propLogic40 _ _ fact428 («conditional_rule.closed-extension-first-countable» (X := (sp45)))
private theorem fact1543 : ¬(SecondCountableTopology (sp26)) :=
  propLogic40 _ _ fact430 («conditional_rule.closed-extension-second-countable» (X := (sp45)))
private theorem fact1544 : BaireSpace (sp26) :=
  propLogic42 _ («conditional_rule.closed-extension-baire» (X := (sp45)))
private theorem fact1545 : T0Space (sp26) :=
  propLogic37 _ _ fact434 («conditional_rule.closed-extension-t0» (X := (sp45)))
private theorem fact1546 : TopologyByExample.TDSpace (sp49) :=
  propLogic37 _ _ Shared01.fact21 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1547 : ¬(T1Space (sp49)) :=
  have _h3636 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1548 : ¬(TopologyByExample.KCSpace (sp49)) :=
  have _h3639 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1549 : ¬(T2Space (sp49)) :=
  have _h3642 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1550 : TopologyByExample.DSpace (sp49) :=
  propLogic37 _ _ Shared01.fact13 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1551 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic40 _ _ Shared01.fact15 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1552 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic40 _ _ Shared01.fact20 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1553 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic62 _ _ Shared01.fact1 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1554 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic63 _ _ _ Shared01.fact18 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1555 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic40 _ _ Shared01.fact3 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1556 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic40 _ _ Shared01.fact2 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1557 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic37 _ _ Shared01.fact10 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1558 : CompactSpace (sp49) :=
  propLogic37 _ _ Shared01.fact7 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1559 : LocallyCompactSpace (sp49) :=
  propLogic37 _ _ Shared01.fact9 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1560 : PrespectralSpace (sp49) :=
  propLogic37 _ _ Shared01.fact8 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1561 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic37 _ _ Shared01.fact6 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1562 : TopologicalSpace.NoetherianSpace (sp49) :=
  propLogic37 _ _ Shared01.fact5 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1563 : ¬(ZeroDimensionalSpace (sp49)) :=
  have _h3671 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1564 : ¬(Finite (sp49)) :=
  propLogic40 _ _ Shared01.fact14 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1565 : Countable (sp49) :=
  propLogic37 _ _ Shared01.fact11 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1566 : ¬(FirstCountableTopology (sp49)) :=
  propLogic40 _ _ Shared01.fact0 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1567 : ¬(SecondCountableTopology (sp49)) :=
  propLogic40 _ _ Shared01.fact19 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1568 : BaireSpace (sp49) :=
  propLogic42 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1569 : T0Space (sp49) :=
  propLogic37 _ _ Shared01.fact22 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1570 : T1Space (ℕ → ℕ) :=
  propLogic37 _ _ Shared02.fact67 («conditional_rule.countable-power-t1» (X := (ℕ)))
private theorem fact1571 : TopologyByExample.TDSpace (ℕ → ℕ) :=
  propLogic4 _ _ fact1570 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (ℕ → ℕ)))
private theorem fact1572 : TopologyByExample.TDSpace (sp60) :=
  propLogic26 _ _ _ fact1571 Shared03.fact200 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1573 : ¬(T1Space (sp60)) :=
  have _h3692 : Nonempty (ℕ → ℕ) := inferInstance
  have _h3693 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic41 _ _ _ Shared03.fact201 («conditional_rule.product-t1» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1574 : ¬(TopologyByExample.KCSpace (sp60)) :=
  have _h3696 : Nonempty (ℕ → ℕ) := inferInstance
  have _h3697 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic47 _ _ _ Shared03.fact195 («conditional_rule.product-kc-space-factors» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1575 : ¬(T2Space (sp60)) :=
  have _h3700 : Nonempty (ℕ → ℕ) := inferInstance
  have _h3701 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic41 _ _ _ Shared03.fact202 («conditional_rule.product-t2» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1576 : TopologyByExample.DSpace (ℕ → ℕ) :=
  propLogic4 _ _ fact1570 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℕ → ℕ)))
private theorem fact1577 : TopologyByExample.DSpace (sp60) :=
  propLogic26 _ _ _ fact1576 Shared03.fact192 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1578 : T2Space (ℕ → ℕ) :=
  propLogic37 _ _ Shared02.fact66 («conditional_rule.countable-power-t2» (X := (ℕ)))
private theorem fact1579 : TopologyByExample.SoberSpace (ℕ → ℕ) :=
  propLogic4 _ _ fact1578 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (ℕ → ℕ)))
private theorem fact1580 : TopologyByExample.SoberSpace (sp60) :=
  propLogic26 _ _ _ fact1579 Shared03.fact198 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1581 : TopologyByExample.WellFilteredSpace (sp60) :=
  propLogic0 _ _ fact1580 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp60)))
private theorem fact1582 : ¬(Subsingleton ℕ) :=
  propLogic2 _ _ Shared02.fact58 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
private theorem fact1583 : ¬(PreconnectedSpace ℕ) :=
  propLogic23 _ _ _ Shared02.fact52 fact1582 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
private theorem fact1584 : ¬(TopologyByExample.PathPreconnectedSpace ℕ) :=
  propLogic2 _ _ fact1583 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℕ)))
private theorem fact1585 : ¬(LocallyPathConnectedSpace (ℕ → ℕ)) :=
  propLogic69 _ _ _ fact1584 («conditional_rule.countable-power-locally-path-connected» (X := (ℕ)))
private theorem fact1586 : ¬(AlexandrovDiscrete (ℕ → ℕ)) :=
  propLogic5 _ _ fact1585 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (ℕ → ℕ)))
private theorem fact1587 : ¬(AlexandrovDiscrete (sp60)) :=
  have _h3726 : Nonempty (ℕ → ℕ) := inferInstance
  have _h3727 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic43 _ _ _ fact1586 («conditional_rule.product-alexandrov» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1588 : ¬(TopologyByExample.ScottTopologySpace (ℕ → ℕ)) :=
  propLogic11 _ _ _ fact1571 fact1586 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (ℕ → ℕ)))
private theorem fact1589 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  have _h3732 : Nonempty (ℕ → ℕ) := inferInstance
  have _h3733 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic70 _ _ _ _ _ fact1588 («conditional_rule.product-scott-transfers» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1590 : ¬(WeaklyLocallyCompactSpace (ℕ → ℕ)) :=
  propLogic71 _ _ Shared02.fact59 («conditional_rule.countable-power-weakly-locally-compact» (X := (ℕ)))
private theorem fact1591 : ¬(LocallyCompactSpace (ℕ → ℕ)) :=
  propLogic5 _ _ fact1590 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℕ → ℕ)))
private theorem fact1592 : ¬(TopologyByExample.CSpace (ℕ → ℕ)) :=
  propLogic5 _ _ fact1591 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (ℕ → ℕ)))
private theorem fact1593 : ¬(TopologyByExample.BSpace (ℕ → ℕ)) :=
  propLogic5 _ _ fact1592 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (ℕ → ℕ)))
private theorem fact1594 : ¬(TopologyByExample.BSpace (sp60)) :=
  have _h3744 : Nonempty (ℕ → ℕ) := inferInstance
  have _h3745 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic43 _ _ _ fact1593 («conditional_rule.product-b-space» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1595 : ¬(TopologyByExample.CSpace (sp60)) :=
  have _h3748 : Nonempty (ℕ → ℕ) := inferInstance
  have _h3749 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic43 _ _ _ fact1592 («conditional_rule.product-c-space» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1596 : ¬(TopologyByExample.CoreCompactSpace (ℕ → ℕ)) :=
  propLogic6 _ _ _ fact1579 fact1591 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (ℕ → ℕ)))
private theorem fact1597 : ¬(TopologyByExample.CoreCompactSpace (sp60)) :=
  have _h3754 : Nonempty (ℕ → ℕ) := inferInstance
  have _h3755 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic43 _ _ _ fact1596 («conditional_rule.product-core-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1598 : ¬(CompactSpace (ℕ → ℕ)) :=
  propLogic40 _ _ Shared02.fact59 («conditional_rule.countable-power-compact» (X := (ℕ)))
private theorem fact1599 : ¬(CompactSpace (sp60)) :=
  have _h3760 : Nonempty (ℕ → ℕ) := inferInstance
  have _h3761 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic43 _ _ _ fact1598 («conditional_rule.product-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1600 : ¬(LocallyCompactSpace (sp60)) :=
  have _h3764 : Nonempty (ℕ → ℕ) := inferInstance
  have _h3765 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic72 _ _ _ fact1591 («conditional_rule.product-locally-compact-factors» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1601 : ¬(PrespectralSpace (ℕ → ℕ)) :=
  propLogic5 _ _ fact1591 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (ℕ → ℕ)))
private theorem fact1602 : ¬(PrespectralSpace (sp60)) :=
  have _h3770 : Nonempty (ℕ → ℕ) := inferInstance
  have _h3771 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic43 _ _ _ fact1601 («conditional_rule.product-compact-open-basis» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1603 : ¬(TopologyByExample.CoherentSpace (sp60)) :=
  have _h3774 : Nonempty (ℕ → ℕ) := inferInstance
  have _h3775 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic73 _ _ _ _ _ Shared03.fact186 («conditional_rule.product-coherent-transfers» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1604 : ¬(TopologicalSpace.NoetherianSpace (ℕ → ℕ)) :=
  propLogic2 _ _ fact1598 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (ℕ → ℕ)))
private theorem fact1605 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  have _h3780 : Nonempty (ℕ → ℕ) := inferInstance
  have _h3781 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic43 _ _ _ fact1604 («conditional_rule.product-noetherian» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1606 : ¬(ZeroDimensionalSpace (sp60)) :=
  have _h3784 : Nonempty (ℕ → ℕ) := inferInstance
  have _h3785 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic41 _ _ _ Shared03.fact205 («conditional_rule.product-zero-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1607 : ¬(Finite (ℕ → ℕ)) :=
  propLogic2 _ _ fact1598 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (ℕ → ℕ)))
private theorem fact1608 : ¬(Finite (sp60)) :=
  have _h3790 : Nonempty (ℕ → ℕ) := inferInstance
  have _h3791 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic43 _ _ _ fact1607 («conditional_rule.product-finite» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1609 : ¬(SigmaCompactSpace (ℕ → ℕ)) :=
  propLogic71 _ _ Shared02.fact59 («conditional_rule.countable-power-sigma-compact» (X := (ℕ)))
private theorem fact1610 : ¬(Countable (ℕ → ℕ)) :=
  propLogic5 _ _ fact1609 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ → ℕ)))
private theorem fact1611 : ¬(Countable (sp60)) :=
  have _h3798 : Nonempty (ℕ → ℕ) := inferInstance
  have _h3799 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic43 _ _ _ fact1610 («conditional_rule.product-countable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1612 : FirstCountableTopology (ℕ → ℕ) :=
  propLogic37 _ _ Shared02.fact69 («conditional_rule.countable-power-first-countable» (X := (ℕ)))
private theorem fact1613 : FirstCountableTopology (sp60) :=
  propLogic26 _ _ _ fact1612 Shared03.fact194 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1614 : SecondCountableTopology (ℕ → ℕ) :=
  propLogic37 _ _ Shared02.fact72 («conditional_rule.countable-power-second-countable» (X := (ℕ)))
private theorem fact1615 : SecondCountableTopology (sp60) :=
  propLogic26 _ _ _ fact1614 Shared03.fact197 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1616 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℕ) :=
  propLogic37 _ _ Shared02.fact56 («conditional_rule.countable-power-completely-metrizable» (X := (ℕ)))
private theorem fact1617 : BaireSpace (ℕ → ℕ) :=
  propLogic4 _ _ fact1616 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → ℕ)))
private theorem fact1618 : BaireSpace (sp60) :=
  have _h3814 : Nonempty (ℕ → ℕ) := inferInstance
  have _h3815 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic65 _ _ _ _ _ _ _ fact1617 Shared03.fact189 Shared03.fact204 («conditional_rule.product-baire-transfers» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1619 : T0Space (ℕ → ℕ) :=
  propLogic37 _ _ Shared02.fact74 («conditional_rule.countable-power-t0» (X := (ℕ)))
private theorem fact1620 : T0Space (sp60) :=
  propLogic26 _ _ _ fact1619 Shared03.fact199 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1621 : TopologyByExample.TDSpace (sp63) :=
  propLogic67 _ _ fact1571 («conditional_rule.closed-extension-t-d» (X := (ℕ → ℕ)))
private theorem fact1622 : ¬(T1Space (sp63)) :=
  have _h3824 : Nonempty (ℕ → ℕ) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t1» (X := (ℕ → ℕ)))
private theorem fact1623 : ¬(TopologyByExample.KCSpace (sp63)) :=
  have _h3827 : Nonempty (ℕ → ℕ) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-kc-space» (X := (ℕ → ℕ)))
private theorem fact1624 : ¬(T2Space (sp63)) :=
  have _h3830 : Nonempty (ℕ → ℕ) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t2» (X := (ℕ → ℕ)))
private theorem fact1625 : TopologyByExample.DSpace (sp63) :=
  propLogic67 _ _ fact1576 («conditional_rule.closed-extension-d-space» (X := (ℕ → ℕ)))
private theorem fact1626 : TopologyByExample.KCSpace (ℕ → ℕ) :=
  propLogic4 _ _ fact1578 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℕ → ℕ)))
private theorem fact1627 : TopologyByExample.WellFilteredSpace (ℕ → ℕ) :=
  propLogic0 _ _ fact1626 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (ℕ → ℕ)))
private theorem fact1628 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic67 _ _ fact1627 («conditional_rule.closed-extension-well-filtered» (X := (ℕ → ℕ)))
private theorem fact1629 : TopologyByExample.SoberSpace (sp63) :=
  propLogic67 _ _ fact1579 («conditional_rule.closed-extension-sober» (X := (ℕ → ℕ)))
private theorem fact1630 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic45 _ _ fact1586 («conditional_rule.closed-extension-alexandrov-reflection» (X := (ℕ → ℕ)))
private theorem fact1631 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic68 _ _ _ fact1588 («conditional_rule.closed-extension-scott» (X := (ℕ → ℕ)))
private theorem fact1632 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic66 _ _ fact1593 («conditional_rule.closed-extension-b-space» (X := (ℕ → ℕ)))
private theorem fact1633 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic66 _ _ fact1592 («conditional_rule.closed-extension-c-space» (X := (ℕ → ℕ)))
private theorem fact1634 : ¬(TopologyByExample.CoreCompactSpace (sp63)) :=
  propLogic66 _ _ fact1596 («conditional_rule.closed-extension-core-compact» (X := (ℕ → ℕ)))
private theorem fact1635 : ¬(CompactSpace (sp63)) :=
  propLogic66 _ _ fact1598 («conditional_rule.closed-extension-compact» (X := (ℕ → ℕ)))
private theorem fact1636 : ¬(LocallyCompactSpace (sp63)) :=
  propLogic66 _ _ fact1591 («conditional_rule.closed-extension-locally-compact» (X := (ℕ → ℕ)))
private theorem fact1637 : ¬(PrespectralSpace (sp63)) :=
  propLogic66 _ _ fact1601 («conditional_rule.closed-extension-compact-open-basis» (X := (ℕ → ℕ)))
private theorem fact1638 : TopologyByExample.CoherentSpace (ℕ → ℕ) :=
  propLogic4 _ _ fact1626 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℕ → ℕ)))
private theorem fact1639 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic67 _ _ fact1638 («conditional_rule.closed-extension-coherent» (X := (ℕ → ℕ)))
private theorem fact1640 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic66 _ _ fact1604 («conditional_rule.closed-extension-noetherian» (X := (ℕ → ℕ)))
private theorem fact1641 : ¬(ZeroDimensionalSpace (sp63)) :=
  have _h3865 : Nonempty (ℕ → ℕ) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (ℕ → ℕ)))
private theorem fact1642 : ¬(Finite (sp63)) :=
  propLogic66 _ _ fact1607 («conditional_rule.closed-extension-finite» (X := (ℕ → ℕ)))
private theorem fact1643 : ¬(Countable (sp63)) :=
  propLogic66 _ _ fact1610 («conditional_rule.closed-extension-countable» (X := (ℕ → ℕ)))
private theorem fact1644 : FirstCountableTopology (sp63) :=
  propLogic67 _ _ fact1612 («conditional_rule.closed-extension-first-countable» (X := (ℕ → ℕ)))
private theorem fact1645 : SecondCountableTopology (sp63) :=
  propLogic67 _ _ fact1614 («conditional_rule.closed-extension-second-countable» (X := (ℕ → ℕ)))
private theorem fact1646 : BaireSpace (sp63) :=
  propLogic42 _ («conditional_rule.closed-extension-baire» (X := (ℕ → ℕ)))
private theorem fact1647 : T0Space (sp63) :=
  propLogic67 _ _ fact1619 («conditional_rule.closed-extension-t0» (X := (ℕ → ℕ)))
private theorem fact1648 : T1Space (ℕ → Bool) :=
  propLogic37 _ _ Shared01.fact189 («conditional_rule.countable-power-t1» (X := (Bool)))
private theorem fact1649 : TopologyByExample.TDSpace (ℕ → Bool) :=
  propLogic4 _ _ fact1648 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (ℕ → Bool)))
private theorem fact1650 : TopologyByExample.TDSpace (sp62) :=
  propLogic67 _ _ fact1649 («conditional_rule.open-extension-t-d» (X := (ℕ → Bool)))
private theorem fact1651 : ¬(T1Space (sp62)) :=
  have _h3886 : Nonempty (ℕ → Bool) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-t1» (X := (ℕ → Bool)))
private theorem fact1652 : ¬(TopologyByExample.KCSpace (sp62)) :=
  have _h3889 : Nonempty (ℕ → Bool) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-kc-space» (X := (ℕ → Bool)))
private theorem fact1653 : ¬(T2Space (sp62)) :=
  have _h3892 : Nonempty (ℕ → Bool) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-t2» (X := (ℕ → Bool)))
private theorem fact1654 : TopologyByExample.DSpace (ℕ → Bool) :=
  propLogic4 _ _ fact1648 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℕ → Bool)))
private theorem fact1655 : TopologyByExample.DSpace (sp62) :=
  propLogic67 _ _ fact1654 («conditional_rule.open-extension-d-space» (X := (ℕ → Bool)))
private theorem fact1656 : T2Space (ℕ → Bool) :=
  propLogic37 _ _ Shared01.fact180 («conditional_rule.countable-power-t2» (X := (Bool)))
private theorem fact1657 : TopologyByExample.KCSpace (ℕ → Bool) :=
  propLogic4 _ _ fact1656 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℕ → Bool)))
private theorem fact1658 : TopologyByExample.WellFilteredSpace (ℕ → Bool) :=
  propLogic0 _ _ fact1657 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (ℕ → Bool)))
private theorem fact1659 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic67 _ _ fact1658 («conditional_rule.open-extension-well-filtered» (X := (ℕ → Bool)))
private theorem fact1660 : TopologyByExample.SoberSpace (ℕ → Bool) :=
  propLogic4 _ _ fact1656 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (ℕ → Bool)))
private theorem fact1661 : TopologyByExample.SoberSpace (sp62) :=
  propLogic67 _ _ fact1660 («conditional_rule.open-extension-sober» (X := (ℕ → Bool)))
private theorem fact1662 : ¬(LocallyPathConnectedSpace (ℕ → Bool)) :=
  propLogic69 _ _ _ Shared01.fact182 («conditional_rule.countable-power-locally-path-connected» (X := (Bool)))
private theorem fact1663 : ¬(AlexandrovDiscrete (ℕ → Bool)) :=
  propLogic5 _ _ fact1662 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (ℕ → Bool)))
private theorem fact1664 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic66 _ _ fact1663 («conditional_rule.open-extension-alexandrov» (X := (ℕ → Bool)))
private theorem fact1665 : ¬(TopologyByExample.ScottTopologySpace (ℕ → Bool)) :=
  propLogic11 _ _ _ fact1649 fact1663 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (ℕ → Bool)))
private theorem fact1666 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic66 _ _ fact1665 («conditional_rule.open-extension-scott» (X := (ℕ → Bool)))
private theorem fact1667 : ¬(TopologyByExample.CSpace (ℕ → Bool)) :=
  propLogic11 _ _ _ fact1649 fact1663 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (ℕ → Bool)))
private theorem fact1668 : ¬(TopologyByExample.BSpace (ℕ → Bool)) :=
  propLogic5 _ _ fact1667 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (ℕ → Bool)))
private theorem fact1669 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic66 _ _ fact1668 («conditional_rule.open-extension-b-space» (X := (ℕ → Bool)))
private theorem fact1670 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic66 _ _ fact1667 («conditional_rule.open-extension-c-space» (X := (ℕ → Bool)))
private theorem fact1671 : RegularSpace (ℕ → Bool) :=
  propLogic37 _ _ Shared01.fact183 («conditional_rule.countable-power-regular» (X := (Bool)))
private theorem fact1672 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic74 _ _ Shared01.fact170 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
private theorem fact1673 : LocallyCompactSpace (ℕ → Bool) :=
  propLogic1 _ _ _ fact1671 fact1672 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (ℕ → Bool)))
private theorem fact1674 : TopologyByExample.CoreCompactSpace (ℕ → Bool) :=
  propLogic4 _ _ fact1673 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (ℕ → Bool)))
private theorem fact1675 : TopologyByExample.CoreCompactSpace (sp62) :=
  propLogic67 _ _ fact1674 («conditional_rule.open-extension-core-compact» (X := (ℕ → Bool)))
private theorem fact1676 : CompactSpace (sp62) :=
  propLogic42 _ («conditional_rule.open-extension-compact» (X := (ℕ → Bool)))
private theorem fact1677 : LocallyCompactSpace (sp62) :=
  propLogic67 _ _ fact1673 («conditional_rule.open-extension-locally-compact» (X := (ℕ → Bool)))
private theorem fact1678 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic37 _ _ Shared01.fact191 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
private theorem fact1679 : PrespectralSpace (ℕ → Bool) :=
  propLogic26 _ _ _ fact1678 fact1673 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (ℕ → Bool)))
private theorem fact1680 : PrespectralSpace (sp62) :=
  propLogic67 _ _ fact1679 («conditional_rule.open-extension-compact-open-basis» (X := (ℕ → Bool)))
private theorem fact1681 : TopologyByExample.CoherentSpace (ℕ → Bool) :=
  propLogic4 _ _ fact1657 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℕ → Bool)))
private theorem fact1682 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic67 _ _ fact1681 («conditional_rule.open-extension-coherent» (X := (ℕ → Bool)))
private theorem fact1683 : T0Space (ℕ → Bool) :=
  propLogic37 _ _ Shared01.fact185 («conditional_rule.countable-power-t0» (X := (Bool)))
private theorem fact1684 : SecondCountableTopology (ℕ → Bool) :=
  propLogic37 _ _ Shared01.fact177 («conditional_rule.countable-power-second-countable» (X := (Bool)))
private theorem fact1685 : ¬(Countable (ℕ → Bool)) := TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable
private theorem fact1686 : ¬(TopologicalSpace.NoetherianSpace (ℕ → Bool)) :=
  propLogic75 _ _ _ _ fact1683 fact1684 fact1685 (fun _ _ _ ↦ «conditional_rule.noetherian-second-countable-t0-implies-countable» (X := (ℕ → Bool)))
private theorem fact1687 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic66 _ _ fact1686 («conditional_rule.open-extension-noetherian» (X := (ℕ → Bool)))
private theorem fact1688 : ¬(ZeroDimensionalSpace (sp62)) :=
  have _h3961 : Nonempty (ℕ → Bool) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (ℕ → Bool)))
private theorem fact1689 : ¬(Finite (ℕ → Bool)) :=
  propLogic2 _ _ fact1685 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (ℕ → Bool)))
private theorem fact1690 : ¬(Finite (sp62)) :=
  propLogic66 _ _ fact1689 («conditional_rule.open-extension-finite» (X := (ℕ → Bool)))
private theorem fact1691 : ¬(Countable (sp62)) :=
  propLogic66 _ _ fact1685 («conditional_rule.open-extension-countable» (X := (ℕ → Bool)))
private theorem fact1692 : FirstCountableTopology (ℕ → Bool) :=
  propLogic37 _ _ Shared01.fact178 («conditional_rule.countable-power-first-countable» (X := (Bool)))
private theorem fact1693 : FirstCountableTopology (sp62) :=
  propLogic67 _ _ fact1692 («conditional_rule.open-extension-first-countable» (X := (ℕ → Bool)))
private theorem fact1694 : SecondCountableTopology (sp62) :=
  propLogic67 _ _ fact1684 («conditional_rule.open-extension-second-countable» (X := (ℕ → Bool)))
private theorem fact1695 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic37 _ _ Shared01.fact167 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
private theorem fact1696 : BaireSpace (ℕ → Bool) :=
  propLogic4 _ _ fact1695 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → Bool)))
private theorem fact1697 : BaireSpace (sp62) :=
  propLogic67 _ _ fact1696 («conditional_rule.open-extension-baire» (X := (ℕ → Bool)))
private theorem fact1698 : T0Space (sp62) :=
  propLogic67 _ _ fact1683 («conditional_rule.open-extension-t0» (X := (ℕ → Bool)))
private theorem fact1699 : ZeroDimensionalSpace (ℕ → ℕ) :=
  propLogic37 _ _ Shared02.fact54 («conditional_rule.countable-power-zero-dimensional» (X := (ℕ)))
private theorem fact1700 : CompactSpace (ℕ → Bool) :=
  propLogic37 _ _ Shared01.fact170 («conditional_rule.countable-power-compact» (X := (Bool)))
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
theorem witness54 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact49, fact50, fact51, fact52, fact54, fact56, fact58, fact60, fact62, fact64, fact66, fact68, fact69, fact71, fact73, fact75, fact77, fact78, fact80, fact82, fact84, fact86, fact88⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises54 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (30737 : Nat).testBit i.val) :=
  Core.mk_realises 30737 (dec_true fact49) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_true fact54) (dec_false fact56) (dec_false fact58) (dec_false fact60) (dec_false fact62) (dec_false fact64) (dec_false fact66) (dec_true fact68) (dec_true fact69) (dec_true fact71) (dec_true fact73) (dec_false fact75) (dec_false fact77) (dec_false fact78) (dec_false fact80) (dec_false fact82) (dec_false fact84) (dec_false fact86) (dec_false fact88)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow54 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (30737 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact90, realises54⟩
-- 11001000000111100000000: product(almost-disjoint-noetherian-nat, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness55 : (TopologyByExample.TDSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact48, fact91, fact92, fact93, fact53, fact55, fact57, fact59, fact61, fact63, fact65, fact67, fact94, fact70, fact72, fact74, fact76, fact95, fact79, fact81, fact83, fact85, fact87⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises55 : Core.studyRow ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (30739 : Nat).testBit i.val) :=
  Core.mk_realises 30739 (dec_true fact48) (dec_true fact91) (dec_false fact92) (dec_false fact93) (dec_true fact53) (dec_false fact55) (dec_false fact57) (dec_false fact59) (dec_false fact61) (dec_false fact63) (dec_false fact65) (dec_true fact67) (dec_true fact94) (dec_true fact70) (dec_true fact72) (dec_false fact74) (dec_false fact76) (dec_false fact95) (dec_false fact79) (dec_false fact81) (dec_false fact83) (dec_false fact85) (dec_false fact87)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow55 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (30739 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact89, realises55⟩
-- 10000000000000000001000: sum(arens-space, product(two-limit-sequence, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness132 : (TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) := ⟨fact97, fact99, fact101, fact103, fact105, fact107, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact119, fact120, fact122, fact123, fact125, fact126, fact127, fact129⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises132 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (524289 : Nat).testBit i.val) :=
  Core.mk_realises 524289 (dec_true fact97) (dec_false fact99) (dec_false fact101) (dec_false fact103) (dec_false fact105) (dec_false fact107) (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_false fact119) (dec_false fact120) (dec_false fact122) (dec_false fact123) (dec_true fact125) (dec_false fact126) (dec_false fact127) (dec_false fact129)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow132 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524289 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))), inferInstance, fact131, realises132⟩
-- 10001000000000000001000: sum(rationals, product(poset-two-zeros, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness134 : (TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact133, fact135, fact137, fact139, fact141, fact143, fact145, fact147, fact149, fact151, fact153, fact154, fact155, fact156, fact157, fact159, fact161, fact163, fact165, fact167, fact169, fact171, fact173⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises134 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (524305 : Nat).testBit i.val) :=
  Core.mk_realises 524305 (dec_true fact133) (dec_false fact135) (dec_false fact137) (dec_false fact139) (dec_true fact141) (dec_false fact143) (dec_false fact145) (dec_false fact147) (dec_false fact149) (dec_false fact151) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_false fact159) (dec_false fact161) (dec_false fact163) (dec_false fact165) (dec_true fact167) (dec_false fact169) (dec_false fact171) (dec_false fact173)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow134 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524305 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact175, realises134⟩
-- 00001110000000000001000: sum(product(arens-space, rationals), product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness139 : (¬(TopologyByExample.TDSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(FirstCountableTopology (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact177, fact179, fact181, fact183, fact186, fact191, fact192, fact194, fact196, fact198, fact200, fact202, fact204, fact206, fact208, fact210, fact212, fact214, fact216, fact219, fact221, fact223, fact225⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises139 : Core.studyRow (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (524400 : Nat).testBit i.val) :=
  Core.mk_realises 524400 (dec_false fact177) (dec_false fact179) (dec_false fact181) (dec_false fact183) (dec_true fact186) (dec_true fact191) (dec_true fact192) (dec_false fact194) (dec_false fact196) (dec_false fact198) (dec_false fact200) (dec_false fact202) (dec_false fact204) (dec_false fact206) (dec_false fact208) (dec_false fact210) (dec_false fact212) (dec_false fact214) (dec_false fact216) (dec_true fact219) (dec_false fact221) (dec_false fact223) (dec_false fact225)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow139 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524400 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact228, realises139⟩
-- 10001110000000000001000: sum(rationals, product(arens-space, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness140 : (TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact230, fact232, fact234, fact236, fact238, fact241, fact242, fact244, fact246, fact248, fact250, fact252, fact254, fact256, fact258, fact260, fact262, fact264, fact266, fact268, fact270, fact272, fact273⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises140 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (524401 : Nat).testBit i.val) :=
  Core.mk_realises 524401 (dec_true fact230) (dec_false fact232) (dec_false fact234) (dec_false fact236) (dec_true fact238) (dec_true fact241) (dec_true fact242) (dec_false fact244) (dec_false fact246) (dec_false fact248) (dec_false fact250) (dec_false fact252) (dec_false fact254) (dec_false fact256) (dec_false fact258) (dec_false fact260) (dec_false fact262) (dec_false fact264) (dec_false fact266) (dec_true fact268) (dec_false fact270) (dec_false fact272) (dec_false fact273)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow140 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524401 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact275, realises140⟩
-- 11001110000000000001000: sum(arens-space, product(two-limit-sequence, rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness141 : (TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (T1Space ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(T2Space ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (Countable ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(BaireSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) := ⟨fact277, fact279, fact281, fact283, fact285, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact299, fact300, fact302, fact303, fact305, fact306, fact307, fact309⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises141 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))) = (fun i ↦ (524403 : Nat).testBit i.val) :=
  Core.mk_realises 524403 (dec_true fact277) (dec_true fact279) (dec_false fact281) (dec_false fact283) (dec_true fact285) (dec_true fact288) (dec_true fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_false fact296) (dec_false fact297) (dec_false fact299) (dec_false fact300) (dec_false fact302) (dec_false fact303) (dec_true fact305) (dec_false fact306) (dec_false fact307) (dec_false fact309)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow141 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524403 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))), inferInstance, fact311, realises141⟩
-- 00000000000101100001000: sum(nat-top-scott, sum(product(khalimsky-line, non-coherent-alexandrov), product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness156 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact312, fact313, fact314, fact315, fact318, fact321, fact324, fact325, fact328, fact331, fact334, fact338, fact341, fact345, fact349, fact352, fact355, fact356, fact357, fact361, fact364, fact367, fact370⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises156 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (550912 : Nat).testBit i.val) :=
  Core.mk_realises 550912 (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_false fact318) (dec_false fact321) (dec_false fact324) (dec_false fact325) (dec_false fact328) (dec_false fact331) (dec_false fact334) (dec_true fact338) (dec_false fact341) (dec_true fact345) (dec_true fact349) (dec_false fact352) (dec_false fact355) (dec_false fact356) (dec_false fact357) (dec_true fact361) (dec_false fact364) (dec_false fact367) (dec_false fact370)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow156 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (550912 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact374, realises156⟩
-- 10000000000101100001000: sum(product(khalimsky-line, non-coherent-alexandrov), product(almost-disjoint-noetherian-nat, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness157 : (TopologyByExample.TDSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact377, fact379, fact381, fact383, fact317, fact320, fact323, fact385, fact327, fact330, fact333, fact337, fact340, fact344, fact348, fact351, fact354, fact387, fact389, fact360, fact363, fact366, fact369⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises157 : Core.studyRow (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (550913 : Nat).testBit i.val) :=
  Core.mk_realises 550913 (dec_true fact377) (dec_false fact379) (dec_false fact381) (dec_false fact383) (dec_false fact317) (dec_false fact320) (dec_false fact323) (dec_false fact385) (dec_false fact327) (dec_false fact330) (dec_false fact333) (dec_true fact337) (dec_false fact340) (dec_true fact344) (dec_true fact348) (dec_false fact351) (dec_false fact354) (dec_false fact387) (dec_false fact389) (dec_true fact360) (dec_false fact363) (dec_false fact366) (dec_false fact369)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow157 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (550913 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))), inferInstance, fact373, realises157⟩
-- 00001000000101100001000: sum(product(khalimsky-line, non-coherent-alexandrov), product(almost-disjoint-noetherian-nat, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness158 : (¬(TopologyByExample.TDSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(FirstCountableTopology (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact391, fact393, fact395, fact397, fact400, fact402, fact404, fact406, fact408, fact410, fact412, fact414, fact415, fact417, fact419, fact420, fact421, fact423, fact425, fact427, fact429, fact431, fact433⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises158 : Core.studyRow (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (550928 : Nat).testBit i.val) :=
  Core.mk_realises 550928 (dec_false fact391) (dec_false fact393) (dec_false fact395) (dec_false fact397) (dec_true fact400) (dec_false fact402) (dec_false fact404) (dec_false fact406) (dec_false fact408) (dec_false fact410) (dec_false fact412) (dec_true fact414) (dec_false fact415) (dec_true fact417) (dec_true fact419) (dec_false fact420) (dec_false fact421) (dec_false fact423) (dec_false fact425) (dec_true fact427) (dec_false fact429) (dec_false fact431) (dec_false fact433)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow158 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (550928 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact435, realises158⟩
-- 10001000000101100001000: sum(khalimsky-line, product(poset-two-zeros, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness159 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact436, fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact448, fact449, fact451, fact453, fact454, fact455, fact456, fact457, fact458, fact459, fact460, fact461⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises159 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (550929 : Nat).testBit i.val) :=
  Core.mk_realises 550929 (dec_true fact436) (dec_false fact437) (dec_false fact438) (dec_false fact439) (dec_true fact440) (dec_false fact441) (dec_false fact442) (dec_false fact443) (dec_false fact444) (dec_false fact445) (dec_false fact446) (dec_true fact448) (dec_false fact449) (dec_true fact451) (dec_true fact453) (dec_false fact454) (dec_false fact455) (dec_false fact456) (dec_false fact457) (dec_true fact458) (dec_false fact459) (dec_false fact460) (dec_false fact461)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow159 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (550929 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact462, realises159⟩
-- 00000000000111100001000: sum(product(poset-two-zeros, nat-top-scott), product(almost-disjoint-noetherian-nat, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness161 : (¬(TopologyByExample.TDSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact463, fact464, fact465, fact466, fact467, fact468, fact469, fact470, fact471, fact472, fact473, fact475, fact478, fact480, fact482, fact483, fact485, fact486, fact487, fact488, fact489, fact490, fact491⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises161 : Core.studyRow (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (555008 : Nat).testBit i.val) :=
  Core.mk_realises 555008 (dec_false fact463) (dec_false fact464) (dec_false fact465) (dec_false fact466) (dec_false fact467) (dec_false fact468) (dec_false fact469) (dec_false fact470) (dec_false fact471) (dec_false fact472) (dec_false fact473) (dec_true fact475) (dec_true fact478) (dec_true fact480) (dec_true fact482) (dec_false fact483) (dec_false fact485) (dec_false fact486) (dec_false fact487) (dec_true fact488) (dec_false fact489) (dec_false fact490) (dec_false fact491)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow161 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (555008 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))), inferInstance, fact492, realises161⟩
-- 10000000000111100001000: sum(poset-two-zeros, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness162 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact493, fact494, fact495, fact496, fact497, fact498, fact499, fact500, fact501, fact502, fact503, fact504, fact505, fact506, fact507, fact508, fact509, fact510, fact511, fact512, fact513, fact514, fact515⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises162 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (555009 : Nat).testBit i.val) :=
  Core.mk_realises 555009 (dec_true fact493) (dec_false fact494) (dec_false fact495) (dec_false fact496) (dec_false fact497) (dec_false fact498) (dec_false fact499) (dec_false fact500) (dec_false fact501) (dec_false fact502) (dec_false fact503) (dec_true fact504) (dec_true fact505) (dec_true fact506) (dec_true fact507) (dec_false fact508) (dec_false fact509) (dec_false fact510) (dec_false fact511) (dec_true fact512) (dec_false fact513) (dec_false fact514) (dec_false fact515)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow162 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (555009 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))), inferInstance, fact516, realises162⟩
-- 00001000000111100001000: sum(nat-top-scott, product(poset-two-zeros, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness163 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact517, fact518, fact519, fact520, fact521, fact522, fact523, fact524, fact525, fact526, fact527, fact528, fact530, fact531, fact532, fact533, fact534, fact535, fact536, fact537, fact538, fact539, fact540⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises163 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (555024 : Nat).testBit i.val) :=
  Core.mk_realises 555024 (dec_false fact517) (dec_false fact518) (dec_false fact519) (dec_false fact520) (dec_true fact521) (dec_false fact522) (dec_false fact523) (dec_false fact524) (dec_false fact525) (dec_false fact526) (dec_false fact527) (dec_true fact528) (dec_true fact530) (dec_true fact531) (dec_true fact532) (dec_false fact533) (dec_false fact534) (dec_false fact535) (dec_false fact536) (dec_true fact537) (dec_false fact538) (dec_false fact539) (dec_false fact540)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow163 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (555024 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact541, realises163⟩
-- 10001000000111100001000: product(poset-two-zeros, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness164 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact132, fact134, fact136, fact138, fact140, fact142, fact144, fact146, fact148, fact150, fact152, fact447, fact529, fact450, fact452, fact158, fact160, fact162, fact164, fact166, fact168, fact170, fact172⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises164 : Core.studyRow ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (555025 : Nat).testBit i.val) :=
  Core.mk_realises 555025 (dec_true fact132) (dec_false fact134) (dec_false fact136) (dec_false fact138) (dec_true fact140) (dec_false fact142) (dec_false fact144) (dec_false fact146) (dec_false fact148) (dec_false fact150) (dec_false fact152) (dec_true fact447) (dec_true fact529) (dec_true fact450) (dec_true fact452) (dec_false fact158) (dec_false fact160) (dec_false fact162) (dec_false fact164) (dec_true fact166) (dec_false fact168) (dec_false fact170) (dec_false fact172)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow164 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (555025 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact174, realises164⟩
-- 10000000000000010001000: sum(rationals, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness167 : (TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact542, fact543, fact544, fact545, fact546, fact547, fact548, fact549, fact550, fact551, fact552, fact553, fact554, fact555, fact556, fact559, fact560, fact561, fact562, fact563, fact564, fact565, fact566⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises167 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (557057 : Nat).testBit i.val) :=
  Core.mk_realises 557057 (dec_true fact542) (dec_false fact543) (dec_false fact544) (dec_false fact545) (dec_false fact546) (dec_false fact547) (dec_false fact548) (dec_false fact549) (dec_false fact550) (dec_false fact551) (dec_false fact552) (dec_false fact553) (dec_false fact554) (dec_false fact555) (dec_false fact556) (dec_true fact559) (dec_false fact560) (dec_false fact561) (dec_false fact562) (dec_true fact563) (dec_false fact564) (dec_false fact565) (dec_false fact566)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow167 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557057 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))), inferInstance, fact567, realises167⟩
-- 10001000000000010001000: sum(rationals, open-extension(almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness169 : (TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact569, fact571, fact573, fact575, fact577, fact579, fact581, fact583, fact585, fact587, fact589, fact590, fact591, fact592, fact593, fact595, fact596, fact598, fact600, fact602, fact604, fact606, fact608⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises169 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (557073 : Nat).testBit i.val) :=
  Core.mk_realises 557073 (dec_true fact569) (dec_false fact571) (dec_false fact573) (dec_false fact575) (dec_true fact577) (dec_false fact579) (dec_false fact581) (dec_false fact583) (dec_false fact585) (dec_false fact587) (dec_false fact589) (dec_false fact590) (dec_false fact591) (dec_false fact592) (dec_false fact593) (dec_true fact595) (dec_false fact596) (dec_false fact598) (dec_false fact600) (dec_true fact602) (dec_false fact604) (dec_false fact606) (dec_false fact608)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow169 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557073 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact610, realises169⟩
-- 11001000000000010001000: sum(rationals, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness170 : (TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (T1Space ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact611, fact612, fact613, fact614, fact615, fact616, fact617, fact618, fact619, fact620, fact621, fact622, fact623, fact624, fact625, fact626, fact627, fact628, fact629, fact630, fact631, fact632, fact633⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises170 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (557075 : Nat).testBit i.val) :=
  Core.mk_realises 557075 (dec_true fact611) (dec_true fact612) (dec_false fact613) (dec_false fact614) (dec_true fact615) (dec_false fact616) (dec_false fact617) (dec_false fact618) (dec_false fact619) (dec_false fact620) (dec_false fact621) (dec_false fact622) (dec_false fact623) (dec_false fact624) (dec_false fact625) (dec_true fact626) (dec_false fact627) (dec_false fact628) (dec_false fact629) (dec_true fact630) (dec_false fact631) (dec_false fact632) (dec_false fact633)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow170 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557075 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact634, realises170⟩
-- 00001110000000010001000: sum(nat-top-scott, product(arens-space, rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness175 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) := ⟨fact635, fact636, fact637, fact638, fact639, fact640, fact641, fact642, fact643, fact644, fact645, fact646, fact647, fact648, fact649, fact653, fact654, fact655, fact656, fact657, fact658, fact659, fact660⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises175 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))) = (fun i ↦ (557168 : Nat).testBit i.val) :=
  Core.mk_realises 557168 (dec_false fact635) (dec_false fact636) (dec_false fact637) (dec_false fact638) (dec_true fact639) (dec_true fact640) (dec_true fact641) (dec_false fact642) (dec_false fact643) (dec_false fact644) (dec_false fact645) (dec_false fact646) (dec_false fact647) (dec_false fact648) (dec_false fact649) (dec_true fact653) (dec_false fact654) (dec_false fact655) (dec_false fact656) (dec_true fact657) (dec_false fact658) (dec_false fact659) (dec_false fact660)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow175 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557168 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))), inferInstance, fact661, realises175⟩
-- 10001110000000010001000: sum(rationals, open-extension(arens-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness176 : (TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) := ⟨fact663, fact665, fact667, fact669, fact671, fact673, fact675, fact677, fact679, fact681, fact683, fact685, fact686, fact688, fact690, fact692, fact694, fact696, fact698, fact700, fact702, fact704, fact705⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises176 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))) = (fun i ↦ (557169 : Nat).testBit i.val) :=
  Core.mk_realises 557169 (dec_true fact663) (dec_false fact665) (dec_false fact667) (dec_false fact669) (dec_true fact671) (dec_true fact673) (dec_true fact675) (dec_false fact677) (dec_false fact679) (dec_false fact681) (dec_false fact683) (dec_false fact685) (dec_false fact686) (dec_false fact688) (dec_false fact690) (dec_true fact692) (dec_false fact694) (dec_false fact696) (dec_false fact698) (dec_true fact700) (dec_false fact702) (dec_false fact704) (dec_false fact705)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow176 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557169 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))), inferInstance, fact707, realises176⟩
-- 00000000000101110001000: sum(nat-top-scott, sum(khalimsky-line, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness195 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact708, fact709, fact710, fact711, fact713, fact715, fact717, fact718, fact720, fact722, fact724, fact726, fact728, fact730, fact732, fact734, fact736, fact737, fact738, fact740, fact742, fact744, fact746⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises195 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (583680 : Nat).testBit i.val) :=
  Core.mk_realises 583680 (dec_false fact708) (dec_false fact709) (dec_false fact710) (dec_false fact711) (dec_false fact713) (dec_false fact715) (dec_false fact717) (dec_false fact718) (dec_false fact720) (dec_false fact722) (dec_false fact724) (dec_true fact726) (dec_false fact728) (dec_true fact730) (dec_true fact732) (dec_true fact734) (dec_false fact736) (dec_false fact737) (dec_false fact738) (dec_true fact740) (dec_false fact742) (dec_false fact744) (dec_false fact746)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow195 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (583680 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact748, realises195⟩
-- 10000000000101110001000: sum(khalimsky-line, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness196 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact749, fact750, fact751, fact752, fact712, fact714, fact716, fact753, fact719, fact721, fact723, fact725, fact727, fact729, fact731, fact733, fact735, fact754, fact755, fact739, fact741, fact743, fact745⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises196 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (583681 : Nat).testBit i.val) :=
  Core.mk_realises 583681 (dec_true fact749) (dec_false fact750) (dec_false fact751) (dec_false fact752) (dec_false fact712) (dec_false fact714) (dec_false fact716) (dec_false fact753) (dec_false fact719) (dec_false fact721) (dec_false fact723) (dec_true fact725) (dec_false fact727) (dec_true fact729) (dec_true fact731) (dec_true fact733) (dec_false fact735) (dec_false fact754) (dec_false fact755) (dec_true fact739) (dec_false fact741) (dec_false fact743) (dec_false fact745)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow196 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (583681 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))), inferInstance, fact747, realises196⟩
-- 00001000000101110001000: sum(khalimsky-line, product(almost-disjoint-noetherian-nat, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness197 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact773, fact774, fact775, fact776, fact777, fact778, fact779, fact780⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises197 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (583696 : Nat).testBit i.val) :=
  Core.mk_realises 583696 (dec_false fact756) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_true fact760) (dec_false fact761) (dec_false fact762) (dec_false fact763) (dec_false fact764) (dec_false fact765) (dec_false fact766) (dec_true fact767) (dec_false fact768) (dec_true fact769) (dec_true fact770) (dec_true fact773) (dec_false fact774) (dec_false fact775) (dec_false fact776) (dec_true fact777) (dec_false fact778) (dec_false fact779) (dec_false fact780)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow197 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (583696 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact781, realises197⟩
-- 10001000000101110001000: sum(khalimsky-line, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness198 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises198 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (583697 : Nat).testBit i.val) :=
  Core.mk_realises 583697 (dec_true fact782) (dec_false fact783) (dec_false fact784) (dec_false fact785) (dec_true fact786) (dec_false fact787) (dec_false fact788) (dec_false fact789) (dec_false fact790) (dec_false fact791) (dec_false fact792) (dec_true fact793) (dec_false fact794) (dec_true fact795) (dec_true fact796) (dec_true fact797) (dec_false fact798) (dec_false fact799) (dec_false fact800) (dec_true fact801) (dec_false fact802) (dec_false fact803) (dec_false fact804)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow198 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (583697 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact805, realises198⟩
-- 00001000000111110001000: open-extension(sum(khalimsky-line, product(almost-disjoint-noetherian-nat, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness202 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact806, fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises202 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (587792 : Nat).testBit i.val) :=
  Core.mk_realises 587792 (dec_false fact806) (dec_false fact807) (dec_false fact808) (dec_false fact809) (dec_true fact810) (dec_false fact811) (dec_false fact812) (dec_false fact813) (dec_false fact814) (dec_false fact815) (dec_false fact816) (dec_true fact817) (dec_true fact818) (dec_true fact819) (dec_true fact820) (dec_true fact821) (dec_false fact822) (dec_false fact823) (dec_false fact824) (dec_true fact825) (dec_false fact826) (dec_false fact827) (dec_false fact828)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow202 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (587792 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact829, realises202⟩
-- 10001000000111110001000: open-extension(sum(khalimsky-line, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness203 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises203 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (587793 : Nat).testBit i.val) :=
  Core.mk_realises 587793 (dec_true fact830) (dec_false fact831) (dec_false fact832) (dec_false fact833) (dec_true fact834) (dec_false fact835) (dec_false fact836) (dec_false fact837) (dec_false fact838) (dec_false fact839) (dec_false fact840) (dec_true fact841) (dec_true fact842) (dec_true fact843) (dec_true fact844) (dec_true fact845) (dec_false fact846) (dec_false fact847) (dec_false fact848) (dec_true fact849) (dec_false fact850) (dec_false fact851) (dec_false fact852)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow203 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (587793 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact853, realises203⟩
-- 00000000000111111001000: sum(nat-top-scott, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness205 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact854, fact855, fact856, fact857, fact858, fact859, fact860, fact861, fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact875, fact876⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises205 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (653312 : Nat).testBit i.val) :=
  Core.mk_realises 653312 (dec_false fact854) (dec_false fact855) (dec_false fact856) (dec_false fact857) (dec_false fact858) (dec_false fact859) (dec_false fact860) (dec_false fact861) (dec_false fact862) (dec_false fact863) (dec_false fact864) (dec_true fact865) (dec_true fact866) (dec_true fact867) (dec_true fact868) (dec_true fact869) (dec_true fact870) (dec_false fact871) (dec_false fact872) (dec_true fact873) (dec_false fact874) (dec_false fact875) (dec_false fact876)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow205 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (653312 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))), inferInstance, fact877, realises205⟩
-- 10000000000111111001000: product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness206 : (TopologyByExample.TDSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := ⟨fact376, fact378, fact380, fact382, fact316, fact319, fact322, fact384, fact326, fact329, fact332, fact336, fact477, fact343, fact347, fact558, fact557, fact386, fact388, fact359, fact362, fact365, fact368⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises206 : Core.studyRow ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (653313 : Nat).testBit i.val) :=
  Core.mk_realises 653313 (dec_true fact376) (dec_false fact378) (dec_false fact380) (dec_false fact382) (dec_false fact316) (dec_false fact319) (dec_false fact322) (dec_false fact384) (dec_false fact326) (dec_false fact329) (dec_false fact332) (dec_true fact336) (dec_true fact477) (dec_true fact343) (dec_true fact347) (dec_true fact558) (dec_true fact557) (dec_false fact386) (dec_false fact388) (dec_true fact359) (dec_false fact362) (dec_false fact365) (dec_false fact368)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow206 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (653313 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)), inferInstance, fact372, realises206⟩
-- 00001000000111111001000: product(almost-disjoint-noetherian-nat, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness207 : (¬(TopologyByExample.TDSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact390, fact392, fact394, fact396, fact399, fact401, fact403, fact405, fact407, fact409, fact411, fact413, fact878, fact416, fact418, fact772, fact771, fact422, fact424, fact426, fact428, fact430, fact432⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises207 : Core.studyRow ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (653328 : Nat).testBit i.val) :=
  Core.mk_realises 653328 (dec_false fact390) (dec_false fact392) (dec_false fact394) (dec_false fact396) (dec_true fact399) (dec_false fact401) (dec_false fact403) (dec_false fact405) (dec_false fact407) (dec_false fact409) (dec_false fact411) (dec_true fact413) (dec_true fact878) (dec_true fact416) (dec_true fact418) (dec_true fact772) (dec_true fact771) (dec_false fact422) (dec_false fact424) (dec_true fact426) (dec_false fact428) (dec_false fact430) (dec_false fact432)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow207 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (653328 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)), inferInstance, fact434, realises207⟩
-- 10001000000111111001000: open-extension(almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness208 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact568, fact570, fact572, fact574, fact576, fact578, fact580, fact582, fact584, fact586, fact588, fact879, fact880, fact881, fact882, fact594, fact883, fact597, fact599, fact601, fact603, fact605, fact607⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises208 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (653329 : Nat).testBit i.val) :=
  Core.mk_realises 653329 (dec_true fact568) (dec_false fact570) (dec_false fact572) (dec_false fact574) (dec_true fact576) (dec_false fact578) (dec_false fact580) (dec_false fact582) (dec_false fact584) (dec_false fact586) (dec_false fact588) (dec_true fact879) (dec_true fact880) (dec_true fact881) (dec_true fact882) (dec_true fact594) (dec_true fact883) (dec_false fact597) (dec_false fact599) (dec_true fact601) (dec_false fact603) (dec_false fact605) (dec_false fact607)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow208 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (653329 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact609, realises208⟩
-- 11001000000111111001000: almost-disjoint-noetherian-nat
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness209 : (TopologyByExample.TDSpace TopologyByExample.AlmostDisjointNoetherianNat) ∧ (T1Space TopologyByExample.AlmostDisjointNoetherianNat) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.AlmostDisjointNoetherianNat)) ∧ (¬(T2Space TopologyByExample.AlmostDisjointNoetherianNat)) ∧ (TopologyByExample.DSpace TopologyByExample.AlmostDisjointNoetherianNat) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.AlmostDisjointNoetherianNat)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.AlmostDisjointNoetherianNat)) ∧ (¬(AlexandrovDiscrete TopologyByExample.AlmostDisjointNoetherianNat)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.AlmostDisjointNoetherianNat)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.AlmostDisjointNoetherianNat)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.AlmostDisjointNoetherianNat)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.AlmostDisjointNoetherianNat) ∧ (CompactSpace TopologyByExample.AlmostDisjointNoetherianNat) ∧ (LocallyCompactSpace TopologyByExample.AlmostDisjointNoetherianNat) ∧ (PrespectralSpace TopologyByExample.AlmostDisjointNoetherianNat) ∧ (TopologyByExample.CoherentSpace TopologyByExample.AlmostDisjointNoetherianNat) ∧ (TopologicalSpace.NoetherianSpace TopologyByExample.AlmostDisjointNoetherianNat) ∧ (¬(ZeroDimensionalSpace TopologyByExample.AlmostDisjointNoetherianNat)) ∧ (¬(Finite TopologyByExample.AlmostDisjointNoetherianNat)) ∧ (Countable TopologyByExample.AlmostDisjointNoetherianNat) ∧ (¬(FirstCountableTopology TopologyByExample.AlmostDisjointNoetherianNat)) ∧ (¬(SecondCountableTopology TopologyByExample.AlmostDisjointNoetherianNat)) ∧ (¬(BaireSpace TopologyByExample.AlmostDisjointNoetherianNat)) := ⟨Shared01.fact21, Shared01.fact12, Shared01.fact16, Shared01.fact23, Shared01.fact13, Shared01.fact15, Shared01.fact20, Shared01.fact1, Shared01.fact18, Shared01.fact3, Shared01.fact2, Shared01.fact10, Shared01.fact7, Shared01.fact9, Shared01.fact8, Shared01.fact6, Shared01.fact5, Shared01.fact25, Shared01.fact14, Shared01.fact11, Shared01.fact0, Shared01.fact19, Shared01.fact4⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises209 : Core.studyRow (TopologyByExample.AlmostDisjointNoetherianNat) = (fun i ↦ (653331 : Nat).testBit i.val) :=
  Core.mk_realises 653331 (dec_true Shared01.fact21) (dec_true Shared01.fact12) (dec_false Shared01.fact16) (dec_false Shared01.fact23) (dec_true Shared01.fact13) (dec_false Shared01.fact15) (dec_false Shared01.fact20) (dec_false Shared01.fact1) (dec_false Shared01.fact18) (dec_false Shared01.fact3) (dec_false Shared01.fact2) (dec_true Shared01.fact10) (dec_true Shared01.fact7) (dec_true Shared01.fact9) (dec_true Shared01.fact8) (dec_true Shared01.fact6) (dec_true Shared01.fact5) (dec_false Shared01.fact25) (dec_false Shared01.fact14) (dec_true Shared01.fact11) (dec_false Shared01.fact0) (dec_false Shared01.fact19) (dec_false Shared01.fact4)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow209 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (653331 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.AlmostDisjointNoetherianNat), inferInstance, Shared01.fact22, realises209⟩
-- 11111110000000010101000: product(arens-space, rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness210 : (TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) × (ℚ))) ∧ (T1Space ((TopologyByExample.ArensSpace) × (ℚ))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) × (ℚ))) ∧ (T2Space ((TopologyByExample.ArensSpace) × (ℚ))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ArensSpace) × (ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) × (ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) × (ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) × (ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.ArensSpace) × (ℚ))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (Countable ((TopologyByExample.ArensSpace) × (ℚ))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(BaireSpace ((TopologyByExample.ArensSpace) × (ℚ)))) := ⟨fact884, fact885, fact651, fact650, fact184, fact188, fact187, fact193, fact195, fact197, fact199, fact201, fact203, fact205, fact207, fact652, fact211, fact886, fact215, fact217, fact220, fact222, fact224⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises210 : Core.studyRow ((TopologyByExample.ArensSpace) × (ℚ)) = (fun i ↦ (688255 : Nat).testBit i.val) :=
  Core.mk_realises 688255 (dec_true fact884) (dec_true fact885) (dec_true fact651) (dec_true fact650) (dec_true fact184) (dec_true fact188) (dec_true fact187) (dec_false fact193) (dec_false fact195) (dec_false fact197) (dec_false fact199) (dec_false fact201) (dec_false fact203) (dec_false fact205) (dec_false fact207) (dec_true fact652) (dec_false fact211) (dec_true fact886) (dec_false fact215) (dec_true fact217) (dec_false fact220) (dec_false fact222) (dec_false fact224)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow210 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (688255 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) × (ℚ)), inferInstance, fact226, realises210⟩
-- 10001000000111000000001: closed-extension(product(telophase, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness542 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact901, fact902, fact903, fact904, fact905, fact906, fact907, fact908, fact909⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises542 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (4208657 : Nat).testBit i.val) :=
  Core.mk_realises 4208657 (dec_true fact887) (dec_false fact888) (dec_false fact889) (dec_false fact890) (dec_true fact891) (dec_false fact892) (dec_false fact893) (dec_false fact894) (dec_false fact895) (dec_false fact896) (dec_false fact897) (dec_true fact898) (dec_true fact899) (dec_true fact900) (dec_false fact901) (dec_false fact902) (dec_false fact903) (dec_false fact904) (dec_false fact905) (dec_false fact906) (dec_false fact907) (dec_false fact908) (dec_true fact909)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow542 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208657 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact910, realises542⟩
-- 10000000000000000001001: sum(arens-space, product(closed-ray-bounded-rationals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness674 : (TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact912, fact914, fact916, fact918, fact920, fact922, fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact931, fact932, fact934, fact935, fact937, fact938, fact940, fact941, fact942, fact944⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises674 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (4718593 : Nat).testBit i.val) :=
  Core.mk_realises 4718593 (dec_true fact912) (dec_false fact914) (dec_false fact916) (dec_false fact918) (dec_false fact920) (dec_false fact922) (dec_false fact924) (dec_false fact925) (dec_false fact926) (dec_false fact927) (dec_false fact928) (dec_false fact929) (dec_false fact930) (dec_false fact931) (dec_false fact932) (dec_false fact934) (dec_false fact935) (dec_false fact937) (dec_false fact938) (dec_true fact940) (dec_false fact941) (dec_false fact942) (dec_true fact944)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow674 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718593 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact946, realises674⟩
-- 10001000000000000001001: closed-extension(sum(rationals, product(poset-two-zeros, almost-disjoint-noetherian-nat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness676 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955, fact956, fact957, fact958, fact959, fact960, fact961, fact962, fact963, fact964, fact965, fact966, fact967, fact968, fact969⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises676 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) = (fun i ↦ (4718609 : Nat).testBit i.val) :=
  Core.mk_realises 4718609 (dec_true fact947) (dec_false fact948) (dec_false fact949) (dec_false fact950) (dec_true fact951) (dec_false fact952) (dec_false fact953) (dec_false fact954) (dec_false fact955) (dec_false fact956) (dec_false fact957) (dec_false fact958) (dec_false fact959) (dec_false fact960) (dec_false fact961) (dec_false fact962) (dec_false fact963) (dec_false fact964) (dec_false fact965) (dec_true fact966) (dec_false fact967) (dec_false fact968) (dec_true fact969)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow676 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718609 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))), inferInstance, fact970, realises676⟩
-- 00001110000000000001001: sum(arens-space, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness679 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980, fact981, fact982, fact983, fact984, fact985, fact986, fact987, fact988, fact989, fact990, fact991, fact992, fact994⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises679 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (4718704 : Nat).testBit i.val) :=
  Core.mk_realises 4718704 (dec_false fact971) (dec_false fact972) (dec_false fact973) (dec_false fact974) (dec_true fact975) (dec_true fact976) (dec_true fact977) (dec_false fact978) (dec_false fact979) (dec_false fact980) (dec_false fact981) (dec_false fact982) (dec_false fact983) (dec_false fact984) (dec_false fact985) (dec_false fact986) (dec_false fact987) (dec_false fact988) (dec_false fact989) (dec_true fact990) (dec_false fact991) (dec_false fact992) (dec_true fact994)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow679 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718704 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact995, realises679⟩
-- 10001110000000000001001: product(arens-space, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness680 : (TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact229, fact231, fact233, fact235, fact237, fact240, fact239, fact243, fact245, fact247, fact249, fact251, fact253, fact255, fact257, fact259, fact261, fact263, fact265, fact267, fact269, fact271, fact996⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises680 : Core.studyRow ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4718705 : Nat).testBit i.val) :=
  Core.mk_realises 4718705 (dec_true fact229) (dec_false fact231) (dec_false fact233) (dec_false fact235) (dec_true fact237) (dec_true fact240) (dec_true fact239) (dec_false fact243) (dec_false fact245) (dec_false fact247) (dec_false fact249) (dec_false fact251) (dec_false fact253) (dec_false fact255) (dec_false fact257) (dec_false fact259) (dec_false fact261) (dec_false fact263) (dec_false fact265) (dec_true fact267) (dec_false fact269) (dec_false fact271) (dec_true fact996)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow680 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718705 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact274, realises680⟩
-- 11001110000000000001001: sum(arens-space, two-limit-sequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness681 : (TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (T1Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T2Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (Countable ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (BaireSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence))) := ⟨fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013, fact1014, fact1015, fact1016, fact1017, fact1018, fact1019⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises681 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)) = (fun i ↦ (4718707 : Nat).testBit i.val) :=
  Core.mk_realises 4718707 (dec_true fact997) (dec_true fact998) (dec_false fact999) (dec_false fact1000) (dec_true fact1001) (dec_true fact1002) (dec_true fact1003) (dec_false fact1004) (dec_false fact1005) (dec_false fact1006) (dec_false fact1007) (dec_false fact1008) (dec_false fact1009) (dec_false fact1010) (dec_false fact1011) (dec_false fact1012) (dec_false fact1013) (dec_false fact1014) (dec_false fact1015) (dec_true fact1016) (dec_false fact1017) (dec_false fact1018) (dec_true fact1019)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow681 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718707 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)), inferInstance, fact1020, realises681⟩
-- 00000000000101100001001: closed-extension(sum(nat-top-scott, sum(product(khalimsky-line, non-coherent-alexandrov), product(almost-disjoint-noetherian-nat, nat-upper-alexandrov))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness695 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises695 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) = (fun i ↦ (4745216 : Nat).testBit i.val) :=
  Core.mk_realises 4745216 (dec_false fact1021) (dec_false fact1022) (dec_false fact1023) (dec_false fact1024) (dec_false fact1025) (dec_false fact1026) (dec_false fact1027) (dec_false fact1028) (dec_false fact1029) (dec_false fact1030) (dec_false fact1031) (dec_true fact1032) (dec_false fact1033) (dec_true fact1034) (dec_true fact1035) (dec_false fact1036) (dec_false fact1037) (dec_false fact1038) (dec_false fact1039) (dec_true fact1040) (dec_false fact1041) (dec_false fact1042) (dec_true fact1043)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow695 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4745216 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))), inferInstance, fact1044, realises695⟩
-- 10000000000101100001001: closed-extension(sum(product(khalimsky-line, non-coherent-alexandrov), product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness696 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises696 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4745217 : Nat).testBit i.val) :=
  Core.mk_realises 4745217 (dec_true fact1045) (dec_false fact1046) (dec_false fact1047) (dec_false fact1048) (dec_false fact1049) (dec_false fact1050) (dec_false fact1051) (dec_false fact1052) (dec_false fact1053) (dec_false fact1054) (dec_false fact1055) (dec_true fact1056) (dec_false fact1057) (dec_true fact1058) (dec_true fact1059) (dec_false fact1060) (dec_false fact1061) (dec_false fact1062) (dec_false fact1063) (dec_true fact1064) (dec_false fact1065) (dec_false fact1066) (dec_true fact1067)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow696 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4745217 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1068, realises696⟩
-- 00001000000101100001001: closed-extension(sum(product(khalimsky-line, non-coherent-alexandrov), product(almost-disjoint-noetherian-nat, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness697 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084, fact1085, fact1086, fact1087, fact1088, fact1089, fact1090, fact1091⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises697 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (4745232 : Nat).testBit i.val) :=
  Core.mk_realises 4745232 (dec_false fact1069) (dec_false fact1070) (dec_false fact1071) (dec_false fact1072) (dec_true fact1073) (dec_false fact1074) (dec_false fact1075) (dec_false fact1076) (dec_false fact1077) (dec_false fact1078) (dec_false fact1079) (dec_true fact1080) (dec_false fact1081) (dec_true fact1082) (dec_true fact1083) (dec_false fact1084) (dec_false fact1085) (dec_false fact1086) (dec_false fact1087) (dec_true fact1088) (dec_false fact1089) (dec_false fact1090) (dec_true fact1091)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow697 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4745232 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1092, realises697⟩
-- 10001000000101100001001: closed-extension(sum(khalimsky-line, product(poset-two-zeros, almost-disjoint-noetherian-nat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness698 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact1093, fact1094, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises698 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) = (fun i ↦ (4745233 : Nat).testBit i.val) :=
  Core.mk_realises 4745233 (dec_true fact1093) (dec_false fact1094) (dec_false fact1095) (dec_false fact1096) (dec_true fact1097) (dec_false fact1098) (dec_false fact1099) (dec_false fact1100) (dec_false fact1101) (dec_false fact1102) (dec_false fact1103) (dec_true fact1104) (dec_false fact1105) (dec_true fact1106) (dec_true fact1107) (dec_false fact1108) (dec_false fact1109) (dec_false fact1110) (dec_false fact1111) (dec_true fact1112) (dec_false fact1113) (dec_false fact1114) (dec_true fact1115)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow698 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4745233 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))), inferInstance, fact1116, realises698⟩
-- 00000000000111100001001: closed-extension(sum(product(poset-two-zeros, nat-top-scott), product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness699 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises699 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4749312 : Nat).testBit i.val) :=
  Core.mk_realises 4749312 (dec_false fact1117) (dec_false fact1118) (dec_false fact1119) (dec_false fact1120) (dec_false fact1121) (dec_false fact1122) (dec_false fact1123) (dec_false fact1124) (dec_false fact1125) (dec_false fact1126) (dec_false fact1127) (dec_true fact1128) (dec_true fact1129) (dec_true fact1130) (dec_true fact1131) (dec_false fact1132) (dec_false fact1133) (dec_false fact1134) (dec_false fact1135) (dec_true fact1136) (dec_false fact1137) (dec_false fact1138) (dec_true fact1139)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow699 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4749312 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1140, realises699⟩
-- 10000000000111100001001: closed-extension(sum(poset-two-zeros, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness700 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1141, fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises700 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4749313 : Nat).testBit i.val) :=
  Core.mk_realises 4749313 (dec_true fact1141) (dec_false fact1142) (dec_false fact1143) (dec_false fact1144) (dec_false fact1145) (dec_false fact1146) (dec_false fact1147) (dec_false fact1148) (dec_false fact1149) (dec_false fact1150) (dec_false fact1151) (dec_true fact1152) (dec_true fact1153) (dec_true fact1154) (dec_true fact1155) (dec_false fact1156) (dec_false fact1157) (dec_false fact1158) (dec_false fact1159) (dec_true fact1160) (dec_false fact1161) (dec_false fact1162) (dec_true fact1163)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow700 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4749313 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1164, realises700⟩
-- 00001000000111100001001: closed-extension(sum(nat-top-scott, product(poset-two-zeros, almost-disjoint-noetherian-nat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness701 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact1165, fact1166, fact1167, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises701 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) = (fun i ↦ (4749328 : Nat).testBit i.val) :=
  Core.mk_realises 4749328 (dec_false fact1165) (dec_false fact1166) (dec_false fact1167) (dec_false fact1168) (dec_true fact1169) (dec_false fact1170) (dec_false fact1171) (dec_false fact1172) (dec_false fact1173) (dec_false fact1174) (dec_false fact1175) (dec_true fact1176) (dec_true fact1177) (dec_true fact1178) (dec_true fact1179) (dec_false fact1180) (dec_false fact1181) (dec_false fact1182) (dec_false fact1183) (dec_true fact1184) (dec_false fact1185) (dec_false fact1186) (dec_true fact1187)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow701 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4749328 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))), inferInstance, fact1188, realises701⟩
-- 10001000000111100001001: closed-extension(product(poset-two-zeros, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness702 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises702 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (4749329 : Nat).testBit i.val) :=
  Core.mk_realises 4749329 (dec_true fact1189) (dec_false fact1190) (dec_false fact1191) (dec_false fact1192) (dec_true fact1193) (dec_false fact1194) (dec_false fact1195) (dec_false fact1196) (dec_false fact1197) (dec_false fact1198) (dec_false fact1199) (dec_true fact1200) (dec_true fact1201) (dec_true fact1202) (dec_true fact1203) (dec_false fact1204) (dec_false fact1205) (dec_false fact1206) (dec_false fact1207) (dec_true fact1208) (dec_false fact1209) (dec_false fact1210) (dec_true fact1211)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow702 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4749329 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact1212, realises702⟩
-- 10000000000000010001001: closed-extension(sum(rationals, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness704 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises704 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4751361 : Nat).testBit i.val) :=
  Core.mk_realises 4751361 (dec_true fact1213) (dec_false fact1214) (dec_false fact1215) (dec_false fact1216) (dec_false fact1217) (dec_false fact1218) (dec_false fact1219) (dec_false fact1220) (dec_false fact1221) (dec_false fact1222) (dec_false fact1223) (dec_false fact1224) (dec_false fact1225) (dec_false fact1226) (dec_false fact1227) (dec_true fact1228) (dec_false fact1229) (dec_false fact1230) (dec_false fact1231) (dec_true fact1232) (dec_false fact1233) (dec_false fact1234) (dec_true fact1235)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow704 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751361 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1236, realises704⟩
-- 10001000000000010001001: closed-extension(sum(rationals, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness706 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises706 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (4751377 : Nat).testBit i.val) :=
  Core.mk_realises 4751377 (dec_true fact1237) (dec_false fact1238) (dec_false fact1239) (dec_false fact1240) (dec_true fact1241) (dec_false fact1242) (dec_false fact1243) (dec_false fact1244) (dec_false fact1245) (dec_false fact1246) (dec_false fact1247) (dec_false fact1248) (dec_false fact1249) (dec_false fact1250) (dec_false fact1251) (dec_true fact1252) (dec_false fact1253) (dec_false fact1254) (dec_false fact1255) (dec_true fact1256) (dec_false fact1257) (dec_false fact1258) (dec_true fact1259)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow706 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751377 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact1260, realises706⟩
-- 00001110000000010001001: sum(arens-space, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness709 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises709 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (4751472 : Nat).testBit i.val) :=
  Core.mk_realises 4751472 (dec_false fact1261) (dec_false fact1262) (dec_false fact1263) (dec_false fact1264) (dec_true fact1265) (dec_true fact1266) (dec_true fact1267) (dec_false fact1268) (dec_false fact1269) (dec_false fact1270) (dec_false fact1271) (dec_false fact1272) (dec_false fact1273) (dec_false fact1274) (dec_false fact1275) (dec_true fact1276) (dec_false fact1277) (dec_false fact1278) (dec_false fact1279) (dec_true fact1280) (dec_false fact1281) (dec_false fact1282) (dec_true fact1283)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow709 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751472 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1284, realises709⟩
-- 10001110000000010001001: closed-extension(arens-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness710 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace))) := ⟨fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises710 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)) = (fun i ↦ (4751473 : Nat).testBit i.val) :=
  Core.mk_realises 4751473 (dec_true fact1285) (dec_false fact1286) (dec_false fact1287) (dec_false fact1288) (dec_true fact1289) (dec_true fact1290) (dec_true fact1291) (dec_false fact1292) (dec_false fact1293) (dec_false fact1294) (dec_false fact1295) (dec_false fact1296) (dec_false fact1297) (dec_false fact1298) (dec_false fact1299) (dec_true fact1300) (dec_false fact1301) (dec_false fact1302) (dec_false fact1303) (dec_true fact1304) (dec_false fact1305) (dec_false fact1306) (dec_true fact1307)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow710 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751473 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)), inferInstance, fact1308, realises710⟩
-- 10001110000010010001001: open-extension(arens-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness723 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))) := ⟨fact662, fact664, fact666, fact668, fact670, fact672, fact674, fact676, fact678, fact680, fact682, fact684, fact1309, fact687, fact689, fact691, fact693, fact695, fact697, fact699, fact701, fact703, fact1310⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises723 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)) = (fun i ↦ (4755569 : Nat).testBit i.val) :=
  Core.mk_realises 4755569 (dec_true fact662) (dec_false fact664) (dec_false fact666) (dec_false fact668) (dec_true fact670) (dec_true fact672) (dec_true fact674) (dec_false fact676) (dec_false fact678) (dec_false fact680) (dec_false fact682) (dec_false fact684) (dec_true fact1309) (dec_false fact687) (dec_false fact689) (dec_true fact691) (dec_false fact693) (dec_false fact695) (dec_false fact697) (dec_true fact699) (dec_false fact701) (dec_false fact703) (dec_true fact1310)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow723 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755569 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)), inferInstance, fact706, realises723⟩
-- 00000000000101110001001: closed-extension(sum(nat-top-scott, sum(khalimsky-line, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness728 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact1311, fact1312, fact1313, fact1314, fact1315, fact1316, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331, fact1332, fact1333⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises728 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) = (fun i ↦ (4777984 : Nat).testBit i.val) :=
  Core.mk_realises 4777984 (dec_false fact1311) (dec_false fact1312) (dec_false fact1313) (dec_false fact1314) (dec_false fact1315) (dec_false fact1316) (dec_false fact1317) (dec_false fact1318) (dec_false fact1319) (dec_false fact1320) (dec_false fact1321) (dec_true fact1322) (dec_false fact1323) (dec_true fact1324) (dec_true fact1325) (dec_true fact1326) (dec_false fact1327) (dec_false fact1328) (dec_false fact1329) (dec_true fact1330) (dec_false fact1331) (dec_false fact1332) (dec_true fact1333)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow728 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4777984 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))), inferInstance, fact1334, realises728⟩
-- 10000000000101110001001: closed-extension(sum(khalimsky-line, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness729 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1335, fact1336, fact1337, fact1338, fact1339, fact1340, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises729 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4777985 : Nat).testBit i.val) :=
  Core.mk_realises 4777985 (dec_true fact1335) (dec_false fact1336) (dec_false fact1337) (dec_false fact1338) (dec_false fact1339) (dec_false fact1340) (dec_false fact1341) (dec_false fact1342) (dec_false fact1343) (dec_false fact1344) (dec_false fact1345) (dec_true fact1346) (dec_false fact1347) (dec_true fact1348) (dec_true fact1349) (dec_true fact1350) (dec_false fact1351) (dec_false fact1352) (dec_false fact1353) (dec_true fact1354) (dec_false fact1355) (dec_false fact1356) (dec_true fact1357)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow729 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4777985 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1358, realises729⟩
-- 00001000000101110001001: closed-extension(sum(khalimsky-line, product(almost-disjoint-noetherian-nat, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness730 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1359, fact1360, fact1361, fact1362, fact1363, fact1364, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises730 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (4778000 : Nat).testBit i.val) :=
  Core.mk_realises 4778000 (dec_false fact1359) (dec_false fact1360) (dec_false fact1361) (dec_false fact1362) (dec_true fact1363) (dec_false fact1364) (dec_false fact1365) (dec_false fact1366) (dec_false fact1367) (dec_false fact1368) (dec_false fact1369) (dec_true fact1370) (dec_false fact1371) (dec_true fact1372) (dec_true fact1373) (dec_true fact1374) (dec_false fact1375) (dec_false fact1376) (dec_false fact1377) (dec_true fact1378) (dec_false fact1379) (dec_false fact1380) (dec_true fact1381)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow730 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4778000 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1382, realises730⟩
-- 10001000000101110001001: closed-extension(sum(khalimsky-line, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness731 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact1383, fact1384, fact1385, fact1386, fact1387, fact1388, fact1389, fact1390, fact1391, fact1392, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises731 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (4778001 : Nat).testBit i.val) :=
  Core.mk_realises 4778001 (dec_true fact1383) (dec_false fact1384) (dec_false fact1385) (dec_false fact1386) (dec_true fact1387) (dec_false fact1388) (dec_false fact1389) (dec_false fact1390) (dec_false fact1391) (dec_false fact1392) (dec_false fact1393) (dec_true fact1394) (dec_false fact1395) (dec_true fact1396) (dec_true fact1397) (dec_true fact1398) (dec_false fact1399) (dec_false fact1400) (dec_false fact1401) (dec_true fact1402) (dec_false fact1403) (dec_false fact1404) (dec_true fact1405)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow731 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4778001 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact1406, realises731⟩
-- 00001000000111110001001: closed-extension(open-extension(sum(khalimsky-line, product(almost-disjoint-noetherian-nat, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness734 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1407, fact1408, fact1410, fact1414, fact1415, fact1409, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1433, fact1434, fact1435, fact1431, fact1436, fact1437⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises734 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (4782096 : Nat).testBit i.val) :=
  Core.mk_realises 4782096 (dec_false fact1407) (dec_false fact1408) (dec_false fact1410) (dec_false fact1414) (dec_true fact1415) (dec_false fact1409) (dec_false fact1416) (dec_false fact1417) (dec_false fact1418) (dec_false fact1419) (dec_false fact1420) (dec_true fact1421) (dec_true fact1422) (dec_true fact1423) (dec_true fact1424) (dec_true fact1425) (dec_false fact1426) (dec_false fact1433) (dec_false fact1434) (dec_true fact1435) (dec_false fact1431) (dec_false fact1436) (dec_true fact1437)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow734 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4782096 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1438, realises734⟩
-- 10001000000111110001001: closed-extension(open-extension(sum(khalimsky-line, almost-disjoint-noetherian-nat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness735 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact1439, fact1448, fact1450, fact1454, fact1455, fact1449, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1469, fact1470, fact1440, fact1446, fact1471, fact1472⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises735 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) = (fun i ↦ (4782097 : Nat).testBit i.val) :=
  Core.mk_realises 4782097 (dec_true fact1439) (dec_false fact1448) (dec_false fact1450) (dec_false fact1454) (dec_true fact1455) (dec_false fact1449) (dec_false fact1456) (dec_false fact1457) (dec_false fact1458) (dec_false fact1459) (dec_false fact1460) (dec_true fact1461) (dec_true fact1462) (dec_true fact1463) (dec_true fact1464) (dec_true fact1465) (dec_false fact1466) (dec_false fact1469) (dec_false fact1470) (dec_true fact1440) (dec_false fact1446) (dec_false fact1471) (dec_true fact1472)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow735 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4782097 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))), inferInstance, fact1473, realises735⟩
-- 00000000000111111001001: closed-extension(sum(nat-top-scott, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness736 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493, fact1494, fact1495, fact1496⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises736 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4847616 : Nat).testBit i.val) :=
  Core.mk_realises 4847616 (dec_false fact1474) (dec_false fact1475) (dec_false fact1476) (dec_false fact1477) (dec_false fact1478) (dec_false fact1479) (dec_false fact1480) (dec_false fact1481) (dec_false fact1482) (dec_false fact1483) (dec_false fact1484) (dec_true fact1485) (dec_true fact1486) (dec_true fact1487) (dec_true fact1488) (dec_true fact1489) (dec_true fact1490) (dec_false fact1491) (dec_false fact1492) (dec_true fact1493) (dec_false fact1494) (dec_false fact1495) (dec_true fact1496)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow736 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4847616 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1497, realises736⟩
-- 10000000000111111001001: closed-extension(product(almost-disjoint-noetherian-nat, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness737 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := ⟨fact1498, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517, fact1518, fact1519, fact1520⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises737 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (4847617 : Nat).testBit i.val) :=
  Core.mk_realises 4847617 (dec_true fact1498) (dec_false fact1499) (dec_false fact1500) (dec_false fact1501) (dec_false fact1502) (dec_false fact1503) (dec_false fact1504) (dec_false fact1505) (dec_false fact1506) (dec_false fact1507) (dec_false fact1508) (dec_true fact1509) (dec_true fact1510) (dec_true fact1511) (dec_true fact1512) (dec_true fact1513) (dec_true fact1514) (dec_false fact1515) (dec_false fact1516) (dec_true fact1517) (dec_false fact1518) (dec_false fact1519) (dec_true fact1520)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow737 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4847617 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))), inferInstance, fact1521, realises737⟩
-- 00001000000111111001001: closed-extension(product(almost-disjoint-noetherian-nat, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness738 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1522, fact1523, fact1524, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises738 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (4847632 : Nat).testBit i.val) :=
  Core.mk_realises 4847632 (dec_false fact1522) (dec_false fact1523) (dec_false fact1524) (dec_false fact1525) (dec_true fact1526) (dec_false fact1527) (dec_false fact1528) (dec_false fact1529) (dec_false fact1530) (dec_false fact1531) (dec_false fact1532) (dec_true fact1533) (dec_true fact1534) (dec_true fact1535) (dec_true fact1536) (dec_true fact1537) (dec_true fact1538) (dec_false fact1539) (dec_false fact1540) (dec_true fact1541) (dec_false fact1542) (dec_false fact1543) (dec_true fact1544)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow738 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4847632 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1545, realises738⟩
-- 10001000000111111001001: closed-extension(almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness739 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat))) := ⟨fact1546, fact1547, fact1548, fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises739 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (4847633 : Nat).testBit i.val) :=
  Core.mk_realises 4847633 (dec_true fact1546) (dec_false fact1547) (dec_false fact1548) (dec_false fact1549) (dec_true fact1550) (dec_false fact1551) (dec_false fact1552) (dec_false fact1553) (dec_false fact1554) (dec_false fact1555) (dec_false fact1556) (dec_true fact1557) (dec_true fact1558) (dec_true fact1559) (dec_true fact1560) (dec_true fact1561) (dec_true fact1562) (dec_false fact1563) (dec_false fact1564) (dec_true fact1565) (dec_false fact1566) (dec_false fact1567) (dec_true fact1568)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow739 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4847633 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact1569, realises739⟩
-- 11111110000000010101001: arens-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness740 : (TopologyByExample.TDSpace TopologyByExample.ArensSpace) ∧ (T1Space TopologyByExample.ArensSpace) ∧ (TopologyByExample.KCSpace TopologyByExample.ArensSpace) ∧ (T2Space TopologyByExample.ArensSpace) ∧ (TopologyByExample.DSpace TopologyByExample.ArensSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.ArensSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.ArensSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.ArensSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.ArensSpace)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.ArensSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.ArensSpace)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.ArensSpace)) ∧ (¬(CompactSpace TopologyByExample.ArensSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.ArensSpace)) ∧ (¬(PrespectralSpace TopologyByExample.ArensSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.ArensSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.ArensSpace)) ∧ (ZeroDimensionalSpace TopologyByExample.ArensSpace) ∧ (¬(Finite TopologyByExample.ArensSpace)) ∧ (Countable TopologyByExample.ArensSpace) ∧ (¬(FirstCountableTopology TopologyByExample.ArensSpace)) ∧ (¬(SecondCountableTopology TopologyByExample.ArensSpace)) ∧ (BaireSpace TopologyByExample.ArensSpace) := ⟨Shared03.fact27, Shared03.fact23, Shared03.fact13, Shared03.fact12, Shared03.fact24, Shared03.fact29, Shared03.fact21, Shared03.fact2, Shared03.fact28, Shared03.fact6, Shared03.fact5, Shared03.fact22, Shared03.fact18, Shared03.fact19, Shared03.fact20, Shared03.fact14, Shared03.fact26, Shared03.fact9, Shared03.fact25, Shared03.fact3, Shared03.fact1, Shared03.fact4, Shared03.fact8⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises740 : Core.studyRow (TopologyByExample.ArensSpace) = (fun i ↦ (4882559 : Nat).testBit i.val) :=
  Core.mk_realises 4882559 (dec_true Shared03.fact27) (dec_true Shared03.fact23) (dec_true Shared03.fact13) (dec_true Shared03.fact12) (dec_true Shared03.fact24) (dec_true Shared03.fact29) (dec_true Shared03.fact21) (dec_false Shared03.fact2) (dec_false Shared03.fact28) (dec_false Shared03.fact6) (dec_false Shared03.fact5) (dec_false Shared03.fact22) (dec_false Shared03.fact18) (dec_false Shared03.fact19) (dec_false Shared03.fact20) (dec_true Shared03.fact14) (dec_false Shared03.fact26) (dec_true Shared03.fact9) (dec_false Shared03.fact25) (dec_true Shared03.fact3) (dec_false Shared03.fact1) (dec_false Shared03.fact4) (dec_true Shared03.fact8)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow740 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4882559 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ArensSpace), inferInstance, Shared03.fact10, realises740⟩
-- 10001110000000000000111: product(baire-space, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness893 : (TopologyByExample.TDSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (SecondCountableTopology ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (BaireSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact1572, fact1573, fact1574, fact1575, fact1577, fact1581, fact1580, fact1587, fact1589, fact1594, fact1595, fact1597, fact1599, fact1600, fact1602, fact1603, fact1605, fact1606, fact1608, fact1611, fact1613, fact1615, fact1618⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises893 : Core.studyRow ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (7340145 : Nat).testBit i.val) :=
  Core.mk_realises 7340145 (dec_true fact1572) (dec_false fact1573) (dec_false fact1574) (dec_false fact1575) (dec_true fact1577) (dec_true fact1581) (dec_true fact1580) (dec_false fact1587) (dec_false fact1589) (dec_false fact1594) (dec_false fact1595) (dec_false fact1597) (dec_false fact1599) (dec_false fact1600) (dec_false fact1602) (dec_false fact1603) (dec_false fact1605) (dec_false fact1606) (dec_false fact1608) (dec_false fact1611) (dec_true fact1613) (dec_true fact1615) (dec_true fact1618)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow893 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340145 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1620, realises893⟩
-- 10001110000000010000111: closed-extension(baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness956 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (ℕ → ℕ))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (ℕ → ℕ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (ℕ → ℕ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (ℕ → ℕ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (ℕ → ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (ℕ → ℕ))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (ℕ → ℕ))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (ℕ → ℕ))) := ⟨fact1621, fact1622, fact1623, fact1624, fact1625, fact1628, fact1629, fact1630, fact1631, fact1632, fact1633, fact1634, fact1635, fact1636, fact1637, fact1639, fact1640, fact1641, fact1642, fact1643, fact1644, fact1645, fact1646⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises956 : Core.studyRow (TopologyByExample.ClosedExtension (ℕ → ℕ)) = (fun i ↦ (7372913 : Nat).testBit i.val) :=
  Core.mk_realises 7372913 (dec_true fact1621) (dec_false fact1622) (dec_false fact1623) (dec_false fact1624) (dec_true fact1625) (dec_true fact1628) (dec_true fact1629) (dec_false fact1630) (dec_false fact1631) (dec_false fact1632) (dec_false fact1633) (dec_false fact1634) (dec_false fact1635) (dec_false fact1636) (dec_false fact1637) (dec_true fact1639) (dec_false fact1640) (dec_false fact1641) (dec_false fact1642) (dec_false fact1643) (dec_true fact1644) (dec_true fact1645) (dec_true fact1646)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow956 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372913 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (ℕ → ℕ)), inferInstance, fact1647, realises956⟩
-- 10001110000111110000111: open-extension(cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1006 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (CompactSpace (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (BaireSpace (TopologyByExample.OpenExtension (ℕ → Bool))) := ⟨fact1650, fact1651, fact1652, fact1653, fact1655, fact1659, fact1661, fact1664, fact1666, fact1669, fact1670, fact1675, fact1676, fact1677, fact1680, fact1682, fact1687, fact1688, fact1690, fact1691, fact1693, fact1694, fact1697⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1006 : Core.studyRow (TopologyByExample.OpenExtension (ℕ → Bool)) = (fun i ↦ (7403633 : Nat).testBit i.val) :=
  Core.mk_realises 7403633 (dec_true fact1650) (dec_false fact1651) (dec_false fact1652) (dec_false fact1653) (dec_true fact1655) (dec_true fact1659) (dec_true fact1661) (dec_false fact1664) (dec_false fact1666) (dec_false fact1669) (dec_false fact1670) (dec_true fact1675) (dec_true fact1676) (dec_true fact1677) (dec_true fact1680) (dec_true fact1682) (dec_false fact1687) (dec_false fact1688) (dec_false fact1690) (dec_false fact1691) (dec_true fact1693) (dec_true fact1694) (dec_true fact1697)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1006 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7403633 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (ℕ → Bool)), inferInstance, fact1698, realises1006⟩
-- 11111110000000010100111: baire-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1012 : (TopologyByExample.TDSpace (ℕ → ℕ)) ∧ (T1Space (ℕ → ℕ)) ∧ (TopologyByExample.KCSpace (ℕ → ℕ)) ∧ (T2Space (ℕ → ℕ)) ∧ (TopologyByExample.DSpace (ℕ → ℕ)) ∧ (TopologyByExample.WellFilteredSpace (ℕ → ℕ)) ∧ (TopologyByExample.SoberSpace (ℕ → ℕ)) ∧ (¬(AlexandrovDiscrete (ℕ → ℕ))) ∧ (¬(TopologyByExample.ScottTopologySpace (ℕ → ℕ))) ∧ (¬(TopologyByExample.BSpace (ℕ → ℕ))) ∧ (¬(TopologyByExample.CSpace (ℕ → ℕ))) ∧ (¬(TopologyByExample.CoreCompactSpace (ℕ → ℕ))) ∧ (¬(CompactSpace (ℕ → ℕ))) ∧ (¬(LocallyCompactSpace (ℕ → ℕ))) ∧ (¬(PrespectralSpace (ℕ → ℕ))) ∧ (TopologyByExample.CoherentSpace (ℕ → ℕ)) ∧ (¬(TopologicalSpace.NoetherianSpace (ℕ → ℕ))) ∧ (ZeroDimensionalSpace (ℕ → ℕ)) ∧ (¬(Finite (ℕ → ℕ))) ∧ (¬(Countable (ℕ → ℕ))) ∧ (FirstCountableTopology (ℕ → ℕ)) ∧ (SecondCountableTopology (ℕ → ℕ)) ∧ (BaireSpace (ℕ → ℕ)) := ⟨fact1571, fact1570, fact1626, fact1578, fact1576, fact1627, fact1579, fact1586, fact1588, fact1593, fact1592, fact1596, fact1598, fact1591, fact1601, fact1638, fact1604, fact1699, fact1607, fact1610, fact1612, fact1614, fact1617⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1012 : Core.studyRow (ℕ → ℕ) = (fun i ↦ (7503999 : Nat).testBit i.val) :=
  Core.mk_realises 7503999 (dec_true fact1571) (dec_true fact1570) (dec_true fact1626) (dec_true fact1578) (dec_true fact1576) (dec_true fact1627) (dec_true fact1579) (dec_false fact1586) (dec_false fact1588) (dec_false fact1593) (dec_false fact1592) (dec_false fact1596) (dec_false fact1598) (dec_false fact1591) (dec_false fact1601) (dec_true fact1638) (dec_false fact1604) (dec_true fact1699) (dec_false fact1607) (dec_false fact1610) (dec_true fact1612) (dec_true fact1614) (dec_true fact1617)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1012 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7503999 : Nat).testBit i.val) :=
  ⟨(ℕ → ℕ), inferInstance, fact1619, realises1012⟩
-- 11111110000111110100111: cantor-set
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1014 : (TopologyByExample.TDSpace (ℕ → Bool)) ∧ (T1Space (ℕ → Bool)) ∧ (TopologyByExample.KCSpace (ℕ → Bool)) ∧ (T2Space (ℕ → Bool)) ∧ (TopologyByExample.DSpace (ℕ → Bool)) ∧ (TopologyByExample.WellFilteredSpace (ℕ → Bool)) ∧ (TopologyByExample.SoberSpace (ℕ → Bool)) ∧ (¬(AlexandrovDiscrete (ℕ → Bool))) ∧ (¬(TopologyByExample.ScottTopologySpace (ℕ → Bool))) ∧ (¬(TopologyByExample.BSpace (ℕ → Bool))) ∧ (¬(TopologyByExample.CSpace (ℕ → Bool))) ∧ (TopologyByExample.CoreCompactSpace (ℕ → Bool)) ∧ (CompactSpace (ℕ → Bool)) ∧ (LocallyCompactSpace (ℕ → Bool)) ∧ (PrespectralSpace (ℕ → Bool)) ∧ (TopologyByExample.CoherentSpace (ℕ → Bool)) ∧ (¬(TopologicalSpace.NoetherianSpace (ℕ → Bool))) ∧ (ZeroDimensionalSpace (ℕ → Bool)) ∧ (¬(Finite (ℕ → Bool))) ∧ (¬(Countable (ℕ → Bool))) ∧ (FirstCountableTopology (ℕ → Bool)) ∧ (SecondCountableTopology (ℕ → Bool)) ∧ (BaireSpace (ℕ → Bool)) := ⟨fact1649, fact1648, fact1657, fact1656, fact1654, fact1658, fact1660, fact1663, fact1665, fact1668, fact1667, fact1674, fact1700, fact1673, fact1679, fact1681, fact1686, fact1678, fact1689, fact1685, fact1692, fact1684, fact1696⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1014 : Core.studyRow (ℕ → Bool) = (fun i ↦ (7534719 : Nat).testBit i.val) :=
  Core.mk_realises 7534719 (dec_true fact1649) (dec_true fact1648) (dec_true fact1657) (dec_true fact1656) (dec_true fact1654) (dec_true fact1658) (dec_true fact1660) (dec_false fact1663) (dec_false fact1665) (dec_false fact1668) (dec_false fact1667) (dec_true fact1674) (dec_true fact1700) (dec_true fact1673) (dec_true fact1679) (dec_true fact1681) (dec_false fact1686) (dec_true fact1678) (dec_false fact1689) (dec_false fact1685) (dec_true fact1692) (dec_true fact1684) (dec_true fact1696)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1014 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7534719 : Nat).testBit i.val) :=
  ⟨(ℕ → Bool), inferInstance, fact1683, realises1014⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
