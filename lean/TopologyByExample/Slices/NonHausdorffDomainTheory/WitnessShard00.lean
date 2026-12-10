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
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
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
import TopologyByExample.Theorems.CWComplexProperties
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
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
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
import TopologyByExample.Theorems.KappaDowker.Basic
import TopologyByExample.Theorems.KappaDowker.Cardinals
import TopologyByExample.Theorems.KappaDowker.Normal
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
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import TopologyByExample.Theorems.SlitCompletion
import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.SpaceProperties.NatProdOpcHomeo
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
  propLogic29 _ _ _ Shared03.fact666 Shared03.fact290 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1 : TopologyByExample.TDSpace (sp36) :=
  propLogic45 _ _ fact0 («conditional_rule.open-extension-t-d» (X := (sp51)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2 : Nonempty TopologyByExample.Telophase := by
  have h7 : Nonempty TopologyByExample.Telophase := inferInstance
  exact h7
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition3 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := by
  have h9 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  exact h9
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition4 : Nonempty (sp51) := by
  have h8 : Nonempty TopologyByExample.Telophase := condition2
  let : Nonempty TopologyByExample.Telophase := h8
  have h10 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h10
  have h6 : Nonempty (sp51) := inferInstance
  exact h6
private theorem fact5 : ¬(T1Space (sp36)) :=
  have _h11 : Nonempty (sp51) := condition4
  propLogic46 _ («conditional_rule.open-extension-not-t1» (X := (sp51)))
private theorem fact6 : ¬(TopologyByExample.KCSpace (sp36)) :=
  have _h14 : Nonempty (sp51) := condition4
  propLogic46 _ («conditional_rule.open-extension-not-kc-space» (X := (sp51)))
private theorem fact7 : ¬(T2Space (sp36)) :=
  have _h17 : Nonempty (sp51) := condition4
  propLogic46 _ («conditional_rule.open-extension-not-t2» (X := (sp51)))
private theorem fact8 : TopologyByExample.DSpace (sp51) :=
  propLogic29 _ _ _ Shared02.fact730 Shared03.fact275 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact9 : TopologyByExample.DSpace (sp36) :=
  propLogic45 _ _ fact8 («conditional_rule.open-extension-d-space» (X := (sp51)))
private theorem fact10 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  have _h25 : Nonempty TopologyByExample.Telophase := condition2
  have _h26 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  propLogic72 _ _ _ _ _ Shared03.fact287 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact11 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic43 _ _ fact10 («conditional_rule.open-extension-well-filtered» (X := (sp51)))
private theorem fact12 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  have _h31 : Nonempty TopologyByExample.Telophase := condition2
  have _h32 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  propLogic67 _ _ _ Shared03.fact288 («conditional_rule.product-sober» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact13 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic43 _ _ fact12 («conditional_rule.open-extension-sober» (X := (sp51)))
private theorem fact14 : ¬(AlexandrovDiscrete (sp51)) :=
  have _h37 : Nonempty TopologyByExample.Telophase := condition2
  have _h38 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  propLogic67 _ _ _ Shared03.fact258 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact15 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic43 _ _ fact14 («conditional_rule.open-extension-alexandrov» (X := (sp51)))
private theorem fact16 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  have _h43 : Nonempty TopologyByExample.Telophase := condition2
  have _h44 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  propLogic72 _ _ _ _ _ Shared03.fact283 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact17 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic43 _ _ fact16 («conditional_rule.open-extension-scott» (X := (sp51)))
private theorem fact18 : ¬(TopologyByExample.BSpace (sp51)) :=
  have _h49 : Nonempty TopologyByExample.Telophase := condition2
  have _h50 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  propLogic67 _ _ _ Shared03.fact261 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact19 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic43 _ _ fact18 («conditional_rule.open-extension-b-space» (X := (sp51)))
private theorem fact20 : ¬(TopologyByExample.CSpace (sp51)) :=
  have _h55 : Nonempty TopologyByExample.Telophase := condition2
  have _h56 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  propLogic67 _ _ _ Shared03.fact260 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact21 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic43 _ _ fact20 («conditional_rule.open-extension-c-space» (X := (sp51)))
private theorem fact22 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic29 _ _ _ Shared03.fact675 Shared03.fact272 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact23 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic45 _ _ fact22 («conditional_rule.open-extension-core-compact» (X := (sp51)))
private theorem fact24 : CompactSpace (sp36) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp51)))
private theorem fact25 : LocallyCompactSpace (sp51) :=
  propLogic29 _ _ _ Shared03.fact674 Shared03.fact271 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact26 : LocallyCompactSpace (sp36) :=
  propLogic45 _ _ fact25 («conditional_rule.open-extension-locally-compact» (X := (sp51)))
private theorem fact27 : ¬(PrespectralSpace (sp51)) :=
  have _h71 : Nonempty TopologyByExample.Telophase := condition2
  have _h72 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  propLogic70 _ _ _ Shared03.fact657 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact28 : ¬(PrespectralSpace (sp36)) :=
  propLogic43 _ _ fact27 («conditional_rule.open-extension-compact-open-basis» (X := (sp51)))
private theorem fact29 : ¬(TopologyByExample.CoherentSpace (sp51)) :=
  have _h77 : Nonempty TopologyByExample.Telophase := condition2
  have _h78 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  propLogic75 _ _ _ _ _ Shared03.fact669 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact30 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  propLogic43 _ _ fact29 («conditional_rule.open-extension-coherent» (X := (sp51)))
private theorem fact31 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  have _h83 : Nonempty TopologyByExample.Telophase := condition2
  have _h84 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  propLogic70 _ _ _ Shared02.fact1073 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact32 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic43 _ _ fact31 («conditional_rule.open-extension-noetherian» (X := (sp51)))
private theorem fact33 : ¬(ZeroDimensionalSpace (sp36)) :=
  have _h88 : Nonempty (sp51) := condition4
  propLogic46 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp51)))
private theorem fact34 : ¬(Finite (sp51)) :=
  have _h92 : Nonempty TopologyByExample.Telophase := condition2
  have _h93 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  propLogic67 _ _ _ Shared03.fact277 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact35 : ¬(Finite (sp36)) :=
  propLogic43 _ _ fact34 («conditional_rule.open-extension-finite» (X := (sp51)))
private theorem fact36 : ¬(Countable (sp51)) :=
  have _h98 : Nonempty TopologyByExample.Telophase := condition2
  have _h99 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  propLogic70 _ _ _ Shared03.fact680 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact37 : ¬(Countable (sp36)) :=
  propLogic43 _ _ fact36 («conditional_rule.open-extension-countable» (X := (sp51)))
private theorem fact38 : ¬(FirstCountableTopology (sp51)) :=
  have _h104 : Nonempty TopologyByExample.Telophase := condition2
  propLogic40 _ _ Shared03.fact257 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact39 : ¬(FirstCountableTopology (sp36)) :=
  propLogic43 _ _ fact38 («conditional_rule.open-extension-first-countable» (X := (sp51)))
private theorem fact40 : ¬(SecondCountableTopology (sp51)) :=
  have _h109 : Nonempty TopologyByExample.Telophase := condition2
  propLogic40 _ _ Shared03.fact285 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact41 : ¬(SecondCountableTopology (sp36)) :=
  propLogic43 _ _ fact40 («conditional_rule.open-extension-second-countable» (X := (sp51)))
private theorem fact42 : ¬(BaireSpace (sp51)) :=
  have _h114 : Nonempty TopologyByExample.Telophase := condition2
  have _h115 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  propLogic78 _ _ _ _ _ _ _ Shared03.fact263 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact43 : ¬(BaireSpace (sp36)) :=
  propLogic43 _ _ fact42 («conditional_rule.open-extension-baire» (X := (sp51)))
private theorem fact44 : T0Space (sp51) :=
  propLogic29 _ _ _ Shared03.fact696 Shared03.fact292 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact45 : T0Space (sp36) :=
  propLogic45 _ _ fact44 («conditional_rule.open-extension-t0» (X := (sp51)))
private theorem fact46 : T1Space (sp51) :=
  propLogic29 _ _ _ Shared03.fact665 Shared03.fact274 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact47 : ¬(TopologyByExample.KCSpace (sp51)) :=
  have _h125 : Nonempty TopologyByExample.Telophase := condition2
  have _h126 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  propLogic71 _ _ _ Shared03.fact727 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact48 : ¬(T2Space (sp51)) :=
  have _h129 : Nonempty TopologyByExample.Telophase := condition2
  have _h130 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  propLogic67 _ _ _ Shared03.fact739 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact49 : CompactSpace (sp51) :=
  propLogic29 _ _ _ Shared03.fact671 Shared03.fact711 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact50 : ¬(ZeroDimensionalSpace (sp51)) :=
  have _h135 : Nonempty TopologyByExample.Telophase := condition2
  have _h136 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  propLogic67 _ _ _ Shared03.fact743 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact51 : TopologyByExample.TDSpace (sp22) :=
  propLogic45 _ _ Shared00.fact468 («conditional_rule.open-extension-t-d» (X := (sp39)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition52 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h143 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h143
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition53 : Nonempty (sp39) := by
  have h142 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h142
  have h144 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition52
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h144
  have h141 : Nonempty (sp39) := inferInstance
  exact h141
private theorem fact54 : ¬(T1Space (sp22)) :=
  have _h145 : Nonempty (sp39) := condition53
  propLogic46 _ («conditional_rule.open-extension-not-t1» (X := (sp39)))
private theorem fact55 : ¬(TopologyByExample.KCSpace (sp22)) :=
  have _h148 : Nonempty (sp39) := condition53
  propLogic46 _ («conditional_rule.open-extension-not-kc-space» (X := (sp39)))
private theorem fact56 : ¬(T2Space (sp22)) :=
  have _h151 : Nonempty (sp39) := condition53
  propLogic46 _ («conditional_rule.open-extension-not-t2» (X := (sp39)))
private theorem fact57 : TopologyByExample.DSpace (sp22) :=
  propLogic45 _ _ Shared00.fact457 («conditional_rule.open-extension-d-space» (X := (sp39)))
private theorem fact58 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic43 _ _ Shared00.fact479 («conditional_rule.open-extension-well-filtered» (X := (sp39)))
private theorem fact59 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic43 _ _ Shared00.fact465 («conditional_rule.open-extension-sober» (X := (sp39)))
private theorem fact60 : ¬(AlexandrovDiscrete (sp39)) :=
  have _h161 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  have _h162 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition52
  propLogic56 _ _ _ Shared03.fact258 («conditional_rule.product-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact61 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic43 _ _ fact60 («conditional_rule.open-extension-alexandrov» (X := (sp39)))
private theorem fact62 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  have _h167 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  have _h168 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition52
  propLogic58 _ _ _ _ _ Shared03.fact283 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact63 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic43 _ _ fact62 («conditional_rule.open-extension-scott» (X := (sp39)))
private theorem fact64 : ¬(TopologyByExample.BSpace (sp39)) :=
  have _h173 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  have _h174 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition52
  propLogic56 _ _ _ Shared03.fact261 («conditional_rule.product-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact65 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic43 _ _ fact64 («conditional_rule.open-extension-b-space» (X := (sp39)))
private theorem fact66 : ¬(TopologyByExample.CSpace (sp39)) :=
  have _h179 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  have _h180 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition52
  propLogic56 _ _ _ Shared03.fact260 («conditional_rule.product-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact67 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic43 _ _ fact66 («conditional_rule.open-extension-c-space» (X := (sp39)))
private theorem fact68 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic45 _ _ Shared00.fact452 («conditional_rule.open-extension-core-compact» (X := (sp39)))
private theorem fact69 : CompactSpace (sp22) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp39)))
private theorem fact70 : LocallyCompactSpace (sp22) :=
  propLogic45 _ _ Shared00.fact463 («conditional_rule.open-extension-locally-compact» (X := (sp39)))
private theorem fact71 : PrespectralSpace (sp22) :=
  propLogic45 _ _ Shared00.fact447 («conditional_rule.open-extension-compact-open-basis» (X := (sp39)))
private theorem fact72 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic43 _ _ Shared00.fact444 («conditional_rule.open-extension-coherent» (X := (sp39)))
private theorem fact73 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  have _h195 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  have _h196 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition52
  propLogic61 _ _ _ Shared03.fact485 («conditional_rule.product-noetherian» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact74 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic43 _ _ fact73 («conditional_rule.open-extension-noetherian» (X := (sp39)))
private theorem fact75 : ¬(ZeroDimensionalSpace (sp22)) :=
  have _h200 : Nonempty (sp39) := condition53
  propLogic46 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp39)))
private theorem fact76 : ¬(Finite (sp39)) :=
  have _h204 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  have _h205 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition52
  propLogic56 _ _ _ Shared03.fact277 («conditional_rule.product-finite» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact77 : ¬(Finite (sp22)) :=
  propLogic43 _ _ fact76 («conditional_rule.open-extension-finite» (X := (sp39)))
private theorem fact78 : ¬(Countable (sp39)) :=
  have _h210 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  have _h211 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition52
  propLogic61 _ _ _ Shared03.fact470 («conditional_rule.product-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact79 : ¬(Countable (sp22)) :=
  propLogic43 _ _ fact78 («conditional_rule.open-extension-countable» (X := (sp39)))
private theorem fact80 : ¬(FirstCountableTopology (sp22)) :=
  propLogic43 _ _ Shared00.fact459 («conditional_rule.open-extension-first-countable» (X := (sp39)))
private theorem fact81 : ¬(SecondCountableTopology (sp39)) :=
  have _h218 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition52
  propLogic40 _ _ Shared03.fact285 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact82 : ¬(SecondCountableTopology (sp22)) :=
  propLogic43 _ _ fact81 («conditional_rule.open-extension-second-countable» (X := (sp39)))
private theorem fact83 : ¬(BaireSpace (sp22)) :=
  propLogic43 _ _ Shared00.fact442 («conditional_rule.open-extension-baire» (X := (sp39)))
private theorem fact84 : T0Space (sp22) :=
  propLogic45 _ _ Shared00.fact471 («conditional_rule.open-extension-t0» (X := (sp39)))
private theorem fact85 : CompactSpace (sp39) :=
  propLogic26 _ _ _ Shared03.fact711 Shared03.fact459 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact86 : TopologyByExample.TDSpace (sp38) :=
  propLogic76 _ _ _ Shared00.fact27 Shared02.fact775 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact87 : ¬(T1Space (sp38)) :=
  propLogic67 _ _ _ Shared02.fact778 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact88 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic67 _ _ _ Shared02.fact766 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact89 : ¬(T2Space (sp38)) :=
  propLogic67 _ _ _ Shared02.fact779 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact90 : ¬(TopologyByExample.DSpace (sp38)) :=
  propLogic67 _ _ _ Shared02.fact765 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact91 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic67 _ _ _ Shared02.fact780 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact92 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic67 _ _ _ Shared02.fact774 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact93 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic70 _ _ _ Shared00.fact2 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact94 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic70 _ _ _ Shared00.fact28 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact95 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic70 _ _ _ Shared00.fact6 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact96 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic70 _ _ _ Shared00.fact5 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact97 : ¬(TopologyByExample.CoreCompactSpace (sp38)) :=
  propLogic70 _ _ _ Shared00.fact22 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact98 : ¬(CompactSpace (sp38)) :=
  propLogic70 _ _ _ Shared00.fact18 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact99 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic70 _ _ _ Shared00.fact19 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact100 : ¬(PrespectralSpace (sp38)) :=
  propLogic70 _ _ _ Shared00.fact20 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact101 : ¬(TopologyByExample.CoherentSpace (sp38)) :=
  propLogic67 _ _ _ Shared02.fact758 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact102 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic70 _ _ _ Shared00.fact26 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact103 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic67 _ _ _ Shared02.fact781 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact104 : ¬(Finite (sp38)) :=
  propLogic70 _ _ _ Shared00.fact25 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact105 : Countable (sp38) :=
  propLogic76 _ _ _ Shared00.fact3 Shared02.fact764 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact106 : ¬(FirstCountableTopology (sp38)) :=
  propLogic70 _ _ _ Shared00.fact1 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact107 : ¬(SecondCountableTopology (sp38)) :=
  propLogic70 _ _ _ Shared00.fact4 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact108 : ¬(BaireSpace (sp38)) :=
  propLogic67 _ _ _ Shared02.fact756 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact109 : T0Space (sp38) :=
  propLogic76 _ _ _ Shared00.fact10 Shared02.fact777 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact110 : TopologyByExample.TDSpace (sp41) :=
  propLogic81 _ _ _ Shared02.fact805 Shared01.fact521 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp48)))
private theorem fact111 : ¬(T1Space (sp41)) :=
  propLogic80 _ _ _ Shared01.fact528 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp48)))
private theorem fact112 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic80 _ _ _ Shared01.fact514 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp48)))
private theorem fact113 : ¬(T2Space (sp41)) :=
  propLogic80 _ _ _ Shared01.fact529 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp48)))
private theorem fact114 : TopologyByExample.DSpace (sp41) :=
  propLogic81 _ _ _ Shared02.fact798 Shared01.fact512 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp48)))
private theorem fact115 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic80 _ _ _ Shared01.fact530 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp48)))
private theorem fact116 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic80 _ _ _ Shared01.fact517 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp48)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition117 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h291 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h291
private theorem fact118 : ¬(AlexandrovDiscrete (sp48)) :=
  have _h292 : Nonempty TopologyByExample.PosetTwoZeros := condition117
  have _h293 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  propLogic67 _ _ _ Shared03.fact258 («conditional_rule.product-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact119 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic80 _ _ _ fact118 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp48)))
private theorem fact120 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  have _h298 : Nonempty TopologyByExample.PosetTwoZeros := condition117
  have _h299 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  propLogic72 _ _ _ _ _ Shared03.fact283 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact121 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic80 _ _ _ fact120 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp48)))
private theorem fact122 : ¬(TopologyByExample.BSpace (sp48)) :=
  have _h304 : Nonempty TopologyByExample.PosetTwoZeros := condition117
  have _h305 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  propLogic67 _ _ _ Shared03.fact261 («conditional_rule.product-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact123 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic80 _ _ _ fact122 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp48)))
private theorem fact124 : ¬(TopologyByExample.CSpace (sp48)) :=
  have _h310 : Nonempty TopologyByExample.PosetTwoZeros := condition117
  have _h311 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  propLogic67 _ _ _ Shared03.fact260 («conditional_rule.product-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact125 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic80 _ _ _ fact124 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp48)))
private theorem fact126 : ¬(TopologyByExample.CoreCompactSpace (sp41)) :=
  propLogic79 _ _ _ Shared01.fact655 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp48)))
private theorem fact127 : ¬(CompactSpace (sp41)) :=
  propLogic79 _ _ _ Shared01.fact646 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp48)))
private theorem fact128 : ¬(LocallyCompactSpace (sp41)) :=
  propLogic79 _ _ _ Shared02.fact790 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp48)))
private theorem fact129 : ¬(PrespectralSpace (sp41)) :=
  propLogic79 _ _ _ Shared01.fact647 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp48)))
private theorem fact130 : ¬(TopologyByExample.CoherentSpace (sp41)) :=
  propLogic80 _ _ _ Shared01.fact503 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp48)))
private theorem fact131 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  have _h326 : Nonempty TopologyByExample.PosetTwoZeros := condition117
  have _h327 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  propLogic70 _ _ _ Shared03.fact385 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact132 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic80 _ _ _ fact131 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp48)))
private theorem fact133 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic80 _ _ _ Shared01.fact531 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp48)))
private theorem fact134 : ¬(Finite (sp48)) :=
  have _h334 : Nonempty TopologyByExample.PosetTwoZeros := condition117
  have _h335 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  propLogic67 _ _ _ Shared03.fact277 («conditional_rule.product-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact135 : ¬(Finite (sp41)) :=
  propLogic80 _ _ _ fact134 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp48)))
private theorem fact136 : Countable (sp48) :=
  propLogic29 _ _ _ Shared03.fact378 Shared03.fact721 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact137 : Countable (sp41) :=
  propLogic81 _ _ _ Shared02.fact785 fact136 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp48)))
private theorem fact138 : ¬(FirstCountableTopology (sp41)) :=
  propLogic80 _ _ _ Shared01.fact513 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp48)))
private theorem fact139 : ¬(SecondCountableTopology (sp41)) :=
  propLogic80 _ _ _ Shared01.fact516 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp48)))
private theorem fact140 : ¬(BaireSpace (sp41)) :=
  propLogic80 _ _ _ Shared01.fact501 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp48)))
private theorem fact141 : T0Space (sp41) :=
  propLogic81 _ _ _ Shared02.fact807 Shared01.fact522 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp48)))
private theorem fact142 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic61 _ _ _ Shared02.fact992 («conditional_rule.sum-t-d» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact143 : ¬(T1Space (sp34)) :=
  propLogic61 _ _ _ Shared01.fact564 («conditional_rule.sum-t1» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact144 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic61 _ _ _ Shared01.fact553 («conditional_rule.sum-kc-space» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact145 : ¬(T2Space (sp34)) :=
  propLogic61 _ _ _ Shared01.fact566 («conditional_rule.sum-t2» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact146 : TopologyByExample.DSpace (sp64) :=
  propLogic26 _ _ _ Shared00.fact24 Shared02.fact798 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact147 : TopologyByExample.DSpace (sp34) :=
  propLogic77 _ _ _ fact146 Shared02.fact985 («conditional_rule.sum-d-space» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact148 : TopologyByExample.SoberSpace (sp64) :=
  propLogic26 _ _ _ Shared00.fact21 Shared02.fact803 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact149 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic4 _ _ fact148 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp64)))
private theorem fact150 : TopologyByExample.WellFilteredSpace (sp34) :=
  propLogic77 _ _ _ fact149 Shared01.fact567 («conditional_rule.sum-well-filtered» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact151 : TopologyByExample.SoberSpace (sp34) :=
  propLogic77 _ _ _ fact148 Shared01.fact561 («conditional_rule.sum-sober» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition152 : Nonempty TopologyByExample.ArensSpace := by
  have h372 : Nonempty TopologyByExample.ArensSpace := inferInstance
  exact h372
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition153 : Nonempty ℚ := by
  have h374 : Nonempty ℚ := inferInstance
  exact h374
private theorem fact154 : ¬(AlexandrovDiscrete (sp64)) :=
  have _h373 : Nonempty TopologyByExample.ArensSpace := condition152
  have _h375 : Nonempty ℚ := condition153
  propLogic56 _ _ _ Shared00.fact2 («conditional_rule.product-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact155 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic56 _ _ _ fact154 («conditional_rule.sum-alexandrov» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact156 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  have _h380 : Nonempty TopologyByExample.ArensSpace := condition152
  have _h381 : Nonempty ℚ := condition153
  propLogic58 _ _ _ _ _ Shared00.fact28 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact157 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic56 _ _ _ fact156 («conditional_rule.sum-scott» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact158 : ¬(TopologyByExample.BSpace (sp64)) :=
  have _h386 : Nonempty TopologyByExample.ArensSpace := condition152
  have _h387 : Nonempty ℚ := condition153
  propLogic56 _ _ _ Shared00.fact6 («conditional_rule.product-b-space» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact159 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic56 _ _ _ fact158 («conditional_rule.sum-b-space» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact160 : ¬(TopologyByExample.CSpace (sp64)) :=
  have _h392 : Nonempty TopologyByExample.ArensSpace := condition152
  have _h393 : Nonempty ℚ := condition153
  propLogic56 _ _ _ Shared00.fact5 («conditional_rule.product-c-space» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact161 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic56 _ _ _ fact160 («conditional_rule.sum-c-space» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact162 : ¬(TopologyByExample.CoreCompactSpace (sp64)) :=
  have _h398 : Nonempty TopologyByExample.ArensSpace := condition152
  have _h399 : Nonempty ℚ := condition153
  propLogic56 _ _ _ Shared00.fact22 («conditional_rule.product-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact163 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic56 _ _ _ fact162 («conditional_rule.sum-core-compact» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact164 : ¬(CompactSpace (sp64)) :=
  have _h404 : Nonempty TopologyByExample.ArensSpace := condition152
  have _h405 : Nonempty ℚ := condition153
  propLogic56 _ _ _ Shared00.fact18 («conditional_rule.product-compact» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact165 : ¬(CompactSpace (sp34)) :=
  propLogic56 _ _ _ fact164 («conditional_rule.sum-compact» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact166 : ¬(LocallyCompactSpace (sp64)) :=
  have _h410 : Nonempty TopologyByExample.ArensSpace := condition152
  have _h411 : Nonempty ℚ := condition153
  propLogic55 _ _ _ Shared00.fact19 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact167 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic56 _ _ _ fact166 («conditional_rule.sum-locally-compact» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact168 : ¬(PrespectralSpace (sp64)) :=
  have _h416 : Nonempty TopologyByExample.ArensSpace := condition152
  have _h417 : Nonempty ℚ := condition153
  propLogic56 _ _ _ Shared00.fact20 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact169 : ¬(PrespectralSpace (sp34)) :=
  propLogic56 _ _ _ fact168 («conditional_rule.sum-compact-open-basis» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact170 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic61 _ _ _ Shared02.fact965 («conditional_rule.sum-coherent» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact171 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  have _h424 : Nonempty TopologyByExample.ArensSpace := condition152
  have _h425 : Nonempty ℚ := condition153
  propLogic56 _ _ _ Shared00.fact26 («conditional_rule.product-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact172 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic56 _ _ _ fact171 («conditional_rule.sum-noetherian» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact173 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic61 _ _ _ Shared01.fact570 («conditional_rule.sum-zero-dimensional» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact174 : ¬(Finite (sp64)) :=
  have _h432 : Nonempty TopologyByExample.ArensSpace := condition152
  have _h433 : Nonempty ℚ := condition153
  propLogic56 _ _ _ Shared00.fact25 («conditional_rule.product-finite» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact175 : ¬(Finite (sp34)) :=
  propLogic56 _ _ _ fact174 («conditional_rule.sum-finite» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact176 : Countable (sp64) :=
  propLogic26 _ _ _ Shared00.fact3 Shared02.fact785 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact177 : Countable (sp34) :=
  propLogic77 _ _ _ fact176 Shared02.fact976 («conditional_rule.sum-countable» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact178 : ¬(FirstCountableTopology (sp64)) :=
  have _h442 : Nonempty ℚ := condition153
  propLogic40 _ _ Shared00.fact1 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact179 : ¬(FirstCountableTopology (sp34)) :=
  propLogic56 _ _ _ fact178 («conditional_rule.sum-first-countable» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact180 : ¬(SecondCountableTopology (sp64)) :=
  have _h447 : Nonempty ℚ := condition153
  propLogic40 _ _ Shared00.fact4 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact181 : ¬(SecondCountableTopology (sp34)) :=
  propLogic56 _ _ _ fact180 («conditional_rule.sum-second-countable» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact182 : ¬(BaireSpace (sp64)) :=
  have _h452 : Nonempty TopologyByExample.ArensSpace := condition152
  have _h453 : Nonempty ℚ := condition153
  propLogic62 _ _ _ _ _ _ _ Shared02.fact791 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact183 : ¬(BaireSpace (sp34)) :=
  propLogic56 _ _ _ fact182 («conditional_rule.sum-baire» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact184 : T0Space (sp64) :=
  propLogic26 _ _ _ Shared00.fact10 Shared02.fact807 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact185 : T0Space (sp34) :=
  propLogic77 _ _ _ fact184 Shared02.fact994 («conditional_rule.sum-t0» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact186 : TopologyByExample.TDSpace (sp50) :=
  propLogic26 _ _ _ Shared00.fact27 Shared02.fact321 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact187 : TopologyByExample.TDSpace (sp43) :=
  propLogic81 _ _ _ Shared02.fact805 fact186 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp50)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition188 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h467 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h467
private theorem fact189 : ¬(T1Space (sp50)) :=
  have _h466 : Nonempty TopologyByExample.ArensSpace := condition152
  have _h468 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition188
  propLogic61 _ _ _ Shared02.fact322 («conditional_rule.product-t1» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact190 : ¬(T1Space (sp43)) :=
  propLogic80 _ _ _ fact189 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp50)))
private theorem fact191 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have _h473 : Nonempty TopologyByExample.ArensSpace := condition152
  have _h474 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition188
  propLogic66 _ _ _ Shared02.fact316 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact192 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic80 _ _ _ fact191 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp50)))
private theorem fact193 : ¬(T2Space (sp50)) :=
  have _h479 : Nonempty TopologyByExample.ArensSpace := condition152
  have _h480 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition188
  propLogic61 _ _ _ Shared02.fact323 («conditional_rule.product-t2» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact194 : ¬(T2Space (sp43)) :=
  propLogic80 _ _ _ fact193 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp50)))
private theorem fact195 : TopologyByExample.DSpace (sp50) :=
  propLogic26 _ _ _ Shared00.fact24 Shared02.fact313 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact196 : TopologyByExample.DSpace (sp43) :=
  propLogic81 _ _ _ Shared02.fact798 fact195 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp50)))
private theorem fact197 : TopologyByExample.SoberSpace (sp50) :=
  propLogic26 _ _ _ Shared00.fact21 Shared02.fact319 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact198 : TopologyByExample.WellFilteredSpace (sp50) :=
  propLogic4 _ _ fact197 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp50)))
private theorem fact199 : TopologyByExample.WellFilteredSpace (sp43) :=
  propLogic81 _ _ _ Shared01.fact665 fact198 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp50)))
private theorem fact200 : TopologyByExample.SoberSpace (sp43) :=
  propLogic81 _ _ _ Shared02.fact803 fact197 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp50)))
private theorem fact201 : ¬(AlexandrovDiscrete (sp50)) :=
  have _h497 : Nonempty TopologyByExample.ArensSpace := condition152
  have _h498 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition188
  propLogic56 _ _ _ Shared00.fact2 («conditional_rule.product-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact202 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic80 _ _ _ fact201 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp50)))
private theorem fact203 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  have _h503 : Nonempty TopologyByExample.ArensSpace := condition152
  have _h504 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition188
  propLogic58 _ _ _ _ _ Shared00.fact28 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact204 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic80 _ _ _ fact203 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp50)))
private theorem fact205 : ¬(TopologyByExample.BSpace (sp50)) :=
  have _h509 : Nonempty TopologyByExample.ArensSpace := condition152
  have _h510 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition188
  propLogic56 _ _ _ Shared00.fact6 («conditional_rule.product-b-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact206 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic80 _ _ _ fact205 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp50)))
private theorem fact207 : ¬(TopologyByExample.CSpace (sp50)) :=
  have _h515 : Nonempty TopologyByExample.ArensSpace := condition152
  have _h516 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition188
  propLogic56 _ _ _ Shared00.fact5 («conditional_rule.product-c-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact208 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic80 _ _ _ fact207 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp50)))
private theorem fact209 : ¬(TopologyByExample.CoreCompactSpace (sp50)) :=
  have _h521 : Nonempty TopologyByExample.ArensSpace := condition152
  have _h522 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition188
  propLogic56 _ _ _ Shared00.fact22 («conditional_rule.product-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact210 : ¬(TopologyByExample.CoreCompactSpace (sp43)) :=
  propLogic80 _ _ _ fact209 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp50)))
private theorem fact211 : ¬(CompactSpace (sp50)) :=
  have _h527 : Nonempty TopologyByExample.ArensSpace := condition152
  have _h528 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition188
  propLogic56 _ _ _ Shared00.fact18 («conditional_rule.product-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact212 : ¬(CompactSpace (sp43)) :=
  propLogic80 _ _ _ fact211 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp50)))
private theorem fact213 : ¬(LocallyCompactSpace (sp50)) :=
  have _h533 : Nonempty TopologyByExample.ArensSpace := condition152
  have _h534 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition188
  propLogic55 _ _ _ Shared00.fact19 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact214 : ¬(LocallyCompactSpace (sp43)) :=
  propLogic80 _ _ _ fact213 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp50)))
private theorem fact215 : ¬(PrespectralSpace (sp50)) :=
  have _h539 : Nonempty TopologyByExample.ArensSpace := condition152
  have _h540 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition188
  propLogic56 _ _ _ Shared00.fact20 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact216 : ¬(PrespectralSpace (sp43)) :=
  propLogic80 _ _ _ fact215 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp50)))
private theorem fact217 : ¬(TopologyByExample.CoherentSpace (sp50)) :=
  have _h545 : Nonempty TopologyByExample.ArensSpace := condition152
  have _h546 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition188
  propLogic54 _ _ _ _ _ Shared02.fact307 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact218 : ¬(TopologyByExample.CoherentSpace (sp43)) :=
  propLogic80 _ _ _ fact217 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp50)))
private theorem fact219 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  have _h551 : Nonempty TopologyByExample.ArensSpace := condition152
  have _h552 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition188
  propLogic56 _ _ _ Shared00.fact26 («conditional_rule.product-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact220 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic80 _ _ _ fact219 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp50)))
private theorem fact221 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h557 : Nonempty TopologyByExample.ArensSpace := condition152
  have _h558 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition188
  propLogic61 _ _ _ Shared02.fact326 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact222 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic80 _ _ _ fact221 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp50)))
private theorem fact223 : ¬(Finite (sp50)) :=
  have _h563 : Nonempty TopologyByExample.ArensSpace := condition152
  have _h564 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition188
  propLogic56 _ _ _ Shared00.fact25 («conditional_rule.product-finite» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact224 : ¬(Finite (sp43)) :=
  propLogic80 _ _ _ fact223 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp50)))
private theorem fact225 : Countable (sp50) :=
  propLogic26 _ _ _ Shared00.fact3 Shared02.fact312 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact226 : Countable (sp43) :=
  propLogic81 _ _ _ Shared02.fact785 fact225 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp50)))
private theorem fact227 : ¬(FirstCountableTopology (sp50)) :=
  have _h573 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition188
  propLogic40 _ _ Shared00.fact1 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact228 : ¬(FirstCountableTopology (sp43)) :=
  propLogic80 _ _ _ fact227 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp50)))
private theorem fact229 : ¬(SecondCountableTopology (sp50)) :=
  have _h578 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition188
  propLogic40 _ _ Shared00.fact4 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact230 : ¬(SecondCountableTopology (sp43)) :=
  propLogic80 _ _ _ fact229 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp50)))
private theorem fact231 : ¬(BaireSpace (sp43)) :=
  propLogic79 _ _ _ Shared02.fact791 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp50)))
private theorem fact232 : T0Space (sp50) :=
  propLogic26 _ _ _ Shared00.fact10 Shared02.fact320 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact233 : T0Space (sp43) :=
  propLogic81 _ _ _ Shared02.fact807 fact232 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp50)))
private theorem fact234 : TopologyByExample.TDSpace (sp53) :=
  propLogic76 _ _ _ Shared00.fact27 Shared02.fact806 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact235 : T1Space (sp53) :=
  propLogic76 _ _ _ Shared00.fact23 Shared02.fact809 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact236 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic67 _ _ _ Shared02.fact801 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact237 : ¬(T2Space (sp53)) :=
  propLogic67 _ _ _ Shared02.fact811 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact238 : TopologyByExample.DSpace (sp53) :=
  propLogic76 _ _ _ Shared00.fact24 Shared02.fact799 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact239 : TopologyByExample.WellFilteredSpace (sp53) :=
  propLogic76 _ _ _ Shared00.fact29 Shared02.fact812 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact240 : TopologyByExample.SoberSpace (sp53) :=
  propLogic76 _ _ _ Shared00.fact21 Shared02.fact804 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact241 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic70 _ _ _ Shared00.fact2 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact242 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic70 _ _ _ Shared00.fact28 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact243 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic70 _ _ _ Shared00.fact6 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact244 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic70 _ _ _ Shared00.fact5 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact245 : ¬(TopologyByExample.CoreCompactSpace (sp53)) :=
  propLogic70 _ _ _ Shared00.fact22 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact246 : ¬(CompactSpace (sp53)) :=
  propLogic70 _ _ _ Shared00.fact18 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact247 : ¬(LocallyCompactSpace (sp53)) :=
  propLogic70 _ _ _ Shared00.fact19 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact248 : ¬(PrespectralSpace (sp53)) :=
  propLogic70 _ _ _ Shared00.fact20 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact249 : ¬(TopologyByExample.CoherentSpace (sp53)) :=
  propLogic67 _ _ _ Shared02.fact794 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact250 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic70 _ _ _ Shared00.fact26 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact251 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic67 _ _ _ Shared02.fact815 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact252 : ¬(Finite (sp53)) :=
  propLogic70 _ _ _ Shared00.fact25 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact253 : Countable (sp53) :=
  propLogic76 _ _ _ Shared00.fact3 Shared02.fact795 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact254 : ¬(FirstCountableTopology (sp53)) :=
  propLogic70 _ _ _ Shared00.fact1 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact255 : ¬(SecondCountableTopology (sp53)) :=
  propLogic70 _ _ _ Shared00.fact4 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact256 : ¬(BaireSpace (sp53)) :=
  propLogic67 _ _ _ Shared02.fact793 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact257 : T0Space (sp53) :=
  propLogic76 _ _ _ Shared00.fact10 Shared02.fact808 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact258 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic79 _ _ _ Shared03.fact398 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact259 : ¬(T1Space (sp1)) :=
  propLogic79 _ _ _ Shared03.fact828 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact260 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic79 _ _ _ Shared03.fact818 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact261 : ¬(T2Space (sp1)) :=
  propLogic79 _ _ _ Shared03.fact830 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition262 : Nonempty TopologyByExample.NatUpperSpace := by
  have h647 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  exact h647
private theorem fact263 : ¬(TopologyByExample.DSpace (sp46)) :=
  have _h646 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  have _h648 : Nonempty TopologyByExample.NatUpperSpace := condition262
  propLogic61 _ _ _ Shared03.fact528 («conditional_rule.product-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact264 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic67 _ _ _ fact263 («conditional_rule.sum-d-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact265 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic80 _ _ _ fact264 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact266 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  have _h655 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  have _h656 : Nonempty TopologyByExample.NatUpperSpace := condition262
  propLogic58 _ _ _ _ _ Shared03.fact287 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact267 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic67 _ _ _ fact266 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact268 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic80 _ _ _ fact267 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact269 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  have _h663 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  have _h664 : Nonempty TopologyByExample.NatUpperSpace := condition262
  propLogic56 _ _ _ Shared03.fact288 («conditional_rule.product-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact270 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic67 _ _ _ fact269 («conditional_rule.sum-sober» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact271 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic80 _ _ _ fact270 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact272 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic79 _ _ _ Shared03.fact399 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact273 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  have _h673 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  have _h674 : Nonempty TopologyByExample.NatUpperSpace := condition262
  propLogic58 _ _ _ _ _ Shared03.fact283 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact274 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic67 _ _ _ fact273 («conditional_rule.sum-scott» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact275 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic80 _ _ _ fact274 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact276 : ¬(TopologyByExample.BSpace (sp46)) :=
  have _h681 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  have _h682 : Nonempty TopologyByExample.NatUpperSpace := condition262
  propLogic56 _ _ _ Shared03.fact261 («conditional_rule.product-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact277 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic67 _ _ _ fact276 («conditional_rule.sum-b-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact278 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic80 _ _ _ fact277 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact279 : ¬(TopologyByExample.CSpace (sp46)) :=
  have _h689 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  have _h690 : Nonempty TopologyByExample.NatUpperSpace := condition262
  propLogic56 _ _ _ Shared03.fact260 («conditional_rule.product-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact280 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic67 _ _ _ fact279 («conditional_rule.sum-c-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact281 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic80 _ _ _ fact280 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact282 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic26 _ _ _ Shared03.fact272 Shared03.fact524 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact283 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic76 _ _ _ Shared02.fact632 fact282 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact284 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic81 _ _ _ Shared03.fact419 fact283 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact285 : ¬(CompactSpace (sp8)) :=
  propLogic70 _ _ _ Shared02.fact627 («conditional_rule.sum-compact» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact286 : ¬(CompactSpace (sp1)) :=
  propLogic80 _ _ _ fact285 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact287 : LocallyCompactSpace (sp46) :=
  propLogic26 _ _ _ Shared03.fact271 Shared03.fact523 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact288 : LocallyCompactSpace (sp8) :=
  propLogic76 _ _ _ Shared02.fact647 fact287 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact289 : LocallyCompactSpace (sp1) :=
  propLogic81 _ _ _ Shared03.fact406 fact288 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact290 : PrespectralSpace (sp46) :=
  propLogic26 _ _ _ Shared03.fact269 Shared03.fact520 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact291 : PrespectralSpace (sp8) :=
  propLogic76 _ _ _ Shared02.fact629 fact290 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact292 : PrespectralSpace (sp1) :=
  propLogic81 _ _ _ Shared03.fact417 fact291 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact293 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic70 _ _ _ Shared02.fact623 («conditional_rule.sum-coherent» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact294 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic80 _ _ _ fact293 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact295 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic70 _ _ _ Shared02.fact649 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact296 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic80 _ _ _ fact295 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact297 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic79 _ _ _ Shared03.fact834 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact298 : ¬(Finite (sp1)) :=
  propLogic79 _ _ _ Shared03.fact817 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact299 : Countable (sp46) :=
  propLogic26 _ _ _ Shared03.fact721 Shared03.fact526 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact300 : Countable (sp8) :=
  propLogic76 _ _ _ Shared02.fact634 fact299 («conditional_rule.sum-countable» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact301 : Countable (sp1) :=
  propLogic81 _ _ _ Shared03.fact424 fact300 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact302 : ¬(FirstCountableTopology (sp46)) :=
  have _h737 : Nonempty TopologyByExample.NatUpperSpace := condition262
  propLogic40 _ _ Shared03.fact257 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact303 : ¬(FirstCountableTopology (sp8)) :=
  propLogic67 _ _ _ fact302 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact304 : ¬(FirstCountableTopology (sp1)) :=
  propLogic80 _ _ _ fact303 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact305 : ¬(SecondCountableTopology (sp46)) :=
  have _h744 : Nonempty TopologyByExample.NatUpperSpace := condition262
  propLogic40 _ _ Shared03.fact285 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact306 : ¬(SecondCountableTopology (sp8)) :=
  propLogic67 _ _ _ fact305 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact307 : ¬(SecondCountableTopology (sp1)) :=
  propLogic80 _ _ _ fact306 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact308 : ¬(BaireSpace (sp46)) :=
  have _h751 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  have _h752 : Nonempty TopologyByExample.NatUpperSpace := condition262
  propLogic53 _ _ _ _ _ _ _ Shared03.fact263 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact309 : ¬(BaireSpace (sp8)) :=
  propLogic67 _ _ _ fact308 («conditional_rule.sum-baire» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact310 : ¬(BaireSpace (sp1)) :=
  propLogic80 _ _ _ fact309 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact311 : T0Space (sp46) :=
  propLogic26 _ _ _ Shared03.fact292 Shared03.fact538 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact312 : T0Space (sp8) :=
  propLogic76 _ _ _ Shared02.fact658 fact311 («conditional_rule.sum-t0» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact313 : T0Space (sp1) :=
  propLogic81 _ _ _ Shared03.fact397 fact312 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact314 : TopologyByExample.TDSpace (sp46) :=
  propLogic26 _ _ _ Shared03.fact290 Shared03.fact539 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact315 : TopologyByExample.TDSpace (sp8) :=
  propLogic76 _ _ _ Shared02.fact657 fact314 («conditional_rule.sum-t-d» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact316 : ¬(T1Space (sp46)) :=
  have _h768 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  have _h769 : Nonempty TopologyByExample.NatUpperSpace := condition262
  propLogic61 _ _ _ Shared03.fact698 («conditional_rule.product-t1» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact317 : ¬(T1Space (sp8)) :=
  propLogic67 _ _ _ fact316 («conditional_rule.sum-t1» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact318 : ¬(TopologyByExample.KCSpace (sp46)) :=
  have _h774 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  have _h775 : Nonempty TopologyByExample.NatUpperSpace := condition262
  propLogic55 _ _ _ Shared03.fact727 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact319 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic67 _ _ _ fact318 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact320 : ¬(T2Space (sp46)) :=
  have _h780 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  have _h781 : Nonempty TopologyByExample.NatUpperSpace := condition262
  propLogic56 _ _ _ Shared03.fact739 («conditional_rule.product-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact321 : ¬(T2Space (sp8)) :=
  propLogic67 _ _ _ fact320 («conditional_rule.sum-t2» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact322 : ¬(AlexandrovDiscrete (sp46)) :=
  have _h786 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  have _h787 : Nonempty TopologyByExample.NatUpperSpace := condition262
  propLogic56 _ _ _ Shared03.fact258 («conditional_rule.product-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact323 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic67 _ _ _ fact322 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact324 : ¬(ZeroDimensionalSpace (sp46)) :=
  have _h792 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  have _h793 : Nonempty TopologyByExample.NatUpperSpace := condition262
  propLogic56 _ _ _ Shared03.fact743 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact325 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic67 _ _ _ fact324 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact326 : ¬(Finite (sp46)) :=
  have _h798 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  have _h799 : Nonempty TopologyByExample.NatUpperSpace := condition262
  propLogic56 _ _ _ Shared03.fact277 («conditional_rule.product-finite» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact327 : ¬(Finite (sp8)) :=
  propLogic67 _ _ _ fact326 («conditional_rule.sum-finite» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact328 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic67 _ _ _ Shared01.fact296 («conditional_rule.sum-t-d» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition329 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h807 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h807
private theorem fact330 : ¬(T1Space (sp45)) :=
  have _h806 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  have _h808 : Nonempty TopologyByExample.NatTopScottSpace := condition329
  propLogic61 _ _ _ Shared03.fact828 («conditional_rule.product-t1» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact331 : ¬(T1Space (sp7)) :=
  propLogic67 _ _ _ fact330 («conditional_rule.sum-t1» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact332 : ¬(TopologyByExample.KCSpace (sp45)) :=
  have _h813 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  have _h814 : Nonempty TopologyByExample.NatTopScottSpace := condition329
  propLogic55 _ _ _ Shared03.fact727 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact333 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic67 _ _ _ fact332 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact334 : ¬(T2Space (sp45)) :=
  have _h819 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  have _h820 : Nonempty TopologyByExample.NatTopScottSpace := condition329
  propLogic56 _ _ _ Shared03.fact739 («conditional_rule.product-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact335 : ¬(T2Space (sp7)) :=
  propLogic67 _ _ _ fact334 («conditional_rule.sum-t2» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact336 : TopologyByExample.DSpace (sp45) :=
  propLogic26 _ _ _ Shared03.fact275 Shared03.fact407 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact337 : TopologyByExample.DSpace (sp7) :=
  propLogic76 _ _ _ Shared02.fact636 fact336 («conditional_rule.sum-d-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact338 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  have _h829 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  have _h830 : Nonempty TopologyByExample.NatTopScottSpace := condition329
  propLogic58 _ _ _ _ _ Shared03.fact287 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact339 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic67 _ _ _ fact338 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact340 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  have _h835 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  have _h836 : Nonempty TopologyByExample.NatTopScottSpace := condition329
  propLogic56 _ _ _ Shared03.fact288 («conditional_rule.product-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact341 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic67 _ _ _ fact340 («conditional_rule.sum-sober» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact342 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic67 _ _ _ Shared01.fact274 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact343 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  have _h843 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  have _h844 : Nonempty TopologyByExample.NatTopScottSpace := condition329
  propLogic58 _ _ _ _ _ Shared03.fact283 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact344 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic67 _ _ _ fact343 («conditional_rule.sum-scott» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact345 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic67 _ _ _ Shared01.fact275 («conditional_rule.sum-b-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact346 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic67 _ _ _ Shared01.fact277 («conditional_rule.sum-c-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact347 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic76 _ _ _ Shared02.fact632 Shared01.fact289 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact348 : ¬(CompactSpace (sp7)) :=
  propLogic70 _ _ _ Shared02.fact627 («conditional_rule.sum-compact» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact349 : LocallyCompactSpace (sp7) :=
  propLogic76 _ _ _ Shared02.fact647 Shared01.fact293 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact350 : PrespectralSpace (sp7) :=
  propLogic76 _ _ _ Shared02.fact629 Shared01.fact285 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact351 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic70 _ _ _ Shared02.fact623 («conditional_rule.sum-coherent» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact352 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic70 _ _ _ Shared02.fact649 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact353 : ¬(ZeroDimensionalSpace (sp45)) :=
  have _h865 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  have _h866 : Nonempty TopologyByExample.NatTopScottSpace := condition329
  propLogic56 _ _ _ Shared03.fact743 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact354 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic67 _ _ _ fact353 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact355 : ¬(Finite (sp45)) :=
  have _h871 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  have _h872 : Nonempty TopologyByExample.NatTopScottSpace := condition329
  propLogic56 _ _ _ Shared03.fact277 («conditional_rule.product-finite» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact356 : ¬(Finite (sp7)) :=
  propLogic67 _ _ _ fact355 («conditional_rule.sum-finite» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact357 : Countable (sp7) :=
  propLogic76 _ _ _ Shared02.fact634 Shared01.fact291 («conditional_rule.sum-countable» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact358 : ¬(FirstCountableTopology (sp7)) :=
  propLogic67 _ _ _ Shared01.fact292 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact359 : ¬(SecondCountableTopology (sp7)) :=
  propLogic67 _ _ _ Shared01.fact294 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact360 : ¬(BaireSpace (sp7)) :=
  propLogic67 _ _ _ Shared01.fact276 («conditional_rule.sum-baire» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact361 : T0Space (sp7) :=
  propLogic76 _ _ _ Shared02.fact658 Shared01.fact298 («conditional_rule.sum-t0» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact362 : TopologyByExample.TDSpace (sp28) :=
  propLogic76 _ _ _ Shared03.fact103 Shared01.fact521 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact363 : ¬(T1Space (sp28)) :=
  propLogic70 _ _ _ Shared03.fact105 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact364 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic70 _ _ _ Shared03.fact93 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact365 : ¬(T2Space (sp28)) :=
  propLogic70 _ _ _ Shared03.fact106 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact366 : TopologyByExample.DSpace (sp28) :=
  propLogic76 _ _ _ Shared03.fact87 Shared01.fact512 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact367 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic67 _ _ _ Shared01.fact530 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact368 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic67 _ _ _ Shared01.fact517 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact369 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic67 _ _ _ fact118 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact370 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic67 _ _ _ fact120 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact371 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic67 _ _ _ fact122 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact372 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic67 _ _ _ fact124 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact373 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic76 _ _ _ Shared03.fact85 Shared01.fact510 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact374 : ¬(CompactSpace (sp28)) :=
  propLogic70 _ _ _ Shared03.fact81 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact375 : LocallyCompactSpace (sp28) :=
  propLogic76 _ _ _ Shared03.fact84 Shared01.fact515 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact376 : PrespectralSpace (sp28) :=
  propLogic76 _ _ _ Shared03.fact82 Shared01.fact507 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact377 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic67 _ _ _ Shared01.fact503 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact378 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic70 _ _ _ Shared03.fact94 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact379 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic70 _ _ _ Shared03.fact92 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact380 : ¬(Finite (sp28)) :=
  propLogic70 _ _ _ Shared03.fact88 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact381 : Countable (sp28) :=
  propLogic76 _ _ _ Shared03.fact86 fact136 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact382 : ¬(FirstCountableTopology (sp28)) :=
  propLogic67 _ _ _ Shared01.fact513 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact383 : ¬(SecondCountableTopology (sp28)) :=
  propLogic67 _ _ _ Shared01.fact516 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact384 : ¬(BaireSpace (sp28)) :=
  propLogic67 _ _ _ Shared01.fact501 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact385 : T0Space (sp28) :=
  propLogic76 _ _ _ Shared03.fact102 Shared01.fact522 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact386 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic70 _ _ _ Shared02.fact992 («conditional_rule.sum-t-d» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact387 : ¬(T1Space (sp9)) :=
  propLogic67 _ _ _ fact316 («conditional_rule.sum-t1» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact388 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic67 _ _ _ fact318 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact389 : ¬(T2Space (sp9)) :=
  propLogic67 _ _ _ fact320 («conditional_rule.sum-t2» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact390 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic67 _ _ _ fact263 («conditional_rule.sum-d-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact391 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic67 _ _ _ fact266 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact392 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic67 _ _ _ fact269 («conditional_rule.sum-sober» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact393 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic67 _ _ _ fact322 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact394 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic67 _ _ _ fact273 («conditional_rule.sum-scott» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact395 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic67 _ _ _ fact276 («conditional_rule.sum-b-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact396 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic67 _ _ _ fact279 («conditional_rule.sum-c-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact397 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic76 _ _ _ Shared02.fact973 fact282 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact398 : CompactSpace (sp46) :=
  propLogic26 _ _ _ Shared03.fact711 Shared03.fact518 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact399 : CompactSpace (sp9) :=
  propLogic76 _ _ _ Shared02.fact968 fact398 («conditional_rule.sum-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact400 : LocallyCompactSpace (sp9) :=
  propLogic76 _ _ _ Shared02.fact983 fact287 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact401 : PrespectralSpace (sp9) :=
  propLogic76 _ _ _ Shared02.fact971 fact290 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact402 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic70 _ _ _ Shared02.fact965 («conditional_rule.sum-coherent» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact403 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic70 _ _ _ Shared01.fact556 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact404 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic67 _ _ _ fact324 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact405 : ¬(Finite (sp9)) :=
  propLogic67 _ _ _ fact326 («conditional_rule.sum-finite» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact406 : Countable (sp9) :=
  propLogic76 _ _ _ Shared02.fact976 fact299 («conditional_rule.sum-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact407 : ¬(FirstCountableTopology (sp9)) :=
  propLogic67 _ _ _ fact302 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact408 : ¬(SecondCountableTopology (sp9)) :=
  propLogic67 _ _ _ fact305 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact409 : ¬(BaireSpace (sp9)) :=
  propLogic67 _ _ _ fact308 («conditional_rule.sum-baire» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact410 : T0Space (sp9) :=
  propLogic76 _ _ _ Shared02.fact994 fact311 («conditional_rule.sum-t0» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact411 : TopologyByExample.TDSpace (sp29) :=
  propLogic81 _ _ _ Shared03.fact392 fact314 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact412 : ¬(T1Space (sp29)) :=
  propLogic79 _ _ _ Shared03.fact393 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact413 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic79 _ _ _ Shared03.fact383 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact414 : ¬(T2Space (sp29)) :=
  propLogic79 _ _ _ Shared03.fact394 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact415 : ¬(TopologyByExample.DSpace (sp29)) :=
  propLogic80 _ _ _ fact263 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact416 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic80 _ _ _ fact266 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact417 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic80 _ _ _ fact269 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact418 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic80 _ _ _ fact322 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact419 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic80 _ _ _ fact273 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact420 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic80 _ _ _ fact276 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact421 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic80 _ _ _ fact279 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact422 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic81 _ _ _ Shared03.fact377 fact282 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact423 : CompactSpace (sp29) :=
  propLogic81 _ _ _ Shared03.fact373 fact398 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact424 : LocallyCompactSpace (sp29) :=
  propLogic81 _ _ _ Shared03.fact376 fact287 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact425 : PrespectralSpace (sp29) :=
  propLogic81 _ _ _ Shared03.fact374 fact290 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact426 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic79 _ _ _ Shared03.fact372 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact427 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic79 _ _ _ Shared03.fact385 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact428 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic79 _ _ _ Shared03.fact396 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact429 : ¬(Finite (sp29)) :=
  propLogic79 _ _ _ Shared03.fact380 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact430 : Countable (sp29) :=
  propLogic81 _ _ _ Shared03.fact378 fact299 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact431 : ¬(FirstCountableTopology (sp29)) :=
  propLogic80 _ _ _ fact302 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact432 : ¬(SecondCountableTopology (sp29)) :=
  propLogic80 _ _ _ fact305 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact433 : ¬(BaireSpace (sp29)) :=
  propLogic80 _ _ _ fact308 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact434 : T0Space (sp29) :=
  propLogic81 _ _ _ Shared03.fact391 fact311 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact435 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic70 _ _ _ Shared03.fact398 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact436 : ¬(T1Space (sp25)) :=
  propLogic70 _ _ _ Shared03.fact828 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact437 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic70 _ _ _ Shared03.fact818 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact438 : ¬(T2Space (sp25)) :=
  propLogic70 _ _ _ Shared03.fact830 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact439 : TopologyByExample.DSpace (sp25) :=
  propLogic76 _ _ _ Shared03.fact407 Shared01.fact512 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact440 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic67 _ _ _ Shared01.fact530 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact441 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic67 _ _ _ Shared01.fact517 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact442 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic70 _ _ _ Shared03.fact399 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact443 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic67 _ _ _ fact120 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact444 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic67 _ _ _ fact122 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact445 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic67 _ _ _ fact124 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact446 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic76 _ _ _ Shared03.fact419 Shared01.fact510 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact447 : CompactSpace (sp48) :=
  propLogic29 _ _ _ Shared03.fact373 Shared03.fact711 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact448 : CompactSpace (sp25) :=
  propLogic76 _ _ _ Shared03.fact415 fact447 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact449 : LocallyCompactSpace (sp25) :=
  propLogic76 _ _ _ Shared03.fact406 Shared01.fact515 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact450 : PrespectralSpace (sp25) :=
  propLogic76 _ _ _ Shared03.fact417 Shared01.fact507 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact451 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic67 _ _ _ Shared01.fact503 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact452 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic67 _ _ _ fact131 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact453 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic70 _ _ _ Shared03.fact834 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact454 : ¬(Finite (sp25)) :=
  propLogic70 _ _ _ Shared03.fact817 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact455 : Countable (sp25) :=
  propLogic76 _ _ _ Shared03.fact424 fact136 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact456 : ¬(FirstCountableTopology (sp25)) :=
  propLogic67 _ _ _ Shared01.fact513 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact457 : ¬(SecondCountableTopology (sp25)) :=
  propLogic67 _ _ _ Shared01.fact516 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact458 : ¬(BaireSpace (sp25)) :=
  propLogic67 _ _ _ Shared01.fact501 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact459 : T0Space (sp25) :=
  propLogic76 _ _ _ Shared03.fact397 Shared01.fact522 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact460 : TopologyByExample.TDSpace (sp40) :=
  propLogic81 _ _ _ Shared02.fact805 fact314 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp46)))
private theorem fact461 : ¬(T1Space (sp40)) :=
  propLogic80 _ _ _ fact316 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp46)))
private theorem fact462 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic80 _ _ _ fact318 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp46)))
private theorem fact463 : ¬(T2Space (sp40)) :=
  propLogic80 _ _ _ fact320 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp46)))
private theorem fact464 : ¬(TopologyByExample.DSpace (sp40)) :=
  propLogic80 _ _ _ fact263 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp46)))
private theorem fact465 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic80 _ _ _ fact266 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp46)))
private theorem fact466 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic80 _ _ _ fact269 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp46)))
private theorem fact467 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic80 _ _ _ fact322 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp46)))
private theorem fact468 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic80 _ _ _ fact273 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp46)))
private theorem fact469 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic80 _ _ _ fact276 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp46)))
private theorem fact470 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic80 _ _ _ fact279 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp46)))
private theorem fact471 : ¬(TopologyByExample.CoreCompactSpace (sp40)) :=
  propLogic79 _ _ _ Shared01.fact655 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp46)))
private theorem fact472 : ¬(CompactSpace (sp40)) :=
  propLogic79 _ _ _ Shared01.fact646 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp46)))
private theorem fact473 : ¬(LocallyCompactSpace (sp40)) :=
  propLogic79 _ _ _ Shared02.fact790 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp46)))
private theorem fact474 : ¬(PrespectralSpace (sp40)) :=
  propLogic79 _ _ _ Shared01.fact647 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp46)))
private theorem fact475 : TopologicalSpace.NoetherianSpace (sp46) :=
  propLogic26 _ _ _ Shared03.fact266 Shared03.fact515 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact476 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic3 _ _ fact475 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (sp46)))
private theorem fact477 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic81 _ _ _ Shared01.fact645 fact476 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp46)))
private theorem fact478 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic79 _ _ _ Shared01.fact660 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp46)))
private theorem fact479 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic80 _ _ _ fact324 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp46)))
private theorem fact480 : ¬(Finite (sp40)) :=
  propLogic80 _ _ _ fact326 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp46)))
private theorem fact481 : Countable (sp40) :=
  propLogic81 _ _ _ Shared02.fact785 fact299 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp46)))
private theorem fact482 : ¬(FirstCountableTopology (sp40)) :=
  propLogic80 _ _ _ fact302 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp46)))
private theorem fact483 : ¬(SecondCountableTopology (sp40)) :=
  propLogic80 _ _ _ fact305 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp46)))
private theorem fact484 : ¬(BaireSpace (sp40)) :=
  propLogic80 _ _ _ fact308 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp46)))
private theorem fact485 : T0Space (sp40) :=
  propLogic81 _ _ _ Shared02.fact807 fact311 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp46)))
private theorem fact486 : TopologyByExample.TDSpace (sp44) :=
  propLogic76 _ _ _ Shared02.fact805 Shared03.fact291 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp52)))
private theorem fact487 : ¬(T1Space (sp44)) :=
  propLogic67 _ _ _ Shared03.fact294 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp52)))
private theorem fact488 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic67 _ _ _ Shared03.fact281 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp52)))
private theorem fact489 : ¬(T2Space (sp44)) :=
  propLogic67 _ _ _ Shared03.fact295 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp52)))
private theorem fact490 : TopologyByExample.DSpace (sp44) :=
  propLogic76 _ _ _ Shared02.fact798 Shared03.fact276 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp52)))
private theorem fact491 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic67 _ _ _ Shared03.fact296 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp52)))
private theorem fact492 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic67 _ _ _ Shared03.fact289 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp52)))
private theorem fact493 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic67 _ _ _ Shared03.fact259 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp52)))
private theorem fact494 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic67 _ _ _ Shared03.fact284 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp52)))
private theorem fact495 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic67 _ _ _ Shared03.fact262 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp52)))
private theorem fact496 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic67 _ _ _ Shared03.fact265 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp52)))
private theorem fact497 : ¬(TopologyByExample.CoreCompactSpace (sp44)) :=
  propLogic70 _ _ _ Shared01.fact655 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp52)))
private theorem fact498 : ¬(CompactSpace (sp44)) :=
  propLogic70 _ _ _ Shared01.fact646 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp52)))
private theorem fact499 : ¬(LocallyCompactSpace (sp44)) :=
  propLogic70 _ _ _ Shared02.fact790 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp52)))
private theorem fact500 : ¬(PrespectralSpace (sp44)) :=
  propLogic70 _ _ _ Shared01.fact647 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp52)))
private theorem fact501 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic76 _ _ _ Shared01.fact645 Shared03.fact268 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp52)))
private theorem fact502 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic70 _ _ _ Shared01.fact660 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp52)))
private theorem fact503 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic67 _ _ _ Shared03.fact297 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp52)))
private theorem fact504 : ¬(Finite (sp44)) :=
  propLogic67 _ _ _ Shared03.fact278 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp52)))
private theorem fact505 : Countable (sp52) :=
  propLogic45 _ _ Shared03.fact721 («conditional_rule.open-extension-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact506 : Countable (sp44) :=
  propLogic76 _ _ _ Shared02.fact785 fact505 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp52)))
private theorem fact507 : ¬(FirstCountableTopology (sp44)) :=
  propLogic67 _ _ _ Shared03.fact279 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp52)))
private theorem fact508 : ¬(SecondCountableTopology (sp44)) :=
  propLogic67 _ _ _ Shared03.fact286 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp52)))
private theorem fact509 : ¬(BaireSpace (sp44)) :=
  propLogic67 _ _ _ Shared03.fact264 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp52)))
private theorem fact510 : T0Space (sp44) :=
  propLogic76 _ _ _ Shared02.fact807 Shared03.fact293 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp52)))
private theorem fact511 : TopologyByExample.TDSpace (sp61) :=
  propLogic76 _ _ _ Shared02.fact805 Shared03.fact290 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact512 : T1Space (sp61) :=
  propLogic76 _ _ _ Shared02.fact797 Shared03.fact274 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact513 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic67 _ _ _ Shared03.fact727 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact514 : ¬(T2Space (sp61)) :=
  propLogic67 _ _ _ Shared03.fact739 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact515 : TopologyByExample.DSpace (sp61) :=
  propLogic76 _ _ _ Shared02.fact798 Shared03.fact275 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact516 : ¬(TopologyByExample.WellFilteredSpace (sp61)) :=
  propLogic67 _ _ _ Shared03.fact287 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact517 : ¬(TopologyByExample.SoberSpace (sp61)) :=
  propLogic67 _ _ _ Shared03.fact288 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact518 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic67 _ _ _ Shared03.fact258 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact519 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic67 _ _ _ Shared03.fact283 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact520 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic67 _ _ _ Shared03.fact261 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact521 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic67 _ _ _ Shared03.fact260 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact522 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  propLogic70 _ _ _ Shared01.fact655 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact523 : ¬(CompactSpace (sp61)) :=
  propLogic70 _ _ _ Shared01.fact646 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact524 : ¬(LocallyCompactSpace (sp61)) :=
  propLogic70 _ _ _ Shared02.fact790 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact525 : ¬(PrespectralSpace (sp61)) :=
  propLogic70 _ _ _ Shared01.fact647 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact526 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic76 _ _ _ Shared01.fact645 Shared03.fact267 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact527 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic70 _ _ _ Shared01.fact660 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact528 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic67 _ _ _ Shared03.fact743 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact529 : ¬(Finite (sp61)) :=
  propLogic67 _ _ _ Shared03.fact277 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact530 : Countable (sp61) :=
  propLogic76 _ _ _ Shared02.fact785 Shared03.fact721 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact531 : ¬(FirstCountableTopology (sp61)) :=
  propLogic67 _ _ _ Shared03.fact257 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact532 : ¬(SecondCountableTopology (sp61)) :=
  propLogic67 _ _ _ Shared03.fact285 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact533 : ¬(BaireSpace (sp61)) :=
  propLogic67 _ _ _ Shared03.fact263 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact534 : T0Space (sp61) :=
  propLogic76 _ _ _ Shared02.fact807 Shared03.fact292 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact535 : ¬(TopologyByExample.TDSpace (sp54)) :=
  propLogic79 _ _ _ Shared03.fact398 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact536 : ¬(T1Space (sp54)) :=
  propLogic79 _ _ _ Shared03.fact828 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact537 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic79 _ _ _ Shared03.fact818 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact538 : ¬(T2Space (sp54)) :=
  propLogic79 _ _ _ Shared03.fact830 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact539 : TopologyByExample.DSpace (sp54) :=
  propLogic81 _ _ _ Shared03.fact407 fact146 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact540 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic81 _ _ _ Shared03.fact409 fact149 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact541 : TopologyByExample.SoberSpace (sp54) :=
  propLogic81 _ _ _ Shared03.fact408 fact148 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact542 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic79 _ _ _ Shared03.fact399 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact543 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic80 _ _ _ fact156 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact544 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic80 _ _ _ fact158 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact545 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic80 _ _ _ fact160 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact546 : ¬(TopologyByExample.CoreCompactSpace (sp54)) :=
  propLogic80 _ _ _ fact162 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact547 : ¬(CompactSpace (sp54)) :=
  propLogic80 _ _ _ fact164 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact548 : ¬(LocallyCompactSpace (sp54)) :=
  propLogic80 _ _ _ fact166 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact549 : ¬(PrespectralSpace (sp54)) :=
  propLogic80 _ _ _ fact168 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact550 : T2Space (sp64) :=
  propLogic26 _ _ _ Shared00.fact12 Shared02.fact788 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact551 : TopologyByExample.KCSpace (sp64) :=
  propLogic3 _ _ fact550 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (sp64)))
private theorem fact552 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic3 _ _ fact551 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp64)))
private theorem fact553 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic81 _ _ _ Shared03.fact806 fact552 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact554 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic80 _ _ _ fact171 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact555 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic79 _ _ _ Shared03.fact834 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact556 : ¬(Finite (sp54)) :=
  propLogic79 _ _ _ Shared03.fact817 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact557 : Countable (sp54) :=
  propLogic81 _ _ _ Shared03.fact424 fact176 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact558 : ¬(FirstCountableTopology (sp54)) :=
  propLogic80 _ _ _ fact178 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact559 : ¬(SecondCountableTopology (sp54)) :=
  propLogic80 _ _ _ fact180 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact560 : ¬(BaireSpace (sp54)) :=
  propLogic80 _ _ _ fact182 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact561 : T0Space (sp54) :=
  propLogic81 _ _ _ Shared03.fact397 fact184 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact562 : TopologyByExample.TDSpace (sp59) :=
  propLogic45 _ _ Shared00.fact27 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.ArensSpace)))
private theorem fact563 : TopologyByExample.TDSpace (sp55) :=
  propLogic76 _ _ _ Shared02.fact805 fact562 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp59)))
private theorem fact564 : ¬(T1Space (sp59)) :=
  have _h1291 : Nonempty TopologyByExample.ArensSpace := condition152
  propLogic46 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.ArensSpace)))
private theorem fact565 : ¬(T1Space (sp55)) :=
  propLogic67 _ _ _ fact564 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp59)))
private theorem fact566 : ¬(TopologyByExample.KCSpace (sp59)) :=
  have _h1296 : Nonempty TopologyByExample.ArensSpace := condition152
  propLogic46 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.ArensSpace)))
private theorem fact567 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic67 _ _ _ fact566 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp59)))
private theorem fact568 : ¬(T2Space (sp59)) :=
  have _h1301 : Nonempty TopologyByExample.ArensSpace := condition152
  propLogic46 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.ArensSpace)))
private theorem fact569 : ¬(T2Space (sp55)) :=
  propLogic67 _ _ _ fact568 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp59)))
private theorem fact570 : TopologyByExample.DSpace (sp59) :=
  propLogic45 _ _ Shared00.fact24 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.ArensSpace)))
private theorem fact571 : TopologyByExample.DSpace (sp55) :=
  propLogic76 _ _ _ Shared02.fact798 fact570 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp59)))
private theorem fact572 : TopologyByExample.WellFilteredSpace (sp59) :=
  propLogic45 _ _ Shared00.fact29 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.ArensSpace)))
private theorem fact573 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic76 _ _ _ Shared01.fact665 fact572 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp59)))
private theorem fact574 : TopologyByExample.SoberSpace (sp59) :=
  propLogic45 _ _ Shared00.fact21 («conditional_rule.open-extension-sober» (X := (TopologyByExample.ArensSpace)))
private theorem fact575 : TopologyByExample.SoberSpace (sp55) :=
  propLogic76 _ _ _ Shared02.fact803 fact574 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp59)))
private theorem fact576 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic43 _ _ Shared00.fact2 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.ArensSpace)))
private theorem fact577 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic67 _ _ _ fact576 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp59)))
private theorem fact578 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic43 _ _ Shared00.fact28 («conditional_rule.open-extension-scott» (X := (TopologyByExample.ArensSpace)))
private theorem fact579 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic67 _ _ _ fact578 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp59)))
private theorem fact580 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic43 _ _ Shared00.fact6 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.ArensSpace)))
private theorem fact581 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic67 _ _ _ fact580 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp59)))
private theorem fact582 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic43 _ _ Shared00.fact5 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.ArensSpace)))
private theorem fact583 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic67 _ _ _ fact582 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp59)))
private theorem fact584 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  propLogic43 _ _ Shared00.fact22 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.ArensSpace)))
private theorem fact585 : ¬(TopologyByExample.CoreCompactSpace (sp55)) :=
  propLogic67 _ _ _ fact584 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp59)))
private theorem fact586 : ¬(CompactSpace (sp55)) :=
  propLogic70 _ _ _ Shared01.fact646 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp59)))
private theorem fact587 : ¬(LocallyCompactSpace (sp59)) :=
  propLogic43 _ _ Shared00.fact19 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.ArensSpace)))
private theorem fact588 : ¬(LocallyCompactSpace (sp55)) :=
  propLogic67 _ _ _ fact587 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp59)))
private theorem fact589 : ¬(PrespectralSpace (sp59)) :=
  propLogic43 _ _ Shared00.fact20 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.ArensSpace)))
private theorem fact590 : ¬(PrespectralSpace (sp55)) :=
  propLogic67 _ _ _ fact589 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp59)))
private theorem fact591 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic45 _ _ Shared00.fact14 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.ArensSpace)))
private theorem fact592 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic76 _ _ _ Shared01.fact645 fact591 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp59)))
private theorem fact593 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic43 _ _ Shared00.fact26 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.ArensSpace)))
private theorem fact594 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic67 _ _ _ fact593 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp59)))
private theorem fact595 : ¬(ZeroDimensionalSpace (sp59)) :=
  have _h1356 : Nonempty TopologyByExample.ArensSpace := condition152
  propLogic46 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.ArensSpace)))
private theorem fact596 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic67 _ _ _ fact595 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp59)))
private theorem fact597 : ¬(Finite (sp59)) :=
  propLogic43 _ _ Shared00.fact25 («conditional_rule.open-extension-finite» (X := (TopologyByExample.ArensSpace)))
private theorem fact598 : ¬(Finite (sp55)) :=
  propLogic67 _ _ _ fact597 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp59)))
private theorem fact599 : Countable (sp59) :=
  propLogic45 _ _ Shared00.fact3 («conditional_rule.open-extension-countable» (X := (TopologyByExample.ArensSpace)))
private theorem fact600 : Countable (sp55) :=
  propLogic76 _ _ _ Shared02.fact785 fact599 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp59)))
private theorem fact601 : ¬(FirstCountableTopology (sp59)) :=
  propLogic43 _ _ Shared00.fact1 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.ArensSpace)))
private theorem fact602 : ¬(FirstCountableTopology (sp55)) :=
  propLogic67 _ _ _ fact601 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp59)))
private theorem fact603 : ¬(SecondCountableTopology (sp59)) :=
  propLogic43 _ _ Shared00.fact4 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.ArensSpace)))
private theorem fact604 : ¬(SecondCountableTopology (sp55)) :=
  propLogic67 _ _ _ fact603 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp59)))
private theorem fact605 : ¬(BaireSpace (sp55)) :=
  propLogic70 _ _ _ Shared02.fact791 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp59)))
private theorem fact606 : T0Space (sp59) :=
  propLogic45 _ _ Shared00.fact10 («conditional_rule.open-extension-t0» (X := (TopologyByExample.ArensSpace)))
private theorem fact607 : T0Space (sp55) :=
  propLogic76 _ _ _ Shared02.fact807 fact606 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp59)))
private theorem fact608 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic79 _ _ _ Shared03.fact398 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact609 : ¬(T1Space (sp10)) :=
  propLogic79 _ _ _ Shared03.fact828 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact610 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic79 _ _ _ Shared03.fact818 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact611 : ¬(T2Space (sp10)) :=
  propLogic79 _ _ _ Shared03.fact830 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact612 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic80 _ _ _ fact263 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact613 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic80 _ _ _ fact612 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact614 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic80 _ _ _ fact266 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact615 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic80 _ _ _ fact614 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact616 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic80 _ _ _ fact269 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact617 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic80 _ _ _ fact616 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact618 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic79 _ _ _ Shared03.fact399 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact619 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic80 _ _ _ fact273 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact620 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic80 _ _ _ fact619 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact621 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic80 _ _ _ fact276 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact622 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic80 _ _ _ fact621 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact623 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic80 _ _ _ fact279 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact624 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic80 _ _ _ fact623 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact625 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic81 _ _ _ Shared03.fact85 fact282 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact626 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic81 _ _ _ Shared03.fact419 fact625 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact627 : ¬(CompactSpace (sp27)) :=
  propLogic79 _ _ _ Shared03.fact81 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact628 : ¬(CompactSpace (sp10)) :=
  propLogic80 _ _ _ fact627 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact629 : LocallyCompactSpace (sp27) :=
  propLogic81 _ _ _ Shared03.fact84 fact287 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact630 : LocallyCompactSpace (sp10) :=
  propLogic81 _ _ _ Shared03.fact406 fact629 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact631 : PrespectralSpace (sp27) :=
  propLogic81 _ _ _ Shared03.fact82 fact290 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact632 : PrespectralSpace (sp10) :=
  propLogic81 _ _ _ Shared03.fact417 fact631 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact633 : TopologyByExample.CoherentSpace (sp27) :=
  propLogic81 _ _ _ Shared03.fact78 fact476 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact634 : TopologyByExample.CoherentSpace (sp10) :=
  propLogic81 _ _ _ Shared03.fact806 fact633 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact635 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic79 _ _ _ Shared03.fact94 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact636 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic80 _ _ _ fact635 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact637 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic79 _ _ _ Shared03.fact834 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact638 : ¬(Finite (sp10)) :=
  propLogic79 _ _ _ Shared03.fact817 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact639 : Countable (sp27) :=
  propLogic81 _ _ _ Shared03.fact86 fact299 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact640 : Countable (sp10) :=
  propLogic81 _ _ _ Shared03.fact424 fact639 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact641 : ¬(FirstCountableTopology (sp27)) :=
  propLogic80 _ _ _ fact302 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact642 : ¬(FirstCountableTopology (sp10)) :=
  propLogic80 _ _ _ fact641 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact643 : ¬(SecondCountableTopology (sp27)) :=
  propLogic80 _ _ _ fact305 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact644 : ¬(SecondCountableTopology (sp10)) :=
  propLogic80 _ _ _ fact643 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact645 : ¬(BaireSpace (sp27)) :=
  propLogic80 _ _ _ fact308 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact646 : ¬(BaireSpace (sp10)) :=
  propLogic80 _ _ _ fact645 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact647 : T0Space (sp27) :=
  propLogic81 _ _ _ Shared03.fact102 fact311 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact648 : T0Space (sp10) :=
  propLogic81 _ _ _ Shared03.fact397 fact647 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact649 : TopologyByExample.TDSpace (sp27) :=
  propLogic81 _ _ _ Shared03.fact103 fact314 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact650 : ¬(T1Space (sp27)) :=
  propLogic79 _ _ _ Shared03.fact105 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact651 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic79 _ _ _ Shared03.fact93 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact652 : ¬(T2Space (sp27)) :=
  propLogic79 _ _ _ Shared03.fact106 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact653 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic80 _ _ _ fact322 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact654 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic79 _ _ _ Shared03.fact92 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact655 : ¬(Finite (sp27)) :=
  propLogic79 _ _ _ Shared03.fact88 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact656 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic80 _ _ _ Shared01.fact296 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact657 : ¬(T1Space (sp23)) :=
  propLogic79 _ _ _ Shared03.fact105 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact658 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic79 _ _ _ Shared03.fact93 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact659 : ¬(T2Space (sp23)) :=
  propLogic79 _ _ _ Shared03.fact106 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact660 : TopologyByExample.DSpace (sp23) :=
  propLogic81 _ _ _ Shared03.fact87 fact336 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact661 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic80 _ _ _ fact338 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact662 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic80 _ _ _ fact340 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact663 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic80 _ _ _ Shared01.fact274 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact664 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic80 _ _ _ fact343 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact665 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic80 _ _ _ Shared01.fact275 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact666 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic80 _ _ _ Shared01.fact277 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact667 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic81 _ _ _ Shared03.fact85 Shared01.fact289 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact668 : ¬(CompactSpace (sp23)) :=
  propLogic79 _ _ _ Shared03.fact81 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact669 : LocallyCompactSpace (sp23) :=
  propLogic81 _ _ _ Shared03.fact84 Shared01.fact293 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact670 : PrespectralSpace (sp23) :=
  propLogic81 _ _ _ Shared03.fact82 Shared01.fact285 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact671 : TopologyByExample.CoherentSpace (sp23) :=
  propLogic81 _ _ _ Shared03.fact78 Shared01.fact280 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact672 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic79 _ _ _ Shared03.fact94 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact673 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic79 _ _ _ Shared03.fact92 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact674 : ¬(Finite (sp23)) :=
  propLogic79 _ _ _ Shared03.fact88 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact675 : Countable (sp23) :=
  propLogic81 _ _ _ Shared03.fact86 Shared01.fact291 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact676 : ¬(FirstCountableTopology (sp23)) :=
  propLogic80 _ _ _ Shared01.fact292 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact677 : ¬(SecondCountableTopology (sp23)) :=
  propLogic80 _ _ _ Shared01.fact294 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact678 : ¬(BaireSpace (sp23)) :=
  propLogic80 _ _ _ Shared01.fact276 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact679 : T0Space (sp23) :=
  propLogic81 _ _ _ Shared03.fact102 Shared01.fact298 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact680 : TopologyByExample.TDSpace (sp47) :=
  propLogic76 _ _ _ Shared03.fact103 Shared03.fact290 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact681 : ¬(T1Space (sp47)) :=
  propLogic70 _ _ _ Shared03.fact105 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact682 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic67 _ _ _ Shared03.fact727 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact683 : ¬(T2Space (sp47)) :=
  propLogic67 _ _ _ Shared03.fact739 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact684 : TopologyByExample.DSpace (sp47) :=
  propLogic76 _ _ _ Shared03.fact87 Shared03.fact275 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact685 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic67 _ _ _ Shared03.fact287 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact686 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic67 _ _ _ Shared03.fact288 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact687 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic67 _ _ _ Shared03.fact258 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact688 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic67 _ _ _ Shared03.fact283 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact689 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic67 _ _ _ Shared03.fact261 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact690 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic67 _ _ _ Shared03.fact260 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact691 : TopologyByExample.CoreCompactSpace (sp47) :=
  propLogic76 _ _ _ Shared03.fact85 Shared03.fact272 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact692 : ¬(CompactSpace (sp47)) :=
  propLogic70 _ _ _ Shared03.fact81 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact693 : LocallyCompactSpace (sp47) :=
  propLogic76 _ _ _ Shared03.fact84 Shared03.fact271 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact694 : PrespectralSpace (sp47) :=
  propLogic76 _ _ _ Shared03.fact82 Shared03.fact269 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact695 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic76 _ _ _ Shared03.fact78 Shared03.fact267 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact696 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic70 _ _ _ Shared03.fact94 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact697 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic67 _ _ _ Shared03.fact743 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact698 : ¬(Finite (sp47)) :=
  propLogic67 _ _ _ Shared03.fact277 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact699 : Countable (sp47) :=
  propLogic76 _ _ _ Shared03.fact86 Shared03.fact721 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact700 : ¬(FirstCountableTopology (sp47)) :=
  propLogic67 _ _ _ Shared03.fact257 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact701 : ¬(SecondCountableTopology (sp47)) :=
  propLogic67 _ _ _ Shared03.fact285 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact702 : ¬(BaireSpace (sp47)) :=
  propLogic67 _ _ _ Shared03.fact263 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact703 : T0Space (sp47) :=
  propLogic76 _ _ _ Shared03.fact102 Shared03.fact292 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact704 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic43 _ _ fact656 («conditional_rule.open-extension-t-d» (X := (sp23)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition705 : Nonempty TopologyByExample.KhalimskyLine := by
  have h1577 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  exact h1577
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition706 : Nonempty (sp23) := by
  have h1578 : Nonempty TopologyByExample.KhalimskyLine := condition705
  let : Nonempty TopologyByExample.KhalimskyLine := h1578
  have h1576 : Nonempty (sp23) := inferInstance
  exact h1576
private theorem fact707 : ¬(T1Space (sp14)) :=
  have _h1579 : Nonempty (sp23) := condition706
  propLogic46 _ («conditional_rule.open-extension-not-t1» (X := (sp23)))
private theorem fact708 : ¬(TopologyByExample.KCSpace (sp14)) :=
  have _h1582 : Nonempty (sp23) := condition706
  propLogic46 _ («conditional_rule.open-extension-not-kc-space» (X := (sp23)))
private theorem fact709 : ¬(T2Space (sp14)) :=
  have _h1585 : Nonempty (sp23) := condition706
  propLogic46 _ («conditional_rule.open-extension-not-t2» (X := (sp23)))
private theorem fact710 : TopologyByExample.DSpace (sp14) :=
  propLogic45 _ _ fact660 («conditional_rule.open-extension-d-space» (X := (sp23)))
private theorem fact711 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic43 _ _ fact661 («conditional_rule.open-extension-well-filtered» (X := (sp23)))
private theorem fact712 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic43 _ _ fact662 («conditional_rule.open-extension-sober» (X := (sp23)))
private theorem fact713 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic43 _ _ fact663 («conditional_rule.open-extension-alexandrov» (X := (sp23)))
private theorem fact714 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic43 _ _ fact664 («conditional_rule.open-extension-scott» (X := (sp23)))
private theorem fact715 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic43 _ _ fact665 («conditional_rule.open-extension-b-space» (X := (sp23)))
private theorem fact716 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic43 _ _ fact666 («conditional_rule.open-extension-c-space» (X := (sp23)))
private theorem fact717 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic45 _ _ fact667 («conditional_rule.open-extension-core-compact» (X := (sp23)))
private theorem fact718 : CompactSpace (sp14) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp23)))
private theorem fact719 : LocallyCompactSpace (sp14) :=
  propLogic45 _ _ fact669 («conditional_rule.open-extension-locally-compact» (X := (sp23)))
private theorem fact720 : PrespectralSpace (sp14) :=
  propLogic45 _ _ fact670 («conditional_rule.open-extension-compact-open-basis» (X := (sp23)))
private theorem fact721 : TopologyByExample.CoherentSpace (sp14) :=
  propLogic45 _ _ fact671 («conditional_rule.open-extension-coherent» (X := (sp23)))
private theorem fact722 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic43 _ _ fact672 («conditional_rule.open-extension-noetherian» (X := (sp23)))
private theorem fact723 : ¬(ZeroDimensionalSpace (sp14)) :=
  have _h1614 : Nonempty (sp23) := condition706
  propLogic46 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp23)))
private theorem fact724 : ¬(Finite (sp14)) :=
  propLogic43 _ _ fact674 («conditional_rule.open-extension-finite» (X := (sp23)))
private theorem fact725 : Countable (sp14) :=
  propLogic45 _ _ fact675 («conditional_rule.open-extension-countable» (X := (sp23)))
private theorem fact726 : ¬(FirstCountableTopology (sp14)) :=
  propLogic43 _ _ fact676 («conditional_rule.open-extension-first-countable» (X := (sp23)))
private theorem fact727 : ¬(SecondCountableTopology (sp14)) :=
  propLogic43 _ _ fact677 («conditional_rule.open-extension-second-countable» (X := (sp23)))
private theorem fact728 : ¬(BaireSpace (sp14)) :=
  propLogic43 _ _ fact678 («conditional_rule.open-extension-baire» (X := (sp23)))
private theorem fact729 : T0Space (sp14) :=
  propLogic45 _ _ fact679 («conditional_rule.open-extension-t0» (X := (sp23)))
private theorem fact730 : TopologyByExample.TDSpace (sp33) :=
  propLogic45 _ _ fact680 («conditional_rule.open-extension-t-d» (X := (sp47)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition731 : Nonempty (sp47) := by
  have h1632 : Nonempty TopologyByExample.KhalimskyLine := condition705
  let : Nonempty TopologyByExample.KhalimskyLine := h1632
  have h1631 : Nonempty (sp47) := inferInstance
  exact h1631
private theorem fact732 : ¬(T1Space (sp33)) :=
  have _h1633 : Nonempty (sp47) := condition731
  propLogic46 _ («conditional_rule.open-extension-not-t1» (X := (sp47)))
private theorem fact733 : ¬(TopologyByExample.KCSpace (sp33)) :=
  have _h1636 : Nonempty (sp47) := condition731
  propLogic46 _ («conditional_rule.open-extension-not-kc-space» (X := (sp47)))
private theorem fact734 : ¬(T2Space (sp33)) :=
  have _h1639 : Nonempty (sp47) := condition731
  propLogic46 _ («conditional_rule.open-extension-not-t2» (X := (sp47)))
private theorem fact735 : TopologyByExample.DSpace (sp33) :=
  propLogic45 _ _ fact684 («conditional_rule.open-extension-d-space» (X := (sp47)))
private theorem fact736 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic43 _ _ fact685 («conditional_rule.open-extension-well-filtered» (X := (sp47)))
private theorem fact737 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic43 _ _ fact686 («conditional_rule.open-extension-sober» (X := (sp47)))
private theorem fact738 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic43 _ _ fact687 («conditional_rule.open-extension-alexandrov» (X := (sp47)))
private theorem fact739 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic43 _ _ fact688 («conditional_rule.open-extension-scott» (X := (sp47)))
private theorem fact740 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic43 _ _ fact689 («conditional_rule.open-extension-b-space» (X := (sp47)))
private theorem fact741 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic43 _ _ fact690 («conditional_rule.open-extension-c-space» (X := (sp47)))
private theorem fact742 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic45 _ _ fact691 («conditional_rule.open-extension-core-compact» (X := (sp47)))
private theorem fact743 : CompactSpace (sp33) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp47)))
private theorem fact744 : LocallyCompactSpace (sp33) :=
  propLogic45 _ _ fact693 («conditional_rule.open-extension-locally-compact» (X := (sp47)))
private theorem fact745 : PrespectralSpace (sp33) :=
  propLogic45 _ _ fact694 («conditional_rule.open-extension-compact-open-basis» (X := (sp47)))
private theorem fact746 : TopologyByExample.CoherentSpace (sp33) :=
  propLogic45 _ _ fact695 («conditional_rule.open-extension-coherent» (X := (sp47)))
private theorem fact747 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic43 _ _ fact696 («conditional_rule.open-extension-noetherian» (X := (sp47)))
private theorem fact748 : ¬(ZeroDimensionalSpace (sp33)) :=
  have _h1668 : Nonempty (sp47) := condition731
  propLogic46 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp47)))
private theorem fact749 : ¬(Finite (sp33)) :=
  propLogic43 _ _ fact698 («conditional_rule.open-extension-finite» (X := (sp47)))
private theorem fact750 : Countable (sp33) :=
  propLogic45 _ _ fact699 («conditional_rule.open-extension-countable» (X := (sp47)))
private theorem fact751 : ¬(FirstCountableTopology (sp33)) :=
  propLogic43 _ _ fact700 («conditional_rule.open-extension-first-countable» (X := (sp47)))
private theorem fact752 : ¬(SecondCountableTopology (sp33)) :=
  propLogic43 _ _ fact701 («conditional_rule.open-extension-second-countable» (X := (sp47)))
private theorem fact753 : ¬(BaireSpace (sp33)) :=
  propLogic43 _ _ fact702 («conditional_rule.open-extension-baire» (X := (sp47)))
private theorem fact754 : T0Space (sp33) :=
  propLogic45 _ _ fact703 («conditional_rule.open-extension-t0» (X := (sp47)))
private theorem fact755 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic79 _ _ _ Shared03.fact398 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact756 : ¬(T1Space (sp24)) :=
  propLogic79 _ _ _ Shared03.fact828 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact757 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic79 _ _ _ Shared03.fact818 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact758 : ¬(T2Space (sp24)) :=
  propLogic79 _ _ _ Shared03.fact830 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact759 : ¬(TopologyByExample.DSpace (sp24)) :=
  propLogic80 _ _ _ fact263 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact760 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic80 _ _ _ fact266 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact761 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic80 _ _ _ fact269 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact762 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic79 _ _ _ Shared03.fact399 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact763 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic80 _ _ _ fact273 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact764 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic80 _ _ _ fact276 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact765 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic80 _ _ _ fact279 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact766 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic81 _ _ _ Shared03.fact419 fact282 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact767 : CompactSpace (sp24) :=
  propLogic81 _ _ _ Shared03.fact415 fact398 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact768 : LocallyCompactSpace (sp24) :=
  propLogic81 _ _ _ Shared03.fact406 fact287 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact769 : PrespectralSpace (sp24) :=
  propLogic81 _ _ _ Shared03.fact417 fact290 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact770 : TopologyByExample.CoherentSpace (sp24) :=
  propLogic81 _ _ _ Shared03.fact806 fact476 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact771 : TopologicalSpace.NoetherianSpace (sp24) :=
  propLogic81 _ _ _ Shared03.fact412 fact475 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact772 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic79 _ _ _ Shared03.fact834 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact773 : ¬(Finite (sp24)) :=
  propLogic79 _ _ _ Shared03.fact817 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact774 : Countable (sp24) :=
  propLogic81 _ _ _ Shared03.fact424 fact299 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact775 : ¬(FirstCountableTopology (sp24)) :=
  propLogic80 _ _ _ fact302 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact776 : ¬(SecondCountableTopology (sp24)) :=
  propLogic80 _ _ _ fact305 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact777 : ¬(BaireSpace (sp24)) :=
  propLogic80 _ _ _ fact308 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact778 : T0Space (sp24) :=
  propLogic81 _ _ _ Shared03.fact397 fact311 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact779 : CompactSpace (sp52) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact780 : TopologicalSpace.NoetherianSpace (sp52) :=
  propLogic45 _ _ Shared03.fact266 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact781 : TopologyByExample.TDSpace (sp64) :=
  propLogic26 _ _ _ Shared00.fact27 Shared02.fact805 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact782 : T1Space (sp64) :=
  propLogic26 _ _ _ Shared00.fact23 Shared02.fact797 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact783 : ZeroDimensionalSpace (sp64) :=
  propLogic26 _ _ _ Shared00.fact9 Shared01.fact666 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact784 : TopologyByExample.TDSpace (sp35) :=
  propLogic45 _ _ fact0 («conditional_rule.closed-extension-t-d» (X := (sp51)))
private theorem fact785 : ¬(T1Space (sp35)) :=
  have _h1743 : Nonempty (sp51) := condition4
  propLogic46 _ («conditional_rule.closed-extension-not-t1» (X := (sp51)))
private theorem fact786 : ¬(TopologyByExample.KCSpace (sp35)) :=
  have _h1746 : Nonempty (sp51) := condition4
  propLogic46 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp51)))
private theorem fact787 : ¬(T2Space (sp35)) :=
  have _h1749 : Nonempty (sp51) := condition4
  propLogic46 _ («conditional_rule.closed-extension-not-t2» (X := (sp51)))
private theorem fact788 : TopologyByExample.DSpace (sp35) :=
  propLogic45 _ _ fact8 («conditional_rule.closed-extension-d-space» (X := (sp51)))
private theorem fact789 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic43 _ _ fact10 («conditional_rule.closed-extension-well-filtered» (X := (sp51)))
private theorem fact790 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic43 _ _ fact12 («conditional_rule.closed-extension-sober» (X := (sp51)))
private theorem fact791 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic95 _ _ fact14 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp51)))
private theorem fact792 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic96 _ _ _ fact16 («conditional_rule.closed-extension-scott» (X := (sp51)))
private theorem fact793 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic43 _ _ fact18 («conditional_rule.closed-extension-b-space» (X := (sp51)))
private theorem fact794 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic43 _ _ fact20 («conditional_rule.closed-extension-c-space» (X := (sp51)))
private theorem fact795 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic45 _ _ fact22 («conditional_rule.closed-extension-core-compact» (X := (sp51)))
private theorem fact796 : CompactSpace (sp35) :=
  propLogic45 _ _ fact49 («conditional_rule.closed-extension-compact» (X := (sp51)))
private theorem fact797 : LocallyCompactSpace (sp35) :=
  propLogic45 _ _ fact25 («conditional_rule.closed-extension-locally-compact» (X := (sp51)))
private theorem fact798 : ¬(PrespectralSpace (sp35)) :=
  propLogic43 _ _ fact27 («conditional_rule.closed-extension-compact-open-basis» (X := (sp51)))
private theorem fact799 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic43 _ _ fact29 («conditional_rule.closed-extension-coherent» (X := (sp51)))
private theorem fact800 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic43 _ _ fact31 («conditional_rule.closed-extension-noetherian» (X := (sp51)))
private theorem fact801 : ¬(ZeroDimensionalSpace (sp35)) :=
  have _h1778 : Nonempty (sp51) := condition4
  propLogic46 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp51)))
private theorem fact802 : ¬(Finite (sp35)) :=
  propLogic43 _ _ fact34 («conditional_rule.closed-extension-finite» (X := (sp51)))
private theorem fact803 : ¬(Countable (sp35)) :=
  propLogic43 _ _ fact36 («conditional_rule.closed-extension-countable» (X := (sp51)))
private theorem fact804 : ¬(FirstCountableTopology (sp35)) :=
  propLogic43 _ _ fact38 («conditional_rule.closed-extension-first-countable» (X := (sp51)))
private theorem fact805 : ¬(SecondCountableTopology (sp35)) :=
  propLogic43 _ _ fact40 («conditional_rule.closed-extension-second-countable» (X := (sp51)))
private theorem fact806 : BaireSpace (sp35) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp51)))
private theorem fact807 : T0Space (sp35) :=
  propLogic45 _ _ fact44 («conditional_rule.closed-extension-t0» (X := (sp51)))
private theorem fact808 : TopologyByExample.TDSpace (sp19) :=
  propLogic81 _ _ _ Shared00.fact27 Shared02.fact417 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact809 : ¬(T1Space (sp19)) :=
  propLogic80 _ _ _ Shared02.fact420 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact810 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic80 _ _ _ Shared02.fact412 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact811 : ¬(T2Space (sp19)) :=
  propLogic80 _ _ _ Shared02.fact422 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact812 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic80 _ _ _ Shared02.fact407 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact813 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic80 _ _ _ Shared02.fact423 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact814 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic80 _ _ _ Shared02.fact415 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact815 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic79 _ _ _ Shared00.fact2 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact816 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic79 _ _ _ Shared00.fact28 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact817 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic79 _ _ _ Shared00.fact6 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact818 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic79 _ _ _ Shared00.fact5 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact819 : ¬(TopologyByExample.CoreCompactSpace (sp19)) :=
  propLogic79 _ _ _ Shared00.fact22 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact820 : ¬(CompactSpace (sp19)) :=
  propLogic79 _ _ _ Shared00.fact18 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact821 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic79 _ _ _ Shared00.fact19 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact822 : ¬(PrespectralSpace (sp19)) :=
  propLogic79 _ _ _ Shared00.fact20 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact823 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic80 _ _ _ Shared02.fact398 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact824 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic79 _ _ _ Shared00.fact26 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact825 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic80 _ _ _ Shared02.fact431 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact826 : ¬(Finite (sp19)) :=
  propLogic79 _ _ _ Shared00.fact25 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact827 : Countable (sp19) :=
  propLogic81 _ _ _ Shared00.fact3 Shared02.fact405 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact828 : ¬(FirstCountableTopology (sp19)) :=
  propLogic79 _ _ _ Shared00.fact1 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact829 : ¬(SecondCountableTopology (sp19)) :=
  propLogic79 _ _ _ Shared00.fact4 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact830 : BaireSpace (sp19) :=
  propLogic81 _ _ _ Shared00.fact8 Shared02.fact397 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact831 : T0Space (sp19) :=
  propLogic81 _ _ _ Shared00.fact10 Shared02.fact418 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact832 : TopologyByExample.TDSpace (sp21) :=
  propLogic45 _ _ fact110 («conditional_rule.closed-extension-t-d» (X := (sp41)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition833 : Nonempty (sp41) := by
  have h1844 : Nonempty ℚ := condition153
  let : Nonempty ℚ := h1844
  have h1843 : Nonempty (sp41) := inferInstance
  exact h1843
private theorem fact834 : ¬(T1Space (sp21)) :=
  have _h1845 : Nonempty (sp41) := condition833
  propLogic46 _ («conditional_rule.closed-extension-not-t1» (X := (sp41)))
private theorem fact835 : ¬(TopologyByExample.KCSpace (sp21)) :=
  have _h1848 : Nonempty (sp41) := condition833
  propLogic46 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp41)))
private theorem fact836 : ¬(T2Space (sp21)) :=
  have _h1851 : Nonempty (sp41) := condition833
  propLogic46 _ («conditional_rule.closed-extension-not-t2» (X := (sp41)))
private theorem fact837 : TopologyByExample.DSpace (sp21) :=
  propLogic45 _ _ fact114 («conditional_rule.closed-extension-d-space» (X := (sp41)))
private theorem fact838 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic43 _ _ fact115 («conditional_rule.closed-extension-well-filtered» (X := (sp41)))
private theorem fact839 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic43 _ _ fact116 («conditional_rule.closed-extension-sober» (X := (sp41)))
private theorem fact840 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic95 _ _ fact119 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp41)))
private theorem fact841 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic96 _ _ _ fact121 («conditional_rule.closed-extension-scott» (X := (sp41)))
private theorem fact842 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic43 _ _ fact123 («conditional_rule.closed-extension-b-space» (X := (sp41)))
private theorem fact843 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic43 _ _ fact125 («conditional_rule.closed-extension-c-space» (X := (sp41)))
private theorem fact844 : ¬(TopologyByExample.CoreCompactSpace (sp21)) :=
  propLogic43 _ _ fact126 («conditional_rule.closed-extension-core-compact» (X := (sp41)))
private theorem fact845 : ¬(CompactSpace (sp21)) :=
  propLogic43 _ _ fact127 («conditional_rule.closed-extension-compact» (X := (sp41)))
private theorem fact846 : ¬(LocallyCompactSpace (sp21)) :=
  propLogic43 _ _ fact128 («conditional_rule.closed-extension-locally-compact» (X := (sp41)))
private theorem fact847 : ¬(PrespectralSpace (sp21)) :=
  propLogic43 _ _ fact129 («conditional_rule.closed-extension-compact-open-basis» (X := (sp41)))
private theorem fact848 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic43 _ _ fact130 («conditional_rule.closed-extension-coherent» (X := (sp41)))
private theorem fact849 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic43 _ _ fact132 («conditional_rule.closed-extension-noetherian» (X := (sp41)))
private theorem fact850 : ¬(ZeroDimensionalSpace (sp21)) :=
  have _h1880 : Nonempty (sp41) := condition833
  propLogic46 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp41)))
private theorem fact851 : ¬(Finite (sp21)) :=
  propLogic43 _ _ fact135 («conditional_rule.closed-extension-finite» (X := (sp41)))
private theorem fact852 : Countable (sp21) :=
  propLogic45 _ _ fact137 («conditional_rule.closed-extension-countable» (X := (sp41)))
private theorem fact853 : ¬(FirstCountableTopology (sp21)) :=
  propLogic43 _ _ fact138 («conditional_rule.closed-extension-first-countable» (X := (sp41)))
private theorem fact854 : ¬(SecondCountableTopology (sp21)) :=
  propLogic43 _ _ fact139 («conditional_rule.closed-extension-second-countable» (X := (sp41)))
private theorem fact855 : BaireSpace (sp21) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp41)))
private theorem fact856 : T0Space (sp21) :=
  propLogic45 _ _ fact141 («conditional_rule.closed-extension-t0» (X := (sp41)))
private theorem fact857 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic67 _ _ _ Shared02.fact992 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact858 : ¬(T1Space (sp37)) :=
  propLogic67 _ _ _ Shared01.fact564 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact859 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic67 _ _ _ Shared01.fact553 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact860 : ¬(T2Space (sp37)) :=
  propLogic67 _ _ _ Shared01.fact566 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact861 : TopologyByExample.DSpace (sp37) :=
  propLogic76 _ _ _ Shared00.fact24 Shared02.fact985 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact862 : TopologyByExample.WellFilteredSpace (sp37) :=
  propLogic76 _ _ _ Shared00.fact29 Shared01.fact567 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact863 : TopologyByExample.SoberSpace (sp37) :=
  propLogic76 _ _ _ Shared00.fact21 Shared01.fact561 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact864 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic70 _ _ _ Shared00.fact2 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact865 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic70 _ _ _ Shared00.fact28 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact866 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic70 _ _ _ Shared00.fact6 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact867 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic70 _ _ _ Shared00.fact5 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact868 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic70 _ _ _ Shared00.fact22 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact869 : ¬(CompactSpace (sp37)) :=
  propLogic70 _ _ _ Shared00.fact18 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact870 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic70 _ _ _ Shared00.fact19 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact871 : ¬(PrespectralSpace (sp37)) :=
  propLogic70 _ _ _ Shared00.fact20 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact872 : ¬(TopologyByExample.CoherentSpace (sp37)) :=
  propLogic67 _ _ _ Shared02.fact965 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact873 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic70 _ _ _ Shared00.fact26 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact874 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic67 _ _ _ Shared01.fact570 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact875 : ¬(Finite (sp37)) :=
  propLogic70 _ _ _ Shared00.fact25 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact876 : Countable (sp37) :=
  propLogic76 _ _ _ Shared00.fact3 Shared02.fact976 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact877 : ¬(FirstCountableTopology (sp37)) :=
  propLogic70 _ _ _ Shared00.fact1 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact878 : ¬(SecondCountableTopology (sp37)) :=
  propLogic70 _ _ _ Shared00.fact4 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact879 : BaireSpace (sp37) :=
  propLogic76 _ _ _ Shared00.fact8 Shared01.fact538 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact880 : T0Space (sp37) :=
  propLogic76 _ _ _ Shared00.fact10 Shared02.fact994 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact881 : BaireSpace (sp50) :=
  have _h1943 : Nonempty TopologyByExample.ArensSpace := condition152
  have _h1944 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition188
  propLogic59 _ _ _ _ _ _ _ Shared00.fact8 Shared02.fact310 Shared02.fact325 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact882 : TopologyByExample.TDSpace (sp57) :=
  propLogic77 _ _ _ Shared00.fact27 Shared03.fact733 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact883 : T1Space (sp57) :=
  propLogic77 _ _ _ Shared00.fact23 Shared03.fact723 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact884 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic61 _ _ _ Shared03.fact1002 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact885 : ¬(T2Space (sp57)) :=
  propLogic61 _ _ _ Shared03.fact1004 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact886 : TopologyByExample.DSpace (sp57) :=
  propLogic77 _ _ _ Shared00.fact24 Shared03.fact724 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact887 : TopologyByExample.WellFilteredSpace (sp57) :=
  propLogic77 _ _ _ Shared00.fact29 Shared03.fact1006 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact888 : TopologyByExample.SoberSpace (sp57) :=
  propLogic77 _ _ _ Shared00.fact21 Shared03.fact766 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact889 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic56 _ _ _ Shared00.fact2 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact890 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic56 _ _ _ Shared00.fact28 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact891 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic56 _ _ _ Shared00.fact6 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact892 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic56 _ _ _ Shared00.fact5 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact893 : ¬(TopologyByExample.CoreCompactSpace (sp57)) :=
  propLogic56 _ _ _ Shared00.fact22 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact894 : ¬(CompactSpace (sp57)) :=
  propLogic56 _ _ _ Shared00.fact18 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact895 : ¬(LocallyCompactSpace (sp57)) :=
  propLogic56 _ _ _ Shared00.fact19 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact896 : ¬(PrespectralSpace (sp57)) :=
  propLogic56 _ _ _ Shared00.fact20 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact897 : ¬(TopologyByExample.CoherentSpace (sp57)) :=
  propLogic61 _ _ _ Shared03.fact708 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact898 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic56 _ _ _ Shared00.fact26 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact899 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic61 _ _ _ Shared03.fact1007 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact900 : ¬(Finite (sp57)) :=
  propLogic56 _ _ _ Shared00.fact25 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact901 : Countable (sp57) :=
  propLogic77 _ _ _ Shared00.fact3 Shared03.fact720 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact902 : ¬(FirstCountableTopology (sp57)) :=
  propLogic56 _ _ _ Shared00.fact1 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact903 : ¬(SecondCountableTopology (sp57)) :=
  propLogic56 _ _ _ Shared00.fact4 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact904 : BaireSpace (sp57) :=
  propLogic77 _ _ _ Shared00.fact8 Shared03.fact752 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact905 : T0Space (sp57) :=
  propLogic77 _ _ _ Shared00.fact10 Shared03.fact735 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact906 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic43 _ _ fact258 («conditional_rule.closed-extension-t-d» (X := (sp1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition907 : Nonempty (sp1) := by
  have h1998 : Nonempty TopologyByExample.NatTopScottSpace := condition329
  let : Nonempty TopologyByExample.NatTopScottSpace := h1998
  have h1997 : Nonempty (sp1) := inferInstance
  exact h1997
private theorem fact908 : ¬(T1Space (sp0)) :=
  have _h1999 : Nonempty (sp1) := condition907
  propLogic46 _ («conditional_rule.closed-extension-not-t1» (X := (sp1)))
private theorem fact909 : ¬(TopologyByExample.KCSpace (sp0)) :=
  have _h2002 : Nonempty (sp1) := condition907
  propLogic46 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp1)))
private theorem fact910 : ¬(T2Space (sp0)) :=
  have _h2005 : Nonempty (sp1) := condition907
  propLogic46 _ («conditional_rule.closed-extension-not-t2» (X := (sp1)))
private theorem fact911 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic43 _ _ fact265 («conditional_rule.closed-extension-d-space» (X := (sp1)))
private theorem fact912 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic43 _ _ fact268 («conditional_rule.closed-extension-well-filtered» (X := (sp1)))
private theorem fact913 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic43 _ _ fact271 («conditional_rule.closed-extension-sober» (X := (sp1)))
private theorem fact914 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic95 _ _ fact272 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp1)))
private theorem fact915 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic96 _ _ _ fact275 («conditional_rule.closed-extension-scott» (X := (sp1)))
private theorem fact916 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic43 _ _ fact278 («conditional_rule.closed-extension-b-space» (X := (sp1)))
private theorem fact917 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic43 _ _ fact281 («conditional_rule.closed-extension-c-space» (X := (sp1)))
private theorem fact918 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic45 _ _ fact284 («conditional_rule.closed-extension-core-compact» (X := (sp1)))
private theorem fact919 : ¬(CompactSpace (sp0)) :=
  propLogic43 _ _ fact286 («conditional_rule.closed-extension-compact» (X := (sp1)))
private theorem fact920 : LocallyCompactSpace (sp0) :=
  propLogic45 _ _ fact289 («conditional_rule.closed-extension-locally-compact» (X := (sp1)))
private theorem fact921 : PrespectralSpace (sp0) :=
  propLogic45 _ _ fact292 («conditional_rule.closed-extension-compact-open-basis» (X := (sp1)))
private theorem fact922 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic43 _ _ fact294 («conditional_rule.closed-extension-coherent» (X := (sp1)))
private theorem fact923 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic43 _ _ fact296 («conditional_rule.closed-extension-noetherian» (X := (sp1)))
private theorem fact924 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h2034 : Nonempty (sp1) := condition907
  propLogic46 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp1)))
private theorem fact925 : ¬(Finite (sp0)) :=
  propLogic43 _ _ fact298 («conditional_rule.closed-extension-finite» (X := (sp1)))
private theorem fact926 : Countable (sp0) :=
  propLogic45 _ _ fact301 («conditional_rule.closed-extension-countable» (X := (sp1)))
private theorem fact927 : ¬(FirstCountableTopology (sp0)) :=
  propLogic43 _ _ fact304 («conditional_rule.closed-extension-first-countable» (X := (sp1)))
private theorem fact928 : ¬(SecondCountableTopology (sp0)) :=
  propLogic43 _ _ fact307 («conditional_rule.closed-extension-second-countable» (X := (sp1)))
private theorem fact929 : BaireSpace (sp0) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp1)))
private theorem fact930 : T0Space (sp0) :=
  propLogic45 _ _ fact313 («conditional_rule.closed-extension-t0» (X := (sp1)))
private theorem fact931 : TopologyByExample.TDSpace (sp3) :=
  propLogic45 _ _ fact315 («conditional_rule.closed-extension-t-d» (X := (sp8)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition932 : Nonempty ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) := by
  have h2053 : Nonempty TopologyByExample.KhalimskyLine := condition705
  let : Nonempty TopologyByExample.KhalimskyLine := h2053
  have h2054 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition188
  let : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := h2054
  have h2052 : Nonempty ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) := inferInstance
  exact h2052
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition933 : Nonempty (sp8) := by
  have h2055 : Nonempty ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) := condition932
  let : Nonempty ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) := h2055
  have h2051 : Nonempty (sp8) := inferInstance
  exact h2051
private theorem fact934 : ¬(T1Space (sp3)) :=
  have _h2056 : Nonempty (sp8) := condition933
  propLogic46 _ («conditional_rule.closed-extension-not-t1» (X := (sp8)))
private theorem fact935 : ¬(TopologyByExample.KCSpace (sp3)) :=
  have _h2059 : Nonempty (sp8) := condition933
  propLogic46 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp8)))
private theorem fact936 : ¬(T2Space (sp3)) :=
  have _h2062 : Nonempty (sp8) := condition933
  propLogic46 _ («conditional_rule.closed-extension-not-t2» (X := (sp8)))
private theorem fact937 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic43 _ _ fact264 («conditional_rule.closed-extension-d-space» (X := (sp8)))
private theorem fact938 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic43 _ _ fact267 («conditional_rule.closed-extension-well-filtered» (X := (sp8)))
private theorem fact939 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic43 _ _ fact270 («conditional_rule.closed-extension-sober» (X := (sp8)))
private theorem fact940 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic95 _ _ fact323 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp8)))
private theorem fact941 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic96 _ _ _ fact274 («conditional_rule.closed-extension-scott» (X := (sp8)))
private theorem fact942 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic43 _ _ fact277 («conditional_rule.closed-extension-b-space» (X := (sp8)))
private theorem fact943 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic43 _ _ fact280 («conditional_rule.closed-extension-c-space» (X := (sp8)))
private theorem fact944 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic45 _ _ fact283 («conditional_rule.closed-extension-core-compact» (X := (sp8)))
private theorem fact945 : ¬(CompactSpace (sp3)) :=
  propLogic43 _ _ fact285 («conditional_rule.closed-extension-compact» (X := (sp8)))
private theorem fact946 : LocallyCompactSpace (sp3) :=
  propLogic45 _ _ fact288 («conditional_rule.closed-extension-locally-compact» (X := (sp8)))
private theorem fact947 : PrespectralSpace (sp3) :=
  propLogic45 _ _ fact291 («conditional_rule.closed-extension-compact-open-basis» (X := (sp8)))
private theorem fact948 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic43 _ _ fact293 («conditional_rule.closed-extension-coherent» (X := (sp8)))
private theorem fact949 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic43 _ _ fact295 («conditional_rule.closed-extension-noetherian» (X := (sp8)))
private theorem fact950 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h2091 : Nonempty (sp8) := condition933
  propLogic46 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp8)))
private theorem fact951 : ¬(Finite (sp3)) :=
  propLogic43 _ _ fact327 («conditional_rule.closed-extension-finite» (X := (sp8)))
private theorem fact952 : Countable (sp3) :=
  propLogic45 _ _ fact300 («conditional_rule.closed-extension-countable» (X := (sp8)))
private theorem fact953 : ¬(FirstCountableTopology (sp3)) :=
  propLogic43 _ _ fact303 («conditional_rule.closed-extension-first-countable» (X := (sp8)))
private theorem fact954 : ¬(SecondCountableTopology (sp3)) :=
  propLogic43 _ _ fact306 («conditional_rule.closed-extension-second-countable» (X := (sp8)))
private theorem fact955 : BaireSpace (sp3) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp8)))
private theorem fact956 : T0Space (sp3) :=
  propLogic45 _ _ fact312 («conditional_rule.closed-extension-t0» (X := (sp8)))
private theorem fact957 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic43 _ _ fact328 («conditional_rule.closed-extension-t-d» (X := (sp7)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition958 : Nonempty (sp7) := by
  have h2109 : Nonempty ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) := condition932
  let : Nonempty ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) := h2109
  have h2108 : Nonempty (sp7) := inferInstance
  exact h2108
private theorem fact959 : ¬(T1Space (sp2)) :=
  have _h2110 : Nonempty (sp7) := condition958
  propLogic46 _ («conditional_rule.closed-extension-not-t1» (X := (sp7)))
private theorem fact960 : ¬(TopologyByExample.KCSpace (sp2)) :=
  have _h2113 : Nonempty (sp7) := condition958
  propLogic46 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp7)))
private theorem fact961 : ¬(T2Space (sp2)) :=
  have _h2116 : Nonempty (sp7) := condition958
  propLogic46 _ («conditional_rule.closed-extension-not-t2» (X := (sp7)))
private theorem fact962 : TopologyByExample.DSpace (sp2) :=
  propLogic45 _ _ fact337 («conditional_rule.closed-extension-d-space» (X := (sp7)))
private theorem fact963 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic43 _ _ fact339 («conditional_rule.closed-extension-well-filtered» (X := (sp7)))
private theorem fact964 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic43 _ _ fact341 («conditional_rule.closed-extension-sober» (X := (sp7)))
private theorem fact965 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic95 _ _ fact342 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp7)))
private theorem fact966 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic96 _ _ _ fact344 («conditional_rule.closed-extension-scott» (X := (sp7)))
private theorem fact967 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic43 _ _ fact345 («conditional_rule.closed-extension-b-space» (X := (sp7)))
private theorem fact968 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic43 _ _ fact346 («conditional_rule.closed-extension-c-space» (X := (sp7)))
private theorem fact969 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic45 _ _ fact347 («conditional_rule.closed-extension-core-compact» (X := (sp7)))
private theorem fact970 : ¬(CompactSpace (sp2)) :=
  propLogic43 _ _ fact348 («conditional_rule.closed-extension-compact» (X := (sp7)))
private theorem fact971 : LocallyCompactSpace (sp2) :=
  propLogic45 _ _ fact349 («conditional_rule.closed-extension-locally-compact» (X := (sp7)))
private theorem fact972 : PrespectralSpace (sp2) :=
  propLogic45 _ _ fact350 («conditional_rule.closed-extension-compact-open-basis» (X := (sp7)))
private theorem fact973 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic43 _ _ fact351 («conditional_rule.closed-extension-coherent» (X := (sp7)))
private theorem fact974 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic43 _ _ fact352 («conditional_rule.closed-extension-noetherian» (X := (sp7)))
private theorem fact975 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h2145 : Nonempty (sp7) := condition958
  propLogic46 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp7)))
private theorem fact976 : ¬(Finite (sp2)) :=
  propLogic43 _ _ fact356 («conditional_rule.closed-extension-finite» (X := (sp7)))
private theorem fact977 : Countable (sp2) :=
  propLogic45 _ _ fact357 («conditional_rule.closed-extension-countable» (X := (sp7)))
private theorem fact978 : ¬(FirstCountableTopology (sp2)) :=
  propLogic43 _ _ fact358 («conditional_rule.closed-extension-first-countable» (X := (sp7)))
private theorem fact979 : ¬(SecondCountableTopology (sp2)) :=
  propLogic43 _ _ fact359 («conditional_rule.closed-extension-second-countable» (X := (sp7)))
private theorem fact980 : BaireSpace (sp2) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp7)))
private theorem fact981 : T0Space (sp2) :=
  propLogic45 _ _ fact361 («conditional_rule.closed-extension-t0» (X := (sp7)))
private theorem fact982 : TopologyByExample.TDSpace (sp16) :=
  propLogic45 _ _ fact362 («conditional_rule.closed-extension-t-d» (X := (sp28)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition983 : Nonempty (sp28) := by
  have h2163 : Nonempty TopologyByExample.KhalimskyLine := condition705
  let : Nonempty TopologyByExample.KhalimskyLine := h2163
  have h2162 : Nonempty (sp28) := inferInstance
  exact h2162
private theorem fact984 : ¬(T1Space (sp16)) :=
  have _h2164 : Nonempty (sp28) := condition983
  propLogic46 _ («conditional_rule.closed-extension-not-t1» (X := (sp28)))
private theorem fact985 : ¬(TopologyByExample.KCSpace (sp16)) :=
  have _h2167 : Nonempty (sp28) := condition983
  propLogic46 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp28)))
private theorem fact986 : ¬(T2Space (sp16)) :=
  have _h2170 : Nonempty (sp28) := condition983
  propLogic46 _ («conditional_rule.closed-extension-not-t2» (X := (sp28)))
private theorem fact987 : TopologyByExample.DSpace (sp16) :=
  propLogic45 _ _ fact366 («conditional_rule.closed-extension-d-space» (X := (sp28)))
private theorem fact988 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic43 _ _ fact367 («conditional_rule.closed-extension-well-filtered» (X := (sp28)))
private theorem fact989 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic43 _ _ fact368 («conditional_rule.closed-extension-sober» (X := (sp28)))
private theorem fact990 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic95 _ _ fact369 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp28)))
private theorem fact991 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic96 _ _ _ fact370 («conditional_rule.closed-extension-scott» (X := (sp28)))
private theorem fact992 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic43 _ _ fact371 («conditional_rule.closed-extension-b-space» (X := (sp28)))
private theorem fact993 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic43 _ _ fact372 («conditional_rule.closed-extension-c-space» (X := (sp28)))
private theorem fact994 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic45 _ _ fact373 («conditional_rule.closed-extension-core-compact» (X := (sp28)))
private theorem fact995 : ¬(CompactSpace (sp16)) :=
  propLogic43 _ _ fact374 («conditional_rule.closed-extension-compact» (X := (sp28)))
private theorem fact996 : LocallyCompactSpace (sp16) :=
  propLogic45 _ _ fact375 («conditional_rule.closed-extension-locally-compact» (X := (sp28)))
private theorem fact997 : PrespectralSpace (sp16) :=
  propLogic45 _ _ fact376 («conditional_rule.closed-extension-compact-open-basis» (X := (sp28)))
private theorem fact998 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic43 _ _ fact377 («conditional_rule.closed-extension-coherent» (X := (sp28)))
private theorem fact999 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic43 _ _ fact378 («conditional_rule.closed-extension-noetherian» (X := (sp28)))
private theorem fact1000 : ¬(ZeroDimensionalSpace (sp16)) :=
  have _h2199 : Nonempty (sp28) := condition983
  propLogic46 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp28)))
private theorem fact1001 : ¬(Finite (sp16)) :=
  propLogic43 _ _ fact380 («conditional_rule.closed-extension-finite» (X := (sp28)))
private theorem fact1002 : Countable (sp16) :=
  propLogic45 _ _ fact381 («conditional_rule.closed-extension-countable» (X := (sp28)))
private theorem fact1003 : ¬(FirstCountableTopology (sp16)) :=
  propLogic43 _ _ fact382 («conditional_rule.closed-extension-first-countable» (X := (sp28)))
private theorem fact1004 : ¬(SecondCountableTopology (sp16)) :=
  propLogic43 _ _ fact383 («conditional_rule.closed-extension-second-countable» (X := (sp28)))
private theorem fact1005 : BaireSpace (sp16) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp28)))
private theorem fact1006 : T0Space (sp16) :=
  propLogic45 _ _ fact385 («conditional_rule.closed-extension-t0» (X := (sp28)))
private theorem fact1007 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic43 _ _ fact386 («conditional_rule.closed-extension-t-d» (X := (sp9)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1008 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := by
  have h2218 : Nonempty TopologyByExample.PosetTwoZeros := condition117
  let : Nonempty TopologyByExample.PosetTwoZeros := h2218
  have h2219 : Nonempty TopologyByExample.NatTopScottSpace := condition329
  let : Nonempty TopologyByExample.NatTopScottSpace := h2219
  have h2217 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h2217
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1009 : Nonempty (sp9) := by
  have h2220 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := condition1008
  let : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := h2220
  have h2216 : Nonempty (sp9) := inferInstance
  exact h2216
private theorem fact1010 : ¬(T1Space (sp4)) :=
  have _h2221 : Nonempty (sp9) := condition1009
  propLogic46 _ («conditional_rule.closed-extension-not-t1» (X := (sp9)))
private theorem fact1011 : ¬(TopologyByExample.KCSpace (sp4)) :=
  have _h2224 : Nonempty (sp9) := condition1009
  propLogic46 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp9)))
private theorem fact1012 : ¬(T2Space (sp4)) :=
  have _h2227 : Nonempty (sp9) := condition1009
  propLogic46 _ («conditional_rule.closed-extension-not-t2» (X := (sp9)))
private theorem fact1013 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic43 _ _ fact390 («conditional_rule.closed-extension-d-space» (X := (sp9)))
private theorem fact1014 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic43 _ _ fact391 («conditional_rule.closed-extension-well-filtered» (X := (sp9)))
private theorem fact1015 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic43 _ _ fact392 («conditional_rule.closed-extension-sober» (X := (sp9)))
private theorem fact1016 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic95 _ _ fact393 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp9)))
private theorem fact1017 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic96 _ _ _ fact394 («conditional_rule.closed-extension-scott» (X := (sp9)))
private theorem fact1018 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic43 _ _ fact395 («conditional_rule.closed-extension-b-space» (X := (sp9)))
private theorem fact1019 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic43 _ _ fact396 («conditional_rule.closed-extension-c-space» (X := (sp9)))
private theorem fact1020 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic45 _ _ fact397 («conditional_rule.closed-extension-core-compact» (X := (sp9)))
private theorem fact1021 : CompactSpace (sp4) :=
  propLogic45 _ _ fact399 («conditional_rule.closed-extension-compact» (X := (sp9)))
private theorem fact1022 : LocallyCompactSpace (sp4) :=
  propLogic45 _ _ fact400 («conditional_rule.closed-extension-locally-compact» (X := (sp9)))
private theorem fact1023 : PrespectralSpace (sp4) :=
  propLogic45 _ _ fact401 («conditional_rule.closed-extension-compact-open-basis» (X := (sp9)))
private theorem fact1024 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic43 _ _ fact402 («conditional_rule.closed-extension-coherent» (X := (sp9)))
private theorem fact1025 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic43 _ _ fact403 («conditional_rule.closed-extension-noetherian» (X := (sp9)))
private theorem fact1026 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h2256 : Nonempty (sp9) := condition1009
  propLogic46 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp9)))
private theorem fact1027 : ¬(Finite (sp4)) :=
  propLogic43 _ _ fact405 («conditional_rule.closed-extension-finite» (X := (sp9)))
private theorem fact1028 : Countable (sp4) :=
  propLogic45 _ _ fact406 («conditional_rule.closed-extension-countable» (X := (sp9)))
private theorem fact1029 : ¬(FirstCountableTopology (sp4)) :=
  propLogic43 _ _ fact407 («conditional_rule.closed-extension-first-countable» (X := (sp9)))
private theorem fact1030 : ¬(SecondCountableTopology (sp4)) :=
  propLogic43 _ _ fact408 («conditional_rule.closed-extension-second-countable» (X := (sp9)))
private theorem fact1031 : BaireSpace (sp4) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp9)))
private theorem fact1032 : T0Space (sp4) :=
  propLogic45 _ _ fact410 («conditional_rule.closed-extension-t0» (X := (sp9)))
private theorem fact1033 : TopologyByExample.TDSpace (sp17) :=
  propLogic45 _ _ fact411 («conditional_rule.closed-extension-t-d» (X := (sp29)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1034 : Nonempty (sp29) := by
  have h2274 : Nonempty TopologyByExample.PosetTwoZeros := condition117
  let : Nonempty TopologyByExample.PosetTwoZeros := h2274
  have h2273 : Nonempty (sp29) := inferInstance
  exact h2273
private theorem fact1035 : ¬(T1Space (sp17)) :=
  have _h2275 : Nonempty (sp29) := condition1034
  propLogic46 _ («conditional_rule.closed-extension-not-t1» (X := (sp29)))
private theorem fact1036 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have _h2278 : Nonempty (sp29) := condition1034
  propLogic46 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp29)))
private theorem fact1037 : ¬(T2Space (sp17)) :=
  have _h2281 : Nonempty (sp29) := condition1034
  propLogic46 _ («conditional_rule.closed-extension-not-t2» (X := (sp29)))
private theorem fact1038 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic43 _ _ fact415 («conditional_rule.closed-extension-d-space» (X := (sp29)))
private theorem fact1039 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic43 _ _ fact416 («conditional_rule.closed-extension-well-filtered» (X := (sp29)))
private theorem fact1040 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic43 _ _ fact417 («conditional_rule.closed-extension-sober» (X := (sp29)))
private theorem fact1041 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic95 _ _ fact418 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp29)))
private theorem fact1042 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic96 _ _ _ fact419 («conditional_rule.closed-extension-scott» (X := (sp29)))
private theorem fact1043 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic43 _ _ fact420 («conditional_rule.closed-extension-b-space» (X := (sp29)))
private theorem fact1044 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic43 _ _ fact421 («conditional_rule.closed-extension-c-space» (X := (sp29)))
private theorem fact1045 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic45 _ _ fact422 («conditional_rule.closed-extension-core-compact» (X := (sp29)))
private theorem fact1046 : CompactSpace (sp17) :=
  propLogic45 _ _ fact423 («conditional_rule.closed-extension-compact» (X := (sp29)))
private theorem fact1047 : LocallyCompactSpace (sp17) :=
  propLogic45 _ _ fact424 («conditional_rule.closed-extension-locally-compact» (X := (sp29)))
private theorem fact1048 : PrespectralSpace (sp17) :=
  propLogic45 _ _ fact425 («conditional_rule.closed-extension-compact-open-basis» (X := (sp29)))
private theorem fact1049 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic43 _ _ fact426 («conditional_rule.closed-extension-coherent» (X := (sp29)))
private theorem fact1050 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic43 _ _ fact427 («conditional_rule.closed-extension-noetherian» (X := (sp29)))
private theorem fact1051 : ¬(ZeroDimensionalSpace (sp17)) :=
  have _h2310 : Nonempty (sp29) := condition1034
  propLogic46 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp29)))
private theorem fact1052 : ¬(Finite (sp17)) :=
  propLogic43 _ _ fact429 («conditional_rule.closed-extension-finite» (X := (sp29)))
private theorem fact1053 : Countable (sp17) :=
  propLogic45 _ _ fact430 («conditional_rule.closed-extension-countable» (X := (sp29)))
private theorem fact1054 : ¬(FirstCountableTopology (sp17)) :=
  propLogic43 _ _ fact431 («conditional_rule.closed-extension-first-countable» (X := (sp29)))
private theorem fact1055 : ¬(SecondCountableTopology (sp17)) :=
  propLogic43 _ _ fact432 («conditional_rule.closed-extension-second-countable» (X := (sp29)))
private theorem fact1056 : BaireSpace (sp17) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp29)))
private theorem fact1057 : T0Space (sp17) :=
  propLogic45 _ _ fact434 («conditional_rule.closed-extension-t0» (X := (sp29)))
private theorem fact1058 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic43 _ _ fact435 («conditional_rule.closed-extension-t-d» (X := (sp25)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1059 : Nonempty (sp25) := by
  have h2328 : Nonempty TopologyByExample.NatTopScottSpace := condition329
  let : Nonempty TopologyByExample.NatTopScottSpace := h2328
  have h2327 : Nonempty (sp25) := inferInstance
  exact h2327
private theorem fact1060 : ¬(T1Space (sp13)) :=
  have _h2329 : Nonempty (sp25) := condition1059
  propLogic46 _ («conditional_rule.closed-extension-not-t1» (X := (sp25)))
private theorem fact1061 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have _h2332 : Nonempty (sp25) := condition1059
  propLogic46 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp25)))
private theorem fact1062 : ¬(T2Space (sp13)) :=
  have _h2335 : Nonempty (sp25) := condition1059
  propLogic46 _ («conditional_rule.closed-extension-not-t2» (X := (sp25)))
private theorem fact1063 : TopologyByExample.DSpace (sp13) :=
  propLogic45 _ _ fact439 («conditional_rule.closed-extension-d-space» (X := (sp25)))
private theorem fact1064 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic43 _ _ fact440 («conditional_rule.closed-extension-well-filtered» (X := (sp25)))
private theorem fact1065 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic43 _ _ fact441 («conditional_rule.closed-extension-sober» (X := (sp25)))
private theorem fact1066 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic95 _ _ fact442 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp25)))
private theorem fact1067 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic96 _ _ _ fact443 («conditional_rule.closed-extension-scott» (X := (sp25)))
private theorem fact1068 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic43 _ _ fact444 («conditional_rule.closed-extension-b-space» (X := (sp25)))
private theorem fact1069 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic43 _ _ fact445 («conditional_rule.closed-extension-c-space» (X := (sp25)))
private theorem fact1070 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic45 _ _ fact446 («conditional_rule.closed-extension-core-compact» (X := (sp25)))
private theorem fact1071 : CompactSpace (sp13) :=
  propLogic45 _ _ fact448 («conditional_rule.closed-extension-compact» (X := (sp25)))
private theorem fact1072 : LocallyCompactSpace (sp13) :=
  propLogic45 _ _ fact449 («conditional_rule.closed-extension-locally-compact» (X := (sp25)))
private theorem fact1073 : PrespectralSpace (sp13) :=
  propLogic45 _ _ fact450 («conditional_rule.closed-extension-compact-open-basis» (X := (sp25)))
private theorem fact1074 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic43 _ _ fact451 («conditional_rule.closed-extension-coherent» (X := (sp25)))
private theorem fact1075 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic43 _ _ fact452 («conditional_rule.closed-extension-noetherian» (X := (sp25)))
private theorem fact1076 : ¬(ZeroDimensionalSpace (sp13)) :=
  have _h2364 : Nonempty (sp25) := condition1059
  propLogic46 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp25)))
private theorem fact1077 : ¬(Finite (sp13)) :=
  propLogic43 _ _ fact454 («conditional_rule.closed-extension-finite» (X := (sp25)))
private theorem fact1078 : Countable (sp13) :=
  propLogic45 _ _ fact455 («conditional_rule.closed-extension-countable» (X := (sp25)))
private theorem fact1079 : ¬(FirstCountableTopology (sp13)) :=
  propLogic43 _ _ fact456 («conditional_rule.closed-extension-first-countable» (X := (sp25)))
private theorem fact1080 : ¬(SecondCountableTopology (sp13)) :=
  propLogic43 _ _ fact457 («conditional_rule.closed-extension-second-countable» (X := (sp25)))
private theorem fact1081 : BaireSpace (sp13) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp25)))
private theorem fact1082 : T0Space (sp13) :=
  propLogic45 _ _ fact459 («conditional_rule.closed-extension-t0» (X := (sp25)))
private theorem fact1083 : TopologyByExample.TDSpace (sp32) :=
  propLogic45 _ _ Shared01.fact521 («conditional_rule.closed-extension-t-d» (X := (sp48)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1084 : Nonempty (sp48) := by
  have h2382 : Nonempty TopologyByExample.PosetTwoZeros := condition117
  let : Nonempty TopologyByExample.PosetTwoZeros := h2382
  have h2383 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h2383
  have h2381 : Nonempty (sp48) := inferInstance
  exact h2381
private theorem fact1085 : ¬(T1Space (sp32)) :=
  have _h2384 : Nonempty (sp48) := condition1084
  propLogic46 _ («conditional_rule.closed-extension-not-t1» (X := (sp48)))
private theorem fact1086 : ¬(TopologyByExample.KCSpace (sp32)) :=
  have _h2387 : Nonempty (sp48) := condition1084
  propLogic46 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp48)))
private theorem fact1087 : ¬(T2Space (sp32)) :=
  have _h2390 : Nonempty (sp48) := condition1084
  propLogic46 _ («conditional_rule.closed-extension-not-t2» (X := (sp48)))
private theorem fact1088 : TopologyByExample.DSpace (sp32) :=
  propLogic45 _ _ Shared01.fact512 («conditional_rule.closed-extension-d-space» (X := (sp48)))
private theorem fact1089 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic43 _ _ Shared01.fact530 («conditional_rule.closed-extension-well-filtered» (X := (sp48)))
private theorem fact1090 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic43 _ _ Shared01.fact517 («conditional_rule.closed-extension-sober» (X := (sp48)))
private theorem fact1091 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic95 _ _ fact118 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp48)))
private theorem fact1092 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic96 _ _ _ fact120 («conditional_rule.closed-extension-scott» (X := (sp48)))
private theorem fact1093 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic43 _ _ fact122 («conditional_rule.closed-extension-b-space» (X := (sp48)))
private theorem fact1094 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic43 _ _ fact124 («conditional_rule.closed-extension-c-space» (X := (sp48)))
private theorem fact1095 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic45 _ _ Shared01.fact510 («conditional_rule.closed-extension-core-compact» (X := (sp48)))
private theorem fact1096 : CompactSpace (sp32) :=
  propLogic45 _ _ fact447 («conditional_rule.closed-extension-compact» (X := (sp48)))
private theorem fact1097 : LocallyCompactSpace (sp32) :=
  propLogic45 _ _ Shared01.fact515 («conditional_rule.closed-extension-locally-compact» (X := (sp48)))
private theorem fact1098 : PrespectralSpace (sp32) :=
  propLogic45 _ _ Shared01.fact507 («conditional_rule.closed-extension-compact-open-basis» (X := (sp48)))
private theorem fact1099 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic43 _ _ Shared01.fact503 («conditional_rule.closed-extension-coherent» (X := (sp48)))
private theorem fact1100 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic43 _ _ fact131 («conditional_rule.closed-extension-noetherian» (X := (sp48)))
private theorem fact1101 : ¬(ZeroDimensionalSpace (sp32)) :=
  have _h2419 : Nonempty (sp48) := condition1084
  propLogic46 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp48)))
private theorem fact1102 : ¬(Finite (sp32)) :=
  propLogic43 _ _ fact134 («conditional_rule.closed-extension-finite» (X := (sp48)))
private theorem fact1103 : Countable (sp32) :=
  propLogic45 _ _ fact136 («conditional_rule.closed-extension-countable» (X := (sp48)))
private theorem fact1104 : ¬(FirstCountableTopology (sp32)) :=
  propLogic43 _ _ Shared01.fact513 («conditional_rule.closed-extension-first-countable» (X := (sp48)))
private theorem fact1105 : ¬(SecondCountableTopology (sp32)) :=
  propLogic43 _ _ Shared01.fact516 («conditional_rule.closed-extension-second-countable» (X := (sp48)))
private theorem fact1106 : BaireSpace (sp32) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp48)))
private theorem fact1107 : T0Space (sp32) :=
  propLogic45 _ _ Shared01.fact522 («conditional_rule.closed-extension-t0» (X := (sp48)))
private theorem fact1108 : TopologyByExample.TDSpace (sp20) :=
  propLogic45 _ _ fact460 («conditional_rule.closed-extension-t-d» (X := (sp40)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1109 : Nonempty (sp40) := by
  have h2437 : Nonempty ℚ := condition153
  let : Nonempty ℚ := h2437
  have h2436 : Nonempty (sp40) := inferInstance
  exact h2436
private theorem fact1110 : ¬(T1Space (sp20)) :=
  have _h2438 : Nonempty (sp40) := condition1109
  propLogic46 _ («conditional_rule.closed-extension-not-t1» (X := (sp40)))
private theorem fact1111 : ¬(TopologyByExample.KCSpace (sp20)) :=
  have _h2441 : Nonempty (sp40) := condition1109
  propLogic46 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp40)))
private theorem fact1112 : ¬(T2Space (sp20)) :=
  have _h2444 : Nonempty (sp40) := condition1109
  propLogic46 _ («conditional_rule.closed-extension-not-t2» (X := (sp40)))
private theorem fact1113 : ¬(TopologyByExample.DSpace (sp20)) :=
  propLogic43 _ _ fact464 («conditional_rule.closed-extension-d-space» (X := (sp40)))
private theorem fact1114 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic43 _ _ fact465 («conditional_rule.closed-extension-well-filtered» (X := (sp40)))
private theorem fact1115 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic43 _ _ fact466 («conditional_rule.closed-extension-sober» (X := (sp40)))
private theorem fact1116 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic95 _ _ fact467 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp40)))
private theorem fact1117 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic96 _ _ _ fact468 («conditional_rule.closed-extension-scott» (X := (sp40)))
private theorem fact1118 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic43 _ _ fact469 («conditional_rule.closed-extension-b-space» (X := (sp40)))
private theorem fact1119 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic43 _ _ fact470 («conditional_rule.closed-extension-c-space» (X := (sp40)))
private theorem fact1120 : ¬(TopologyByExample.CoreCompactSpace (sp20)) :=
  propLogic43 _ _ fact471 («conditional_rule.closed-extension-core-compact» (X := (sp40)))
private theorem fact1121 : ¬(CompactSpace (sp20)) :=
  propLogic43 _ _ fact472 («conditional_rule.closed-extension-compact» (X := (sp40)))
private theorem fact1122 : ¬(LocallyCompactSpace (sp20)) :=
  propLogic43 _ _ fact473 («conditional_rule.closed-extension-locally-compact» (X := (sp40)))
private theorem fact1123 : ¬(PrespectralSpace (sp20)) :=
  propLogic43 _ _ fact474 («conditional_rule.closed-extension-compact-open-basis» (X := (sp40)))
private theorem fact1124 : TopologyByExample.CoherentSpace (sp20) :=
  propLogic45 _ _ fact477 («conditional_rule.closed-extension-coherent» (X := (sp40)))
private theorem fact1125 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic43 _ _ fact478 («conditional_rule.closed-extension-noetherian» (X := (sp40)))
private theorem fact1126 : ¬(ZeroDimensionalSpace (sp20)) :=
  have _h2473 : Nonempty (sp40) := condition1109
  propLogic46 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp40)))
private theorem fact1127 : ¬(Finite (sp20)) :=
  propLogic43 _ _ fact480 («conditional_rule.closed-extension-finite» (X := (sp40)))
private theorem fact1128 : Countable (sp20) :=
  propLogic45 _ _ fact481 («conditional_rule.closed-extension-countable» (X := (sp40)))
private theorem fact1129 : ¬(FirstCountableTopology (sp20)) :=
  propLogic43 _ _ fact482 («conditional_rule.closed-extension-first-countable» (X := (sp40)))
private theorem fact1130 : ¬(SecondCountableTopology (sp20)) :=
  propLogic43 _ _ fact483 («conditional_rule.closed-extension-second-countable» (X := (sp40)))
private theorem fact1131 : BaireSpace (sp20) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp40)))
private theorem fact1132 : T0Space (sp20) :=
  propLogic45 _ _ fact485 («conditional_rule.closed-extension-t0» (X := (sp40)))
private theorem fact1133 : TopologyByExample.TDSpace (sp42) :=
  propLogic45 _ _ fact511 («conditional_rule.closed-extension-t-d» (X := (sp61)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1134 : Nonempty (sp61) := by
  have h2491 : Nonempty ℚ := condition153
  let : Nonempty ℚ := h2491
  have h2490 : Nonempty (sp61) := inferInstance
  exact h2490
private theorem fact1135 : ¬(T1Space (sp42)) :=
  have _h2492 : Nonempty (sp61) := condition1134
  propLogic46 _ («conditional_rule.closed-extension-not-t1» (X := (sp61)))
private theorem fact1136 : ¬(TopologyByExample.KCSpace (sp42)) :=
  have _h2495 : Nonempty (sp61) := condition1134
  propLogic46 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp61)))
private theorem fact1137 : ¬(T2Space (sp42)) :=
  have _h2498 : Nonempty (sp61) := condition1134
  propLogic46 _ («conditional_rule.closed-extension-not-t2» (X := (sp61)))
private theorem fact1138 : TopologyByExample.DSpace (sp42) :=
  propLogic45 _ _ fact515 («conditional_rule.closed-extension-d-space» (X := (sp61)))
private theorem fact1139 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic43 _ _ fact516 («conditional_rule.closed-extension-well-filtered» (X := (sp61)))
private theorem fact1140 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic43 _ _ fact517 («conditional_rule.closed-extension-sober» (X := (sp61)))
private theorem fact1141 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic95 _ _ fact518 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp61)))
private theorem fact1142 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic96 _ _ _ fact519 («conditional_rule.closed-extension-scott» (X := (sp61)))
private theorem fact1143 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic43 _ _ fact520 («conditional_rule.closed-extension-b-space» (X := (sp61)))
private theorem fact1144 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic43 _ _ fact521 («conditional_rule.closed-extension-c-space» (X := (sp61)))
private theorem fact1145 : ¬(TopologyByExample.CoreCompactSpace (sp42)) :=
  propLogic43 _ _ fact522 («conditional_rule.closed-extension-core-compact» (X := (sp61)))
private theorem fact1146 : ¬(CompactSpace (sp42)) :=
  propLogic43 _ _ fact523 («conditional_rule.closed-extension-compact» (X := (sp61)))
private theorem fact1147 : ¬(LocallyCompactSpace (sp42)) :=
  propLogic43 _ _ fact524 («conditional_rule.closed-extension-locally-compact» (X := (sp61)))
private theorem fact1148 : ¬(PrespectralSpace (sp42)) :=
  propLogic43 _ _ fact525 («conditional_rule.closed-extension-compact-open-basis» (X := (sp61)))
private theorem fact1149 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic45 _ _ fact526 («conditional_rule.closed-extension-coherent» (X := (sp61)))
private theorem fact1150 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic43 _ _ fact527 («conditional_rule.closed-extension-noetherian» (X := (sp61)))
private theorem fact1151 : ¬(ZeroDimensionalSpace (sp42)) :=
  have _h2527 : Nonempty (sp61) := condition1134
  propLogic46 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp61)))
private theorem fact1152 : ¬(Finite (sp42)) :=
  propLogic43 _ _ fact529 («conditional_rule.closed-extension-finite» (X := (sp61)))
private theorem fact1153 : Countable (sp42) :=
  propLogic45 _ _ fact530 («conditional_rule.closed-extension-countable» (X := (sp61)))
private theorem fact1154 : ¬(FirstCountableTopology (sp42)) :=
  propLogic43 _ _ fact531 («conditional_rule.closed-extension-first-countable» (X := (sp61)))
private theorem fact1155 : ¬(SecondCountableTopology (sp42)) :=
  propLogic43 _ _ fact532 («conditional_rule.closed-extension-second-countable» (X := (sp61)))
private theorem fact1156 : BaireSpace (sp42) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp61)))
private theorem fact1157 : T0Space (sp42) :=
  propLogic45 _ _ fact534 («conditional_rule.closed-extension-t0» (X := (sp61)))
private theorem fact1158 : ¬(TopologyByExample.TDSpace (sp56)) :=
  propLogic61 _ _ _ Shared03.fact398 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1159 : ¬(T1Space (sp56)) :=
  propLogic61 _ _ _ Shared03.fact828 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1160 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic61 _ _ _ Shared03.fact818 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1161 : ¬(T2Space (sp56)) :=
  propLogic61 _ _ _ Shared03.fact830 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1162 : TopologyByExample.DSpace (sp56) :=
  propLogic77 _ _ _ Shared00.fact24 Shared03.fact407 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1163 : TopologyByExample.WellFilteredSpace (sp56) :=
  propLogic77 _ _ _ Shared00.fact29 Shared03.fact409 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1164 : TopologyByExample.SoberSpace (sp56) :=
  propLogic77 _ _ _ Shared00.fact21 Shared03.fact408 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1165 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic56 _ _ _ Shared00.fact2 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1166 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic56 _ _ _ Shared00.fact28 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1167 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic56 _ _ _ Shared00.fact6 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1168 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic56 _ _ _ Shared00.fact5 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1169 : ¬(TopologyByExample.CoreCompactSpace (sp56)) :=
  propLogic56 _ _ _ Shared00.fact22 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1170 : ¬(CompactSpace (sp56)) :=
  propLogic56 _ _ _ Shared00.fact18 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1171 : ¬(LocallyCompactSpace (sp56)) :=
  propLogic56 _ _ _ Shared00.fact19 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1172 : ¬(PrespectralSpace (sp56)) :=
  propLogic56 _ _ _ Shared00.fact20 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1173 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic77 _ _ _ Shared00.fact14 Shared03.fact806 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1174 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic56 _ _ _ Shared00.fact26 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1175 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic61 _ _ _ Shared03.fact834 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1176 : ¬(Finite (sp56)) :=
  propLogic56 _ _ _ Shared00.fact25 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1177 : Countable (sp56) :=
  propLogic77 _ _ _ Shared00.fact3 Shared03.fact424 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1178 : ¬(FirstCountableTopology (sp56)) :=
  propLogic56 _ _ _ Shared00.fact1 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1179 : ¬(SecondCountableTopology (sp56)) :=
  propLogic56 _ _ _ Shared00.fact4 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1180 : BaireSpace (sp56) :=
  propLogic77 _ _ _ Shared00.fact8 Shared03.fact803 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1181 : T0Space (sp56) :=
  propLogic77 _ _ _ Shared00.fact10 Shared03.fact397 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1182 : TopologyByExample.TDSpace (sp58) :=
  propLogic45 _ _ Shared00.fact27 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.ArensSpace)))
private theorem fact1183 : ¬(T1Space (sp58)) :=
  have _h2592 : Nonempty TopologyByExample.ArensSpace := condition152
  propLogic46 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.ArensSpace)))
private theorem fact1184 : ¬(TopologyByExample.KCSpace (sp58)) :=
  have _h2595 : Nonempty TopologyByExample.ArensSpace := condition152
  propLogic46 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.ArensSpace)))
private theorem fact1185 : ¬(T2Space (sp58)) :=
  have _h2598 : Nonempty TopologyByExample.ArensSpace := condition152
  propLogic46 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.ArensSpace)))
private theorem fact1186 : TopologyByExample.DSpace (sp58) :=
  propLogic45 _ _ Shared00.fact24 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.ArensSpace)))
private theorem fact1187 : TopologyByExample.WellFilteredSpace (sp58) :=
  propLogic45 _ _ Shared00.fact29 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.ArensSpace)))
private theorem fact1188 : TopologyByExample.SoberSpace (sp58) :=
  propLogic45 _ _ Shared00.fact21 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.ArensSpace)))
private theorem fact1189 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic95 _ _ Shared00.fact2 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.ArensSpace)))
private theorem fact1190 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic96 _ _ _ Shared00.fact28 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.ArensSpace)))
private theorem fact1191 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic43 _ _ Shared00.fact6 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.ArensSpace)))
private theorem fact1192 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic43 _ _ Shared00.fact5 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.ArensSpace)))
private theorem fact1193 : ¬(TopologyByExample.CoreCompactSpace (sp58)) :=
  propLogic43 _ _ Shared00.fact22 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.ArensSpace)))
private theorem fact1194 : ¬(CompactSpace (sp58)) :=
  propLogic43 _ _ Shared00.fact18 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.ArensSpace)))
private theorem fact1195 : ¬(LocallyCompactSpace (sp58)) :=
  propLogic43 _ _ Shared00.fact19 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.ArensSpace)))
private theorem fact1196 : ¬(PrespectralSpace (sp58)) :=
  propLogic43 _ _ Shared00.fact20 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.ArensSpace)))
private theorem fact1197 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic45 _ _ Shared00.fact14 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.ArensSpace)))
private theorem fact1198 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic43 _ _ Shared00.fact26 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.ArensSpace)))
private theorem fact1199 : ¬(ZeroDimensionalSpace (sp58)) :=
  have _h2627 : Nonempty TopologyByExample.ArensSpace := condition152
  propLogic46 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.ArensSpace)))
private theorem fact1200 : ¬(Finite (sp58)) :=
  propLogic43 _ _ Shared00.fact25 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.ArensSpace)))
private theorem fact1201 : Countable (sp58) :=
  propLogic45 _ _ Shared00.fact3 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.ArensSpace)))
private theorem fact1202 : ¬(FirstCountableTopology (sp58)) :=
  propLogic43 _ _ Shared00.fact1 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.ArensSpace)))
private theorem fact1203 : ¬(SecondCountableTopology (sp58)) :=
  propLogic43 _ _ Shared00.fact4 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.ArensSpace)))
private theorem fact1204 : BaireSpace (sp58) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.ArensSpace)))
private theorem fact1205 : T0Space (sp58) :=
  propLogic45 _ _ Shared00.fact10 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.ArensSpace)))
private theorem fact1206 : CompactSpace (sp59) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.ArensSpace)))
private theorem fact1207 : BaireSpace (sp59) :=
  propLogic45 _ _ Shared00.fact8 («conditional_rule.open-extension-baire» (X := (TopologyByExample.ArensSpace)))
private theorem fact1208 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic43 _ _ fact608 («conditional_rule.closed-extension-t-d» (X := (sp10)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1209 : Nonempty (sp10) := by
  have h2649 : Nonempty TopologyByExample.NatTopScottSpace := condition329
  let : Nonempty TopologyByExample.NatTopScottSpace := h2649
  have h2648 : Nonempty (sp10) := inferInstance
  exact h2648
private theorem fact1210 : ¬(T1Space (sp5)) :=
  have _h2650 : Nonempty (sp10) := condition1209
  propLogic46 _ («conditional_rule.closed-extension-not-t1» (X := (sp10)))
private theorem fact1211 : ¬(TopologyByExample.KCSpace (sp5)) :=
  have _h2653 : Nonempty (sp10) := condition1209
  propLogic46 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp10)))
private theorem fact1212 : ¬(T2Space (sp5)) :=
  have _h2656 : Nonempty (sp10) := condition1209
  propLogic46 _ («conditional_rule.closed-extension-not-t2» (X := (sp10)))
private theorem fact1213 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic43 _ _ fact613 («conditional_rule.closed-extension-d-space» (X := (sp10)))
private theorem fact1214 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic43 _ _ fact615 («conditional_rule.closed-extension-well-filtered» (X := (sp10)))
private theorem fact1215 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic43 _ _ fact617 («conditional_rule.closed-extension-sober» (X := (sp10)))
private theorem fact1216 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic95 _ _ fact618 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp10)))
private theorem fact1217 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic96 _ _ _ fact620 («conditional_rule.closed-extension-scott» (X := (sp10)))
private theorem fact1218 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic43 _ _ fact622 («conditional_rule.closed-extension-b-space» (X := (sp10)))
private theorem fact1219 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic43 _ _ fact624 («conditional_rule.closed-extension-c-space» (X := (sp10)))
private theorem fact1220 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic45 _ _ fact626 («conditional_rule.closed-extension-core-compact» (X := (sp10)))
private theorem fact1221 : ¬(CompactSpace (sp5)) :=
  propLogic43 _ _ fact628 («conditional_rule.closed-extension-compact» (X := (sp10)))
private theorem fact1222 : LocallyCompactSpace (sp5) :=
  propLogic45 _ _ fact630 («conditional_rule.closed-extension-locally-compact» (X := (sp10)))
private theorem fact1223 : PrespectralSpace (sp5) :=
  propLogic45 _ _ fact632 («conditional_rule.closed-extension-compact-open-basis» (X := (sp10)))
private theorem fact1224 : TopologyByExample.CoherentSpace (sp5) :=
  propLogic45 _ _ fact634 («conditional_rule.closed-extension-coherent» (X := (sp10)))
private theorem fact1225 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic43 _ _ fact636 («conditional_rule.closed-extension-noetherian» (X := (sp10)))
private theorem fact1226 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h2685 : Nonempty (sp10) := condition1209
  propLogic46 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp10)))
private theorem fact1227 : ¬(Finite (sp5)) :=
  propLogic43 _ _ fact638 («conditional_rule.closed-extension-finite» (X := (sp10)))
private theorem fact1228 : Countable (sp5) :=
  propLogic45 _ _ fact640 («conditional_rule.closed-extension-countable» (X := (sp10)))
private theorem fact1229 : ¬(FirstCountableTopology (sp5)) :=
  propLogic43 _ _ fact642 («conditional_rule.closed-extension-first-countable» (X := (sp10)))
private theorem fact1230 : ¬(SecondCountableTopology (sp5)) :=
  propLogic43 _ _ fact644 («conditional_rule.closed-extension-second-countable» (X := (sp10)))
private theorem fact1231 : BaireSpace (sp5) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp10)))
private theorem fact1232 : T0Space (sp5) :=
  propLogic45 _ _ fact648 («conditional_rule.closed-extension-t0» (X := (sp10)))
private theorem fact1233 : TopologyByExample.TDSpace (sp15) :=
  propLogic45 _ _ fact649 («conditional_rule.closed-extension-t-d» (X := (sp27)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1234 : Nonempty (sp27) := by
  have h2703 : Nonempty TopologyByExample.KhalimskyLine := condition705
  let : Nonempty TopologyByExample.KhalimskyLine := h2703
  have h2702 : Nonempty (sp27) := inferInstance
  exact h2702
private theorem fact1235 : ¬(T1Space (sp15)) :=
  have _h2704 : Nonempty (sp27) := condition1234
  propLogic46 _ («conditional_rule.closed-extension-not-t1» (X := (sp27)))
private theorem fact1236 : ¬(TopologyByExample.KCSpace (sp15)) :=
  have _h2707 : Nonempty (sp27) := condition1234
  propLogic46 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp27)))
private theorem fact1237 : ¬(T2Space (sp15)) :=
  have _h2710 : Nonempty (sp27) := condition1234
  propLogic46 _ («conditional_rule.closed-extension-not-t2» (X := (sp27)))
private theorem fact1238 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic43 _ _ fact612 («conditional_rule.closed-extension-d-space» (X := (sp27)))
private theorem fact1239 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic43 _ _ fact614 («conditional_rule.closed-extension-well-filtered» (X := (sp27)))
private theorem fact1240 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic43 _ _ fact616 («conditional_rule.closed-extension-sober» (X := (sp27)))
private theorem fact1241 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic95 _ _ fact653 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp27)))
private theorem fact1242 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic96 _ _ _ fact619 («conditional_rule.closed-extension-scott» (X := (sp27)))
private theorem fact1243 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic43 _ _ fact621 («conditional_rule.closed-extension-b-space» (X := (sp27)))
private theorem fact1244 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic43 _ _ fact623 («conditional_rule.closed-extension-c-space» (X := (sp27)))
private theorem fact1245 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic45 _ _ fact625 («conditional_rule.closed-extension-core-compact» (X := (sp27)))
private theorem fact1246 : ¬(CompactSpace (sp15)) :=
  propLogic43 _ _ fact627 («conditional_rule.closed-extension-compact» (X := (sp27)))
private theorem fact1247 : LocallyCompactSpace (sp15) :=
  propLogic45 _ _ fact629 («conditional_rule.closed-extension-locally-compact» (X := (sp27)))
private theorem fact1248 : PrespectralSpace (sp15) :=
  propLogic45 _ _ fact631 («conditional_rule.closed-extension-compact-open-basis» (X := (sp27)))
private theorem fact1249 : TopologyByExample.CoherentSpace (sp15) :=
  propLogic45 _ _ fact633 («conditional_rule.closed-extension-coherent» (X := (sp27)))
private theorem fact1250 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic43 _ _ fact635 («conditional_rule.closed-extension-noetherian» (X := (sp27)))
private theorem fact1251 : ¬(ZeroDimensionalSpace (sp15)) :=
  have _h2739 : Nonempty (sp27) := condition1234
  propLogic46 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp27)))
private theorem fact1252 : ¬(Finite (sp15)) :=
  propLogic43 _ _ fact655 («conditional_rule.closed-extension-finite» (X := (sp27)))
private theorem fact1253 : Countable (sp15) :=
  propLogic45 _ _ fact639 («conditional_rule.closed-extension-countable» (X := (sp27)))
private theorem fact1254 : ¬(FirstCountableTopology (sp15)) :=
  propLogic43 _ _ fact641 («conditional_rule.closed-extension-first-countable» (X := (sp27)))
private theorem fact1255 : ¬(SecondCountableTopology (sp15)) :=
  propLogic43 _ _ fact643 («conditional_rule.closed-extension-second-countable» (X := (sp27)))
private theorem fact1256 : BaireSpace (sp15) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp27)))
private theorem fact1257 : T0Space (sp15) :=
  propLogic45 _ _ fact647 («conditional_rule.closed-extension-t0» (X := (sp27)))
private theorem fact1258 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic43 _ _ fact656 («conditional_rule.closed-extension-t-d» (X := (sp23)))
private theorem fact1259 : ¬(T1Space (sp11)) :=
  have _h2756 : Nonempty (sp23) := condition706
  propLogic46 _ («conditional_rule.closed-extension-not-t1» (X := (sp23)))
private theorem fact1260 : ¬(TopologyByExample.KCSpace (sp11)) :=
  have _h2759 : Nonempty (sp23) := condition706
  propLogic46 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp23)))
private theorem fact1261 : ¬(T2Space (sp11)) :=
  have _h2762 : Nonempty (sp23) := condition706
  propLogic46 _ («conditional_rule.closed-extension-not-t2» (X := (sp23)))
private theorem fact1262 : TopologyByExample.DSpace (sp11) :=
  propLogic45 _ _ fact660 («conditional_rule.closed-extension-d-space» (X := (sp23)))
private theorem fact1263 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic43 _ _ fact661 («conditional_rule.closed-extension-well-filtered» (X := (sp23)))
private theorem fact1264 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic43 _ _ fact662 («conditional_rule.closed-extension-sober» (X := (sp23)))
private theorem fact1265 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic95 _ _ fact663 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp23)))
private theorem fact1266 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic96 _ _ _ fact664 («conditional_rule.closed-extension-scott» (X := (sp23)))
private theorem fact1267 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic43 _ _ fact665 («conditional_rule.closed-extension-b-space» (X := (sp23)))
private theorem fact1268 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic43 _ _ fact666 («conditional_rule.closed-extension-c-space» (X := (sp23)))
private theorem fact1269 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic45 _ _ fact667 («conditional_rule.closed-extension-core-compact» (X := (sp23)))
private theorem fact1270 : ¬(CompactSpace (sp11)) :=
  propLogic43 _ _ fact668 («conditional_rule.closed-extension-compact» (X := (sp23)))
private theorem fact1271 : LocallyCompactSpace (sp11) :=
  propLogic45 _ _ fact669 («conditional_rule.closed-extension-locally-compact» (X := (sp23)))
private theorem fact1272 : PrespectralSpace (sp11) :=
  propLogic45 _ _ fact670 («conditional_rule.closed-extension-compact-open-basis» (X := (sp23)))
private theorem fact1273 : TopologyByExample.CoherentSpace (sp11) :=
  propLogic45 _ _ fact671 («conditional_rule.closed-extension-coherent» (X := (sp23)))
private theorem fact1274 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic43 _ _ fact672 («conditional_rule.closed-extension-noetherian» (X := (sp23)))
private theorem fact1275 : ¬(ZeroDimensionalSpace (sp11)) :=
  have _h2791 : Nonempty (sp23) := condition706
  propLogic46 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp23)))
private theorem fact1276 : ¬(Finite (sp11)) :=
  propLogic43 _ _ fact674 («conditional_rule.closed-extension-finite» (X := (sp23)))
private theorem fact1277 : Countable (sp11) :=
  propLogic45 _ _ fact675 («conditional_rule.closed-extension-countable» (X := (sp23)))
private theorem fact1278 : ¬(FirstCountableTopology (sp11)) :=
  propLogic43 _ _ fact676 («conditional_rule.closed-extension-first-countable» (X := (sp23)))
private theorem fact1279 : ¬(SecondCountableTopology (sp11)) :=
  propLogic43 _ _ fact677 («conditional_rule.closed-extension-second-countable» (X := (sp23)))
private theorem fact1280 : BaireSpace (sp11) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp23)))
private theorem fact1281 : T0Space (sp11) :=
  propLogic45 _ _ fact679 («conditional_rule.closed-extension-t0» (X := (sp23)))
private theorem fact1282 : TopologyByExample.TDSpace (sp31) :=
  propLogic45 _ _ fact680 («conditional_rule.closed-extension-t-d» (X := (sp47)))
private theorem fact1283 : ¬(T1Space (sp31)) :=
  have _h2808 : Nonempty (sp47) := condition731
  propLogic46 _ («conditional_rule.closed-extension-not-t1» (X := (sp47)))
private theorem fact1284 : ¬(TopologyByExample.KCSpace (sp31)) :=
  have _h2811 : Nonempty (sp47) := condition731
  propLogic46 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp47)))
private theorem fact1285 : ¬(T2Space (sp31)) :=
  have _h2814 : Nonempty (sp47) := condition731
  propLogic46 _ («conditional_rule.closed-extension-not-t2» (X := (sp47)))
private theorem fact1286 : TopologyByExample.DSpace (sp31) :=
  propLogic45 _ _ fact684 («conditional_rule.closed-extension-d-space» (X := (sp47)))
private theorem fact1287 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic43 _ _ fact685 («conditional_rule.closed-extension-well-filtered» (X := (sp47)))
private theorem fact1288 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic43 _ _ fact686 («conditional_rule.closed-extension-sober» (X := (sp47)))
private theorem fact1289 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic95 _ _ fact687 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp47)))
private theorem fact1290 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic96 _ _ _ fact688 («conditional_rule.closed-extension-scott» (X := (sp47)))
private theorem fact1291 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic43 _ _ fact689 («conditional_rule.closed-extension-b-space» (X := (sp47)))
private theorem fact1292 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic43 _ _ fact690 («conditional_rule.closed-extension-c-space» (X := (sp47)))
private theorem fact1293 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic45 _ _ fact691 («conditional_rule.closed-extension-core-compact» (X := (sp47)))
private theorem fact1294 : ¬(CompactSpace (sp31)) :=
  propLogic43 _ _ fact692 («conditional_rule.closed-extension-compact» (X := (sp47)))
private theorem fact1295 : LocallyCompactSpace (sp31) :=
  propLogic45 _ _ fact693 («conditional_rule.closed-extension-locally-compact» (X := (sp47)))
private theorem fact1296 : PrespectralSpace (sp31) :=
  propLogic45 _ _ fact694 («conditional_rule.closed-extension-compact-open-basis» (X := (sp47)))
private theorem fact1297 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic45 _ _ fact695 («conditional_rule.closed-extension-coherent» (X := (sp47)))
private theorem fact1298 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic43 _ _ fact696 («conditional_rule.closed-extension-noetherian» (X := (sp47)))
private theorem fact1299 : ¬(ZeroDimensionalSpace (sp31)) :=
  have _h2843 : Nonempty (sp47) := condition731
  propLogic46 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp47)))
private theorem fact1300 : ¬(Finite (sp31)) :=
  propLogic43 _ _ fact698 («conditional_rule.closed-extension-finite» (X := (sp47)))
private theorem fact1301 : Countable (sp31) :=
  propLogic45 _ _ fact699 («conditional_rule.closed-extension-countable» (X := (sp47)))
private theorem fact1302 : ¬(FirstCountableTopology (sp31)) :=
  propLogic43 _ _ fact700 («conditional_rule.closed-extension-first-countable» (X := (sp47)))
private theorem fact1303 : ¬(SecondCountableTopology (sp31)) :=
  propLogic43 _ _ fact701 («conditional_rule.closed-extension-second-countable» (X := (sp47)))
private theorem fact1304 : BaireSpace (sp31) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp47)))
private theorem fact1305 : T0Space (sp31) :=
  propLogic45 _ _ fact703 («conditional_rule.closed-extension-t0» (X := (sp47)))
private theorem fact1306 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic38 _ _ fact704 («conditional_rule.closed-extension-t-d» (X := (sp14)))
private theorem fact1307 : ¬(T1Space (sp6)) :=
  propLogic1 _ _ fact1306 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp6)))
private theorem fact1308 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic38 _ _ fact711 («conditional_rule.closed-extension-well-filtered» (X := (sp14)))
private theorem fact1309 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic0 _ _ fact1308 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp6)))
private theorem fact1310 : TopologyByExample.PathPreconnectedSpace (sp6) :=
  propLogic33 _ («conditional_rule.closed-extension-path-connected» (X := (sp14)))
private theorem fact1311 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp14)) :=
  have _h2870 : Nonempty (sp23) := condition706
  propLogic46 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp23)))
private theorem fact1312 : ¬(TopologyByExample.ArcConnectedSpace (sp6)) :=
  propLogic40 _ _ fact1311 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp14)))
private theorem fact1313 : ¬(T2Space (sp6)) :=
  propLogic19 _ _ _ fact1310 fact1312 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp6)))
private theorem fact1314 : TopologyByExample.DSpace (sp6) :=
  propLogic37 _ _ fact710 («conditional_rule.closed-extension-d-space» (X := (sp14)))
private theorem fact1315 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic38 _ _ fact712 («conditional_rule.closed-extension-sober» (X := (sp14)))
private theorem fact1316 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic40 _ _ fact713 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp14)))
private theorem fact1317 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic97 _ _ _ fact714 («conditional_rule.closed-extension-scott» (X := (sp14)))
private theorem fact1318 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic38 _ _ fact715 («conditional_rule.closed-extension-b-space» (X := (sp14)))
private theorem fact1319 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic38 _ _ fact716 («conditional_rule.closed-extension-c-space» (X := (sp14)))
private theorem fact1320 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic37 _ _ fact717 («conditional_rule.closed-extension-core-compact» (X := (sp14)))
private theorem fact1321 : CompactSpace (sp6) :=
  propLogic37 _ _ fact718 («conditional_rule.closed-extension-compact» (X := (sp14)))
private theorem fact1322 : LocallyCompactSpace (sp6) :=
  propLogic37 _ _ fact719 («conditional_rule.closed-extension-locally-compact» (X := (sp14)))
private theorem fact1323 : PrespectralSpace (sp6) :=
  propLogic37 _ _ fact720 («conditional_rule.closed-extension-compact-open-basis» (X := (sp14)))
private theorem fact1324 : TopologyByExample.CoherentSpace (sp6) :=
  propLogic37 _ _ fact721 («conditional_rule.closed-extension-coherent» (X := (sp14)))
private theorem fact1325 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic38 _ _ fact722 («conditional_rule.closed-extension-noetherian» (X := (sp14)))
private theorem fact1326 : LocallyPathConnectedSpace (sp6) :=
  propLogic33 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp14)))
private theorem fact1327 : LocallyConnectedSpace (sp6) :=
  propLogic3 _ _ fact1326 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp6)))
private theorem fact1328 : CountablyCompactSpace (sp14) :=
  propLogic33 _ («conditional_rule.open-extension-countably-compact» (X := (sp23)))
private theorem fact1329 : CountablyCompactSpace (sp6) :=
  propLogic37 _ _ fact1328 («conditional_rule.closed-extension-countably-compact» (X := (sp14)))
private theorem fact1330 : ¬(FirstCountableTopology (sp6)) :=
  propLogic38 _ _ fact726 («conditional_rule.closed-extension-first-countable» (X := (sp14)))
private theorem fact1331 : ¬(PerfectlyNormalSpace (sp6)) :=
  propLogic11 _ _ _ fact1329 fact1330 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp6)))
private theorem fact1332 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic11 _ _ _ fact1327 fact1331 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp6)))
private theorem fact1333 : ¬(Finite (sp6)) :=
  propLogic38 _ _ fact724 («conditional_rule.closed-extension-finite» (X := (sp14)))
private theorem fact1334 : Countable (sp6) :=
  propLogic37 _ _ fact725 («conditional_rule.closed-extension-countable» (X := (sp14)))
private theorem fact1335 : ¬(SecondCountableTopology (sp6)) :=
  propLogic38 _ _ fact727 («conditional_rule.closed-extension-second-countable» (X := (sp14)))
private theorem fact1336 : BaireSpace (sp6) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp14)))
private theorem fact1337 : T0Space (sp6) :=
  propLogic37 _ _ fact729 («conditional_rule.closed-extension-t0» (X := (sp14)))
private theorem fact1338 : TopologyByExample.TDSpace (sp18) :=
  propLogic37 _ _ fact730 («conditional_rule.closed-extension-t-d» (X := (sp33)))
private theorem fact1339 : Countable (sp18) :=
  propLogic37 _ _ fact750 («conditional_rule.closed-extension-countable» (X := (sp33)))
private theorem fact1340 : TopologyByExample.UltraconnectedSpace (sp33) :=
  propLogic33 _ («conditional_rule.open-extension-ultraconnected» (X := (sp47)))
private theorem fact1341 : TopologyByExample.UltraconnectedSpace (sp18) :=
  propLogic37 _ _ fact1340 («conditional_rule.closed-extension-ultraconnected» (X := (sp33)))
private theorem fact1342 : NormalSpace (sp18) :=
  propLogic3 _ _ fact1341 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (sp18)))
private theorem fact1343 : CountablyCompactSpace (sp33) :=
  propLogic33 _ («conditional_rule.open-extension-countably-compact» (X := (sp47)))
private theorem fact1344 : CountablyCompactSpace (sp18) :=
  propLogic37 _ _ fact1343 («conditional_rule.closed-extension-countably-compact» (X := (sp33)))
private theorem fact1345 : ¬(FirstCountableTopology (sp18)) :=
  propLogic38 _ _ fact751 («conditional_rule.closed-extension-first-countable» (X := (sp33)))
private theorem fact1346 : ¬(PerfectlyNormalSpace (sp18)) :=
  propLogic11 _ _ _ fact1344 fact1345 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp18)))
private theorem fact1347 : ¬(T1Space (sp18)) :=
  propLogic57 _ _ _ _ fact1339 fact1342 fact1346 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (sp18)))
private theorem fact1348 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic38 _ _ fact736 («conditional_rule.closed-extension-well-filtered» (X := (sp33)))
private theorem fact1349 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic0 _ _ fact1348 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp18)))
private theorem fact1350 : TopologyByExample.PathPreconnectedSpace (sp18) :=
  propLogic33 _ («conditional_rule.closed-extension-path-connected» (X := (sp33)))
private theorem fact1351 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp33)) :=
  have _h2951 : Nonempty (sp47) := condition731
  propLogic46 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp47)))
private theorem fact1352 : ¬(TopologyByExample.ArcConnectedSpace (sp18)) :=
  propLogic40 _ _ fact1351 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp33)))
private theorem fact1353 : ¬(T2Space (sp18)) :=
  propLogic19 _ _ _ fact1350 fact1352 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp18)))
private theorem fact1354 : TopologyByExample.DSpace (sp18) :=
  propLogic37 _ _ fact735 («conditional_rule.closed-extension-d-space» (X := (sp33)))
private theorem fact1355 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic38 _ _ fact737 («conditional_rule.closed-extension-sober» (X := (sp33)))
private theorem fact1356 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic40 _ _ fact738 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp33)))
private theorem fact1357 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic97 _ _ _ fact739 («conditional_rule.closed-extension-scott» (X := (sp33)))
private theorem fact1358 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic38 _ _ fact740 («conditional_rule.closed-extension-b-space» (X := (sp33)))
private theorem fact1359 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic38 _ _ fact741 («conditional_rule.closed-extension-c-space» (X := (sp33)))
private theorem fact1360 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic37 _ _ fact742 («conditional_rule.closed-extension-core-compact» (X := (sp33)))
private theorem fact1361 : CompactSpace (sp18) :=
  propLogic37 _ _ fact743 («conditional_rule.closed-extension-compact» (X := (sp33)))
private theorem fact1362 : LocallyCompactSpace (sp18) :=
  propLogic37 _ _ fact744 («conditional_rule.closed-extension-locally-compact» (X := (sp33)))
private theorem fact1363 : PrespectralSpace (sp18) :=
  propLogic37 _ _ fact745 («conditional_rule.closed-extension-compact-open-basis» (X := (sp33)))
private theorem fact1364 : TopologyByExample.CoherentSpace (sp18) :=
  propLogic37 _ _ fact746 («conditional_rule.closed-extension-coherent» (X := (sp33)))
private theorem fact1365 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic38 _ _ fact747 («conditional_rule.closed-extension-noetherian» (X := (sp33)))
private theorem fact1366 : LocallyPathConnectedSpace (sp18) :=
  propLogic33 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp33)))
private theorem fact1367 : LocallyConnectedSpace (sp18) :=
  propLogic3 _ _ fact1366 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp18)))
private theorem fact1368 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic11 _ _ _ fact1367 fact1346 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp18)))
private theorem fact1369 : ¬(Finite (sp18)) :=
  propLogic38 _ _ fact749 («conditional_rule.closed-extension-finite» (X := (sp33)))
private theorem fact1370 : ¬(SecondCountableTopology (sp18)) :=
  propLogic38 _ _ fact752 («conditional_rule.closed-extension-second-countable» (X := (sp33)))
private theorem fact1371 : BaireSpace (sp18) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp33)))
private theorem fact1372 : T0Space (sp18) :=
  propLogic37 _ _ fact754 («conditional_rule.closed-extension-t0» (X := (sp33)))
private theorem fact1373 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic43 _ _ fact755 («conditional_rule.closed-extension-t-d» (X := (sp24)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1374 : Nonempty (sp24) := by
  have h2997 : Nonempty TopologyByExample.NatTopScottSpace := condition329
  let : Nonempty TopologyByExample.NatTopScottSpace := h2997
  have h2996 : Nonempty (sp24) := inferInstance
  exact h2996
private theorem fact1375 : ¬(T1Space (sp12)) :=
  have _h2998 : Nonempty (sp24) := condition1374
  propLogic46 _ («conditional_rule.closed-extension-not-t1» (X := (sp24)))
private theorem fact1376 : ¬(TopologyByExample.KCSpace (sp12)) :=
  have _h3001 : Nonempty (sp24) := condition1374
  propLogic46 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp24)))
private theorem fact1377 : ¬(T2Space (sp12)) :=
  have _h3004 : Nonempty (sp24) := condition1374
  propLogic46 _ («conditional_rule.closed-extension-not-t2» (X := (sp24)))
private theorem fact1378 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic43 _ _ fact759 («conditional_rule.closed-extension-d-space» (X := (sp24)))
private theorem fact1379 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic43 _ _ fact760 («conditional_rule.closed-extension-well-filtered» (X := (sp24)))
private theorem fact1380 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic43 _ _ fact761 («conditional_rule.closed-extension-sober» (X := (sp24)))
private theorem fact1381 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic95 _ _ fact762 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp24)))
private theorem fact1382 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic96 _ _ _ fact763 («conditional_rule.closed-extension-scott» (X := (sp24)))
private theorem fact1383 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic43 _ _ fact764 («conditional_rule.closed-extension-b-space» (X := (sp24)))
private theorem fact1384 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic43 _ _ fact765 («conditional_rule.closed-extension-c-space» (X := (sp24)))
private theorem fact1385 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic45 _ _ fact766 («conditional_rule.closed-extension-core-compact» (X := (sp24)))
private theorem fact1386 : CompactSpace (sp12) :=
  propLogic45 _ _ fact767 («conditional_rule.closed-extension-compact» (X := (sp24)))
private theorem fact1387 : LocallyCompactSpace (sp12) :=
  propLogic45 _ _ fact768 («conditional_rule.closed-extension-locally-compact» (X := (sp24)))
private theorem fact1388 : PrespectralSpace (sp12) :=
  propLogic45 _ _ fact769 («conditional_rule.closed-extension-compact-open-basis» (X := (sp24)))
private theorem fact1389 : TopologyByExample.CoherentSpace (sp12) :=
  propLogic45 _ _ fact770 («conditional_rule.closed-extension-coherent» (X := (sp24)))
private theorem fact1390 : TopologicalSpace.NoetherianSpace (sp12) :=
  propLogic45 _ _ fact771 («conditional_rule.closed-extension-noetherian» (X := (sp24)))
private theorem fact1391 : ¬(ZeroDimensionalSpace (sp12)) :=
  have _h3033 : Nonempty (sp24) := condition1374
  propLogic46 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp24)))
private theorem fact1392 : ¬(Finite (sp12)) :=
  propLogic43 _ _ fact773 («conditional_rule.closed-extension-finite» (X := (sp24)))
private theorem fact1393 : Countable (sp12) :=
  propLogic45 _ _ fact774 («conditional_rule.closed-extension-countable» (X := (sp24)))
private theorem fact1394 : ¬(FirstCountableTopology (sp12)) :=
  propLogic43 _ _ fact775 («conditional_rule.closed-extension-first-countable» (X := (sp24)))
private theorem fact1395 : ¬(SecondCountableTopology (sp12)) :=
  propLogic43 _ _ fact776 («conditional_rule.closed-extension-second-countable» (X := (sp24)))
private theorem fact1396 : BaireSpace (sp12) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp24)))
private theorem fact1397 : T0Space (sp12) :=
  propLogic45 _ _ fact778 («conditional_rule.closed-extension-t0» (X := (sp24)))
private theorem fact1398 : TopologyByExample.TDSpace (sp30) :=
  propLogic45 _ _ fact314 («conditional_rule.closed-extension-t-d» (X := (sp46)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1399 : Nonempty (sp46) := by
  have h3051 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h3051
  have h3052 : Nonempty TopologyByExample.NatUpperSpace := condition262
  let : Nonempty TopologyByExample.NatUpperSpace := h3052
  have h3050 : Nonempty (sp46) := inferInstance
  exact h3050
private theorem fact1400 : ¬(T1Space (sp30)) :=
  have _h3053 : Nonempty (sp46) := condition1399
  propLogic46 _ («conditional_rule.closed-extension-not-t1» (X := (sp46)))
private theorem fact1401 : ¬(TopologyByExample.KCSpace (sp30)) :=
  have _h3056 : Nonempty (sp46) := condition1399
  propLogic46 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp46)))
private theorem fact1402 : ¬(T2Space (sp30)) :=
  have _h3059 : Nonempty (sp46) := condition1399
  propLogic46 _ («conditional_rule.closed-extension-not-t2» (X := (sp46)))
private theorem fact1403 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic43 _ _ fact263 («conditional_rule.closed-extension-d-space» (X := (sp46)))
private theorem fact1404 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic43 _ _ fact266 («conditional_rule.closed-extension-well-filtered» (X := (sp46)))
private theorem fact1405 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic43 _ _ fact269 («conditional_rule.closed-extension-sober» (X := (sp46)))
private theorem fact1406 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic95 _ _ fact322 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp46)))
private theorem fact1407 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic96 _ _ _ fact273 («conditional_rule.closed-extension-scott» (X := (sp46)))
private theorem fact1408 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic43 _ _ fact276 («conditional_rule.closed-extension-b-space» (X := (sp46)))
private theorem fact1409 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic43 _ _ fact279 («conditional_rule.closed-extension-c-space» (X := (sp46)))
private theorem fact1410 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic45 _ _ fact282 («conditional_rule.closed-extension-core-compact» (X := (sp46)))
private theorem fact1411 : CompactSpace (sp30) :=
  propLogic45 _ _ fact398 («conditional_rule.closed-extension-compact» (X := (sp46)))
private theorem fact1412 : LocallyCompactSpace (sp30) :=
  propLogic45 _ _ fact287 («conditional_rule.closed-extension-locally-compact» (X := (sp46)))
private theorem fact1413 : PrespectralSpace (sp30) :=
  propLogic45 _ _ fact290 («conditional_rule.closed-extension-compact-open-basis» (X := (sp46)))
private theorem fact1414 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic45 _ _ fact476 («conditional_rule.closed-extension-coherent» (X := (sp46)))
private theorem fact1415 : TopologicalSpace.NoetherianSpace (sp30) :=
  propLogic45 _ _ fact475 («conditional_rule.closed-extension-noetherian» (X := (sp46)))
private theorem fact1416 : ¬(ZeroDimensionalSpace (sp30)) :=
  have _h3088 : Nonempty (sp46) := condition1399
  propLogic46 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp46)))
private theorem fact1417 : ¬(Finite (sp30)) :=
  propLogic43 _ _ fact326 («conditional_rule.closed-extension-finite» (X := (sp46)))
private theorem fact1418 : Countable (sp30) :=
  propLogic45 _ _ fact299 («conditional_rule.closed-extension-countable» (X := (sp46)))
private theorem fact1419 : ¬(FirstCountableTopology (sp30)) :=
  propLogic43 _ _ fact302 («conditional_rule.closed-extension-first-countable» (X := (sp46)))
private theorem fact1420 : ¬(SecondCountableTopology (sp30)) :=
  propLogic43 _ _ fact305 («conditional_rule.closed-extension-second-countable» (X := (sp46)))
private theorem fact1421 : BaireSpace (sp30) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp46)))
private theorem fact1422 : T0Space (sp30) :=
  propLogic45 _ _ fact311 («conditional_rule.closed-extension-t0» (X := (sp46)))
private theorem fact1423 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic43 _ _ Shared01.fact296 («conditional_rule.closed-extension-t-d» (X := (sp45)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1424 : Nonempty (sp45) := by
  have h3106 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h3106
  have h3107 : Nonempty TopologyByExample.NatTopScottSpace := condition329
  let : Nonempty TopologyByExample.NatTopScottSpace := h3107
  have h3105 : Nonempty (sp45) := inferInstance
  exact h3105
private theorem fact1425 : ¬(T1Space (sp26)) :=
  have _h3108 : Nonempty (sp45) := condition1424
  propLogic46 _ («conditional_rule.closed-extension-not-t1» (X := (sp45)))
private theorem fact1426 : ¬(TopologyByExample.KCSpace (sp26)) :=
  have _h3111 : Nonempty (sp45) := condition1424
  propLogic46 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp45)))
private theorem fact1427 : ¬(T2Space (sp26)) :=
  have _h3114 : Nonempty (sp45) := condition1424
  propLogic46 _ («conditional_rule.closed-extension-not-t2» (X := (sp45)))
private theorem fact1428 : TopologyByExample.DSpace (sp26) :=
  propLogic45 _ _ fact336 («conditional_rule.closed-extension-d-space» (X := (sp45)))
private theorem fact1429 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic43 _ _ fact338 («conditional_rule.closed-extension-well-filtered» (X := (sp45)))
private theorem fact1430 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic43 _ _ fact340 («conditional_rule.closed-extension-sober» (X := (sp45)))
private theorem fact1431 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic95 _ _ Shared01.fact274 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp45)))
private theorem fact1432 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic96 _ _ _ fact343 («conditional_rule.closed-extension-scott» (X := (sp45)))
private theorem fact1433 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic43 _ _ Shared01.fact275 («conditional_rule.closed-extension-b-space» (X := (sp45)))
private theorem fact1434 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic43 _ _ Shared01.fact277 («conditional_rule.closed-extension-c-space» (X := (sp45)))
private theorem fact1435 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic45 _ _ Shared01.fact289 («conditional_rule.closed-extension-core-compact» (X := (sp45)))
private theorem fact1436 : CompactSpace (sp26) :=
  propLogic45 _ _ Shared01.fact282 («conditional_rule.closed-extension-compact» (X := (sp45)))
private theorem fact1437 : LocallyCompactSpace (sp26) :=
  propLogic45 _ _ Shared01.fact293 («conditional_rule.closed-extension-locally-compact» (X := (sp45)))
private theorem fact1438 : PrespectralSpace (sp26) :=
  propLogic45 _ _ Shared01.fact285 («conditional_rule.closed-extension-compact-open-basis» (X := (sp45)))
private theorem fact1439 : TopologyByExample.CoherentSpace (sp26) :=
  propLogic45 _ _ Shared01.fact280 («conditional_rule.closed-extension-coherent» (X := (sp45)))
private theorem fact1440 : TopologicalSpace.NoetherianSpace (sp26) :=
  propLogic45 _ _ Shared01.fact279 («conditional_rule.closed-extension-noetherian» (X := (sp45)))
private theorem fact1441 : ¬(ZeroDimensionalSpace (sp26)) :=
  have _h3143 : Nonempty (sp45) := condition1424
  propLogic46 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp45)))
private theorem fact1442 : ¬(Finite (sp26)) :=
  propLogic43 _ _ fact355 («conditional_rule.closed-extension-finite» (X := (sp45)))
private theorem fact1443 : Countable (sp26) :=
  propLogic45 _ _ Shared01.fact291 («conditional_rule.closed-extension-countable» (X := (sp45)))
private theorem fact1444 : ¬(FirstCountableTopology (sp26)) :=
  propLogic43 _ _ Shared01.fact292 («conditional_rule.closed-extension-first-countable» (X := (sp45)))
private theorem fact1445 : ¬(SecondCountableTopology (sp26)) :=
  propLogic43 _ _ Shared01.fact294 («conditional_rule.closed-extension-second-countable» (X := (sp45)))
private theorem fact1446 : BaireSpace (sp26) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp45)))
private theorem fact1447 : T0Space (sp26) :=
  propLogic45 _ _ Shared01.fact298 («conditional_rule.closed-extension-t0» (X := (sp45)))
private theorem fact1448 : TopologyByExample.TDSpace (sp49) :=
  propLogic45 _ _ Shared03.fact290 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1449 : ¬(T1Space (sp49)) :=
  have _h3160 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  propLogic46 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1450 : ¬(TopologyByExample.KCSpace (sp49)) :=
  have _h3163 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  propLogic46 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1451 : ¬(T2Space (sp49)) :=
  have _h3166 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  propLogic46 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1452 : TopologyByExample.DSpace (sp49) :=
  propLogic45 _ _ Shared03.fact275 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1453 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic43 _ _ Shared03.fact287 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1454 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic43 _ _ Shared03.fact288 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1455 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic95 _ _ Shared03.fact258 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1456 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic96 _ _ _ Shared03.fact283 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1457 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic43 _ _ Shared03.fact261 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1458 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic43 _ _ Shared03.fact260 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1459 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic45 _ _ Shared03.fact272 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1460 : CompactSpace (sp49) :=
  propLogic45 _ _ Shared03.fact711 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1461 : LocallyCompactSpace (sp49) :=
  propLogic45 _ _ Shared03.fact271 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1462 : PrespectralSpace (sp49) :=
  propLogic45 _ _ Shared03.fact269 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1463 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic45 _ _ Shared03.fact267 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1464 : TopologicalSpace.NoetherianSpace (sp49) :=
  propLogic45 _ _ Shared03.fact266 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1465 : ¬(ZeroDimensionalSpace (sp49)) :=
  have _h3195 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  propLogic46 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1466 : ¬(Finite (sp49)) :=
  propLogic43 _ _ Shared03.fact277 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1467 : Countable (sp49) :=
  propLogic45 _ _ Shared03.fact721 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1468 : ¬(FirstCountableTopology (sp49)) :=
  propLogic43 _ _ Shared03.fact257 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1469 : ¬(SecondCountableTopology (sp49)) :=
  propLogic43 _ _ Shared03.fact285 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1470 : BaireSpace (sp49) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1471 : T0Space (sp49) :=
  propLogic45 _ _ Shared03.fact292 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1472 : T1Space (ℕ → ℕ) :=
  propLogic45 _ _ Shared01.fact132 («conditional_rule.countable-power-t1» (X := (ℕ)))
private theorem fact1473 : TopologyByExample.TDSpace (ℕ → ℕ) :=
  propLogic3 _ _ fact1472 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (ℕ → ℕ)))
private theorem fact1474 : TopologyByExample.TDSpace (sp60) :=
  propLogic29 _ _ _ fact1473 Shared02.fact321 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1475 : Nonempty (ℕ → ℕ) := by
  have h3216 : Nonempty (ℕ → ℕ) := inferInstance
  exact h3216
private theorem fact1476 : ¬(T1Space (sp60)) :=
  have _h3217 : Nonempty (ℕ → ℕ) := condition1475
  have _h3218 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition188
  propLogic67 _ _ _ Shared02.fact322 («conditional_rule.product-t1» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1477 : ¬(TopologyByExample.KCSpace (sp60)) :=
  have _h3221 : Nonempty (ℕ → ℕ) := condition1475
  have _h3222 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition188
  propLogic71 _ _ _ Shared02.fact316 («conditional_rule.product-kc-space-factors» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1478 : ¬(T2Space (sp60)) :=
  have _h3225 : Nonempty (ℕ → ℕ) := condition1475
  have _h3226 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition188
  propLogic67 _ _ _ Shared02.fact323 («conditional_rule.product-t2» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1479 : TopologyByExample.DSpace (ℕ → ℕ) :=
  propLogic3 _ _ fact1472 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℕ → ℕ)))
private theorem fact1480 : TopologyByExample.DSpace (sp60) :=
  propLogic29 _ _ _ fact1479 Shared02.fact313 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1481 : T2Space (ℕ → ℕ) :=
  propLogic45 _ _ Shared01.fact131 («conditional_rule.countable-power-t2» (X := (ℕ)))
private theorem fact1482 : TopologyByExample.SoberSpace (ℕ → ℕ) :=
  propLogic3 _ _ fact1481 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (ℕ → ℕ)))
private theorem fact1483 : TopologyByExample.SoberSpace (sp60) :=
  propLogic29 _ _ _ fact1482 Shared02.fact319 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1484 : TopologyByExample.WellFilteredSpace (sp60) :=
  propLogic4 _ _ fact1483 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp60)))
private theorem fact1485 : ¬(Subsingleton ℕ) :=
  propLogic1 _ _ Shared01.fact124 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
private theorem fact1486 : ¬(PreconnectedSpace ℕ) :=
  propLogic2 _ _ _ Shared01.fact118 fact1485 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
private theorem fact1487 : ¬(TopologyByExample.PathPreconnectedSpace ℕ) :=
  propLogic1 _ _ fact1486 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℕ)))
private theorem fact1488 : ¬(LocallyPathConnectedSpace (ℕ → ℕ)) :=
  propLogic82 _ _ _ fact1487 («conditional_rule.countable-power-locally-path-connected» (X := (ℕ)))
private theorem fact1489 : ¬(AlexandrovDiscrete (ℕ → ℕ)) :=
  propLogic0 _ _ fact1488 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (ℕ → ℕ)))
private theorem fact1490 : ¬(AlexandrovDiscrete (sp60)) :=
  have _h3251 : Nonempty (ℕ → ℕ) := condition1475
  have _h3252 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition188
  propLogic70 _ _ _ fact1489 («conditional_rule.product-alexandrov» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1491 : ¬(TopologyByExample.ScottTopologySpace (ℕ → ℕ)) :=
  propLogic10 _ _ _ fact1473 fact1489 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (ℕ → ℕ)))
private theorem fact1492 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  have _h3257 : Nonempty (ℕ → ℕ) := condition1475
  have _h3258 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition188
  propLogic73 _ _ _ _ _ fact1491 («conditional_rule.product-scott-transfers» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1493 : ¬(WeaklyLocallyCompactSpace (ℕ → ℕ)) :=
  propLogic98 _ _ Shared01.fact125 («conditional_rule.countable-power-weakly-locally-compact» (X := (ℕ)))
private theorem fact1494 : ¬(LocallyCompactSpace (ℕ → ℕ)) :=
  propLogic0 _ _ fact1493 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℕ → ℕ)))
private theorem fact1495 : ¬(TopologyByExample.CSpace (ℕ → ℕ)) :=
  propLogic0 _ _ fact1494 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (ℕ → ℕ)))
private theorem fact1496 : ¬(TopologyByExample.BSpace (ℕ → ℕ)) :=
  propLogic0 _ _ fact1495 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (ℕ → ℕ)))
private theorem fact1497 : ¬(TopologyByExample.BSpace (sp60)) :=
  have _h3269 : Nonempty (ℕ → ℕ) := condition1475
  have _h3270 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition188
  propLogic70 _ _ _ fact1496 («conditional_rule.product-b-space» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1498 : ¬(TopologyByExample.CSpace (sp60)) :=
  have _h3273 : Nonempty (ℕ → ℕ) := condition1475
  have _h3274 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition188
  propLogic70 _ _ _ fact1495 («conditional_rule.product-c-space» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1499 : ¬(TopologyByExample.CoreCompactSpace (ℕ → ℕ)) :=
  propLogic9 _ _ _ fact1482 fact1494 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (ℕ → ℕ)))
private theorem fact1500 : ¬(TopologyByExample.CoreCompactSpace (sp60)) :=
  have _h3279 : Nonempty (ℕ → ℕ) := condition1475
  have _h3280 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition188
  propLogic70 _ _ _ fact1499 («conditional_rule.product-core-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1501 : ¬(CompactSpace (ℕ → ℕ)) :=
  propLogic43 _ _ Shared01.fact125 («conditional_rule.countable-power-compact» (X := (ℕ)))
private theorem fact1502 : ¬(CompactSpace (sp60)) :=
  have _h3285 : Nonempty (ℕ → ℕ) := condition1475
  have _h3286 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition188
  propLogic70 _ _ _ fact1501 («conditional_rule.product-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1503 : ¬(LocallyCompactSpace (sp60)) :=
  have _h3289 : Nonempty (ℕ → ℕ) := condition1475
  have _h3290 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition188
  propLogic99 _ _ _ fact1494 («conditional_rule.product-locally-compact-factors» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1504 : ¬(PrespectralSpace (ℕ → ℕ)) :=
  propLogic0 _ _ fact1494 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (ℕ → ℕ)))
private theorem fact1505 : ¬(PrespectralSpace (sp60)) :=
  have _h3295 : Nonempty (ℕ → ℕ) := condition1475
  have _h3296 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition188
  propLogic70 _ _ _ fact1504 («conditional_rule.product-compact-open-basis» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1506 : ¬(TopologyByExample.CoherentSpace (sp60)) :=
  have _h3299 : Nonempty (ℕ → ℕ) := condition1475
  have _h3300 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition188
  propLogic69 _ _ _ _ _ Shared02.fact307 («conditional_rule.product-coherent-transfers» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1507 : ¬(TopologicalSpace.NoetherianSpace (ℕ → ℕ)) :=
  propLogic1 _ _ fact1501 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (ℕ → ℕ)))
private theorem fact1508 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  have _h3305 : Nonempty (ℕ → ℕ) := condition1475
  have _h3306 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition188
  propLogic70 _ _ _ fact1507 («conditional_rule.product-noetherian» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1509 : ¬(ZeroDimensionalSpace (sp60)) :=
  have _h3309 : Nonempty (ℕ → ℕ) := condition1475
  have _h3310 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition188
  propLogic67 _ _ _ Shared02.fact326 («conditional_rule.product-zero-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1510 : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → ℕ)) := TopologyByExample.HomeoGroups.baire_not_compactOpenHomeoGroup
private theorem fact1511 : ¬(Finite (ℕ → ℕ)) :=
  propLogic1 _ _ fact1510 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (ℕ → ℕ)))
private theorem fact1512 : ¬(Finite (sp60)) :=
  have _h3315 : Nonempty (ℕ → ℕ) := condition1475
  have _h3316 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition188
  propLogic70 _ _ _ fact1511 («conditional_rule.product-finite» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1513 : ¬(SigmaCompactSpace (ℕ → ℕ)) :=
  propLogic98 _ _ Shared01.fact125 («conditional_rule.countable-power-sigma-compact» (X := (ℕ)))
private theorem fact1514 : ¬(Countable (ℕ → ℕ)) :=
  propLogic0 _ _ fact1513 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ → ℕ)))
private theorem fact1515 : ¬(Countable (sp60)) :=
  have _h3323 : Nonempty (ℕ → ℕ) := condition1475
  have _h3324 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition188
  propLogic70 _ _ _ fact1514 («conditional_rule.product-countable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1516 : FirstCountableTopology (ℕ → ℕ) :=
  propLogic45 _ _ Shared01.fact135 («conditional_rule.countable-power-first-countable» (X := (ℕ)))
private theorem fact1517 : FirstCountableTopology (sp60) :=
  propLogic29 _ _ _ fact1516 Shared02.fact315 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1518 : SecondCountableTopology (ℕ → ℕ) :=
  propLogic45 _ _ Shared01.fact134 («conditional_rule.countable-power-second-countable» (X := (ℕ)))
private theorem fact1519 : SecondCountableTopology (sp60) :=
  propLogic29 _ _ _ fact1518 Shared02.fact318 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1520 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℕ) :=
  propLogic45 _ _ Shared01.fact122 («conditional_rule.countable-power-completely-metrizable» (X := (ℕ)))
private theorem fact1521 : BaireSpace (ℕ → ℕ) :=
  propLogic3 _ _ fact1520 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → ℕ)))
private theorem fact1522 : BaireSpace (sp60) :=
  have _h3339 : Nonempty (ℕ → ℕ) := condition1475
  have _h3340 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition188
  propLogic74 _ _ _ _ _ _ _ fact1521 Shared02.fact310 Shared02.fact325 («conditional_rule.product-baire-transfers» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1523 : T0Space (ℕ → ℕ) :=
  propLogic45 _ _ Shared01.fact138 («conditional_rule.countable-power-t0» (X := (ℕ)))
private theorem fact1524 : T0Space (sp60) :=
  propLogic29 _ _ _ fact1523 Shared02.fact320 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1525 : TopologyByExample.TDSpace (sp63) :=
  propLogic37 _ _ fact1473 («conditional_rule.closed-extension-t-d» (X := (ℕ → ℕ)))
private theorem fact1526 : ¬(T1Space (sp63)) :=
  have _h3349 : Nonempty (ℕ → ℕ) := condition1475
  propLogic46 _ («conditional_rule.closed-extension-not-t1» (X := (ℕ → ℕ)))
private theorem fact1527 : ¬(TopologyByExample.KCSpace (sp63)) :=
  have _h3352 : Nonempty (ℕ → ℕ) := condition1475
  propLogic46 _ («conditional_rule.closed-extension-not-kc-space» (X := (ℕ → ℕ)))
private theorem fact1528 : ¬(T2Space (sp63)) :=
  have _h3355 : Nonempty (ℕ → ℕ) := condition1475
  propLogic46 _ («conditional_rule.closed-extension-not-t2» (X := (ℕ → ℕ)))
private theorem fact1529 : TopologyByExample.DSpace (sp63) :=
  propLogic37 _ _ fact1479 («conditional_rule.closed-extension-d-space» (X := (ℕ → ℕ)))
private theorem fact1530 : TopologyByExample.KCSpace (ℕ → ℕ) :=
  propLogic3 _ _ fact1481 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℕ → ℕ)))
private theorem fact1531 : TopologyByExample.WellFilteredSpace (ℕ → ℕ) :=
  propLogic4 _ _ fact1530 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (ℕ → ℕ)))
private theorem fact1532 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic37 _ _ fact1531 («conditional_rule.closed-extension-well-filtered» (X := (ℕ → ℕ)))
private theorem fact1533 : TopologyByExample.SoberSpace (sp63) :=
  propLogic37 _ _ fact1482 («conditional_rule.closed-extension-sober» (X := (ℕ → ℕ)))
private theorem fact1534 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic40 _ _ fact1489 («conditional_rule.closed-extension-alexandrov-reflection» (X := (ℕ → ℕ)))
private theorem fact1535 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic97 _ _ _ fact1491 («conditional_rule.closed-extension-scott» (X := (ℕ → ℕ)))
private theorem fact1536 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic38 _ _ fact1496 («conditional_rule.closed-extension-b-space» (X := (ℕ → ℕ)))
private theorem fact1537 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic38 _ _ fact1495 («conditional_rule.closed-extension-c-space» (X := (ℕ → ℕ)))
private theorem fact1538 : ¬(TopologyByExample.CoreCompactSpace (sp63)) :=
  propLogic38 _ _ fact1499 («conditional_rule.closed-extension-core-compact» (X := (ℕ → ℕ)))
private theorem fact1539 : ¬(CompactSpace (sp63)) :=
  propLogic38 _ _ fact1501 («conditional_rule.closed-extension-compact» (X := (ℕ → ℕ)))
private theorem fact1540 : ¬(LocallyCompactSpace (sp63)) :=
  propLogic38 _ _ fact1494 («conditional_rule.closed-extension-locally-compact» (X := (ℕ → ℕ)))
private theorem fact1541 : ¬(PrespectralSpace (sp63)) :=
  propLogic38 _ _ fact1504 («conditional_rule.closed-extension-compact-open-basis» (X := (ℕ → ℕ)))
private theorem fact1542 : TopologyByExample.CoherentSpace (ℕ → ℕ) :=
  propLogic3 _ _ fact1530 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℕ → ℕ)))
private theorem fact1543 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic37 _ _ fact1542 («conditional_rule.closed-extension-coherent» (X := (ℕ → ℕ)))
private theorem fact1544 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic38 _ _ fact1507 («conditional_rule.closed-extension-noetherian» (X := (ℕ → ℕ)))
private theorem fact1545 : ¬(ZeroDimensionalSpace (sp63)) :=
  have _h3390 : Nonempty (ℕ → ℕ) := condition1475
  propLogic46 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (ℕ → ℕ)))
private theorem fact1546 : ¬(Finite (sp63)) :=
  propLogic38 _ _ fact1511 («conditional_rule.closed-extension-finite» (X := (ℕ → ℕ)))
private theorem fact1547 : ¬(Countable (sp63)) :=
  propLogic38 _ _ fact1514 («conditional_rule.closed-extension-countable» (X := (ℕ → ℕ)))
private theorem fact1548 : FirstCountableTopology (sp63) :=
  propLogic37 _ _ fact1516 («conditional_rule.closed-extension-first-countable» (X := (ℕ → ℕ)))
private theorem fact1549 : SecondCountableTopology (sp63) :=
  propLogic37 _ _ fact1518 («conditional_rule.closed-extension-second-countable» (X := (ℕ → ℕ)))
private theorem fact1550 : BaireSpace (sp63) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (ℕ → ℕ)))
private theorem fact1551 : T0Space (sp63) :=
  propLogic37 _ _ fact1523 («conditional_rule.closed-extension-t0» (X := (ℕ → ℕ)))
private theorem fact1552 : TopologyByExample.TDSpace (sp62) :=
  propLogic37 _ _ Shared02.fact24 («conditional_rule.open-extension-t-d» (X := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1553 : Nonempty (ℕ → Bool) := by
  have h3407 : Nonempty (ℕ → Bool) := inferInstance
  exact h3407
private theorem fact1554 : ¬(T1Space (sp62)) :=
  have _h3408 : Nonempty (ℕ → Bool) := condition1553
  propLogic46 _ («conditional_rule.open-extension-not-t1» (X := (ℕ → Bool)))
private theorem fact1555 : ¬(TopologyByExample.KCSpace (sp62)) :=
  have _h3411 : Nonempty (ℕ → Bool) := condition1553
  propLogic46 _ («conditional_rule.open-extension-not-kc-space» (X := (ℕ → Bool)))
private theorem fact1556 : ¬(T2Space (sp62)) :=
  have _h3414 : Nonempty (ℕ → Bool) := condition1553
  propLogic46 _ («conditional_rule.open-extension-not-t2» (X := (ℕ → Bool)))
private theorem fact1557 : TopologyByExample.DSpace (sp62) :=
  propLogic37 _ _ Shared02.fact45 («conditional_rule.open-extension-d-space» (X := (ℕ → Bool)))
private theorem fact1558 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic37 _ _ Shared02.fact58 («conditional_rule.open-extension-well-filtered» (X := (ℕ → Bool)))
private theorem fact1559 : TopologyByExample.SoberSpace (sp62) :=
  propLogic37 _ _ Shared02.fact57 («conditional_rule.open-extension-sober» (X := (ℕ → Bool)))
private theorem fact1560 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic38 _ _ Shared02.fact19 («conditional_rule.open-extension-alexandrov» (X := (ℕ → Bool)))
private theorem fact1561 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic38 _ _ Shared02.fact56 («conditional_rule.open-extension-scott» (X := (ℕ → Bool)))
private theorem fact1562 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic38 _ _ Shared02.fact26 («conditional_rule.open-extension-b-space» (X := (ℕ → Bool)))
private theorem fact1563 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic38 _ _ Shared02.fact25 («conditional_rule.open-extension-c-space» (X := (ℕ → Bool)))
private theorem fact1564 : TopologyByExample.CoreCompactSpace (sp62) :=
  propLogic37 _ _ Shared02.fact43 («conditional_rule.open-extension-core-compact» (X := (ℕ → Bool)))
private theorem fact1565 : CompactSpace (sp62) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (ℕ → Bool)))
private theorem fact1566 : LocallyCompactSpace (sp62) :=
  propLogic37 _ _ Shared02.fact41 («conditional_rule.open-extension-locally-compact» (X := (ℕ → Bool)))
private theorem fact1567 : PrespectralSpace (sp62) :=
  propLogic37 _ _ Shared02.fact42 («conditional_rule.open-extension-compact-open-basis» (X := (ℕ → Bool)))
private theorem fact1568 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic37 _ _ Shared02.fact32 («conditional_rule.open-extension-coherent» (X := (ℕ → Bool)))
private theorem fact1569 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic38 _ _ Shared02.fact55 («conditional_rule.open-extension-noetherian» (X := (ℕ → Bool)))
private theorem fact1570 : ¬(ZeroDimensionalSpace (sp62)) :=
  have _h3443 : Nonempty (ℕ → Bool) := condition1553
  propLogic46 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (ℕ → Bool)))
private theorem fact1571 : ¬(Finite (sp62)) :=
  propLogic38 _ _ Shared02.fact46 («conditional_rule.open-extension-finite» (X := (ℕ → Bool)))
private theorem fact1572 : ¬(Countable (sp62)) :=
  propLogic38 _ _ Shared02.fact44 («conditional_rule.open-extension-countable» (X := (ℕ → Bool)))
private theorem fact1573 : FirstCountableTopology (sp62) :=
  propLogic37 _ _ Shared02.fact50 («conditional_rule.open-extension-first-countable» (X := (ℕ → Bool)))
private theorem fact1574 : SecondCountableTopology (sp62) :=
  propLogic37 _ _ Shared02.fact54 («conditional_rule.open-extension-second-countable» (X := (ℕ → Bool)))
private theorem fact1575 : BaireSpace (sp62) :=
  propLogic37 _ _ Shared02.fact29 («conditional_rule.open-extension-baire» (X := (ℕ → Bool)))
private theorem fact1576 : T0Space (sp62) :=
  propLogic37 _ _ Shared02.fact53 («conditional_rule.open-extension-t0» (X := (ℕ → Bool)))
private theorem fact1577 : ZeroDimensionalSpace (ℕ → ℕ) :=
  propLogic45 _ _ Shared01.fact120 («conditional_rule.countable-power-zero-dimensional» (X := (ℕ)))
-- 10001000000111000000000: open-extension(product(telophase, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness38 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact1, fact5, fact6, fact7, fact9, fact11, fact13, fact15, fact17, fact19, fact21, fact23, fact24, fact26, fact28, fact30, fact32, fact33, fact35, fact37, fact39, fact41, fact43⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises38 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (14353 : Nat).testBit i.val) :=
  Core.mk_realises 14353 (dec_true fact1) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_true fact9) (dec_false fact11) (dec_false fact13) (dec_false fact15) (dec_false fact17) (dec_false fact19) (dec_false fact21) (dec_true fact23) (dec_true fact24) (dec_true fact26) (dec_false fact28) (dec_false fact30) (dec_false fact32) (dec_false fact33) (dec_false fact35) (dec_false fact37) (dec_false fact39) (dec_false fact41) (dec_false fact43)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow38 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (14353 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact45, realises38⟩
-- 11001000000111000000000: product(telophase, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness39 : (TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (T1Space ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact0, fact46, fact47, fact48, fact8, fact10, fact12, fact14, fact16, fact18, fact20, fact22, fact49, fact25, fact27, fact29, fact31, fact50, fact34, fact36, fact38, fact40, fact42⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises39 : Core.studyRow ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (14355 : Nat).testBit i.val) :=
  Core.mk_realises 14355 (dec_true fact0) (dec_true fact46) (dec_false fact47) (dec_false fact48) (dec_true fact8) (dec_false fact10) (dec_false fact12) (dec_false fact14) (dec_false fact16) (dec_false fact18) (dec_false fact20) (dec_true fact22) (dec_true fact49) (dec_true fact25) (dec_false fact27) (dec_false fact29) (dec_false fact31) (dec_false fact50) (dec_false fact34) (dec_false fact36) (dec_false fact38) (dec_false fact40) (dec_false fact42)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow39 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (14355 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact44, realises39⟩
-- 10001000000111100000000: open-extension(product(almost-disjoint-noetherian-nat, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness54 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact51, fact54, fact55, fact56, fact57, fact58, fact59, fact61, fact63, fact65, fact67, fact68, fact69, fact70, fact71, fact72, fact74, fact75, fact77, fact79, fact80, fact82, fact83⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises54 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (30737 : Nat).testBit i.val) :=
  Core.mk_realises 30737 (dec_true fact51) (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_true fact57) (dec_false fact58) (dec_false fact59) (dec_false fact61) (dec_false fact63) (dec_false fact65) (dec_false fact67) (dec_true fact68) (dec_true fact69) (dec_true fact70) (dec_true fact71) (dec_false fact72) (dec_false fact74) (dec_false fact75) (dec_false fact77) (dec_false fact79) (dec_false fact80) (dec_false fact82) (dec_false fact83)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow54 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (30737 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact84, realises54⟩
-- 11001000000111100000000: product(almost-disjoint-noetherian-nat, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness55 : (TopologyByExample.TDSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨Shared00.fact468, Shared00.fact472, Shared00.fact462, Shared00.fact478, Shared00.fact457, Shared00.fact479, Shared00.fact465, fact60, fact62, fact64, fact66, Shared00.fact452, fact85, Shared00.fact463, Shared00.fact447, Shared00.fact444, fact73, Shared00.fact482, fact76, fact78, Shared00.fact459, fact81, Shared00.fact442⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises55 : Core.studyRow ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (30739 : Nat).testBit i.val) :=
  Core.mk_realises 30739 (dec_true Shared00.fact468) (dec_true Shared00.fact472) (dec_false Shared00.fact462) (dec_false Shared00.fact478) (dec_true Shared00.fact457) (dec_false Shared00.fact479) (dec_false Shared00.fact465) (dec_false fact60) (dec_false fact62) (dec_false fact64) (dec_false fact66) (dec_true Shared00.fact452) (dec_true fact85) (dec_true Shared00.fact463) (dec_true Shared00.fact447) (dec_false Shared00.fact444) (dec_false fact73) (dec_false Shared00.fact482) (dec_false fact76) (dec_false fact78) (dec_false Shared00.fact459) (dec_false fact81) (dec_false Shared00.fact442)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow55 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (30739 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, Shared00.fact471, realises55⟩
-- 10000000000000000001000: sum(arens-space, product(two-limit-sequence, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness132 : (TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) := ⟨fact86, fact87, fact88, fact89, fact90, fact91, fact92, fact93, fact94, fact95, fact96, fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact108⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises132 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (524289 : Nat).testBit i.val) :=
  Core.mk_realises 524289 (dec_true fact86) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_false fact96) (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false fact104) (dec_true fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow132 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524289 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))), inferInstance, fact109, realises132⟩
-- 10001000000000000001000: sum(rationals, product(poset-two-zeros, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness134 : (TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact119, fact121, fact123, fact125, fact126, fact127, fact128, fact129, fact130, fact132, fact133, fact135, fact137, fact138, fact139, fact140⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises134 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (524305 : Nat).testBit i.val) :=
  Core.mk_realises 524305 (dec_true fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_true fact114) (dec_false fact115) (dec_false fact116) (dec_false fact119) (dec_false fact121) (dec_false fact123) (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false fact132) (dec_false fact133) (dec_false fact135) (dec_true fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow134 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524305 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact141, realises134⟩
-- 00001110000000000001000: sum(product(arens-space, rationals), product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness139 : (¬(TopologyByExample.TDSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(FirstCountableTopology (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact142, fact143, fact144, fact145, fact147, fact150, fact151, fact155, fact157, fact159, fact161, fact163, fact165, fact167, fact169, fact170, fact172, fact173, fact175, fact177, fact179, fact181, fact183⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises139 : Core.studyRow (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (524400 : Nat).testBit i.val) :=
  Core.mk_realises 524400 (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_true fact147) (dec_true fact150) (dec_true fact151) (dec_false fact155) (dec_false fact157) (dec_false fact159) (dec_false fact161) (dec_false fact163) (dec_false fact165) (dec_false fact167) (dec_false fact169) (dec_false fact170) (dec_false fact172) (dec_false fact173) (dec_false fact175) (dec_true fact177) (dec_false fact179) (dec_false fact181) (dec_false fact183)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow139 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524400 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact185, realises139⟩
-- 10001110000000000001000: sum(rationals, product(arens-space, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness140 : (TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact187, fact190, fact192, fact194, fact196, fact199, fact200, fact202, fact204, fact206, fact208, fact210, fact212, fact214, fact216, fact218, fact220, fact222, fact224, fact226, fact228, fact230, fact231⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises140 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (524401 : Nat).testBit i.val) :=
  Core.mk_realises 524401 (dec_true fact187) (dec_false fact190) (dec_false fact192) (dec_false fact194) (dec_true fact196) (dec_true fact199) (dec_true fact200) (dec_false fact202) (dec_false fact204) (dec_false fact206) (dec_false fact208) (dec_false fact210) (dec_false fact212) (dec_false fact214) (dec_false fact216) (dec_false fact218) (dec_false fact220) (dec_false fact222) (dec_false fact224) (dec_true fact226) (dec_false fact228) (dec_false fact230) (dec_false fact231)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow140 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524401 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact233, realises140⟩
-- 11001110000000000001000: sum(arens-space, product(two-limit-sequence, rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness141 : (TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (T1Space ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(T2Space ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (Countable ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(BaireSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) := ⟨fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises141 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))) = (fun i ↦ (524403 : Nat).testBit i.val) :=
  Core.mk_realises 524403 (dec_true fact234) (dec_true fact235) (dec_false fact236) (dec_false fact237) (dec_true fact238) (dec_true fact239) (dec_true fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_true fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow141 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524403 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))), inferInstance, fact257, realises141⟩
-- 00000000000101100001000: sum(nat-top-scott, sum(product(khalimsky-line, non-coherent-alexandrov), product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness156 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact258, fact259, fact260, fact261, fact265, fact268, fact271, fact272, fact275, fact278, fact281, fact284, fact286, fact289, fact292, fact294, fact296, fact297, fact298, fact301, fact304, fact307, fact310⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises156 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (550912 : Nat).testBit i.val) :=
  Core.mk_realises 550912 (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_false fact265) (dec_false fact268) (dec_false fact271) (dec_false fact272) (dec_false fact275) (dec_false fact278) (dec_false fact281) (dec_true fact284) (dec_false fact286) (dec_true fact289) (dec_true fact292) (dec_false fact294) (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_true fact301) (dec_false fact304) (dec_false fact307) (dec_false fact310)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow156 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (550912 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact313, realises156⟩
-- 10000000000101100001000: sum(product(khalimsky-line, non-coherent-alexandrov), product(almost-disjoint-noetherian-nat, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness157 : (TopologyByExample.TDSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact315, fact317, fact319, fact321, fact264, fact267, fact270, fact323, fact274, fact277, fact280, fact283, fact285, fact288, fact291, fact293, fact295, fact325, fact327, fact300, fact303, fact306, fact309⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises157 : Core.studyRow (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (550913 : Nat).testBit i.val) :=
  Core.mk_realises 550913 (dec_true fact315) (dec_false fact317) (dec_false fact319) (dec_false fact321) (dec_false fact264) (dec_false fact267) (dec_false fact270) (dec_false fact323) (dec_false fact274) (dec_false fact277) (dec_false fact280) (dec_true fact283) (dec_false fact285) (dec_true fact288) (dec_true fact291) (dec_false fact293) (dec_false fact295) (dec_false fact325) (dec_false fact327) (dec_true fact300) (dec_false fact303) (dec_false fact306) (dec_false fact309)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow157 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (550913 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))), inferInstance, fact312, realises157⟩
-- 00001000000101100001000: sum(product(khalimsky-line, non-coherent-alexandrov), product(almost-disjoint-noetherian-nat, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness158 : (¬(TopologyByExample.TDSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(FirstCountableTopology (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact328, fact331, fact333, fact335, fact337, fact339, fact341, fact342, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact352, fact354, fact356, fact357, fact358, fact359, fact360⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises158 : Core.studyRow (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (550928 : Nat).testBit i.val) :=
  Core.mk_realises 550928 (dec_false fact328) (dec_false fact331) (dec_false fact333) (dec_false fact335) (dec_true fact337) (dec_false fact339) (dec_false fact341) (dec_false fact342) (dec_false fact344) (dec_false fact345) (dec_false fact346) (dec_true fact347) (dec_false fact348) (dec_true fact349) (dec_true fact350) (dec_false fact351) (dec_false fact352) (dec_false fact354) (dec_false fact356) (dec_true fact357) (dec_false fact358) (dec_false fact359) (dec_false fact360)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow158 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (550928 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact361, realises158⟩
-- 10001000000101100001000: sum(khalimsky-line, product(poset-two-zeros, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness159 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact384⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises159 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (550929 : Nat).testBit i.val) :=
  Core.mk_realises 550929 (dec_true fact362) (dec_false fact363) (dec_false fact364) (dec_false fact365) (dec_true fact366) (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_true fact373) (dec_false fact374) (dec_true fact375) (dec_true fact376) (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_true fact381) (dec_false fact382) (dec_false fact383) (dec_false fact384)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow159 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (550929 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact385, realises159⟩
-- 00000000000111100001000: sum(product(poset-two-zeros, nat-top-scott), product(almost-disjoint-noetherian-nat, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness161 : (¬(TopologyByExample.TDSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact409⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises161 : Core.studyRow (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (555008 : Nat).testBit i.val) :=
  Core.mk_realises 555008 (dec_false fact386) (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_false fact390) (dec_false fact391) (dec_false fact392) (dec_false fact393) (dec_false fact394) (dec_false fact395) (dec_false fact396) (dec_true fact397) (dec_true fact399) (dec_true fact400) (dec_true fact401) (dec_false fact402) (dec_false fact403) (dec_false fact404) (dec_false fact405) (dec_true fact406) (dec_false fact407) (dec_false fact408) (dec_false fact409)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow161 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (555008 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))), inferInstance, fact410, realises161⟩
-- 10000000000111100001000: sum(poset-two-zeros, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness162 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact411, fact412, fact413, fact414, fact415, fact416, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises162 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (555009 : Nat).testBit i.val) :=
  Core.mk_realises 555009 (dec_true fact411) (dec_false fact412) (dec_false fact413) (dec_false fact414) (dec_false fact415) (dec_false fact416) (dec_false fact417) (dec_false fact418) (dec_false fact419) (dec_false fact420) (dec_false fact421) (dec_true fact422) (dec_true fact423) (dec_true fact424) (dec_true fact425) (dec_false fact426) (dec_false fact427) (dec_false fact428) (dec_false fact429) (dec_true fact430) (dec_false fact431) (dec_false fact432) (dec_false fact433)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow162 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (555009 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))), inferInstance, fact434, realises162⟩
-- 00001000000111100001000: sum(nat-top-scott, product(poset-two-zeros, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness163 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact435, fact436, fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact448, fact449, fact450, fact451, fact452, fact453, fact454, fact455, fact456, fact457, fact458⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises163 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (555024 : Nat).testBit i.val) :=
  Core.mk_realises 555024 (dec_false fact435) (dec_false fact436) (dec_false fact437) (dec_false fact438) (dec_true fact439) (dec_false fact440) (dec_false fact441) (dec_false fact442) (dec_false fact443) (dec_false fact444) (dec_false fact445) (dec_true fact446) (dec_true fact448) (dec_true fact449) (dec_true fact450) (dec_false fact451) (dec_false fact452) (dec_false fact453) (dec_false fact454) (dec_true fact455) (dec_false fact456) (dec_false fact457) (dec_false fact458)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow163 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (555024 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact459, realises163⟩
-- 10001000000111100001000: product(poset-two-zeros, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness164 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨Shared01.fact521, Shared01.fact528, Shared01.fact514, Shared01.fact529, Shared01.fact512, Shared01.fact530, Shared01.fact517, fact118, fact120, fact122, fact124, Shared01.fact510, fact447, Shared01.fact515, Shared01.fact507, Shared01.fact503, fact131, Shared01.fact531, fact134, fact136, Shared01.fact513, Shared01.fact516, Shared01.fact501⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises164 : Core.studyRow ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (555025 : Nat).testBit i.val) :=
  Core.mk_realises 555025 (dec_true Shared01.fact521) (dec_false Shared01.fact528) (dec_false Shared01.fact514) (dec_false Shared01.fact529) (dec_true Shared01.fact512) (dec_false Shared01.fact530) (dec_false Shared01.fact517) (dec_false fact118) (dec_false fact120) (dec_false fact122) (dec_false fact124) (dec_true Shared01.fact510) (dec_true fact447) (dec_true Shared01.fact515) (dec_true Shared01.fact507) (dec_false Shared01.fact503) (dec_false fact131) (dec_false Shared01.fact531) (dec_false fact134) (dec_true fact136) (dec_false Shared01.fact513) (dec_false Shared01.fact516) (dec_false Shared01.fact501)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow164 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (555025 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, Shared01.fact522, realises164⟩
-- 10000000000000010001000: sum(rationals, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness167 : (TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact460, fact461, fact462, fact463, fact464, fact465, fact466, fact467, fact468, fact469, fact470, fact471, fact472, fact473, fact474, fact477, fact478, fact479, fact480, fact481, fact482, fact483, fact484⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises167 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (557057 : Nat).testBit i.val) :=
  Core.mk_realises 557057 (dec_true fact460) (dec_false fact461) (dec_false fact462) (dec_false fact463) (dec_false fact464) (dec_false fact465) (dec_false fact466) (dec_false fact467) (dec_false fact468) (dec_false fact469) (dec_false fact470) (dec_false fact471) (dec_false fact472) (dec_false fact473) (dec_false fact474) (dec_true fact477) (dec_false fact478) (dec_false fact479) (dec_false fact480) (dec_true fact481) (dec_false fact482) (dec_false fact483) (dec_false fact484)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow167 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557057 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))), inferInstance, fact485, realises167⟩
-- 10001000000000010001000: sum(rationals, open-extension(almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness169 : (TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact486, fact487, fact488, fact489, fact490, fact491, fact492, fact493, fact494, fact495, fact496, fact497, fact498, fact499, fact500, fact501, fact502, fact503, fact504, fact506, fact507, fact508, fact509⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises169 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (557073 : Nat).testBit i.val) :=
  Core.mk_realises 557073 (dec_true fact486) (dec_false fact487) (dec_false fact488) (dec_false fact489) (dec_true fact490) (dec_false fact491) (dec_false fact492) (dec_false fact493) (dec_false fact494) (dec_false fact495) (dec_false fact496) (dec_false fact497) (dec_false fact498) (dec_false fact499) (dec_false fact500) (dec_true fact501) (dec_false fact502) (dec_false fact503) (dec_false fact504) (dec_true fact506) (dec_false fact507) (dec_false fact508) (dec_false fact509)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow169 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557073 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact510, realises169⟩
-- 11001000000000010001000: sum(rationals, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness170 : (TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (T1Space ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact511, fact512, fact513, fact514, fact515, fact516, fact517, fact518, fact519, fact520, fact521, fact522, fact523, fact524, fact525, fact526, fact527, fact528, fact529, fact530, fact531, fact532, fact533⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises170 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (557075 : Nat).testBit i.val) :=
  Core.mk_realises 557075 (dec_true fact511) (dec_true fact512) (dec_false fact513) (dec_false fact514) (dec_true fact515) (dec_false fact516) (dec_false fact517) (dec_false fact518) (dec_false fact519) (dec_false fact520) (dec_false fact521) (dec_false fact522) (dec_false fact523) (dec_false fact524) (dec_false fact525) (dec_true fact526) (dec_false fact527) (dec_false fact528) (dec_false fact529) (dec_true fact530) (dec_false fact531) (dec_false fact532) (dec_false fact533)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow170 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557075 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact534, realises170⟩
-- 00001110000000010001000: sum(nat-top-scott, product(arens-space, rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness175 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) := ⟨fact535, fact536, fact537, fact538, fact539, fact540, fact541, fact542, fact543, fact544, fact545, fact546, fact547, fact548, fact549, fact553, fact554, fact555, fact556, fact557, fact558, fact559, fact560⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises175 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))) = (fun i ↦ (557168 : Nat).testBit i.val) :=
  Core.mk_realises 557168 (dec_false fact535) (dec_false fact536) (dec_false fact537) (dec_false fact538) (dec_true fact539) (dec_true fact540) (dec_true fact541) (dec_false fact542) (dec_false fact543) (dec_false fact544) (dec_false fact545) (dec_false fact546) (dec_false fact547) (dec_false fact548) (dec_false fact549) (dec_true fact553) (dec_false fact554) (dec_false fact555) (dec_false fact556) (dec_true fact557) (dec_false fact558) (dec_false fact559) (dec_false fact560)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow175 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557168 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))), inferInstance, fact561, realises175⟩
-- 10001110000000010001000: sum(rationals, open-extension(arens-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness176 : (TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) := ⟨fact563, fact565, fact567, fact569, fact571, fact573, fact575, fact577, fact579, fact581, fact583, fact585, fact586, fact588, fact590, fact592, fact594, fact596, fact598, fact600, fact602, fact604, fact605⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises176 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))) = (fun i ↦ (557169 : Nat).testBit i.val) :=
  Core.mk_realises 557169 (dec_true fact563) (dec_false fact565) (dec_false fact567) (dec_false fact569) (dec_true fact571) (dec_true fact573) (dec_true fact575) (dec_false fact577) (dec_false fact579) (dec_false fact581) (dec_false fact583) (dec_false fact585) (dec_false fact586) (dec_false fact588) (dec_false fact590) (dec_true fact592) (dec_false fact594) (dec_false fact596) (dec_false fact598) (dec_true fact600) (dec_false fact602) (dec_false fact604) (dec_false fact605)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow176 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557169 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))), inferInstance, fact607, realises176⟩
-- 00000000000101110001000: sum(nat-top-scott, sum(khalimsky-line, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness195 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact608, fact609, fact610, fact611, fact613, fact615, fact617, fact618, fact620, fact622, fact624, fact626, fact628, fact630, fact632, fact634, fact636, fact637, fact638, fact640, fact642, fact644, fact646⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises195 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (583680 : Nat).testBit i.val) :=
  Core.mk_realises 583680 (dec_false fact608) (dec_false fact609) (dec_false fact610) (dec_false fact611) (dec_false fact613) (dec_false fact615) (dec_false fact617) (dec_false fact618) (dec_false fact620) (dec_false fact622) (dec_false fact624) (dec_true fact626) (dec_false fact628) (dec_true fact630) (dec_true fact632) (dec_true fact634) (dec_false fact636) (dec_false fact637) (dec_false fact638) (dec_true fact640) (dec_false fact642) (dec_false fact644) (dec_false fact646)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow195 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (583680 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact648, realises195⟩
-- 10000000000101110001000: sum(khalimsky-line, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness196 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact649, fact650, fact651, fact652, fact612, fact614, fact616, fact653, fact619, fact621, fact623, fact625, fact627, fact629, fact631, fact633, fact635, fact654, fact655, fact639, fact641, fact643, fact645⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises196 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (583681 : Nat).testBit i.val) :=
  Core.mk_realises 583681 (dec_true fact649) (dec_false fact650) (dec_false fact651) (dec_false fact652) (dec_false fact612) (dec_false fact614) (dec_false fact616) (dec_false fact653) (dec_false fact619) (dec_false fact621) (dec_false fact623) (dec_true fact625) (dec_false fact627) (dec_true fact629) (dec_true fact631) (dec_true fact633) (dec_false fact635) (dec_false fact654) (dec_false fact655) (dec_true fact639) (dec_false fact641) (dec_false fact643) (dec_false fact645)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow196 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (583681 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))), inferInstance, fact647, realises196⟩
-- 00001000000101110001000: sum(khalimsky-line, product(almost-disjoint-noetherian-nat, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness197 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact656, fact657, fact658, fact659, fact660, fact661, fact662, fact663, fact664, fact665, fact666, fact667, fact668, fact669, fact670, fact671, fact672, fact673, fact674, fact675, fact676, fact677, fact678⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises197 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (583696 : Nat).testBit i.val) :=
  Core.mk_realises 583696 (dec_false fact656) (dec_false fact657) (dec_false fact658) (dec_false fact659) (dec_true fact660) (dec_false fact661) (dec_false fact662) (dec_false fact663) (dec_false fact664) (dec_false fact665) (dec_false fact666) (dec_true fact667) (dec_false fact668) (dec_true fact669) (dec_true fact670) (dec_true fact671) (dec_false fact672) (dec_false fact673) (dec_false fact674) (dec_true fact675) (dec_false fact676) (dec_false fact677) (dec_false fact678)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow197 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (583696 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact679, realises197⟩
-- 10001000000101110001000: sum(khalimsky-line, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness198 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact693, fact694, fact695, fact696, fact697, fact698, fact699, fact700, fact701, fact702⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises198 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (583697 : Nat).testBit i.val) :=
  Core.mk_realises 583697 (dec_true fact680) (dec_false fact681) (dec_false fact682) (dec_false fact683) (dec_true fact684) (dec_false fact685) (dec_false fact686) (dec_false fact687) (dec_false fact688) (dec_false fact689) (dec_false fact690) (dec_true fact691) (dec_false fact692) (dec_true fact693) (dec_true fact694) (dec_true fact695) (dec_false fact696) (dec_false fact697) (dec_false fact698) (dec_true fact699) (dec_false fact700) (dec_false fact701) (dec_false fact702)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow198 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (583697 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact703, realises198⟩
-- 00001000000111110001000: open-extension(sum(khalimsky-line, product(almost-disjoint-noetherian-nat, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness202 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact704, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717, fact718, fact719, fact720, fact721, fact722, fact723, fact724, fact725, fact726, fact727, fact728⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises202 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (587792 : Nat).testBit i.val) :=
  Core.mk_realises 587792 (dec_false fact704) (dec_false fact707) (dec_false fact708) (dec_false fact709) (dec_true fact710) (dec_false fact711) (dec_false fact712) (dec_false fact713) (dec_false fact714) (dec_false fact715) (dec_false fact716) (dec_true fact717) (dec_true fact718) (dec_true fact719) (dec_true fact720) (dec_true fact721) (dec_false fact722) (dec_false fact723) (dec_false fact724) (dec_true fact725) (dec_false fact726) (dec_false fact727) (dec_false fact728)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow202 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (587792 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact729, realises202⟩
-- 10001000000111110001000: open-extension(sum(khalimsky-line, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness203 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact730, fact732, fact733, fact734, fact735, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact746, fact747, fact748, fact749, fact750, fact751, fact752, fact753⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises203 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (587793 : Nat).testBit i.val) :=
  Core.mk_realises 587793 (dec_true fact730) (dec_false fact732) (dec_false fact733) (dec_false fact734) (dec_true fact735) (dec_false fact736) (dec_false fact737) (dec_false fact738) (dec_false fact739) (dec_false fact740) (dec_false fact741) (dec_true fact742) (dec_true fact743) (dec_true fact744) (dec_true fact745) (dec_true fact746) (dec_false fact747) (dec_false fact748) (dec_false fact749) (dec_true fact750) (dec_false fact751) (dec_false fact752) (dec_false fact753)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow203 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (587793 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact754, realises203⟩
-- 00000000000111111001000: sum(nat-top-scott, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness205 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises205 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (653312 : Nat).testBit i.val) :=
  Core.mk_realises 653312 (dec_false fact755) (dec_false fact756) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_false fact760) (dec_false fact761) (dec_false fact762) (dec_false fact763) (dec_false fact764) (dec_false fact765) (dec_true fact766) (dec_true fact767) (dec_true fact768) (dec_true fact769) (dec_true fact770) (dec_true fact771) (dec_false fact772) (dec_false fact773) (dec_true fact774) (dec_false fact775) (dec_false fact776) (dec_false fact777)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow205 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (653312 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))), inferInstance, fact778, realises205⟩
-- 10000000000111111001000: product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness206 : (TopologyByExample.TDSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := ⟨fact314, fact316, fact318, fact320, fact263, fact266, fact269, fact322, fact273, fact276, fact279, fact282, fact398, fact287, fact290, fact476, fact475, fact324, fact326, fact299, fact302, fact305, fact308⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises206 : Core.studyRow ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (653313 : Nat).testBit i.val) :=
  Core.mk_realises 653313 (dec_true fact314) (dec_false fact316) (dec_false fact318) (dec_false fact320) (dec_false fact263) (dec_false fact266) (dec_false fact269) (dec_false fact322) (dec_false fact273) (dec_false fact276) (dec_false fact279) (dec_true fact282) (dec_true fact398) (dec_true fact287) (dec_true fact290) (dec_true fact476) (dec_true fact475) (dec_false fact324) (dec_false fact326) (dec_true fact299) (dec_false fact302) (dec_false fact305) (dec_false fact308)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow206 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (653313 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)), inferInstance, fact311, realises206⟩
-- 00001000000111111001000: product(almost-disjoint-noetherian-nat, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness207 : (¬(TopologyByExample.TDSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) := ⟨Shared01.fact296, fact330, fact332, fact334, fact336, fact338, fact340, Shared01.fact274, fact343, Shared01.fact275, Shared01.fact277, Shared01.fact289, Shared01.fact282, Shared01.fact293, Shared01.fact285, Shared01.fact280, Shared01.fact279, fact353, fact355, Shared01.fact291, Shared01.fact292, Shared01.fact294, Shared01.fact276⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises207 : Core.studyRow ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (653328 : Nat).testBit i.val) :=
  Core.mk_realises 653328 (dec_false Shared01.fact296) (dec_false fact330) (dec_false fact332) (dec_false fact334) (dec_true fact336) (dec_false fact338) (dec_false fact340) (dec_false Shared01.fact274) (dec_false fact343) (dec_false Shared01.fact275) (dec_false Shared01.fact277) (dec_true Shared01.fact289) (dec_true Shared01.fact282) (dec_true Shared01.fact293) (dec_true Shared01.fact285) (dec_true Shared01.fact280) (dec_true Shared01.fact279) (dec_false fact353) (dec_false fact355) (dec_true Shared01.fact291) (dec_false Shared01.fact292) (dec_false Shared01.fact294) (dec_false Shared01.fact276)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow207 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (653328 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)), inferInstance, Shared01.fact298, realises207⟩
-- 10001000000111111001000: open-extension(almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness208 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨Shared03.fact291, Shared03.fact294, Shared03.fact281, Shared03.fact295, Shared03.fact276, Shared03.fact296, Shared03.fact289, Shared03.fact259, Shared03.fact284, Shared03.fact262, Shared03.fact265, Shared03.fact273, fact779, Shared03.fact282, Shared03.fact270, Shared03.fact268, fact780, Shared03.fact297, Shared03.fact278, fact505, Shared03.fact279, Shared03.fact286, Shared03.fact264⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises208 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (653329 : Nat).testBit i.val) :=
  Core.mk_realises 653329 (dec_true Shared03.fact291) (dec_false Shared03.fact294) (dec_false Shared03.fact281) (dec_false Shared03.fact295) (dec_true Shared03.fact276) (dec_false Shared03.fact296) (dec_false Shared03.fact289) (dec_false Shared03.fact259) (dec_false Shared03.fact284) (dec_false Shared03.fact262) (dec_false Shared03.fact265) (dec_true Shared03.fact273) (dec_true fact779) (dec_true Shared03.fact282) (dec_true Shared03.fact270) (dec_true Shared03.fact268) (dec_true fact780) (dec_false Shared03.fact297) (dec_false Shared03.fact278) (dec_true fact505) (dec_false Shared03.fact279) (dec_false Shared03.fact286) (dec_false Shared03.fact264)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow208 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (653329 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, Shared03.fact293, realises208⟩
-- 11001000000111111001000: almost-disjoint-noetherian-nat
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness209 : (TopologyByExample.TDSpace TopologyByExample.AlmostDisjointNoetherianNat) ∧ (T1Space TopologyByExample.AlmostDisjointNoetherianNat) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.AlmostDisjointNoetherianNat)) ∧ (¬(T2Space TopologyByExample.AlmostDisjointNoetherianNat)) ∧ (TopologyByExample.DSpace TopologyByExample.AlmostDisjointNoetherianNat) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.AlmostDisjointNoetherianNat)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.AlmostDisjointNoetherianNat)) ∧ (¬(AlexandrovDiscrete TopologyByExample.AlmostDisjointNoetherianNat)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.AlmostDisjointNoetherianNat)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.AlmostDisjointNoetherianNat)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.AlmostDisjointNoetherianNat)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.AlmostDisjointNoetherianNat) ∧ (CompactSpace TopologyByExample.AlmostDisjointNoetherianNat) ∧ (LocallyCompactSpace TopologyByExample.AlmostDisjointNoetherianNat) ∧ (PrespectralSpace TopologyByExample.AlmostDisjointNoetherianNat) ∧ (TopologyByExample.CoherentSpace TopologyByExample.AlmostDisjointNoetherianNat) ∧ (TopologicalSpace.NoetherianSpace TopologyByExample.AlmostDisjointNoetherianNat) ∧ (¬(ZeroDimensionalSpace TopologyByExample.AlmostDisjointNoetherianNat)) ∧ (¬(Finite TopologyByExample.AlmostDisjointNoetherianNat)) ∧ (Countable TopologyByExample.AlmostDisjointNoetherianNat) ∧ (¬(FirstCountableTopology TopologyByExample.AlmostDisjointNoetherianNat)) ∧ (¬(SecondCountableTopology TopologyByExample.AlmostDisjointNoetherianNat)) ∧ (¬(BaireSpace TopologyByExample.AlmostDisjointNoetherianNat)) := ⟨Shared03.fact290, Shared03.fact274, Shared03.fact727, Shared03.fact739, Shared03.fact275, Shared03.fact287, Shared03.fact288, Shared03.fact258, Shared03.fact283, Shared03.fact261, Shared03.fact260, Shared03.fact272, Shared03.fact711, Shared03.fact271, Shared03.fact269, Shared03.fact267, Shared03.fact266, Shared03.fact743, Shared03.fact277, Shared03.fact721, Shared03.fact257, Shared03.fact285, Shared03.fact263⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises209 : Core.studyRow (TopologyByExample.AlmostDisjointNoetherianNat) = (fun i ↦ (653331 : Nat).testBit i.val) :=
  Core.mk_realises 653331 (dec_true Shared03.fact290) (dec_true Shared03.fact274) (dec_false Shared03.fact727) (dec_false Shared03.fact739) (dec_true Shared03.fact275) (dec_false Shared03.fact287) (dec_false Shared03.fact288) (dec_false Shared03.fact258) (dec_false Shared03.fact283) (dec_false Shared03.fact261) (dec_false Shared03.fact260) (dec_true Shared03.fact272) (dec_true Shared03.fact711) (dec_true Shared03.fact271) (dec_true Shared03.fact269) (dec_true Shared03.fact267) (dec_true Shared03.fact266) (dec_false Shared03.fact743) (dec_false Shared03.fact277) (dec_true Shared03.fact721) (dec_false Shared03.fact257) (dec_false Shared03.fact285) (dec_false Shared03.fact263)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow209 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (653331 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.AlmostDisjointNoetherianNat), inferInstance, Shared03.fact292, realises209⟩
-- 11111110000000010101000: product(arens-space, rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness210 : (TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) × (ℚ))) ∧ (T1Space ((TopologyByExample.ArensSpace) × (ℚ))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) × (ℚ))) ∧ (T2Space ((TopologyByExample.ArensSpace) × (ℚ))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ArensSpace) × (ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) × (ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) × (ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) × (ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.ArensSpace) × (ℚ))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (Countable ((TopologyByExample.ArensSpace) × (ℚ))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(BaireSpace ((TopologyByExample.ArensSpace) × (ℚ)))) := ⟨fact781, fact782, fact551, fact550, fact146, fact149, fact148, fact154, fact156, fact158, fact160, fact162, fact164, fact166, fact168, fact552, fact171, fact783, fact174, fact176, fact178, fact180, fact182⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises210 : Core.studyRow ((TopologyByExample.ArensSpace) × (ℚ)) = (fun i ↦ (688255 : Nat).testBit i.val) :=
  Core.mk_realises 688255 (dec_true fact781) (dec_true fact782) (dec_true fact551) (dec_true fact550) (dec_true fact146) (dec_true fact149) (dec_true fact148) (dec_false fact154) (dec_false fact156) (dec_false fact158) (dec_false fact160) (dec_false fact162) (dec_false fact164) (dec_false fact166) (dec_false fact168) (dec_true fact552) (dec_false fact171) (dec_true fact783) (dec_false fact174) (dec_true fact176) (dec_false fact178) (dec_false fact180) (dec_false fact182)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow210 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (688255 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) × (ℚ)), inferInstance, fact184, realises210⟩
-- 10001000000111000000001: closed-extension(product(telophase, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness542 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact806⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises542 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (4208657 : Nat).testBit i.val) :=
  Core.mk_realises 4208657 (dec_true fact784) (dec_false fact785) (dec_false fact786) (dec_false fact787) (dec_true fact788) (dec_false fact789) (dec_false fact790) (dec_false fact791) (dec_false fact792) (dec_false fact793) (dec_false fact794) (dec_true fact795) (dec_true fact796) (dec_true fact797) (dec_false fact798) (dec_false fact799) (dec_false fact800) (dec_false fact801) (dec_false fact802) (dec_false fact803) (dec_false fact804) (dec_false fact805) (dec_true fact806)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow542 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208657 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact807, realises542⟩
-- 10000000000000000001001: sum(arens-space, product(closed-ray-bounded-rationals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness674 : (TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises674 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (4718593 : Nat).testBit i.val) :=
  Core.mk_realises 4718593 (dec_true fact808) (dec_false fact809) (dec_false fact810) (dec_false fact811) (dec_false fact812) (dec_false fact813) (dec_false fact814) (dec_false fact815) (dec_false fact816) (dec_false fact817) (dec_false fact818) (dec_false fact819) (dec_false fact820) (dec_false fact821) (dec_false fact822) (dec_false fact823) (dec_false fact824) (dec_false fact825) (dec_false fact826) (dec_true fact827) (dec_false fact828) (dec_false fact829) (dec_true fact830)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow674 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718593 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact831, realises674⟩
-- 10001000000000000001001: closed-extension(sum(rationals, product(poset-two-zeros, almost-disjoint-noetherian-nat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness676 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact832, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises676 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) = (fun i ↦ (4718609 : Nat).testBit i.val) :=
  Core.mk_realises 4718609 (dec_true fact832) (dec_false fact834) (dec_false fact835) (dec_false fact836) (dec_true fact837) (dec_false fact838) (dec_false fact839) (dec_false fact840) (dec_false fact841) (dec_false fact842) (dec_false fact843) (dec_false fact844) (dec_false fact845) (dec_false fact846) (dec_false fact847) (dec_false fact848) (dec_false fact849) (dec_false fact850) (dec_false fact851) (dec_true fact852) (dec_false fact853) (dec_false fact854) (dec_true fact855)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow676 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718609 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))), inferInstance, fact856, realises676⟩
-- 00001110000000000001001: sum(arens-space, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness679 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact857, fact858, fact859, fact860, fact861, fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises679 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (4718704 : Nat).testBit i.val) :=
  Core.mk_realises 4718704 (dec_false fact857) (dec_false fact858) (dec_false fact859) (dec_false fact860) (dec_true fact861) (dec_true fact862) (dec_true fact863) (dec_false fact864) (dec_false fact865) (dec_false fact866) (dec_false fact867) (dec_false fact868) (dec_false fact869) (dec_false fact870) (dec_false fact871) (dec_false fact872) (dec_false fact873) (dec_false fact874) (dec_false fact875) (dec_true fact876) (dec_false fact877) (dec_false fact878) (dec_true fact879)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow679 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718704 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact880, realises679⟩
-- 10001110000000000001001: product(arens-space, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness680 : (TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact186, fact189, fact191, fact193, fact195, fact198, fact197, fact201, fact203, fact205, fact207, fact209, fact211, fact213, fact215, fact217, fact219, fact221, fact223, fact225, fact227, fact229, fact881⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises680 : Core.studyRow ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4718705 : Nat).testBit i.val) :=
  Core.mk_realises 4718705 (dec_true fact186) (dec_false fact189) (dec_false fact191) (dec_false fact193) (dec_true fact195) (dec_true fact198) (dec_true fact197) (dec_false fact201) (dec_false fact203) (dec_false fact205) (dec_false fact207) (dec_false fact209) (dec_false fact211) (dec_false fact213) (dec_false fact215) (dec_false fact217) (dec_false fact219) (dec_false fact221) (dec_false fact223) (dec_true fact225) (dec_false fact227) (dec_false fact229) (dec_true fact881)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow680 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718705 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact232, realises680⟩
-- 11001110000000000001001: sum(arens-space, two-limit-sequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness681 : (TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (T1Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T2Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (Countable ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (BaireSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence))) := ⟨fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact901, fact902, fact903, fact904⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises681 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)) = (fun i ↦ (4718707 : Nat).testBit i.val) :=
  Core.mk_realises 4718707 (dec_true fact882) (dec_true fact883) (dec_false fact884) (dec_false fact885) (dec_true fact886) (dec_true fact887) (dec_true fact888) (dec_false fact889) (dec_false fact890) (dec_false fact891) (dec_false fact892) (dec_false fact893) (dec_false fact894) (dec_false fact895) (dec_false fact896) (dec_false fact897) (dec_false fact898) (dec_false fact899) (dec_false fact900) (dec_true fact901) (dec_false fact902) (dec_false fact903) (dec_true fact904)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow681 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718707 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)), inferInstance, fact905, realises681⟩
-- 00000000000101100001001: closed-extension(sum(nat-top-scott, sum(product(khalimsky-line, non-coherent-alexandrov), product(almost-disjoint-noetherian-nat, nat-upper-alexandrov))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness695 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact906, fact908, fact909, fact910, fact911, fact912, fact913, fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises695 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) = (fun i ↦ (4745216 : Nat).testBit i.val) :=
  Core.mk_realises 4745216 (dec_false fact906) (dec_false fact908) (dec_false fact909) (dec_false fact910) (dec_false fact911) (dec_false fact912) (dec_false fact913) (dec_false fact914) (dec_false fact915) (dec_false fact916) (dec_false fact917) (dec_true fact918) (dec_false fact919) (dec_true fact920) (dec_true fact921) (dec_false fact922) (dec_false fact923) (dec_false fact924) (dec_false fact925) (dec_true fact926) (dec_false fact927) (dec_false fact928) (dec_true fact929)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow695 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4745216 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))), inferInstance, fact930, realises695⟩
-- 10000000000101100001001: closed-extension(sum(product(khalimsky-line, non-coherent-alexandrov), product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness696 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact931, fact934, fact935, fact936, fact937, fact938, fact939, fact940, fact941, fact942, fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises696 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4745217 : Nat).testBit i.val) :=
  Core.mk_realises 4745217 (dec_true fact931) (dec_false fact934) (dec_false fact935) (dec_false fact936) (dec_false fact937) (dec_false fact938) (dec_false fact939) (dec_false fact940) (dec_false fact941) (dec_false fact942) (dec_false fact943) (dec_true fact944) (dec_false fact945) (dec_true fact946) (dec_true fact947) (dec_false fact948) (dec_false fact949) (dec_false fact950) (dec_false fact951) (dec_true fact952) (dec_false fact953) (dec_false fact954) (dec_true fact955)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow696 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4745217 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact956, realises696⟩
-- 00001000000101100001001: closed-extension(sum(product(khalimsky-line, non-coherent-alexandrov), product(almost-disjoint-noetherian-nat, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness697 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact957, fact959, fact960, fact961, fact962, fact963, fact964, fact965, fact966, fact967, fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises697 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (4745232 : Nat).testBit i.val) :=
  Core.mk_realises 4745232 (dec_false fact957) (dec_false fact959) (dec_false fact960) (dec_false fact961) (dec_true fact962) (dec_false fact963) (dec_false fact964) (dec_false fact965) (dec_false fact966) (dec_false fact967) (dec_false fact968) (dec_true fact969) (dec_false fact970) (dec_true fact971) (dec_true fact972) (dec_false fact973) (dec_false fact974) (dec_false fact975) (dec_false fact976) (dec_true fact977) (dec_false fact978) (dec_false fact979) (dec_true fact980)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow697 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4745232 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact981, realises697⟩
-- 10001000000101100001001: closed-extension(sum(khalimsky-line, product(poset-two-zeros, almost-disjoint-noetherian-nat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness698 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact982, fact984, fact985, fact986, fact987, fact988, fact989, fact990, fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises698 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) = (fun i ↦ (4745233 : Nat).testBit i.val) :=
  Core.mk_realises 4745233 (dec_true fact982) (dec_false fact984) (dec_false fact985) (dec_false fact986) (dec_true fact987) (dec_false fact988) (dec_false fact989) (dec_false fact990) (dec_false fact991) (dec_false fact992) (dec_false fact993) (dec_true fact994) (dec_false fact995) (dec_true fact996) (dec_true fact997) (dec_false fact998) (dec_false fact999) (dec_false fact1000) (dec_false fact1001) (dec_true fact1002) (dec_false fact1003) (dec_false fact1004) (dec_true fact1005)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow698 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4745233 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))), inferInstance, fact1006, realises698⟩
-- 00000000000111100001001: closed-extension(sum(product(poset-two-zeros, nat-top-scott), product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness699 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1007, fact1010, fact1011, fact1012, fact1013, fact1014, fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises699 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4749312 : Nat).testBit i.val) :=
  Core.mk_realises 4749312 (dec_false fact1007) (dec_false fact1010) (dec_false fact1011) (dec_false fact1012) (dec_false fact1013) (dec_false fact1014) (dec_false fact1015) (dec_false fact1016) (dec_false fact1017) (dec_false fact1018) (dec_false fact1019) (dec_true fact1020) (dec_true fact1021) (dec_true fact1022) (dec_true fact1023) (dec_false fact1024) (dec_false fact1025) (dec_false fact1026) (dec_false fact1027) (dec_true fact1028) (dec_false fact1029) (dec_false fact1030) (dec_true fact1031)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow699 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4749312 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1032, realises699⟩
-- 10000000000111100001001: closed-extension(sum(poset-two-zeros, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness700 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1033, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises700 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4749313 : Nat).testBit i.val) :=
  Core.mk_realises 4749313 (dec_true fact1033) (dec_false fact1035) (dec_false fact1036) (dec_false fact1037) (dec_false fact1038) (dec_false fact1039) (dec_false fact1040) (dec_false fact1041) (dec_false fact1042) (dec_false fact1043) (dec_false fact1044) (dec_true fact1045) (dec_true fact1046) (dec_true fact1047) (dec_true fact1048) (dec_false fact1049) (dec_false fact1050) (dec_false fact1051) (dec_false fact1052) (dec_true fact1053) (dec_false fact1054) (dec_false fact1055) (dec_true fact1056)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow700 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4749313 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1057, realises700⟩
-- 00001000000111100001001: closed-extension(sum(nat-top-scott, product(poset-two-zeros, almost-disjoint-noetherian-nat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness701 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact1058, fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises701 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) = (fun i ↦ (4749328 : Nat).testBit i.val) :=
  Core.mk_realises 4749328 (dec_false fact1058) (dec_false fact1060) (dec_false fact1061) (dec_false fact1062) (dec_true fact1063) (dec_false fact1064) (dec_false fact1065) (dec_false fact1066) (dec_false fact1067) (dec_false fact1068) (dec_false fact1069) (dec_true fact1070) (dec_true fact1071) (dec_true fact1072) (dec_true fact1073) (dec_false fact1074) (dec_false fact1075) (dec_false fact1076) (dec_false fact1077) (dec_true fact1078) (dec_false fact1079) (dec_false fact1080) (dec_true fact1081)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow701 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4749328 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))), inferInstance, fact1082, realises701⟩
-- 10001000000111100001001: closed-extension(product(poset-two-zeros, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness702 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact1083, fact1085, fact1086, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises702 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (4749329 : Nat).testBit i.val) :=
  Core.mk_realises 4749329 (dec_true fact1083) (dec_false fact1085) (dec_false fact1086) (dec_false fact1087) (dec_true fact1088) (dec_false fact1089) (dec_false fact1090) (dec_false fact1091) (dec_false fact1092) (dec_false fact1093) (dec_false fact1094) (dec_true fact1095) (dec_true fact1096) (dec_true fact1097) (dec_true fact1098) (dec_false fact1099) (dec_false fact1100) (dec_false fact1101) (dec_false fact1102) (dec_true fact1103) (dec_false fact1104) (dec_false fact1105) (dec_true fact1106)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow702 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4749329 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact1107, realises702⟩
-- 10000000000000010001001: closed-extension(sum(rationals, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness704 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1108, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises704 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4751361 : Nat).testBit i.val) :=
  Core.mk_realises 4751361 (dec_true fact1108) (dec_false fact1110) (dec_false fact1111) (dec_false fact1112) (dec_false fact1113) (dec_false fact1114) (dec_false fact1115) (dec_false fact1116) (dec_false fact1117) (dec_false fact1118) (dec_false fact1119) (dec_false fact1120) (dec_false fact1121) (dec_false fact1122) (dec_false fact1123) (dec_true fact1124) (dec_false fact1125) (dec_false fact1126) (dec_false fact1127) (dec_true fact1128) (dec_false fact1129) (dec_false fact1130) (dec_true fact1131)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow704 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751361 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1132, realises704⟩
-- 10001000000000010001001: closed-extension(sum(rationals, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness706 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact1133, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises706 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (4751377 : Nat).testBit i.val) :=
  Core.mk_realises 4751377 (dec_true fact1133) (dec_false fact1135) (dec_false fact1136) (dec_false fact1137) (dec_true fact1138) (dec_false fact1139) (dec_false fact1140) (dec_false fact1141) (dec_false fact1142) (dec_false fact1143) (dec_false fact1144) (dec_false fact1145) (dec_false fact1146) (dec_false fact1147) (dec_false fact1148) (dec_true fact1149) (dec_false fact1150) (dec_false fact1151) (dec_false fact1152) (dec_true fact1153) (dec_false fact1154) (dec_false fact1155) (dec_true fact1156)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow706 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751377 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact1157, realises706⟩
-- 00001110000000010001001: sum(arens-space, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness709 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises709 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (4751472 : Nat).testBit i.val) :=
  Core.mk_realises 4751472 (dec_false fact1158) (dec_false fact1159) (dec_false fact1160) (dec_false fact1161) (dec_true fact1162) (dec_true fact1163) (dec_true fact1164) (dec_false fact1165) (dec_false fact1166) (dec_false fact1167) (dec_false fact1168) (dec_false fact1169) (dec_false fact1170) (dec_false fact1171) (dec_false fact1172) (dec_true fact1173) (dec_false fact1174) (dec_false fact1175) (dec_false fact1176) (dec_true fact1177) (dec_false fact1178) (dec_false fact1179) (dec_true fact1180)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow709 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751472 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1181, realises709⟩
-- 10001110000000010001001: closed-extension(arens-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness710 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace))) := ⟨fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises710 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)) = (fun i ↦ (4751473 : Nat).testBit i.val) :=
  Core.mk_realises 4751473 (dec_true fact1182) (dec_false fact1183) (dec_false fact1184) (dec_false fact1185) (dec_true fact1186) (dec_true fact1187) (dec_true fact1188) (dec_false fact1189) (dec_false fact1190) (dec_false fact1191) (dec_false fact1192) (dec_false fact1193) (dec_false fact1194) (dec_false fact1195) (dec_false fact1196) (dec_true fact1197) (dec_false fact1198) (dec_false fact1199) (dec_false fact1200) (dec_true fact1201) (dec_false fact1202) (dec_false fact1203) (dec_true fact1204)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow710 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751473 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)), inferInstance, fact1205, realises710⟩
-- 10001110000010010001001: open-extension(arens-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness723 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))) := ⟨fact562, fact564, fact566, fact568, fact570, fact572, fact574, fact576, fact578, fact580, fact582, fact584, fact1206, fact587, fact589, fact591, fact593, fact595, fact597, fact599, fact601, fact603, fact1207⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises723 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)) = (fun i ↦ (4755569 : Nat).testBit i.val) :=
  Core.mk_realises 4755569 (dec_true fact562) (dec_false fact564) (dec_false fact566) (dec_false fact568) (dec_true fact570) (dec_true fact572) (dec_true fact574) (dec_false fact576) (dec_false fact578) (dec_false fact580) (dec_false fact582) (dec_false fact584) (dec_true fact1206) (dec_false fact587) (dec_false fact589) (dec_true fact591) (dec_false fact593) (dec_false fact595) (dec_false fact597) (dec_true fact599) (dec_false fact601) (dec_false fact603) (dec_true fact1207)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow723 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755569 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)), inferInstance, fact606, realises723⟩
-- 00000000000101110001001: closed-extension(sum(nat-top-scott, sum(khalimsky-line, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness728 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact1208, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises728 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) = (fun i ↦ (4777984 : Nat).testBit i.val) :=
  Core.mk_realises 4777984 (dec_false fact1208) (dec_false fact1210) (dec_false fact1211) (dec_false fact1212) (dec_false fact1213) (dec_false fact1214) (dec_false fact1215) (dec_false fact1216) (dec_false fact1217) (dec_false fact1218) (dec_false fact1219) (dec_true fact1220) (dec_false fact1221) (dec_true fact1222) (dec_true fact1223) (dec_true fact1224) (dec_false fact1225) (dec_false fact1226) (dec_false fact1227) (dec_true fact1228) (dec_false fact1229) (dec_false fact1230) (dec_true fact1231)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow728 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4777984 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))), inferInstance, fact1232, realises728⟩
-- 10000000000101110001001: closed-extension(sum(khalimsky-line, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness729 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1233, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises729 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4777985 : Nat).testBit i.val) :=
  Core.mk_realises 4777985 (dec_true fact1233) (dec_false fact1235) (dec_false fact1236) (dec_false fact1237) (dec_false fact1238) (dec_false fact1239) (dec_false fact1240) (dec_false fact1241) (dec_false fact1242) (dec_false fact1243) (dec_false fact1244) (dec_true fact1245) (dec_false fact1246) (dec_true fact1247) (dec_true fact1248) (dec_true fact1249) (dec_false fact1250) (dec_false fact1251) (dec_false fact1252) (dec_true fact1253) (dec_false fact1254) (dec_false fact1255) (dec_true fact1256)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow729 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4777985 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1257, realises729⟩
-- 00001000000101110001001: closed-extension(sum(khalimsky-line, product(almost-disjoint-noetherian-nat, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness730 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises730 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (4778000 : Nat).testBit i.val) :=
  Core.mk_realises 4778000 (dec_false fact1258) (dec_false fact1259) (dec_false fact1260) (dec_false fact1261) (dec_true fact1262) (dec_false fact1263) (dec_false fact1264) (dec_false fact1265) (dec_false fact1266) (dec_false fact1267) (dec_false fact1268) (dec_true fact1269) (dec_false fact1270) (dec_true fact1271) (dec_true fact1272) (dec_true fact1273) (dec_false fact1274) (dec_false fact1275) (dec_false fact1276) (dec_true fact1277) (dec_false fact1278) (dec_false fact1279) (dec_true fact1280)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow730 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4778000 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1281, realises730⟩
-- 10001000000101110001001: closed-extension(sum(khalimsky-line, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness731 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact1282, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises731 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (4778001 : Nat).testBit i.val) :=
  Core.mk_realises 4778001 (dec_true fact1282) (dec_false fact1283) (dec_false fact1284) (dec_false fact1285) (dec_true fact1286) (dec_false fact1287) (dec_false fact1288) (dec_false fact1289) (dec_false fact1290) (dec_false fact1291) (dec_false fact1292) (dec_true fact1293) (dec_false fact1294) (dec_true fact1295) (dec_true fact1296) (dec_true fact1297) (dec_false fact1298) (dec_false fact1299) (dec_false fact1300) (dec_true fact1301) (dec_false fact1302) (dec_false fact1303) (dec_true fact1304)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow731 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4778001 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact1305, realises731⟩
-- 00001000000111110001001: closed-extension(open-extension(sum(khalimsky-line, product(almost-disjoint-noetherian-nat, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness734 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1306, fact1307, fact1309, fact1313, fact1314, fact1308, fact1315, fact1316, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1332, fact1333, fact1334, fact1330, fact1335, fact1336⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises734 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (4782096 : Nat).testBit i.val) :=
  Core.mk_realises 4782096 (dec_false fact1306) (dec_false fact1307) (dec_false fact1309) (dec_false fact1313) (dec_true fact1314) (dec_false fact1308) (dec_false fact1315) (dec_false fact1316) (dec_false fact1317) (dec_false fact1318) (dec_false fact1319) (dec_true fact1320) (dec_true fact1321) (dec_true fact1322) (dec_true fact1323) (dec_true fact1324) (dec_false fact1325) (dec_false fact1332) (dec_false fact1333) (dec_true fact1334) (dec_false fact1330) (dec_false fact1335) (dec_true fact1336)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow734 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4782096 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1337, realises734⟩
-- 10001000000111110001001: closed-extension(open-extension(sum(khalimsky-line, almost-disjoint-noetherian-nat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness735 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact1338, fact1347, fact1349, fact1353, fact1354, fact1348, fact1355, fact1356, fact1357, fact1358, fact1359, fact1360, fact1361, fact1362, fact1363, fact1364, fact1365, fact1368, fact1369, fact1339, fact1345, fact1370, fact1371⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises735 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) = (fun i ↦ (4782097 : Nat).testBit i.val) :=
  Core.mk_realises 4782097 (dec_true fact1338) (dec_false fact1347) (dec_false fact1349) (dec_false fact1353) (dec_true fact1354) (dec_false fact1348) (dec_false fact1355) (dec_false fact1356) (dec_false fact1357) (dec_false fact1358) (dec_false fact1359) (dec_true fact1360) (dec_true fact1361) (dec_true fact1362) (dec_true fact1363) (dec_true fact1364) (dec_false fact1365) (dec_false fact1368) (dec_false fact1369) (dec_true fact1339) (dec_false fact1345) (dec_false fact1370) (dec_true fact1371)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow735 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4782097 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))), inferInstance, fact1372, realises735⟩
-- 00000000000111111001001: closed-extension(sum(nat-top-scott, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness736 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1373, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386, fact1387, fact1388, fact1389, fact1390, fact1391, fact1392, fact1393, fact1394, fact1395, fact1396⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises736 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4847616 : Nat).testBit i.val) :=
  Core.mk_realises 4847616 (dec_false fact1373) (dec_false fact1375) (dec_false fact1376) (dec_false fact1377) (dec_false fact1378) (dec_false fact1379) (dec_false fact1380) (dec_false fact1381) (dec_false fact1382) (dec_false fact1383) (dec_false fact1384) (dec_true fact1385) (dec_true fact1386) (dec_true fact1387) (dec_true fact1388) (dec_true fact1389) (dec_true fact1390) (dec_false fact1391) (dec_false fact1392) (dec_true fact1393) (dec_false fact1394) (dec_false fact1395) (dec_true fact1396)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow736 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4847616 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1397, realises736⟩
-- 10000000000111111001001: closed-extension(product(almost-disjoint-noetherian-nat, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness737 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := ⟨fact1398, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413, fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises737 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (4847617 : Nat).testBit i.val) :=
  Core.mk_realises 4847617 (dec_true fact1398) (dec_false fact1400) (dec_false fact1401) (dec_false fact1402) (dec_false fact1403) (dec_false fact1404) (dec_false fact1405) (dec_false fact1406) (dec_false fact1407) (dec_false fact1408) (dec_false fact1409) (dec_true fact1410) (dec_true fact1411) (dec_true fact1412) (dec_true fact1413) (dec_true fact1414) (dec_true fact1415) (dec_false fact1416) (dec_false fact1417) (dec_true fact1418) (dec_false fact1419) (dec_false fact1420) (dec_true fact1421)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow737 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4847617 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))), inferInstance, fact1422, realises737⟩
-- 00001000000111111001001: closed-extension(product(almost-disjoint-noetherian-nat, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness738 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1423, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises738 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (4847632 : Nat).testBit i.val) :=
  Core.mk_realises 4847632 (dec_false fact1423) (dec_false fact1425) (dec_false fact1426) (dec_false fact1427) (dec_true fact1428) (dec_false fact1429) (dec_false fact1430) (dec_false fact1431) (dec_false fact1432) (dec_false fact1433) (dec_false fact1434) (dec_true fact1435) (dec_true fact1436) (dec_true fact1437) (dec_true fact1438) (dec_true fact1439) (dec_true fact1440) (dec_false fact1441) (dec_false fact1442) (dec_true fact1443) (dec_false fact1444) (dec_false fact1445) (dec_true fact1446)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow738 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4847632 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1447, realises738⟩
-- 10001000000111111001001: closed-extension(almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness739 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat))) := ⟨fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467, fact1468, fact1469, fact1470⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises739 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (4847633 : Nat).testBit i.val) :=
  Core.mk_realises 4847633 (dec_true fact1448) (dec_false fact1449) (dec_false fact1450) (dec_false fact1451) (dec_true fact1452) (dec_false fact1453) (dec_false fact1454) (dec_false fact1455) (dec_false fact1456) (dec_false fact1457) (dec_false fact1458) (dec_true fact1459) (dec_true fact1460) (dec_true fact1461) (dec_true fact1462) (dec_true fact1463) (dec_true fact1464) (dec_false fact1465) (dec_false fact1466) (dec_true fact1467) (dec_false fact1468) (dec_false fact1469) (dec_true fact1470)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow739 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4847633 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact1471, realises739⟩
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
theorem witness893 : (TopologyByExample.TDSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (SecondCountableTopology ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (BaireSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact1474, fact1476, fact1477, fact1478, fact1480, fact1484, fact1483, fact1490, fact1492, fact1497, fact1498, fact1500, fact1502, fact1503, fact1505, fact1506, fact1508, fact1509, fact1512, fact1515, fact1517, fact1519, fact1522⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises893 : Core.studyRow ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (7340145 : Nat).testBit i.val) :=
  Core.mk_realises 7340145 (dec_true fact1474) (dec_false fact1476) (dec_false fact1477) (dec_false fact1478) (dec_true fact1480) (dec_true fact1484) (dec_true fact1483) (dec_false fact1490) (dec_false fact1492) (dec_false fact1497) (dec_false fact1498) (dec_false fact1500) (dec_false fact1502) (dec_false fact1503) (dec_false fact1505) (dec_false fact1506) (dec_false fact1508) (dec_false fact1509) (dec_false fact1512) (dec_false fact1515) (dec_true fact1517) (dec_true fact1519) (dec_true fact1522)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow893 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340145 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1524, realises893⟩
-- 10001110000000010000111: closed-extension(baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness956 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (ℕ → ℕ))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (ℕ → ℕ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (ℕ → ℕ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (ℕ → ℕ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (ℕ → ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (ℕ → ℕ))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (ℕ → ℕ))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (ℕ → ℕ))) := ⟨fact1525, fact1526, fact1527, fact1528, fact1529, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548, fact1549, fact1550⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises956 : Core.studyRow (TopologyByExample.ClosedExtension (ℕ → ℕ)) = (fun i ↦ (7372913 : Nat).testBit i.val) :=
  Core.mk_realises 7372913 (dec_true fact1525) (dec_false fact1526) (dec_false fact1527) (dec_false fact1528) (dec_true fact1529) (dec_true fact1532) (dec_true fact1533) (dec_false fact1534) (dec_false fact1535) (dec_false fact1536) (dec_false fact1537) (dec_false fact1538) (dec_false fact1539) (dec_false fact1540) (dec_false fact1541) (dec_true fact1543) (dec_false fact1544) (dec_false fact1545) (dec_false fact1546) (dec_false fact1547) (dec_true fact1548) (dec_true fact1549) (dec_true fact1550)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow956 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372913 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (ℕ → ℕ)), inferInstance, fact1551, realises956⟩
-- 10001110000111110000111: open-extension(cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1006 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (CompactSpace (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (BaireSpace (TopologyByExample.OpenExtension (ℕ → Bool))) := ⟨fact1552, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570, fact1571, fact1572, fact1573, fact1574, fact1575⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1006 : Core.studyRow (TopologyByExample.OpenExtension (ℕ → Bool)) = (fun i ↦ (7403633 : Nat).testBit i.val) :=
  Core.mk_realises 7403633 (dec_true fact1552) (dec_false fact1554) (dec_false fact1555) (dec_false fact1556) (dec_true fact1557) (dec_true fact1558) (dec_true fact1559) (dec_false fact1560) (dec_false fact1561) (dec_false fact1562) (dec_false fact1563) (dec_true fact1564) (dec_true fact1565) (dec_true fact1566) (dec_true fact1567) (dec_true fact1568) (dec_false fact1569) (dec_false fact1570) (dec_false fact1571) (dec_false fact1572) (dec_true fact1573) (dec_true fact1574) (dec_true fact1575)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1006 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7403633 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (ℕ → Bool)), inferInstance, fact1576, realises1006⟩
-- 11111110000000010100111: baire-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1012 : (TopologyByExample.TDSpace (ℕ → ℕ)) ∧ (T1Space (ℕ → ℕ)) ∧ (TopologyByExample.KCSpace (ℕ → ℕ)) ∧ (T2Space (ℕ → ℕ)) ∧ (TopologyByExample.DSpace (ℕ → ℕ)) ∧ (TopologyByExample.WellFilteredSpace (ℕ → ℕ)) ∧ (TopologyByExample.SoberSpace (ℕ → ℕ)) ∧ (¬(AlexandrovDiscrete (ℕ → ℕ))) ∧ (¬(TopologyByExample.ScottTopologySpace (ℕ → ℕ))) ∧ (¬(TopologyByExample.BSpace (ℕ → ℕ))) ∧ (¬(TopologyByExample.CSpace (ℕ → ℕ))) ∧ (¬(TopologyByExample.CoreCompactSpace (ℕ → ℕ))) ∧ (¬(CompactSpace (ℕ → ℕ))) ∧ (¬(LocallyCompactSpace (ℕ → ℕ))) ∧ (¬(PrespectralSpace (ℕ → ℕ))) ∧ (TopologyByExample.CoherentSpace (ℕ → ℕ)) ∧ (¬(TopologicalSpace.NoetherianSpace (ℕ → ℕ))) ∧ (ZeroDimensionalSpace (ℕ → ℕ)) ∧ (¬(Finite (ℕ → ℕ))) ∧ (¬(Countable (ℕ → ℕ))) ∧ (FirstCountableTopology (ℕ → ℕ)) ∧ (SecondCountableTopology (ℕ → ℕ)) ∧ (BaireSpace (ℕ → ℕ)) := ⟨fact1473, fact1472, fact1530, fact1481, fact1479, fact1531, fact1482, fact1489, fact1491, fact1496, fact1495, fact1499, fact1501, fact1494, fact1504, fact1542, fact1507, fact1577, fact1511, fact1514, fact1516, fact1518, fact1521⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1012 : Core.studyRow (ℕ → ℕ) = (fun i ↦ (7503999 : Nat).testBit i.val) :=
  Core.mk_realises 7503999 (dec_true fact1473) (dec_true fact1472) (dec_true fact1530) (dec_true fact1481) (dec_true fact1479) (dec_true fact1531) (dec_true fact1482) (dec_false fact1489) (dec_false fact1491) (dec_false fact1496) (dec_false fact1495) (dec_false fact1499) (dec_false fact1501) (dec_false fact1494) (dec_false fact1504) (dec_true fact1542) (dec_false fact1507) (dec_true fact1577) (dec_false fact1511) (dec_false fact1514) (dec_true fact1516) (dec_true fact1518) (dec_true fact1521)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1012 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7503999 : Nat).testBit i.val) :=
  ⟨(ℕ → ℕ), inferInstance, fact1523, realises1012⟩
-- 11111110000111110100111: cantor-set
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1014 : (TopologyByExample.TDSpace (ℕ → Bool)) ∧ (T1Space (ℕ → Bool)) ∧ (TopologyByExample.KCSpace (ℕ → Bool)) ∧ (T2Space (ℕ → Bool)) ∧ (TopologyByExample.DSpace (ℕ → Bool)) ∧ (TopologyByExample.WellFilteredSpace (ℕ → Bool)) ∧ (TopologyByExample.SoberSpace (ℕ → Bool)) ∧ (¬(AlexandrovDiscrete (ℕ → Bool))) ∧ (¬(TopologyByExample.ScottTopologySpace (ℕ → Bool))) ∧ (¬(TopologyByExample.BSpace (ℕ → Bool))) ∧ (¬(TopologyByExample.CSpace (ℕ → Bool))) ∧ (TopologyByExample.CoreCompactSpace (ℕ → Bool)) ∧ (CompactSpace (ℕ → Bool)) ∧ (LocallyCompactSpace (ℕ → Bool)) ∧ (PrespectralSpace (ℕ → Bool)) ∧ (TopologyByExample.CoherentSpace (ℕ → Bool)) ∧ (¬(TopologicalSpace.NoetherianSpace (ℕ → Bool))) ∧ (ZeroDimensionalSpace (ℕ → Bool)) ∧ (¬(Finite (ℕ → Bool))) ∧ (¬(Countable (ℕ → Bool))) ∧ (FirstCountableTopology (ℕ → Bool)) ∧ (SecondCountableTopology (ℕ → Bool)) ∧ (BaireSpace (ℕ → Bool)) := ⟨Shared02.fact24, Shared02.fact23, Shared02.fact31, Shared02.fact30, Shared02.fact45, Shared02.fact58, Shared02.fact57, Shared02.fact19, Shared02.fact56, Shared02.fact26, Shared02.fact25, Shared02.fact43, Shared02.fact35, Shared02.fact41, Shared02.fact42, Shared02.fact32, Shared02.fact55, Shared02.fact37, Shared02.fact46, Shared02.fact44, Shared02.fact50, Shared02.fact54, Shared02.fact29⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1014 : Core.studyRow (ℕ → Bool) = (fun i ↦ (7534719 : Nat).testBit i.val) :=
  Core.mk_realises 7534719 (dec_true Shared02.fact24) (dec_true Shared02.fact23) (dec_true Shared02.fact31) (dec_true Shared02.fact30) (dec_true Shared02.fact45) (dec_true Shared02.fact58) (dec_true Shared02.fact57) (dec_false Shared02.fact19) (dec_false Shared02.fact56) (dec_false Shared02.fact26) (dec_false Shared02.fact25) (dec_true Shared02.fact43) (dec_true Shared02.fact35) (dec_true Shared02.fact41) (dec_true Shared02.fact42) (dec_true Shared02.fact32) (dec_false Shared02.fact55) (dec_true Shared02.fact37) (dec_false Shared02.fact46) (dec_false Shared02.fact44) (dec_true Shared02.fact50) (dec_true Shared02.fact54) (dec_true Shared02.fact29)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1014 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7534719 : Nat).testBit i.val) :=
  ⟨(ℕ → Bool), inferInstance, Shared02.fact53, realises1014⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
