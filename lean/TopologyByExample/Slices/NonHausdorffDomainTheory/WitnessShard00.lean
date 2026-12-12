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
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CofiniteReal
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.KhalimskyLine
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SuslinCantorCone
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
private noncomputable abbrev sp0 := (TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp1 := TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp2 := TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp3 := TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp4 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private noncomputable abbrev sp5 := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp6 := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp7 := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp8 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp9 := TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp10 := TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp11 := TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))
private noncomputable abbrev sp12 := TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp13 := TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp14 := TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))
private noncomputable abbrev sp15 := TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp16 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))
private noncomputable abbrev sp17 := (TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp18 := TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp19 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp20 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp21 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp22 := TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp23 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp24 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp25 := (TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp26 := TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp27 := TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp28 := TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp29 := TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp30 := ((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp31 := TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp32 := (TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp33 := (TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp34 := (TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp35 := (ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp36 := (TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp37 := (TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp38 := (TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp39 := (TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp40 := TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp41 := (TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp42 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))
private noncomputable abbrev sp43 := (TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))
private noncomputable abbrev sp44 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))
private noncomputable abbrev sp45 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))
private noncomputable abbrev sp46 := (ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp47 := (ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))
private noncomputable abbrev sp48 := (TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp49 := (TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)
private noncomputable abbrev sp50 := TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp51 := TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp52 := TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)
private noncomputable abbrev sp53 := TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)
private noncomputable abbrev sp54 := (ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp55 := (ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp56 := TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))
private noncomputable abbrev sp57 := TopologyByExample.OpenExtension (ℕ → Bool)
private noncomputable abbrev sp58 := (CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))
private noncomputable abbrev sp59 := TopologyByExample.ClosedExtension (ℕ → ℕ)
private noncomputable abbrev sp60 := (TopologyByExample.ArensSpace) × (ℚ)
private noncomputable abbrev sp61 := (ℕ → Bool) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp62 := (ℕ → Bool) ⊕ (CofiniteTopology ℝ)
private theorem fact0 : TopologyByExample.TDSpace (sp18) :=
  propLogic29 _ _ Shared00.fact405 («conditional_rule.open-extension-t-d» (X := (sp34)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := by
  have h5 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  exact h5
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h7 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h7
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition3 : Nonempty (sp34) := by
  have h6 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h6
  have h8 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition2
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h8
  have h4 : Nonempty (sp34) := inferInstance
  exact h4
private theorem fact4 : ¬(T1Space (sp18)) :=
  have _h9 : Nonempty (sp34) := condition3
  propLogic30 _ («conditional_rule.open-extension-not-t1» (X := (sp34)))
private theorem fact5 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have _h12 : Nonempty (sp34) := condition3
  propLogic30 _ («conditional_rule.open-extension-not-kc-space» (X := (sp34)))
private theorem fact6 : ¬(T2Space (sp18)) :=
  have _h15 : Nonempty (sp34) := condition3
  propLogic30 _ («conditional_rule.open-extension-not-t2» (X := (sp34)))
private theorem fact7 : TopologyByExample.DSpace (sp18) :=
  propLogic29 _ _ Shared00.fact399 («conditional_rule.open-extension-d-space» (X := (sp34)))
private theorem fact8 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic28 _ _ Shared00.fact412 («conditional_rule.open-extension-well-filtered» (X := (sp34)))
private theorem fact9 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic28 _ _ Shared00.fact404 («conditional_rule.open-extension-sober» (X := (sp34)))
private theorem fact10 : ¬(AlexandrovDiscrete (sp34)) :=
  have _h25 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1
  have _h26 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition2
  propLogic45 _ _ _ Shared03.fact1 («conditional_rule.product-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact11 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic28 _ _ fact10 («conditional_rule.open-extension-alexandrov» (X := (sp34)))
private theorem fact12 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  have _h31 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1
  have _h32 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition2
  propLogic46 _ _ _ _ _ Shared03.fact18 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact13 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic28 _ _ fact12 («conditional_rule.open-extension-scott» (X := (sp34)))
private theorem fact14 : ¬(TopologyByExample.BSpace (sp34)) :=
  have _h37 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1
  have _h38 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition2
  propLogic45 _ _ _ Shared03.fact3 («conditional_rule.product-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact15 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic28 _ _ fact14 («conditional_rule.open-extension-b-space» (X := (sp34)))
private theorem fact16 : ¬(TopologyByExample.CSpace (sp34)) :=
  have _h43 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1
  have _h44 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition2
  propLogic45 _ _ _ Shared03.fact2 («conditional_rule.product-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact17 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic28 _ _ fact16 («conditional_rule.open-extension-c-space» (X := (sp34)))
private theorem fact18 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic29 _ _ Shared00.fact398 («conditional_rule.open-extension-core-compact» (X := (sp34)))
private theorem fact19 : CompactSpace (sp18) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp34)))
private theorem fact20 : LocallyCompactSpace (sp18) :=
  propLogic29 _ _ Shared00.fact403 («conditional_rule.open-extension-locally-compact» (X := (sp34)))
private theorem fact21 : PrespectralSpace (sp18) :=
  propLogic29 _ _ Shared00.fact397 («conditional_rule.open-extension-compact-open-basis» (X := (sp34)))
private theorem fact22 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic28 _ _ Shared00.fact396 («conditional_rule.open-extension-coherent» (X := (sp34)))
private theorem fact23 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  have _h59 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1
  have _h60 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition2
  propLogic47 _ _ _ Shared03.fact462 («conditional_rule.product-noetherian» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact24 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic28 _ _ fact23 («conditional_rule.open-extension-noetherian» (X := (sp34)))
private theorem fact25 : ¬(ZeroDimensionalSpace (sp18)) :=
  have _h64 : Nonempty (sp34) := condition3
  propLogic30 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp34)))
private theorem fact26 : ¬(Finite (sp34)) :=
  have _h68 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1
  have _h69 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition2
  propLogic45 _ _ _ Shared03.fact14 («conditional_rule.product-finite» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact27 : ¬(Finite (sp18)) :=
  propLogic28 _ _ fact26 («conditional_rule.open-extension-finite» (X := (sp34)))
private theorem fact28 : ¬(Countable (sp34)) :=
  have _h74 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1
  have _h75 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition2
  propLogic47 _ _ _ Shared03.fact451 («conditional_rule.product-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact29 : ¬(Countable (sp18)) :=
  propLogic28 _ _ fact28 («conditional_rule.open-extension-countable» (X := (sp34)))
private theorem fact30 : ¬(FirstCountableTopology (sp18)) :=
  propLogic28 _ _ Shared00.fact400 («conditional_rule.open-extension-first-countable» (X := (sp34)))
private theorem fact31 : ¬(SecondCountableTopology (sp34)) :=
  have _h82 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition2
  propLogic43 _ _ Shared03.fact19 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact32 : ¬(SecondCountableTopology (sp18)) :=
  propLogic28 _ _ fact31 («conditional_rule.open-extension-second-countable» (X := (sp34)))
private theorem fact33 : ¬(BaireSpace (sp18)) :=
  propLogic28 _ _ Shared00.fact395 («conditional_rule.open-extension-baire» (X := (sp34)))
private theorem fact34 : T0Space (sp18) :=
  propLogic29 _ _ Shared00.fact406 («conditional_rule.open-extension-t0» (X := (sp34)))
private theorem fact35 : CompactSpace (sp34) :=
  propLogic3 _ _ _ Shared03.fact7 Shared03.fact442 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact36 : TopologyByExample.TDSpace (sp54) :=
  propLogic64 _ _ _ Shared03.fact80 Shared03.fact21 («conditional_rule.sum-t-d» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact37 : T1Space (sp54) :=
  propLogic64 _ _ _ Shared03.fact79 Shared03.fact12 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact38 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic56 _ _ _ Shared03.fact16 («conditional_rule.sum-kc-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact39 : ¬(T2Space (sp54)) :=
  propLogic56 _ _ _ Shared03.fact23 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact40 : TopologyByExample.DSpace (sp54) :=
  propLogic64 _ _ _ Shared03.fact101 Shared03.fact13 («conditional_rule.sum-d-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact41 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic56 _ _ _ Shared03.fact15 («conditional_rule.sum-well-filtered» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact42 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic56 _ _ _ Shared03.fact20 («conditional_rule.sum-sober» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact43 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic56 _ _ _ Shared03.fact1 («conditional_rule.sum-alexandrov» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact44 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic56 _ _ _ Shared03.fact18 («conditional_rule.sum-scott» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact45 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic56 _ _ _ Shared03.fact3 («conditional_rule.sum-b-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact46 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic56 _ _ _ Shared03.fact2 («conditional_rule.sum-c-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact47 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic64 _ _ _ Shared03.fact99 Shared03.fact10 («conditional_rule.sum-core-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact48 : CompactSpace (sp54) :=
  propLogic64 _ _ _ Shared03.fact91 Shared03.fact7 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact49 : LocallyCompactSpace (sp54) :=
  propLogic64 _ _ _ Shared03.fact97 Shared03.fact9 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact50 : PrespectralSpace (sp54) :=
  propLogic64 _ _ _ Shared03.fact98 Shared03.fact8 («conditional_rule.sum-compact-open-basis» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact51 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic64 _ _ _ Shared03.fact88 Shared03.fact6 («conditional_rule.sum-coherent» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact52 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic55 _ _ _ Shared03.fact111 («conditional_rule.sum-noetherian» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact53 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic56 _ _ _ Shared03.fact25 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact54 : ¬(Finite (sp54)) :=
  propLogic56 _ _ _ Shared03.fact14 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact55 : ¬(Countable (sp54)) :=
  propLogic55 _ _ _ Shared03.fact100 («conditional_rule.sum-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact56 : ¬(FirstCountableTopology (sp54)) :=
  propLogic56 _ _ _ Shared03.fact0 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact57 : ¬(SecondCountableTopology (sp54)) :=
  propLogic56 _ _ _ Shared03.fact19 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact58 : ¬(BaireSpace (sp54)) :=
  propLogic56 _ _ _ Shared03.fact4 («conditional_rule.sum-baire» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact59 : T0Space (sp54) :=
  propLogic64 _ _ _ Shared03.fact109 Shared03.fact22 («conditional_rule.sum-t0» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact60 : TopologyByExample.TDSpace (sp33) :=
  propLogic64 _ _ _ Shared03.fact67 Shared02.fact780 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact61 : ¬(T1Space (sp33)) :=
  propLogic56 _ _ _ Shared02.fact783 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact62 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic56 _ _ _ Shared02.fact774 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact63 : ¬(T2Space (sp33)) :=
  propLogic56 _ _ _ Shared02.fact784 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact64 : ¬(TopologyByExample.DSpace (sp33)) :=
  propLogic56 _ _ _ Shared02.fact771 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact65 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic56 _ _ _ Shared02.fact785 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact66 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic56 _ _ _ Shared02.fact779 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact67 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic55 _ _ _ Shared03.fact42 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact68 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic55 _ _ _ Shared03.fact68 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact69 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic55 _ _ _ Shared03.fact46 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact70 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic55 _ _ _ Shared03.fact45 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact71 : ¬(TopologyByExample.CoreCompactSpace (sp33)) :=
  propLogic55 _ _ _ Shared03.fact62 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact72 : ¬(CompactSpace (sp33)) :=
  propLogic55 _ _ _ Shared03.fact58 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact73 : ¬(LocallyCompactSpace (sp33)) :=
  propLogic55 _ _ _ Shared03.fact59 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact74 : ¬(PrespectralSpace (sp33)) :=
  propLogic55 _ _ _ Shared03.fact60 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact75 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic56 _ _ _ Shared02.fact759 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact76 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic55 _ _ _ Shared03.fact66 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact77 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic56 _ _ _ Shared02.fact786 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact78 : ¬(Finite (sp33)) :=
  propLogic55 _ _ _ Shared03.fact65 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact79 : Countable (sp33) :=
  propLogic64 _ _ _ Shared03.fact43 Shared02.fact770 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact80 : ¬(FirstCountableTopology (sp33)) :=
  propLogic55 _ _ _ Shared03.fact41 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact81 : ¬(SecondCountableTopology (sp33)) :=
  propLogic55 _ _ _ Shared03.fact44 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact82 : ¬(BaireSpace (sp33)) :=
  propLogic56 _ _ _ Shared02.fact756 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact83 : T0Space (sp33) :=
  propLogic64 _ _ _ Shared03.fact50 Shared02.fact782 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact84 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic47 _ _ _ Shared03.fact706 («conditional_rule.sum-t-d» (X := (sp60)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact85 : ¬(T1Space (sp30)) :=
  propLogic47 _ _ _ Shared03.fact709 («conditional_rule.sum-t1» (X := (sp60)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact86 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic47 _ _ _ Shared03.fact697 («conditional_rule.sum-kc-space» (X := (sp60)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact87 : ¬(T2Space (sp30)) :=
  propLogic47 _ _ _ Shared03.fact711 («conditional_rule.sum-t2» (X := (sp60)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact88 : TopologyByExample.DSpace (sp60) :=
  propLogic3 _ _ _ Shared03.fact64 Shared03.fact854 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact89 : TopologyByExample.DSpace (sp30) :=
  propLogic65 _ _ _ fact88 Shared03.fact691 («conditional_rule.sum-d-space» (X := (sp60)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact90 : TopologyByExample.SoberSpace (sp60) :=
  propLogic3 _ _ _ Shared03.fact61 Shared03.fact851 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact91 : TopologyByExample.WellFilteredSpace (sp60) :=
  propLogic2 _ _ fact90 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp60)))
private theorem fact92 : TopologyByExample.WellFilteredSpace (sp30) :=
  propLogic65 _ _ _ fact91 Shared03.fact712 («conditional_rule.sum-well-filtered» (X := (sp60)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact93 : TopologyByExample.SoberSpace (sp30) :=
  propLogic65 _ _ _ fact90 Shared03.fact705 («conditional_rule.sum-sober» (X := (sp60)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition94 : Nonempty TopologyByExample.ArensSpace := by
  have h209 : Nonempty TopologyByExample.ArensSpace := inferInstance
  exact h209
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition95 : Nonempty ℚ := by
  have h211 : Nonempty ℚ := inferInstance
  exact h211
private theorem fact96 : ¬(AlexandrovDiscrete (sp60)) :=
  have _h210 : Nonempty TopologyByExample.ArensSpace := condition94
  have _h212 : Nonempty ℚ := condition95
  propLogic45 _ _ _ Shared03.fact42 («conditional_rule.product-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact97 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic45 _ _ _ fact96 («conditional_rule.sum-alexandrov» (X := (sp60)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact98 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  have _h217 : Nonempty TopologyByExample.ArensSpace := condition94
  have _h218 : Nonempty ℚ := condition95
  propLogic46 _ _ _ _ _ Shared03.fact68 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact99 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic45 _ _ _ fact98 («conditional_rule.sum-scott» (X := (sp60)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact100 : ¬(TopologyByExample.BSpace (sp60)) :=
  have _h223 : Nonempty TopologyByExample.ArensSpace := condition94
  have _h224 : Nonempty ℚ := condition95
  propLogic45 _ _ _ Shared03.fact46 («conditional_rule.product-b-space» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact101 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic45 _ _ _ fact100 («conditional_rule.sum-b-space» (X := (sp60)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact102 : ¬(TopologyByExample.CSpace (sp60)) :=
  have _h229 : Nonempty TopologyByExample.ArensSpace := condition94
  have _h230 : Nonempty ℚ := condition95
  propLogic45 _ _ _ Shared03.fact45 («conditional_rule.product-c-space» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact103 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic45 _ _ _ fact102 («conditional_rule.sum-c-space» (X := (sp60)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact104 : ¬(TopologyByExample.CoreCompactSpace (sp60)) :=
  have _h235 : Nonempty TopologyByExample.ArensSpace := condition94
  have _h236 : Nonempty ℚ := condition95
  propLogic45 _ _ _ Shared03.fact62 («conditional_rule.product-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact105 : ¬(TopologyByExample.CoreCompactSpace (sp30)) :=
  propLogic45 _ _ _ fact104 («conditional_rule.sum-core-compact» (X := (sp60)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact106 : ¬(CompactSpace (sp60)) :=
  have _h241 : Nonempty TopologyByExample.ArensSpace := condition94
  have _h242 : Nonempty ℚ := condition95
  propLogic45 _ _ _ Shared03.fact58 («conditional_rule.product-compact» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact107 : ¬(CompactSpace (sp30)) :=
  propLogic45 _ _ _ fact106 («conditional_rule.sum-compact» (X := (sp60)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact108 : ¬(LocallyCompactSpace (sp60)) :=
  have _h247 : Nonempty TopologyByExample.ArensSpace := condition94
  have _h248 : Nonempty ℚ := condition95
  propLogic44 _ _ _ Shared03.fact59 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact109 : ¬(LocallyCompactSpace (sp30)) :=
  propLogic45 _ _ _ fact108 («conditional_rule.sum-locally-compact» (X := (sp60)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact110 : ¬(PrespectralSpace (sp60)) :=
  have _h253 : Nonempty TopologyByExample.ArensSpace := condition94
  have _h254 : Nonempty ℚ := condition95
  propLogic45 _ _ _ Shared03.fact60 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact111 : ¬(PrespectralSpace (sp30)) :=
  propLogic45 _ _ _ fact110 («conditional_rule.sum-compact-open-basis» (X := (sp60)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact112 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic47 _ _ _ Shared03.fact680 («conditional_rule.sum-coherent» (X := (sp60)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact113 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  have _h261 : Nonempty TopologyByExample.ArensSpace := condition94
  have _h262 : Nonempty ℚ := condition95
  propLogic45 _ _ _ Shared03.fact66 («conditional_rule.product-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact114 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic45 _ _ _ fact113 («conditional_rule.sum-noetherian» (X := (sp60)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact115 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic47 _ _ _ Shared03.fact715 («conditional_rule.sum-zero-dimensional» (X := (sp60)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact116 : ¬(Finite (sp60)) :=
  have _h269 : Nonempty TopologyByExample.ArensSpace := condition94
  have _h270 : Nonempty ℚ := condition95
  propLogic45 _ _ _ Shared03.fact65 («conditional_rule.product-finite» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact117 : ¬(Finite (sp30)) :=
  propLogic45 _ _ _ fact116 («conditional_rule.sum-finite» (X := (sp60)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact118 : Countable (sp60) :=
  propLogic3 _ _ _ Shared03.fact43 Shared03.fact836 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact119 : Countable (sp30) :=
  propLogic65 _ _ _ fact118 Shared03.fact689 («conditional_rule.sum-countable» (X := (sp60)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact120 : ¬(FirstCountableTopology (sp60)) :=
  have _h279 : Nonempty ℚ := condition95
  propLogic43 _ _ Shared03.fact41 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact121 : ¬(FirstCountableTopology (sp30)) :=
  propLogic45 _ _ _ fact120 («conditional_rule.sum-first-countable» (X := (sp60)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact122 : ¬(SecondCountableTopology (sp60)) :=
  have _h284 : Nonempty ℚ := condition95
  propLogic43 _ _ Shared03.fact44 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact123 : ¬(SecondCountableTopology (sp30)) :=
  propLogic45 _ _ _ fact122 («conditional_rule.sum-second-countable» (X := (sp60)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact124 : ¬(BaireSpace (sp60)) :=
  have _h289 : Nonempty TopologyByExample.ArensSpace := condition94
  have _h290 : Nonempty ℚ := condition95
  propLogic83 _ _ _ _ _ _ _ Shared03.fact840 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact125 : ¬(BaireSpace (sp30)) :=
  propLogic45 _ _ _ fact124 («conditional_rule.sum-baire» (X := (sp60)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact126 : T0Space (sp60) :=
  propLogic3 _ _ _ Shared03.fact50 Shared03.fact861 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact127 : T0Space (sp30) :=
  propLogic65 _ _ _ fact126 Shared03.fact708 («conditional_rule.sum-t0» (X := (sp60)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact128 : TopologyByExample.TDSpace (sp41) :=
  propLogic3 _ _ _ Shared03.fact67 Shared03.fact280 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact129 : TopologyByExample.TDSpace (sp35) :=
  propLogic68 _ _ _ Shared03.fact858 fact128 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp41)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition130 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h304 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h304
private theorem fact131 : ¬(T1Space (sp41)) :=
  have _h303 : Nonempty TopologyByExample.ArensSpace := condition94
  have _h305 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition130
  propLogic47 _ _ _ Shared03.fact281 («conditional_rule.product-t1» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact132 : ¬(T1Space (sp35)) :=
  propLogic67 _ _ _ fact131 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp41)))
private theorem fact133 : ¬(TopologyByExample.KCSpace (sp41)) :=
  have _h310 : Nonempty TopologyByExample.ArensSpace := condition94
  have _h311 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition130
  propLogic85 _ _ _ Shared03.fact275 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact134 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic67 _ _ _ fact133 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp41)))
private theorem fact135 : ¬(T2Space (sp41)) :=
  have _h316 : Nonempty TopologyByExample.ArensSpace := condition94
  have _h317 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition130
  propLogic47 _ _ _ Shared03.fact282 («conditional_rule.product-t2» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact136 : ¬(T2Space (sp35)) :=
  propLogic67 _ _ _ fact135 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp41)))
private theorem fact137 : TopologyByExample.DSpace (sp41) :=
  propLogic3 _ _ _ Shared03.fact64 Shared03.fact272 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact138 : TopologyByExample.DSpace (sp35) :=
  propLogic68 _ _ _ Shared03.fact854 fact137 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp41)))
private theorem fact139 : TopologyByExample.SoberSpace (sp41) :=
  propLogic3 _ _ _ Shared03.fact61 Shared03.fact278 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact140 : TopologyByExample.WellFilteredSpace (sp41) :=
  propLogic2 _ _ fact139 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp41)))
private theorem fact141 : TopologyByExample.WellFilteredSpace (sp35) :=
  propLogic68 _ _ _ Shared03.fact862 fact140 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp41)))
private theorem fact142 : TopologyByExample.SoberSpace (sp35) :=
  propLogic68 _ _ _ Shared03.fact851 fact139 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp41)))
private theorem fact143 : ¬(AlexandrovDiscrete (sp41)) :=
  have _h334 : Nonempty TopologyByExample.ArensSpace := condition94
  have _h335 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition130
  propLogic45 _ _ _ Shared03.fact42 («conditional_rule.product-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact144 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic67 _ _ _ fact143 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp41)))
private theorem fact145 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  have _h340 : Nonempty TopologyByExample.ArensSpace := condition94
  have _h341 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition130
  propLogic46 _ _ _ _ _ Shared03.fact68 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact146 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic67 _ _ _ fact145 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp41)))
private theorem fact147 : ¬(TopologyByExample.BSpace (sp41)) :=
  have _h346 : Nonempty TopologyByExample.ArensSpace := condition94
  have _h347 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition130
  propLogic45 _ _ _ Shared03.fact46 («conditional_rule.product-b-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact148 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic67 _ _ _ fact147 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp41)))
private theorem fact149 : ¬(TopologyByExample.CSpace (sp41)) :=
  have _h352 : Nonempty TopologyByExample.ArensSpace := condition94
  have _h353 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition130
  propLogic45 _ _ _ Shared03.fact45 («conditional_rule.product-c-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact150 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic67 _ _ _ fact149 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp41)))
private theorem fact151 : ¬(TopologyByExample.CoreCompactSpace (sp41)) :=
  have _h358 : Nonempty TopologyByExample.ArensSpace := condition94
  have _h359 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition130
  propLogic45 _ _ _ Shared03.fact62 («conditional_rule.product-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact152 : ¬(TopologyByExample.CoreCompactSpace (sp35)) :=
  propLogic67 _ _ _ fact151 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp41)))
private theorem fact153 : ¬(CompactSpace (sp41)) :=
  have _h364 : Nonempty TopologyByExample.ArensSpace := condition94
  have _h365 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition130
  propLogic45 _ _ _ Shared03.fact58 («conditional_rule.product-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact154 : ¬(CompactSpace (sp35)) :=
  propLogic67 _ _ _ fact153 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp41)))
private theorem fact155 : ¬(LocallyCompactSpace (sp41)) :=
  have _h370 : Nonempty TopologyByExample.ArensSpace := condition94
  have _h371 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition130
  propLogic44 _ _ _ Shared03.fact59 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact156 : ¬(LocallyCompactSpace (sp35)) :=
  propLogic67 _ _ _ fact155 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp41)))
private theorem fact157 : ¬(PrespectralSpace (sp41)) :=
  have _h376 : Nonempty TopologyByExample.ArensSpace := condition94
  have _h377 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition130
  propLogic45 _ _ _ Shared03.fact60 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact158 : ¬(PrespectralSpace (sp35)) :=
  propLogic67 _ _ _ fact157 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp41)))
private theorem fact159 : ¬(TopologyByExample.CoherentSpace (sp41)) :=
  have _h382 : Nonempty TopologyByExample.ArensSpace := condition94
  have _h383 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition130
  propLogic42 _ _ _ _ _ Shared03.fact266 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact160 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic67 _ _ _ fact159 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp41)))
private theorem fact161 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  have _h388 : Nonempty TopologyByExample.ArensSpace := condition94
  have _h389 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition130
  propLogic45 _ _ _ Shared03.fact66 («conditional_rule.product-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact162 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic67 _ _ _ fact161 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp41)))
private theorem fact163 : ¬(ZeroDimensionalSpace (sp41)) :=
  have _h394 : Nonempty TopologyByExample.ArensSpace := condition94
  have _h395 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition130
  propLogic47 _ _ _ Shared03.fact285 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact164 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic67 _ _ _ fact163 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp41)))
private theorem fact165 : ¬(Finite (sp41)) :=
  have _h400 : Nonempty TopologyByExample.ArensSpace := condition94
  have _h401 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition130
  propLogic45 _ _ _ Shared03.fact65 («conditional_rule.product-finite» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact166 : ¬(Finite (sp35)) :=
  propLogic67 _ _ _ fact165 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp41)))
private theorem fact167 : Countable (sp41) :=
  propLogic3 _ _ _ Shared03.fact43 Shared03.fact271 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact168 : Countable (sp35) :=
  propLogic68 _ _ _ Shared03.fact836 fact167 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp41)))
private theorem fact169 : ¬(FirstCountableTopology (sp41)) :=
  have _h410 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition130
  propLogic43 _ _ Shared03.fact41 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact170 : ¬(FirstCountableTopology (sp35)) :=
  propLogic67 _ _ _ fact169 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp41)))
private theorem fact171 : ¬(SecondCountableTopology (sp41)) :=
  have _h415 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition130
  propLogic43 _ _ Shared03.fact44 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact172 : ¬(SecondCountableTopology (sp35)) :=
  propLogic67 _ _ _ fact171 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp41)))
private theorem fact173 : ¬(BaireSpace (sp35)) :=
  propLogic66 _ _ _ Shared03.fact840 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp41)))
private theorem fact174 : T0Space (sp41) :=
  propLogic3 _ _ _ Shared03.fact50 Shared03.fact279 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact175 : T0Space (sp35) :=
  propLogic68 _ _ _ Shared03.fact861 fact174 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp41)))
private theorem fact176 : TopologyByExample.TDSpace (sp43) :=
  propLogic64 _ _ _ Shared03.fact67 Shared02.fact811 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact177 : T1Space (sp43) :=
  propLogic64 _ _ _ Shared03.fact63 Shared02.fact814 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact178 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic56 _ _ _ Shared02.fact806 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact179 : ¬(T2Space (sp43)) :=
  propLogic56 _ _ _ Shared02.fact816 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact180 : TopologyByExample.DSpace (sp43) :=
  propLogic64 _ _ _ Shared03.fact64 Shared02.fact804 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact181 : TopologyByExample.WellFilteredSpace (sp43) :=
  propLogic64 _ _ _ Shared03.fact69 Shared02.fact817 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact182 : TopologyByExample.SoberSpace (sp43) :=
  propLogic64 _ _ _ Shared03.fact61 Shared02.fact809 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact183 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic55 _ _ _ Shared03.fact42 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact184 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic55 _ _ _ Shared03.fact68 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact185 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic55 _ _ _ Shared03.fact46 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact186 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic55 _ _ _ Shared03.fact45 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact187 : ¬(TopologyByExample.CoreCompactSpace (sp43)) :=
  propLogic55 _ _ _ Shared03.fact62 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact188 : ¬(CompactSpace (sp43)) :=
  propLogic55 _ _ _ Shared03.fact58 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact189 : ¬(LocallyCompactSpace (sp43)) :=
  propLogic55 _ _ _ Shared03.fact59 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact190 : ¬(PrespectralSpace (sp43)) :=
  propLogic55 _ _ _ Shared03.fact60 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact191 : ¬(TopologyByExample.CoherentSpace (sp43)) :=
  propLogic56 _ _ _ Shared02.fact799 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact192 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic55 _ _ _ Shared03.fact66 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact193 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic56 _ _ _ Shared02.fact820 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact194 : ¬(Finite (sp43)) :=
  propLogic55 _ _ _ Shared03.fact65 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact195 : Countable (sp43) :=
  propLogic64 _ _ _ Shared03.fact43 Shared02.fact800 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact196 : ¬(FirstCountableTopology (sp43)) :=
  propLogic55 _ _ _ Shared03.fact41 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact197 : ¬(SecondCountableTopology (sp43)) :=
  propLogic55 _ _ _ Shared03.fact44 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact198 : ¬(BaireSpace (sp43)) :=
  propLogic56 _ _ _ Shared02.fact798 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact199 : T0Space (sp43) :=
  propLogic64 _ _ _ Shared03.fact50 Shared02.fact813 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact200 : ¬(T1Space (sp0)) :=
  propLogic66 _ _ _ Shared03.fact584 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp6)))
private theorem fact201 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic66 _ _ _ Shared03.fact696 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp6)))
private theorem fact202 : ¬(T2Space (sp0)) :=
  propLogic66 _ _ _ Shared03.fact710 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp6)))
private theorem fact203 : PrespectralSpace (sp37) :=
  propLogic3 _ _ _ Shared03.fact8 Shared03.fact245 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact204 : PrespectralSpace (sp6) :=
  propLogic64 _ _ _ Shared01.fact686 fact203 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp37)))
private theorem fact205 : PrespectralSpace (sp0) :=
  propLogic68 _ _ _ Shared03.fact550 fact204 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp6)))
private theorem fact206 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic66 _ _ _ Shared03.fact714 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp6)))
private theorem fact207 : ¬(BaireSpace (sp6)) :=
  propLogic56 _ _ _ Shared00.fact419 («conditional_rule.sum-baire» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp37)))
private theorem fact208 : ¬(BaireSpace (sp0)) :=
  propLogic67 _ _ _ fact207 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp6)))
private theorem fact209 : TopologyByExample.TDSpace (sp6) :=
  propLogic64 _ _ _ Shared01.fact708 Shared00.fact441 («conditional_rule.sum-t-d» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp37)))
private theorem fact210 : ¬(T1Space (sp6)) :=
  propLogic56 _ _ _ Shared00.fact444 («conditional_rule.sum-t1» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp37)))
private theorem fact211 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic56 _ _ _ Shared00.fact434 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp37)))
private theorem fact212 : ¬(T2Space (sp6)) :=
  propLogic56 _ _ _ Shared00.fact445 («conditional_rule.sum-t2» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp37)))
private theorem fact213 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic56 _ _ _ Shared00.fact417 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp37)))
private theorem fact214 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic56 _ _ _ Shared00.fact447 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp37)))
private theorem fact215 : ¬(Finite (sp6)) :=
  propLogic56 _ _ _ Shared00.fact432 («conditional_rule.sum-finite» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp37)))
private theorem fact216 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic56 _ _ _ Shared01.fact571 («conditional_rule.sum-t-d» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp36)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition217 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h509 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h509
private theorem fact218 : ¬(T1Space (sp36)) :=
  have _h508 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1
  have _h510 : Nonempty TopologyByExample.NatTopScottSpace := condition217
  propLogic47 _ _ _ Shared03.fact584 («conditional_rule.product-t1» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact219 : ¬(T1Space (sp5)) :=
  propLogic56 _ _ _ fact218 («conditional_rule.sum-t1» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp36)))
private theorem fact220 : ¬(TopologyByExample.KCSpace (sp36)) :=
  have _h515 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1
  have _h516 : Nonempty TopologyByExample.NatTopScottSpace := condition217
  propLogic44 _ _ _ Shared03.fact16 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact221 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic56 _ _ _ fact220 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp36)))
private theorem fact222 : ¬(T2Space (sp36)) :=
  have _h521 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1
  have _h522 : Nonempty TopologyByExample.NatTopScottSpace := condition217
  propLogic45 _ _ _ Shared03.fact23 («conditional_rule.product-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact223 : ¬(T2Space (sp5)) :=
  propLogic56 _ _ _ fact222 («conditional_rule.sum-t2» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp36)))
private theorem fact224 : TopologyByExample.DSpace (sp36) :=
  propLogic3 _ _ _ Shared03.fact13 Shared03.fact560 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact225 : TopologyByExample.DSpace (sp5) :=
  propLogic64 _ _ _ Shared01.fact688 fact224 («conditional_rule.sum-d-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp36)))
private theorem fact226 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  have _h531 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1
  have _h532 : Nonempty TopologyByExample.NatTopScottSpace := condition217
  propLogic46 _ _ _ _ _ Shared03.fact15 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact227 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic56 _ _ _ fact226 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp36)))
private theorem fact228 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  have _h537 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1
  have _h538 : Nonempty TopologyByExample.NatTopScottSpace := condition217
  propLogic45 _ _ _ Shared03.fact20 («conditional_rule.product-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact229 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic56 _ _ _ fact228 («conditional_rule.sum-sober» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp36)))
private theorem fact230 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic56 _ _ _ Shared01.fact556 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp36)))
private theorem fact231 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  have _h545 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1
  have _h546 : Nonempty TopologyByExample.NatTopScottSpace := condition217
  propLogic46 _ _ _ _ _ Shared03.fact18 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact232 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic56 _ _ _ fact231 («conditional_rule.sum-scott» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp36)))
private theorem fact233 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic56 _ _ _ Shared01.fact557 («conditional_rule.sum-b-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp36)))
private theorem fact234 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic56 _ _ _ Shared01.fact560 («conditional_rule.sum-c-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp36)))
private theorem fact235 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic64 _ _ _ Shared02.fact1038 Shared01.fact566 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp36)))
private theorem fact236 : ¬(CompactSpace (sp5)) :=
  propLogic55 _ _ _ Shared02.fact1036 («conditional_rule.sum-compact» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp36)))
private theorem fact237 : LocallyCompactSpace (sp5) :=
  propLogic64 _ _ _ Shared02.fact1053 Shared01.fact569 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp36)))
private theorem fact238 : PrespectralSpace (sp5) :=
  propLogic64 _ _ _ Shared01.fact686 Shared01.fact565 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp36)))
private theorem fact239 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic55 _ _ _ Shared02.fact1034 («conditional_rule.sum-coherent» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp36)))
private theorem fact240 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic55 _ _ _ Shared02.fact1056 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp36)))
private theorem fact241 : ¬(ZeroDimensionalSpace (sp36)) :=
  have _h567 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1
  have _h568 : Nonempty TopologyByExample.NatTopScottSpace := condition217
  propLogic45 _ _ _ Shared03.fact25 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact242 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic56 _ _ _ fact241 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp36)))
private theorem fact243 : ¬(Finite (sp36)) :=
  have _h573 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1
  have _h574 : Nonempty TopologyByExample.NatTopScottSpace := condition217
  propLogic45 _ _ _ Shared03.fact14 («conditional_rule.product-finite» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact244 : ¬(Finite (sp5)) :=
  propLogic56 _ _ _ fact243 («conditional_rule.sum-finite» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp36)))
private theorem fact245 : Countable (sp5) :=
  propLogic64 _ _ _ Shared02.fact1044 Shared01.fact567 («conditional_rule.sum-countable» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp36)))
private theorem fact246 : ¬(FirstCountableTopology (sp5)) :=
  propLogic56 _ _ _ Shared01.fact568 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp36)))
private theorem fact247 : ¬(SecondCountableTopology (sp5)) :=
  propLogic56 _ _ _ Shared01.fact570 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp36)))
private theorem fact248 : ¬(BaireSpace (sp5)) :=
  propLogic56 _ _ _ Shared01.fact559 («conditional_rule.sum-baire» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp36)))
private theorem fact249 : T0Space (sp5) :=
  propLogic64 _ _ _ Shared02.fact1068 Shared01.fact572 («conditional_rule.sum-t0» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp36)))
private theorem fact250 : TopologyByExample.TDSpace (sp24) :=
  propLogic64 _ _ _ Shared02.fact218 Shared00.fact680 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact251 : ¬(T1Space (sp24)) :=
  propLogic55 _ _ _ Shared02.fact220 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact252 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic55 _ _ _ Shared02.fact208 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact253 : ¬(T2Space (sp24)) :=
  propLogic55 _ _ _ Shared02.fact221 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact254 : TopologyByExample.DSpace (sp24) :=
  propLogic64 _ _ _ Shared02.fact202 Shared00.fact667 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact255 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic56 _ _ _ Shared00.fact688 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact256 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic56 _ _ _ Shared00.fact676 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact257 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic56 _ _ _ Shared00.fact651 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact258 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic56 _ _ _ Shared00.fact674 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact259 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic56 _ _ _ Shared00.fact652 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact260 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic56 _ _ _ Shared00.fact654 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact261 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic64 _ _ _ Shared03.fact995 Shared00.fact663 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact262 : ¬(CompactSpace (sp24)) :=
  propLogic55 _ _ _ Shared03.fact990 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact263 : LocallyCompactSpace (sp24) :=
  propLogic64 _ _ _ Shared03.fact994 Shared00.fact671 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact264 : PrespectralSpace (sp24) :=
  propLogic64 _ _ _ Shared02.fact197 Shared00.fact660 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact265 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic56 _ _ _ Shared00.fact656 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact266 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic55 _ _ _ Shared03.fact1013 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact267 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic55 _ _ _ Shared02.fact207 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact268 : ¬(Finite (sp24)) :=
  propLogic55 _ _ _ Shared02.fact203 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact269 : Countable (sp24) :=
  propLogic64 _ _ _ Shared03.fact999 Shared00.fact665 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact270 : ¬(FirstCountableTopology (sp24)) :=
  propLogic56 _ _ _ Shared00.fact669 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact271 : ¬(SecondCountableTopology (sp24)) :=
  propLogic56 _ _ _ Shared00.fact675 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact272 : ¬(BaireSpace (sp24)) :=
  propLogic56 _ _ _ Shared00.fact653 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact273 : T0Space (sp24) :=
  propLogic64 _ _ _ Shared03.fact1027 Shared00.fact681 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact274 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic55 _ _ _ Shared03.fact706 («conditional_rule.sum-t-d» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp37)))
private theorem fact275 : ¬(T1Space (sp7)) :=
  propLogic56 _ _ _ Shared00.fact444 («conditional_rule.sum-t1» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp37)))
private theorem fact276 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic56 _ _ _ Shared00.fact434 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp37)))
private theorem fact277 : ¬(T2Space (sp7)) :=
  propLogic56 _ _ _ Shared00.fact445 («conditional_rule.sum-t2» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp37)))
private theorem fact278 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic56 _ _ _ Shared03.fact1003 («conditional_rule.sum-d-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp37)))
private theorem fact279 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic56 _ _ _ Shared03.fact1031 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp37)))
private theorem fact280 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic56 _ _ _ Shared03.fact1022 («conditional_rule.sum-sober» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp37)))
private theorem fact281 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic56 _ _ _ Shared00.fact417 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp37)))
private theorem fact282 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic56 _ _ _ Shared03.fact1016 («conditional_rule.sum-scott» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp37)))
private theorem fact283 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic56 _ _ _ Shared03.fact977 («conditional_rule.sum-b-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp37)))
private theorem fact284 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic56 _ _ _ Shared03.fact980 («conditional_rule.sum-c-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp37)))
private theorem fact285 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic64 _ _ _ Shared03.fact687 Shared03.fact996 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp37)))
private theorem fact286 : CompactSpace (sp37) :=
  propLogic3 _ _ _ Shared03.fact7 Shared03.fact244 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact287 : CompactSpace (sp7) :=
  propLogic64 _ _ _ Shared03.fact682 fact286 («conditional_rule.sum-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp37)))
private theorem fact288 : LocallyCompactSpace (sp7) :=
  propLogic64 _ _ _ Shared03.fact698 Shared03.fact1010 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp37)))
private theorem fact289 : PrespectralSpace (sp7) :=
  propLogic64 _ _ _ Shared03.fact684 fact203 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp37)))
private theorem fact290 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic55 _ _ _ Shared03.fact680 («conditional_rule.sum-coherent» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp37)))
private theorem fact291 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic55 _ _ _ Shared03.fact700 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp37)))
private theorem fact292 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic56 _ _ _ Shared00.fact447 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp37)))
private theorem fact293 : ¬(Finite (sp7)) :=
  propLogic56 _ _ _ Shared00.fact432 («conditional_rule.sum-finite» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp37)))
private theorem fact294 : Countable (sp7) :=
  propLogic64 _ _ _ Shared03.fact689 Shared03.fact1000 («conditional_rule.sum-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp37)))
private theorem fact295 : ¬(FirstCountableTopology (sp7)) :=
  propLogic56 _ _ _ Shared03.fact1007 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp37)))
private theorem fact296 : ¬(SecondCountableTopology (sp7)) :=
  propLogic56 _ _ _ Shared03.fact1019 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp37)))
private theorem fact297 : ¬(BaireSpace (sp7)) :=
  propLogic56 _ _ _ Shared00.fact419 («conditional_rule.sum-baire» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp37)))
private theorem fact298 : T0Space (sp7) :=
  propLogic64 _ _ _ Shared03.fact708 Shared03.fact1028 («conditional_rule.sum-t0» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp37)))
private theorem fact299 : TopologyByExample.TDSpace (sp25) :=
  propLogic68 _ _ _ Shared01.fact550 Shared00.fact441 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp37)))
private theorem fact300 : ¬(T1Space (sp25)) :=
  propLogic66 _ _ _ Shared03.fact742 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp37)))
private theorem fact301 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic66 _ _ _ Shared03.fact732 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp37)))
private theorem fact302 : ¬(T2Space (sp25)) :=
  propLogic66 _ _ _ Shared03.fact744 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp37)))
private theorem fact303 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic67 _ _ _ Shared03.fact1003 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp37)))
private theorem fact304 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic67 _ _ _ Shared03.fact1031 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp37)))
private theorem fact305 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic67 _ _ _ Shared03.fact1022 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp37)))
private theorem fact306 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic67 _ _ _ Shared00.fact417 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp37)))
private theorem fact307 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic67 _ _ _ Shared03.fact1016 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp37)))
private theorem fact308 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic67 _ _ _ Shared03.fact977 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp37)))
private theorem fact309 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic67 _ _ _ Shared03.fact980 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp37)))
private theorem fact310 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic68 _ _ _ Shared03.fact686 Shared03.fact996 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp37)))
private theorem fact311 : CompactSpace (sp25) :=
  propLogic68 _ _ _ Shared03.fact681 fact286 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp37)))
private theorem fact312 : LocallyCompactSpace (sp25) :=
  propLogic68 _ _ _ Shared03.fact685 Shared03.fact1010 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp37)))
private theorem fact313 : PrespectralSpace (sp25) :=
  propLogic68 _ _ _ Shared03.fact683 fact203 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp37)))
private theorem fact314 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic66 _ _ _ Shared03.fact679 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp37)))
private theorem fact315 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic66 _ _ _ Shared03.fact699 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp37)))
private theorem fact316 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic66 _ _ _ Shared03.fact749 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp37)))
private theorem fact317 : ¬(Finite (sp25)) :=
  propLogic66 _ _ _ Shared01.fact538 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp37)))
private theorem fact318 : Countable (sp25) :=
  propLogic68 _ _ _ Shared03.fact688 Shared03.fact1000 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp37)))
private theorem fact319 : ¬(FirstCountableTopology (sp25)) :=
  propLogic67 _ _ _ Shared03.fact1007 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp37)))
private theorem fact320 : ¬(SecondCountableTopology (sp25)) :=
  propLogic67 _ _ _ Shared03.fact1019 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp37)))
private theorem fact321 : ¬(BaireSpace (sp25)) :=
  propLogic67 _ _ _ Shared00.fact419 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp37)))
private theorem fact322 : T0Space (sp25) :=
  propLogic68 _ _ _ Shared03.fact707 Shared03.fact1028 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp37)))
private theorem fact323 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic55 _ _ _ Shared03.fact579 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact324 : ¬(T1Space (sp21)) :=
  propLogic55 _ _ _ Shared03.fact584 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact325 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic55 _ _ _ Shared03.fact696 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact326 : ¬(T2Space (sp21)) :=
  propLogic55 _ _ _ Shared03.fact710 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact327 : TopologyByExample.DSpace (sp21) :=
  propLogic64 _ _ _ Shared03.fact560 Shared00.fact667 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact328 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic56 _ _ _ Shared00.fact688 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact329 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic56 _ _ _ Shared00.fact676 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact330 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic55 _ _ _ Shared03.fact666 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact331 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic56 _ _ _ Shared00.fact674 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact332 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic56 _ _ _ Shared00.fact652 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact333 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic56 _ _ _ Shared00.fact654 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact334 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic64 _ _ _ Shared03.fact556 Shared00.fact663 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact335 : CompactSpace (sp39) :=
  propLogic14 _ _ _ Shared03.fact681 Shared03.fact7 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact336 : CompactSpace (sp21) :=
  propLogic64 _ _ _ Shared03.fact546 fact335 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact337 : LocallyCompactSpace (sp21) :=
  propLogic64 _ _ _ Shared03.fact555 Shared00.fact671 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact338 : PrespectralSpace (sp21) :=
  propLogic64 _ _ _ Shared03.fact550 Shared00.fact660 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact339 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic56 _ _ _ Shared00.fact656 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact340 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic56 _ _ _ Shared00.fact673 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact341 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic55 _ _ _ Shared03.fact714 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact342 : ¬(Finite (sp21)) :=
  propLogic55 _ _ _ Shared03.fact692 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact343 : Countable (sp21) :=
  propLogic64 _ _ _ Shared03.fact558 Shared00.fact665 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact344 : ¬(FirstCountableTopology (sp21)) :=
  propLogic56 _ _ _ Shared00.fact669 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact345 : ¬(SecondCountableTopology (sp21)) :=
  propLogic56 _ _ _ Shared00.fact675 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact346 : ¬(BaireSpace (sp21)) :=
  propLogic56 _ _ _ Shared00.fact653 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact347 : T0Space (sp21) :=
  propLogic64 _ _ _ Shared03.fact582 Shared00.fact681 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact348 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic66 _ _ _ Shared03.fact579 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact349 : ¬(T1Space (sp44)) :=
  propLogic66 _ _ _ Shared03.fact584 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact350 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic66 _ _ _ Shared03.fact696 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact351 : ¬(T2Space (sp44)) :=
  propLogic66 _ _ _ Shared03.fact710 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact352 : TopologyByExample.DSpace (sp44) :=
  propLogic68 _ _ _ Shared03.fact560 fact88 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact353 : TopologyByExample.WellFilteredSpace (sp44) :=
  propLogic68 _ _ _ Shared03.fact675 fact91 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact354 : TopologyByExample.SoberSpace (sp44) :=
  propLogic68 _ _ _ Shared03.fact674 fact90 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact355 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic66 _ _ _ Shared03.fact666 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact356 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic67 _ _ _ fact98 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact357 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic67 _ _ _ fact100 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact358 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic67 _ _ _ fact102 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact359 : ¬(TopologyByExample.CoreCompactSpace (sp44)) :=
  propLogic67 _ _ _ fact104 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact360 : ¬(CompactSpace (sp44)) :=
  propLogic67 _ _ _ fact106 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact361 : ¬(LocallyCompactSpace (sp44)) :=
  propLogic67 _ _ _ fact108 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact362 : ¬(PrespectralSpace (sp44)) :=
  propLogic67 _ _ _ fact110 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact363 : T2Space (sp60) :=
  propLogic3 _ _ _ Shared03.fact52 Shared03.fact839 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact364 : TopologyByExample.KCSpace (sp60) :=
  propLogic4 _ _ fact363 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (sp60)))
private theorem fact365 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic4 _ _ fact364 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp60)))
private theorem fact366 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic68 _ _ _ Shared03.fact955 fact365 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact367 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic67 _ _ _ fact113 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact368 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic66 _ _ _ Shared03.fact714 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact369 : ¬(Finite (sp44)) :=
  propLogic66 _ _ _ Shared03.fact692 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact370 : Countable (sp44) :=
  propLogic68 _ _ _ Shared03.fact558 fact118 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact371 : ¬(FirstCountableTopology (sp44)) :=
  propLogic67 _ _ _ fact120 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact372 : ¬(SecondCountableTopology (sp44)) :=
  propLogic67 _ _ _ fact122 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact373 : ¬(BaireSpace (sp44)) :=
  propLogic67 _ _ _ fact124 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact374 : T0Space (sp44) :=
  propLogic68 _ _ _ Shared03.fact582 fact126 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact375 : TopologyByExample.TDSpace (sp53) :=
  propLogic29 _ _ Shared03.fact67 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.ArensSpace)))
private theorem fact376 : TopologyByExample.TDSpace (sp47) :=
  propLogic64 _ _ _ Shared03.fact858 fact375 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp53)))
private theorem fact377 : ¬(T1Space (sp53)) :=
  have _h843 : Nonempty TopologyByExample.ArensSpace := condition94
  propLogic30 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.ArensSpace)))
private theorem fact378 : ¬(T1Space (sp47)) :=
  propLogic56 _ _ _ fact377 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp53)))
private theorem fact379 : ¬(TopologyByExample.KCSpace (sp53)) :=
  have _h848 : Nonempty TopologyByExample.ArensSpace := condition94
  propLogic30 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.ArensSpace)))
private theorem fact380 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic56 _ _ _ fact379 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp53)))
private theorem fact381 : ¬(T2Space (sp53)) :=
  have _h853 : Nonempty TopologyByExample.ArensSpace := condition94
  propLogic30 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.ArensSpace)))
private theorem fact382 : ¬(T2Space (sp47)) :=
  propLogic56 _ _ _ fact381 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp53)))
private theorem fact383 : TopologyByExample.DSpace (sp53) :=
  propLogic29 _ _ Shared03.fact64 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.ArensSpace)))
private theorem fact384 : TopologyByExample.DSpace (sp47) :=
  propLogic64 _ _ _ Shared03.fact854 fact383 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp53)))
private theorem fact385 : TopologyByExample.WellFilteredSpace (sp53) :=
  propLogic29 _ _ Shared03.fact69 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.ArensSpace)))
private theorem fact386 : TopologyByExample.WellFilteredSpace (sp47) :=
  propLogic64 _ _ _ Shared03.fact862 fact385 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp53)))
private theorem fact387 : TopologyByExample.SoberSpace (sp53) :=
  propLogic29 _ _ Shared03.fact61 («conditional_rule.open-extension-sober» (X := (TopologyByExample.ArensSpace)))
private theorem fact388 : TopologyByExample.SoberSpace (sp47) :=
  propLogic64 _ _ _ Shared03.fact851 fact387 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp53)))
private theorem fact389 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic28 _ _ Shared03.fact42 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.ArensSpace)))
private theorem fact390 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic56 _ _ _ fact389 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp53)))
private theorem fact391 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic28 _ _ Shared03.fact68 («conditional_rule.open-extension-scott» (X := (TopologyByExample.ArensSpace)))
private theorem fact392 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic56 _ _ _ fact391 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp53)))
private theorem fact393 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic28 _ _ Shared03.fact46 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.ArensSpace)))
private theorem fact394 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic56 _ _ _ fact393 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp53)))
private theorem fact395 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic28 _ _ Shared03.fact45 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.ArensSpace)))
private theorem fact396 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic56 _ _ _ fact395 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp53)))
private theorem fact397 : ¬(TopologyByExample.CoreCompactSpace (sp53)) :=
  propLogic28 _ _ Shared03.fact62 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.ArensSpace)))
private theorem fact398 : ¬(TopologyByExample.CoreCompactSpace (sp47)) :=
  propLogic56 _ _ _ fact397 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp53)))
private theorem fact399 : ¬(CompactSpace (sp47)) :=
  propLogic55 _ _ _ Shared03.fact843 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp53)))
private theorem fact400 : ¬(LocallyCompactSpace (sp53)) :=
  propLogic28 _ _ Shared03.fact59 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.ArensSpace)))
private theorem fact401 : ¬(LocallyCompactSpace (sp47)) :=
  propLogic56 _ _ _ fact400 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp53)))
private theorem fact402 : ¬(PrespectralSpace (sp53)) :=
  propLogic28 _ _ Shared03.fact60 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.ArensSpace)))
private theorem fact403 : ¬(PrespectralSpace (sp47)) :=
  propLogic56 _ _ _ fact402 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp53)))
private theorem fact404 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic29 _ _ Shared03.fact54 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.ArensSpace)))
private theorem fact405 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic64 _ _ _ Shared03.fact842 fact404 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp53)))
private theorem fact406 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic28 _ _ Shared03.fact66 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.ArensSpace)))
private theorem fact407 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic56 _ _ _ fact406 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp53)))
private theorem fact408 : ¬(ZeroDimensionalSpace (sp53)) :=
  have _h908 : Nonempty TopologyByExample.ArensSpace := condition94
  propLogic30 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.ArensSpace)))
private theorem fact409 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic56 _ _ _ fact408 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp53)))
private theorem fact410 : ¬(Finite (sp53)) :=
  propLogic28 _ _ Shared03.fact65 («conditional_rule.open-extension-finite» (X := (TopologyByExample.ArensSpace)))
private theorem fact411 : ¬(Finite (sp47)) :=
  propLogic56 _ _ _ fact410 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp53)))
private theorem fact412 : Countable (sp53) :=
  propLogic29 _ _ Shared03.fact43 («conditional_rule.open-extension-countable» (X := (TopologyByExample.ArensSpace)))
private theorem fact413 : Countable (sp47) :=
  propLogic64 _ _ _ Shared03.fact836 fact412 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp53)))
private theorem fact414 : ¬(FirstCountableTopology (sp53)) :=
  propLogic28 _ _ Shared03.fact41 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.ArensSpace)))
private theorem fact415 : ¬(FirstCountableTopology (sp47)) :=
  propLogic56 _ _ _ fact414 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp53)))
private theorem fact416 : ¬(SecondCountableTopology (sp53)) :=
  propLogic28 _ _ Shared03.fact44 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.ArensSpace)))
private theorem fact417 : ¬(SecondCountableTopology (sp47)) :=
  propLogic56 _ _ _ fact416 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp53)))
private theorem fact418 : ¬(BaireSpace (sp47)) :=
  propLogic55 _ _ _ Shared03.fact840 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp53)))
private theorem fact419 : T0Space (sp53) :=
  propLogic29 _ _ Shared03.fact50 («conditional_rule.open-extension-t0» (X := (TopologyByExample.ArensSpace)))
private theorem fact420 : T0Space (sp47) :=
  propLogic64 _ _ _ Shared03.fact861 fact419 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp53)))
private theorem fact421 : ¬(T1Space (sp8)) :=
  propLogic66 _ _ _ Shared03.fact584 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp23)))
private theorem fact422 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic66 _ _ _ Shared03.fact696 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp23)))
private theorem fact423 : ¬(T2Space (sp8)) :=
  propLogic66 _ _ _ Shared03.fact710 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp23)))
private theorem fact424 : PrespectralSpace (sp23) :=
  propLogic68 _ _ _ Shared02.fact197 fact203 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp37)))
private theorem fact425 : PrespectralSpace (sp8) :=
  propLogic68 _ _ _ Shared03.fact550 fact424 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp23)))
private theorem fact426 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic66 _ _ _ Shared03.fact714 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp23)))
private theorem fact427 : ¬(BaireSpace (sp23)) :=
  propLogic67 _ _ _ Shared00.fact419 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp37)))
private theorem fact428 : ¬(BaireSpace (sp8)) :=
  propLogic67 _ _ _ fact427 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp23)))
private theorem fact429 : TopologyByExample.TDSpace (sp23) :=
  propLogic68 _ _ _ Shared02.fact218 Shared00.fact441 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp37)))
private theorem fact430 : ¬(T1Space (sp23)) :=
  propLogic66 _ _ _ Shared02.fact220 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp37)))
private theorem fact431 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic66 _ _ _ Shared02.fact208 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp37)))
private theorem fact432 : ¬(T2Space (sp23)) :=
  propLogic66 _ _ _ Shared02.fact221 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp37)))
private theorem fact433 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic67 _ _ _ Shared00.fact417 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp37)))
private theorem fact434 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic66 _ _ _ Shared02.fact207 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp37)))
private theorem fact435 : ¬(Finite (sp23)) :=
  propLogic66 _ _ _ Shared02.fact203 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp37)))
private theorem fact436 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic67 _ _ _ Shared01.fact571 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp36)))
private theorem fact437 : ¬(T1Space (sp19)) :=
  propLogic66 _ _ _ Shared02.fact220 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp36)))
private theorem fact438 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic66 _ _ _ Shared02.fact208 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp36)))
private theorem fact439 : ¬(T2Space (sp19)) :=
  propLogic66 _ _ _ Shared02.fact221 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp36)))
private theorem fact440 : TopologyByExample.DSpace (sp19) :=
  propLogic68 _ _ _ Shared02.fact202 fact224 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp36)))
private theorem fact441 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic67 _ _ _ fact226 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp36)))
private theorem fact442 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic67 _ _ _ fact228 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp36)))
private theorem fact443 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic67 _ _ _ Shared01.fact556 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp36)))
private theorem fact444 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic67 _ _ _ fact231 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp36)))
private theorem fact445 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic67 _ _ _ Shared01.fact557 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp36)))
private theorem fact446 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic67 _ _ _ Shared01.fact560 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp36)))
private theorem fact447 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic68 _ _ _ Shared03.fact995 Shared01.fact566 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp36)))
private theorem fact448 : ¬(CompactSpace (sp19)) :=
  propLogic66 _ _ _ Shared03.fact990 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp36)))
private theorem fact449 : LocallyCompactSpace (sp19) :=
  propLogic68 _ _ _ Shared03.fact994 Shared01.fact569 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp36)))
private theorem fact450 : PrespectralSpace (sp19) :=
  propLogic68 _ _ _ Shared02.fact197 Shared01.fact565 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp36)))
private theorem fact451 : TopologyByExample.CoherentSpace (sp19) :=
  propLogic68 _ _ _ Shared03.fact983 Shared01.fact562 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp36)))
private theorem fact452 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic66 _ _ _ Shared03.fact1013 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp36)))
private theorem fact453 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic66 _ _ _ Shared02.fact207 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp36)))
private theorem fact454 : ¬(Finite (sp19)) :=
  propLogic66 _ _ _ Shared02.fact203 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp36)))
private theorem fact455 : Countable (sp19) :=
  propLogic68 _ _ _ Shared03.fact999 Shared01.fact567 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp36)))
private theorem fact456 : ¬(FirstCountableTopology (sp19)) :=
  propLogic67 _ _ _ Shared01.fact568 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp36)))
private theorem fact457 : ¬(SecondCountableTopology (sp19)) :=
  propLogic67 _ _ _ Shared01.fact570 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp36)))
private theorem fact458 : ¬(BaireSpace (sp19)) :=
  propLogic67 _ _ _ Shared01.fact559 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp36)))
private theorem fact459 : T0Space (sp19) :=
  propLogic68 _ _ _ Shared03.fact1027 Shared01.fact572 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp36)))
private theorem fact460 : TopologyByExample.TDSpace (sp38) :=
  propLogic64 _ _ _ Shared02.fact218 Shared03.fact21 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact461 : ¬(T1Space (sp38)) :=
  propLogic55 _ _ _ Shared02.fact220 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact462 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic56 _ _ _ Shared03.fact16 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact463 : ¬(T2Space (sp38)) :=
  propLogic56 _ _ _ Shared03.fact23 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact464 : TopologyByExample.DSpace (sp38) :=
  propLogic64 _ _ _ Shared02.fact202 Shared03.fact13 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact465 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic56 _ _ _ Shared03.fact15 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact466 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic56 _ _ _ Shared03.fact20 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact467 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic56 _ _ _ Shared03.fact1 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact468 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic56 _ _ _ Shared03.fact18 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact469 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic56 _ _ _ Shared03.fact3 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact470 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic56 _ _ _ Shared03.fact2 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact471 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic64 _ _ _ Shared03.fact995 Shared03.fact10 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact472 : ¬(CompactSpace (sp38)) :=
  propLogic55 _ _ _ Shared03.fact990 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact473 : LocallyCompactSpace (sp38) :=
  propLogic64 _ _ _ Shared03.fact994 Shared03.fact9 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact474 : PrespectralSpace (sp38) :=
  propLogic64 _ _ _ Shared02.fact197 Shared03.fact8 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact475 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic64 _ _ _ Shared03.fact983 Shared03.fact6 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact476 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic55 _ _ _ Shared03.fact1013 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact477 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic56 _ _ _ Shared03.fact25 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact478 : ¬(Finite (sp38)) :=
  propLogic56 _ _ _ Shared03.fact14 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact479 : Countable (sp38) :=
  propLogic64 _ _ _ Shared03.fact999 Shared03.fact11 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact480 : ¬(FirstCountableTopology (sp38)) :=
  propLogic56 _ _ _ Shared03.fact0 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact481 : ¬(SecondCountableTopology (sp38)) :=
  propLogic56 _ _ _ Shared03.fact19 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact482 : ¬(BaireSpace (sp38)) :=
  propLogic56 _ _ _ Shared03.fact4 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact483 : T0Space (sp38) :=
  propLogic64 _ _ _ Shared03.fact1027 Shared03.fact22 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact484 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic28 _ _ fact436 («conditional_rule.open-extension-t-d» (X := (sp19)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition485 : Nonempty TopologyByExample.KhalimskyLine := by
  have h1063 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  exact h1063
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition486 : Nonempty (sp19) := by
  have h1064 : Nonempty TopologyByExample.KhalimskyLine := condition485
  let : Nonempty TopologyByExample.KhalimskyLine := h1064
  have h1062 : Nonempty (sp19) := inferInstance
  exact h1062
private theorem fact487 : ¬(T1Space (sp12)) :=
  have _h1065 : Nonempty (sp19) := condition486
  propLogic30 _ («conditional_rule.open-extension-not-t1» (X := (sp19)))
private theorem fact488 : ¬(TopologyByExample.KCSpace (sp12)) :=
  have _h1068 : Nonempty (sp19) := condition486
  propLogic30 _ («conditional_rule.open-extension-not-kc-space» (X := (sp19)))
private theorem fact489 : ¬(T2Space (sp12)) :=
  have _h1071 : Nonempty (sp19) := condition486
  propLogic30 _ («conditional_rule.open-extension-not-t2» (X := (sp19)))
private theorem fact490 : TopologyByExample.DSpace (sp12) :=
  propLogic29 _ _ fact440 («conditional_rule.open-extension-d-space» (X := (sp19)))
private theorem fact491 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic28 _ _ fact441 («conditional_rule.open-extension-well-filtered» (X := (sp19)))
private theorem fact492 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic28 _ _ fact442 («conditional_rule.open-extension-sober» (X := (sp19)))
private theorem fact493 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic28 _ _ fact443 («conditional_rule.open-extension-alexandrov» (X := (sp19)))
private theorem fact494 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic28 _ _ fact444 («conditional_rule.open-extension-scott» (X := (sp19)))
private theorem fact495 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic28 _ _ fact445 («conditional_rule.open-extension-b-space» (X := (sp19)))
private theorem fact496 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic28 _ _ fact446 («conditional_rule.open-extension-c-space» (X := (sp19)))
private theorem fact497 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic29 _ _ fact447 («conditional_rule.open-extension-core-compact» (X := (sp19)))
private theorem fact498 : CompactSpace (sp12) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp19)))
private theorem fact499 : LocallyCompactSpace (sp12) :=
  propLogic29 _ _ fact449 («conditional_rule.open-extension-locally-compact» (X := (sp19)))
private theorem fact500 : PrespectralSpace (sp12) :=
  propLogic29 _ _ fact450 («conditional_rule.open-extension-compact-open-basis» (X := (sp19)))
private theorem fact501 : TopologyByExample.CoherentSpace (sp12) :=
  propLogic29 _ _ fact451 («conditional_rule.open-extension-coherent» (X := (sp19)))
private theorem fact502 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic28 _ _ fact452 («conditional_rule.open-extension-noetherian» (X := (sp19)))
private theorem fact503 : ¬(ZeroDimensionalSpace (sp12)) :=
  have _h1100 : Nonempty (sp19) := condition486
  propLogic30 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp19)))
private theorem fact504 : ¬(Finite (sp12)) :=
  propLogic28 _ _ fact454 («conditional_rule.open-extension-finite» (X := (sp19)))
private theorem fact505 : Countable (sp12) :=
  propLogic29 _ _ fact455 («conditional_rule.open-extension-countable» (X := (sp19)))
private theorem fact506 : ¬(FirstCountableTopology (sp12)) :=
  propLogic28 _ _ fact456 («conditional_rule.open-extension-first-countable» (X := (sp19)))
private theorem fact507 : ¬(SecondCountableTopology (sp12)) :=
  propLogic28 _ _ fact457 («conditional_rule.open-extension-second-countable» (X := (sp19)))
private theorem fact508 : ¬(BaireSpace (sp12)) :=
  propLogic28 _ _ fact458 («conditional_rule.open-extension-baire» (X := (sp19)))
private theorem fact509 : T0Space (sp12) :=
  propLogic29 _ _ fact459 («conditional_rule.open-extension-t0» (X := (sp19)))
private theorem fact510 : TopologyByExample.TDSpace (sp29) :=
  propLogic29 _ _ fact460 («conditional_rule.open-extension-t-d» (X := (sp38)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition511 : Nonempty (sp38) := by
  have h1118 : Nonempty TopologyByExample.KhalimskyLine := condition485
  let : Nonempty TopologyByExample.KhalimskyLine := h1118
  have h1117 : Nonempty (sp38) := inferInstance
  exact h1117
private theorem fact512 : ¬(T1Space (sp29)) :=
  have _h1119 : Nonempty (sp38) := condition511
  propLogic30 _ («conditional_rule.open-extension-not-t1» (X := (sp38)))
private theorem fact513 : ¬(TopologyByExample.KCSpace (sp29)) :=
  have _h1122 : Nonempty (sp38) := condition511
  propLogic30 _ («conditional_rule.open-extension-not-kc-space» (X := (sp38)))
private theorem fact514 : ¬(T2Space (sp29)) :=
  have _h1125 : Nonempty (sp38) := condition511
  propLogic30 _ («conditional_rule.open-extension-not-t2» (X := (sp38)))
private theorem fact515 : TopologyByExample.DSpace (sp29) :=
  propLogic29 _ _ fact464 («conditional_rule.open-extension-d-space» (X := (sp38)))
private theorem fact516 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic28 _ _ fact465 («conditional_rule.open-extension-well-filtered» (X := (sp38)))
private theorem fact517 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic28 _ _ fact466 («conditional_rule.open-extension-sober» (X := (sp38)))
private theorem fact518 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic28 _ _ fact467 («conditional_rule.open-extension-alexandrov» (X := (sp38)))
private theorem fact519 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic28 _ _ fact468 («conditional_rule.open-extension-scott» (X := (sp38)))
private theorem fact520 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic28 _ _ fact469 («conditional_rule.open-extension-b-space» (X := (sp38)))
private theorem fact521 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic28 _ _ fact470 («conditional_rule.open-extension-c-space» (X := (sp38)))
private theorem fact522 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic29 _ _ fact471 («conditional_rule.open-extension-core-compact» (X := (sp38)))
private theorem fact523 : CompactSpace (sp29) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp38)))
private theorem fact524 : LocallyCompactSpace (sp29) :=
  propLogic29 _ _ fact473 («conditional_rule.open-extension-locally-compact» (X := (sp38)))
private theorem fact525 : PrespectralSpace (sp29) :=
  propLogic29 _ _ fact474 («conditional_rule.open-extension-compact-open-basis» (X := (sp38)))
private theorem fact526 : TopologyByExample.CoherentSpace (sp29) :=
  propLogic29 _ _ fact475 («conditional_rule.open-extension-coherent» (X := (sp38)))
private theorem fact527 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic28 _ _ fact476 («conditional_rule.open-extension-noetherian» (X := (sp38)))
private theorem fact528 : ¬(ZeroDimensionalSpace (sp29)) :=
  have _h1154 : Nonempty (sp38) := condition511
  propLogic30 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp38)))
private theorem fact529 : ¬(Finite (sp29)) :=
  propLogic28 _ _ fact478 («conditional_rule.open-extension-finite» (X := (sp38)))
private theorem fact530 : Countable (sp29) :=
  propLogic29 _ _ fact479 («conditional_rule.open-extension-countable» (X := (sp38)))
private theorem fact531 : ¬(FirstCountableTopology (sp29)) :=
  propLogic28 _ _ fact480 («conditional_rule.open-extension-first-countable» (X := (sp38)))
private theorem fact532 : ¬(SecondCountableTopology (sp29)) :=
  propLogic28 _ _ fact481 («conditional_rule.open-extension-second-countable» (X := (sp38)))
private theorem fact533 : ¬(BaireSpace (sp29)) :=
  propLogic28 _ _ fact482 («conditional_rule.open-extension-baire» (X := (sp38)))
private theorem fact534 : T0Space (sp29) :=
  propLogic29 _ _ fact483 («conditional_rule.open-extension-t0» (X := (sp38)))
private theorem fact535 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic66 _ _ _ Shared03.fact579 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact536 : ¬(T1Space (sp20)) :=
  propLogic66 _ _ _ Shared03.fact584 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact537 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic66 _ _ _ Shared03.fact696 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact538 : ¬(T2Space (sp20)) :=
  propLogic66 _ _ _ Shared03.fact710 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact539 : ¬(TopologyByExample.DSpace (sp20)) :=
  propLogic67 _ _ _ Shared03.fact1003 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact540 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic67 _ _ _ Shared03.fact1031 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact541 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic67 _ _ _ Shared03.fact1022 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact542 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic66 _ _ _ Shared03.fact666 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact543 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic67 _ _ _ Shared03.fact1016 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact544 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic67 _ _ _ Shared03.fact977 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact545 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic67 _ _ _ Shared03.fact980 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact546 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic68 _ _ _ Shared03.fact556 Shared03.fact996 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact547 : CompactSpace (sp20) :=
  propLogic68 _ _ _ Shared03.fact546 fact286 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact548 : LocallyCompactSpace (sp20) :=
  propLogic68 _ _ _ Shared03.fact555 Shared03.fact1010 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact549 : PrespectralSpace (sp20) :=
  propLogic68 _ _ _ Shared03.fact550 fact203 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact550 : TopologyByExample.CoherentSpace (sp20) :=
  propLogic68 _ _ _ Shared03.fact955 Shared03.fact985 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact551 : TopologicalSpace.NoetherianSpace (sp20) :=
  propLogic68 _ _ _ Shared03.fact542 Shared03.fact984 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact552 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic66 _ _ _ Shared03.fact714 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact553 : ¬(Finite (sp20)) :=
  propLogic66 _ _ _ Shared03.fact692 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact554 : Countable (sp20) :=
  propLogic68 _ _ _ Shared03.fact558 Shared03.fact1000 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact555 : ¬(FirstCountableTopology (sp20)) :=
  propLogic67 _ _ _ Shared03.fact1007 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact556 : ¬(SecondCountableTopology (sp20)) :=
  propLogic67 _ _ _ Shared03.fact1019 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact557 : ¬(BaireSpace (sp20)) :=
  propLogic67 _ _ _ Shared00.fact419 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact558 : T0Space (sp20) :=
  propLogic68 _ _ _ Shared03.fact582 Shared03.fact1028 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact559 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact560 : TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic29 _ _ Shared03.fact5 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact561 : TopologyByExample.TDSpace (sp60) :=
  propLogic3 _ _ _ Shared03.fact67 Shared03.fact858 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact562 : T1Space (sp60) :=
  propLogic3 _ _ _ Shared03.fact63 Shared03.fact853 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact563 : ZeroDimensionalSpace (sp60) :=
  propLogic3 _ _ _ Shared03.fact49 Shared03.fact863 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact564 : TopologyByExample.TDSpace (sp56) :=
  propLogic29 _ _ Shared03.fact663 («conditional_rule.closed-extension-t-d» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact565 : TopologyByExample.TDSpace (sp42) :=
  propLogic65 _ _ _ Shared03.fact574 fact564 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (sp56)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition566 : Nonempty ℕ := by
  have h1234 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1234
  have h1233 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1234
    exact (inferInstance))
  exact h1233
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition567 : Nonempty (ℕ → Bool) := by
  have h1236 : Nonempty (ℕ → Bool) := inferInstance
  exact h1236
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition568 : Nonempty ((ℕ) × (ℕ → Bool)) := by
  have h1235 : Nonempty ℕ := condition566
  let : Nonempty ℕ := h1235
  have h1237 : Nonempty (ℕ → Bool) := condition567
  let : Nonempty (ℕ → Bool) := h1237
  have h1232 : Nonempty ((ℕ) × (ℕ → Bool)) := inferInstance
  exact h1232
private theorem fact569 : ¬(T1Space (sp56)) :=
  have _h1238 : Nonempty ((ℕ) × (ℕ → Bool)) := condition568
  propLogic30 _ («conditional_rule.closed-extension-not-t1» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact570 : ¬(T1Space (sp42)) :=
  propLogic47 _ _ _ fact569 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp56)))
private theorem fact571 : ¬(TopologyByExample.KCSpace (sp56)) :=
  have _h1243 : Nonempty ((ℕ) × (ℕ → Bool)) := condition568
  propLogic30 _ («conditional_rule.closed-extension-not-kc-space» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact572 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic47 _ _ _ fact571 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (sp56)))
private theorem fact573 : ¬(T2Space (sp56)) :=
  have _h1248 : Nonempty ((ℕ) × (ℕ → Bool)) := condition568
  propLogic30 _ («conditional_rule.closed-extension-not-t2» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact574 : ¬(T2Space (sp42)) :=
  propLogic47 _ _ _ fact573 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp56)))
private theorem fact575 : TopologyByExample.DSpace (sp56) :=
  propLogic29 _ _ Shared03.fact649 («conditional_rule.closed-extension-d-space» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact576 : TopologyByExample.DSpace (sp42) :=
  propLogic65 _ _ _ Shared03.fact529 fact575 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (sp56)))
private theorem fact577 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic45 _ _ _ Shared03.fact530 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (sp56)))
private theorem fact578 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic45 _ _ _ Shared03.fact531 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (sp56)))
private theorem fact579 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic70 _ _ Shared03.fact623 («conditional_rule.closed-extension-alexandrov-reflection» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact580 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic47 _ _ _ fact579 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (sp56)))
private theorem fact581 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic71 _ _ _ Shared03.fact655 («conditional_rule.closed-extension-scott» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact582 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic47 _ _ _ fact581 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (sp56)))
private theorem fact583 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic28 _ _ Shared03.fact624 («conditional_rule.closed-extension-b-space» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact584 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic47 _ _ _ fact583 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (sp56)))
private theorem fact585 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic28 _ _ Shared03.fact629 («conditional_rule.closed-extension-c-space» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact586 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic47 _ _ _ fact585 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (sp56)))
private theorem fact587 : TopologyByExample.CoreCompactSpace (sp56) :=
  propLogic29 _ _ Shared03.fact645 («conditional_rule.closed-extension-core-compact» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact588 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic65 _ _ _ Shared03.fact553 fact587 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (sp56)))
private theorem fact589 : ¬(CompactSpace (sp56)) :=
  propLogic28 _ _ Shared03.fact637 («conditional_rule.closed-extension-compact» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact590 : ¬(CompactSpace (sp42)) :=
  propLogic47 _ _ _ fact589 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp56)))
private theorem fact591 : LocallyCompactSpace (sp56) :=
  propLogic29 _ _ Shared03.fact653 («conditional_rule.closed-extension-locally-compact» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact592 : LocallyCompactSpace (sp42) :=
  propLogic65 _ _ _ Shared03.fact552 fact591 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp56)))
private theorem fact593 : PrespectralSpace (sp56) :=
  propLogic29 _ _ Shared03.fact643 («conditional_rule.closed-extension-compact-open-basis» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact594 : PrespectralSpace (sp42) :=
  propLogic65 _ _ _ Shared03.fact548 fact593 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (sp56)))
private theorem fact595 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic29 _ _ Shared03.fact634 («conditional_rule.closed-extension-coherent» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact596 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic65 _ _ _ Shared02.fact332 fact595 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (sp56)))
private theorem fact597 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic28 _ _ Shared03.fact654 («conditional_rule.closed-extension-noetherian» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact598 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic47 _ _ _ fact597 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (sp56)))
private theorem fact599 : ¬(ZeroDimensionalSpace (sp56)) :=
  have _h1301 : Nonempty ((ℕ) × (ℕ → Bool)) := condition568
  propLogic30 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact600 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic47 _ _ _ fact599 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (sp56)))
private theorem fact601 : ¬(Finite ((ℕ) × (ℕ → Bool))) :=
  have _h1307 : Nonempty ℕ := condition566
  have _h1308 : Nonempty (ℕ → Bool) := condition567
  propLogic47 _ _ _ Shared03.fact102 («conditional_rule.product-finite» (X := (ℕ)) (Y := (ℕ → Bool)))
private theorem fact602 : ¬(Finite (sp56)) :=
  propLogic28 _ _ fact601 («conditional_rule.closed-extension-finite» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact603 : ¬(Finite (sp42)) :=
  propLogic47 _ _ _ fact602 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (sp56)))
private theorem fact604 : ¬(Countable (sp56)) :=
  propLogic28 _ _ Shared03.fact646 («conditional_rule.closed-extension-countable» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact605 : ¬(Countable (sp42)) :=
  propLogic47 _ _ _ fact604 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (sp56)))
private theorem fact606 : FirstCountableTopology (sp56) :=
  propLogic29 _ _ Shared03.fact652 («conditional_rule.closed-extension-first-countable» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact607 : FirstCountableTopology (sp42) :=
  propLogic65 _ _ _ Shared03.fact567 fact606 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (sp56)))
private theorem fact608 : SecondCountableTopology (sp56) :=
  propLogic29 _ _ Shared03.fact656 («conditional_rule.closed-extension-second-countable» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact609 : SecondCountableTopology (sp42) :=
  propLogic65 _ _ _ Shared03.fact566 fact608 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (sp56)))
private theorem fact610 : ¬(BaireSpace (sp42)) :=
  propLogic45 _ _ _ Shared03.fact538 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (sp56)))
private theorem fact611 : T0Space (sp56) :=
  propLogic29 _ _ Shared03.fact664 («conditional_rule.closed-extension-t0» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact612 : T0Space (sp42) :=
  propLogic65 _ _ _ Shared03.fact581 fact611 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (sp56)))
private theorem fact613 : TopologyByExample.TDSpace (sp58) :=
  propLogic64 _ _ _ Shared03.fact574 Shared03.fact663 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact614 : T1Space ((ℕ) × (ℕ → Bool)) :=
  propLogic3 _ _ _ Shared03.fact647 Shared03.fact79 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ)) (Y := (ℕ → Bool)))
private theorem fact615 : T1Space (sp58) :=
  propLogic64 _ _ _ Shared03.fact528 fact614 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact616 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic55 _ _ _ Shared03.fact571 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact617 : ¬(T2Space (sp58)) :=
  propLogic55 _ _ _ Shared03.fact586 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact618 : TopologyByExample.DSpace (sp58) :=
  propLogic64 _ _ _ Shared03.fact529 Shared03.fact649 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact619 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic55 _ _ _ Shared03.fact530 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact620 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic55 _ _ _ Shared03.fact531 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact621 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic55 _ _ _ Shared03.fact524 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact622 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic55 _ _ _ Shared03.fact575 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact623 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic55 _ _ _ Shared03.fact533 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact624 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic55 _ _ _ Shared03.fact532 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact625 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic64 _ _ _ Shared03.fact553 Shared03.fact645 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact626 : ¬(CompactSpace (sp58)) :=
  propLogic56 _ _ _ Shared03.fact637 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact627 : LocallyCompactSpace (sp58) :=
  propLogic64 _ _ _ Shared03.fact552 Shared03.fact653 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact628 : PrespectralSpace (sp58) :=
  propLogic64 _ _ _ Shared03.fact548 Shared03.fact643 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact629 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic64 _ _ _ Shared02.fact332 Shared03.fact634 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact630 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic56 _ _ _ Shared03.fact654 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact631 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic55 _ _ _ Shared03.fact590 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact632 : ¬(Finite (sp58)) :=
  propLogic55 _ _ _ Shared03.fact564 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact633 : ¬(Countable (sp58)) :=
  propLogic56 _ _ _ Shared03.fact646 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact634 : FirstCountableTopology (sp58) :=
  propLogic64 _ _ _ Shared03.fact567 Shared03.fact652 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact635 : SecondCountableTopology (sp58) :=
  propLogic64 _ _ _ Shared03.fact566 Shared03.fact656 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact636 : ¬(BaireSpace (sp58)) :=
  propLogic55 _ _ _ Shared03.fact538 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact637 : T0Space (sp58) :=
  propLogic64 _ _ _ Shared03.fact581 Shared03.fact664 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact638 : ¬(TopologyByExample.TDSpace (sp46)) :=
  propLogic67 _ _ _ Shared03.fact580 («conditional_rule.sum-t-d» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact639 : ¬(T1Space (sp46)) :=
  propLogic67 _ _ _ Shared03.fact585 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact640 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic67 _ _ _ Shared03.fact572 («conditional_rule.sum-kc-space» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact641 : ¬(T2Space (sp46)) :=
  propLogic67 _ _ _ Shared03.fact587 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact642 : TopologyByExample.DSpace (sp46) :=
  propLogic68 _ _ _ Shared03.fact101 Shared03.fact561 («conditional_rule.sum-d-space» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact643 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic67 _ _ _ Shared03.fact588 («conditional_rule.sum-well-filtered» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact644 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic67 _ _ _ Shared03.fact578 («conditional_rule.sum-sober» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact645 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic66 _ _ _ Shared03.fact75 («conditional_rule.sum-alexandrov» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact646 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic66 _ _ _ Shared03.fact112 («conditional_rule.sum-scott» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact647 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic66 _ _ _ Shared03.fact82 («conditional_rule.sum-b-space» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact648 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic66 _ _ _ Shared03.fact81 («conditional_rule.sum-c-space» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact649 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic68 _ _ _ Shared03.fact99 Shared03.fact557 («conditional_rule.sum-core-compact» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact650 : CompactSpace (sp46) :=
  propLogic68 _ _ _ Shared03.fact91 Shared03.fact547 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact651 : LocallyCompactSpace (sp46) :=
  propLogic68 _ _ _ Shared03.fact97 Shared03.fact573 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact652 : PrespectralSpace (sp46) :=
  propLogic68 _ _ _ Shared03.fact98 Shared03.fact551 («conditional_rule.sum-compact-open-basis» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact653 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic68 _ _ _ Shared03.fact88 Shared03.fact544 («conditional_rule.sum-coherent» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact654 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic66 _ _ _ Shared03.fact111 («conditional_rule.sum-noetherian» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact655 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic67 _ _ _ Shared03.fact591 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact656 : ¬(Finite (sp46)) :=
  propLogic66 _ _ _ Shared03.fact102 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact657 : ¬(Countable (sp46)) :=
  propLogic66 _ _ _ Shared03.fact100 («conditional_rule.sum-countable» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact658 : FirstCountableTopology (sp46) :=
  propLogic68 _ _ _ Shared03.fact106 Shared03.fact570 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact659 : SecondCountableTopology (sp46) :=
  propLogic68 _ _ _ Shared03.fact110 Shared03.fact577 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact660 : ¬(BaireSpace (sp46)) :=
  propLogic67 _ _ _ Shared03.fact539 («conditional_rule.sum-baire» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact661 : T0Space (sp46) :=
  propLogic68 _ _ _ Shared03.fact109 Shared03.fact583 («conditional_rule.sum-t0» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact662 : TopologyByExample.TDSpace (sp61) :=
  propLogic64 _ _ _ Shared03.fact80 Shared03.fact574 («conditional_rule.sum-t-d» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact663 : TopologyByExample.TDSpace (sp51) :=
  propLogic29 _ _ fact662 («conditional_rule.open-extension-t-d» (X := (sp61)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition664 : Nonempty (sp61) := by
  have h1434 : Nonempty (ℕ → Bool) := condition567
  let : Nonempty (ℕ → Bool) := h1434
  have h1433 : Nonempty (sp61) := inferInstance
  exact h1433
private theorem fact665 : ¬(T1Space (sp51)) :=
  have _h1435 : Nonempty (sp61) := condition664
  propLogic30 _ («conditional_rule.open-extension-not-t1» (X := (sp61)))
private theorem fact666 : ¬(TopologyByExample.KCSpace (sp51)) :=
  have _h1438 : Nonempty (sp61) := condition664
  propLogic30 _ («conditional_rule.open-extension-not-kc-space» (X := (sp61)))
private theorem fact667 : ¬(T2Space (sp51)) :=
  have _h1441 : Nonempty (sp61) := condition664
  propLogic30 _ («conditional_rule.open-extension-not-t2» (X := (sp61)))
private theorem fact668 : TopologyByExample.DSpace (sp61) :=
  propLogic64 _ _ _ Shared03.fact101 Shared03.fact529 («conditional_rule.sum-d-space» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact669 : TopologyByExample.DSpace (sp51) :=
  propLogic29 _ _ fact668 («conditional_rule.open-extension-d-space» (X := (sp61)))
private theorem fact670 : ¬(TopologyByExample.WellFilteredSpace (sp61)) :=
  propLogic56 _ _ _ Shared03.fact530 («conditional_rule.sum-well-filtered» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact671 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  propLogic28 _ _ fact670 («conditional_rule.open-extension-well-filtered» (X := (sp61)))
private theorem fact672 : ¬(TopologyByExample.SoberSpace (sp61)) :=
  propLogic56 _ _ _ Shared03.fact531 («conditional_rule.sum-sober» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact673 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic28 _ _ fact672 («conditional_rule.open-extension-sober» (X := (sp61)))
private theorem fact674 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic55 _ _ _ Shared03.fact75 («conditional_rule.sum-alexandrov» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact675 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic28 _ _ fact674 («conditional_rule.open-extension-alexandrov» (X := (sp61)))
private theorem fact676 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic55 _ _ _ Shared03.fact112 («conditional_rule.sum-scott» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact677 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic28 _ _ fact676 («conditional_rule.open-extension-scott» (X := (sp61)))
private theorem fact678 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic55 _ _ _ Shared03.fact82 («conditional_rule.sum-b-space» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact679 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic28 _ _ fact678 («conditional_rule.open-extension-b-space» (X := (sp61)))
private theorem fact680 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic55 _ _ _ Shared03.fact81 («conditional_rule.sum-c-space» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact681 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic28 _ _ fact680 («conditional_rule.open-extension-c-space» (X := (sp61)))
private theorem fact682 : TopologyByExample.CoreCompactSpace (sp61) :=
  propLogic64 _ _ _ Shared03.fact99 Shared03.fact553 («conditional_rule.sum-core-compact» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact683 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic29 _ _ fact682 («conditional_rule.open-extension-core-compact» (X := (sp61)))
private theorem fact684 : CompactSpace (sp51) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp61)))
private theorem fact685 : LocallyCompactSpace (sp61) :=
  propLogic64 _ _ _ Shared03.fact97 Shared03.fact552 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact686 : LocallyCompactSpace (sp51) :=
  propLogic29 _ _ fact685 («conditional_rule.open-extension-locally-compact» (X := (sp61)))
private theorem fact687 : PrespectralSpace (sp61) :=
  propLogic64 _ _ _ Shared03.fact98 Shared03.fact548 («conditional_rule.sum-compact-open-basis» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact688 : PrespectralSpace (sp51) :=
  propLogic29 _ _ fact687 («conditional_rule.open-extension-compact-open-basis» (X := (sp61)))
private theorem fact689 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic64 _ _ _ Shared03.fact88 Shared02.fact332 («conditional_rule.sum-coherent» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact690 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic29 _ _ fact689 («conditional_rule.open-extension-coherent» (X := (sp61)))
private theorem fact691 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic55 _ _ _ Shared03.fact111 («conditional_rule.sum-noetherian» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact692 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic28 _ _ fact691 («conditional_rule.open-extension-noetherian» (X := (sp61)))
private theorem fact693 : ¬(ZeroDimensionalSpace (sp51)) :=
  have _h1494 : Nonempty (sp61) := condition664
  propLogic30 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp61)))
private theorem fact694 : ¬(Finite (sp61)) :=
  propLogic55 _ _ _ Shared03.fact102 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact695 : ¬(Finite (sp51)) :=
  propLogic28 _ _ fact694 («conditional_rule.open-extension-finite» (X := (sp61)))
private theorem fact696 : ¬(Countable (sp61)) :=
  propLogic55 _ _ _ Shared03.fact100 («conditional_rule.sum-countable» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact697 : ¬(Countable (sp51)) :=
  propLogic28 _ _ fact696 («conditional_rule.open-extension-countable» (X := (sp61)))
private theorem fact698 : FirstCountableTopology (sp61) :=
  propLogic64 _ _ _ Shared03.fact106 Shared03.fact567 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact699 : FirstCountableTopology (sp51) :=
  propLogic29 _ _ fact698 («conditional_rule.open-extension-first-countable» (X := (sp61)))
private theorem fact700 : SecondCountableTopology (sp61) :=
  propLogic64 _ _ _ Shared03.fact110 Shared03.fact566 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact701 : SecondCountableTopology (sp51) :=
  propLogic29 _ _ fact700 («conditional_rule.open-extension-second-countable» (X := (sp61)))
private theorem fact702 : ¬(BaireSpace (sp61)) :=
  propLogic56 _ _ _ Shared03.fact538 («conditional_rule.sum-baire» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact703 : ¬(BaireSpace (sp51)) :=
  propLogic28 _ _ fact702 («conditional_rule.open-extension-baire» (X := (sp61)))
private theorem fact704 : T0Space (sp61) :=
  propLogic64 _ _ _ Shared03.fact109 Shared03.fact581 («conditional_rule.sum-t0» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact705 : T0Space (sp51) :=
  propLogic29 _ _ fact704 («conditional_rule.open-extension-t0» (X := (sp61)))
private theorem fact706 : T1Space (sp61) :=
  propLogic64 _ _ _ Shared03.fact79 Shared03.fact528 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact707 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic56 _ _ _ Shared03.fact571 («conditional_rule.sum-kc-space» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact708 : ¬(T2Space (sp61)) :=
  propLogic56 _ _ _ Shared03.fact586 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact709 : CompactSpace (sp61) :=
  propLogic64 _ _ _ Shared03.fact91 Shared03.fact545 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact710 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic56 _ _ _ Shared03.fact590 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact711 : TopologyByExample.TDSpace (sp62) :=
  propLogic64 _ _ _ Shared03.fact80 Shared03.fact319 («conditional_rule.sum-t-d» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact712 : T1Space (sp62) :=
  propLogic64 _ _ _ Shared03.fact79 Shared03.fact289 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact713 : ¬(TopologyByExample.KCSpace (sp62)) :=
  propLogic56 _ _ _ Shared03.fact606 («conditional_rule.sum-kc-space» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact714 : ¬(T2Space (sp62)) :=
  propLogic56 _ _ _ Shared03.fact615 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact715 : TopologyByExample.DSpace (sp62) :=
  propLogic64 _ _ _ Shared03.fact101 Shared03.fact290 («conditional_rule.sum-d-space» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact716 : ¬(TopologyByExample.WellFilteredSpace (sp62)) :=
  propLogic56 _ _ _ Shared03.fact291 («conditional_rule.sum-well-filtered» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact717 : ¬(TopologyByExample.SoberSpace (sp62)) :=
  propLogic56 _ _ _ Shared03.fact292 («conditional_rule.sum-sober» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact718 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic55 _ _ _ Shared03.fact75 («conditional_rule.sum-alexandrov» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact719 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic55 _ _ _ Shared03.fact112 («conditional_rule.sum-scott» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact720 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic55 _ _ _ Shared03.fact82 («conditional_rule.sum-b-space» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact721 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic55 _ _ _ Shared03.fact81 («conditional_rule.sum-c-space» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact722 : TopologyByExample.CoreCompactSpace (sp62) :=
  propLogic64 _ _ _ Shared03.fact99 Shared03.fact305 («conditional_rule.sum-core-compact» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact723 : CompactSpace (sp62) :=
  propLogic64 _ _ _ Shared03.fact91 Shared03.fact598 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact724 : LocallyCompactSpace (sp62) :=
  propLogic64 _ _ _ Shared03.fact97 Shared03.fact304 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact725 : PrespectralSpace (sp62) :=
  propLogic64 _ _ _ Shared03.fact98 Shared03.fact302 («conditional_rule.sum-compact-open-basis» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact726 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic64 _ _ _ Shared03.fact88 Shared03.fact300 («conditional_rule.sum-coherent» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact727 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic55 _ _ _ Shared03.fact111 («conditional_rule.sum-noetherian» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact728 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic56 _ _ _ Shared03.fact619 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact729 : ¬(Finite (sp62)) :=
  propLogic55 _ _ _ Shared03.fact102 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact730 : ¬(Countable (sp62)) :=
  propLogic55 _ _ _ Shared03.fact100 («conditional_rule.sum-countable» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact731 : ¬(FirstCountableTopology (sp62)) :=
  propLogic56 _ _ _ Shared03.fact286 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact732 : ¬(SecondCountableTopology (sp62)) :=
  propLogic56 _ _ _ Shared03.fact312 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact733 : BaireSpace (sp62) :=
  propLogic64 _ _ _ Shared03.fact85 Shared03.fact296 («conditional_rule.sum-baire» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact734 : T0Space (sp62) :=
  propLogic64 _ _ _ Shared03.fact109 Shared03.fact325 («conditional_rule.sum-t0» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact735 : TopologyByExample.TDSpace (sp17) :=
  propLogic68 _ _ _ Shared03.fact67 Shared02.fact498 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact736 : ¬(T1Space (sp17)) :=
  propLogic67 _ _ _ Shared02.fact501 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact737 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic67 _ _ _ Shared02.fact490 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact738 : ¬(T2Space (sp17)) :=
  propLogic67 _ _ _ Shared02.fact503 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact739 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic67 _ _ _ Shared02.fact484 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact740 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic67 _ _ _ Shared02.fact504 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact741 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic67 _ _ _ Shared02.fact494 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact742 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic66 _ _ _ Shared03.fact42 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact743 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic66 _ _ _ Shared03.fact68 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact744 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic66 _ _ _ Shared03.fact46 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact745 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic66 _ _ _ Shared03.fact45 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact746 : ¬(TopologyByExample.CoreCompactSpace (sp17)) :=
  propLogic66 _ _ _ Shared03.fact62 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact747 : ¬(CompactSpace (sp17)) :=
  propLogic66 _ _ _ Shared03.fact58 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact748 : ¬(LocallyCompactSpace (sp17)) :=
  propLogic66 _ _ _ Shared03.fact59 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact749 : ¬(PrespectralSpace (sp17)) :=
  propLogic66 _ _ _ Shared03.fact60 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact750 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic67 _ _ _ Shared02.fact473 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact751 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic66 _ _ _ Shared03.fact66 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact752 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic67 _ _ _ Shared02.fact512 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact753 : ¬(Finite (sp17)) :=
  propLogic66 _ _ _ Shared03.fact65 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact754 : Countable (sp17) :=
  propLogic68 _ _ _ Shared03.fact43 Shared02.fact482 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact755 : ¬(FirstCountableTopology (sp17)) :=
  propLogic66 _ _ _ Shared03.fact41 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact756 : ¬(SecondCountableTopology (sp17)) :=
  propLogic66 _ _ _ Shared03.fact44 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact757 : BaireSpace (sp17) :=
  propLogic68 _ _ _ Shared03.fact48 Shared02.fact471 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact758 : T0Space (sp17) :=
  propLogic68 _ _ _ Shared03.fact50 Shared02.fact499 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact759 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic56 _ _ _ Shared03.fact706 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact760 : ¬(T1Space (sp32)) :=
  propLogic56 _ _ _ Shared03.fact709 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact761 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic56 _ _ _ Shared03.fact697 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact762 : ¬(T2Space (sp32)) :=
  propLogic56 _ _ _ Shared03.fact711 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact763 : TopologyByExample.DSpace (sp32) :=
  propLogic64 _ _ _ Shared03.fact64 Shared03.fact691 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact764 : TopologyByExample.WellFilteredSpace (sp32) :=
  propLogic64 _ _ _ Shared03.fact69 Shared03.fact712 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact765 : TopologyByExample.SoberSpace (sp32) :=
  propLogic64 _ _ _ Shared03.fact61 Shared03.fact705 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact766 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic55 _ _ _ Shared03.fact42 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact767 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic55 _ _ _ Shared03.fact68 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact768 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic55 _ _ _ Shared03.fact46 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact769 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic55 _ _ _ Shared03.fact45 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact770 : ¬(TopologyByExample.CoreCompactSpace (sp32)) :=
  propLogic55 _ _ _ Shared03.fact62 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact771 : ¬(CompactSpace (sp32)) :=
  propLogic55 _ _ _ Shared03.fact58 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact772 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic55 _ _ _ Shared03.fact59 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact773 : ¬(PrespectralSpace (sp32)) :=
  propLogic55 _ _ _ Shared03.fact60 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact774 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic56 _ _ _ Shared03.fact680 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact775 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic55 _ _ _ Shared03.fact66 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact776 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic56 _ _ _ Shared03.fact715 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact777 : ¬(Finite (sp32)) :=
  propLogic55 _ _ _ Shared03.fact65 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact778 : Countable (sp32) :=
  propLogic64 _ _ _ Shared03.fact43 Shared03.fact689 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact779 : ¬(FirstCountableTopology (sp32)) :=
  propLogic55 _ _ _ Shared03.fact41 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact780 : ¬(SecondCountableTopology (sp32)) :=
  propLogic55 _ _ _ Shared03.fact44 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact781 : BaireSpace (sp32) :=
  propLogic64 _ _ _ Shared03.fact48 Shared03.fact676 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact782 : T0Space (sp32) :=
  propLogic64 _ _ _ Shared03.fact50 Shared03.fact708 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact783 : BaireSpace (sp41) :=
  have _h1675 : Nonempty TopologyByExample.ArensSpace := condition94
  have _h1676 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition130
  propLogic48 _ _ _ _ _ _ _ Shared03.fact48 Shared03.fact269 Shared03.fact284 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact784 : TopologyByExample.TDSpace (sp49) :=
  propLogic65 _ _ _ Shared03.fact67 Shared03.fact793 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact785 : T1Space (sp49) :=
  propLogic65 _ _ _ Shared03.fact63 Shared03.fact792 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact786 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic47 _ _ _ Shared02.fact805 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact787 : ¬(T2Space (sp49)) :=
  propLogic47 _ _ _ Shared02.fact815 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact788 : TopologyByExample.DSpace (sp49) :=
  propLogic65 _ _ _ Shared03.fact64 Shared03.fact814 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact789 : TopologyByExample.WellFilteredSpace (sp49) :=
  propLogic65 _ _ _ Shared03.fact69 Shared02.fact1099 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact790 : TopologyByExample.SoberSpace (sp49) :=
  propLogic65 _ _ _ Shared03.fact61 Shared03.fact822 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact791 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic45 _ _ _ Shared03.fact42 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact792 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic45 _ _ _ Shared03.fact68 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact793 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic45 _ _ _ Shared03.fact46 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact794 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic45 _ _ _ Shared03.fact45 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact795 : ¬(TopologyByExample.CoreCompactSpace (sp49)) :=
  propLogic45 _ _ _ Shared03.fact62 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact796 : ¬(CompactSpace (sp49)) :=
  propLogic45 _ _ _ Shared03.fact58 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact797 : ¬(LocallyCompactSpace (sp49)) :=
  propLogic45 _ _ _ Shared03.fact59 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact798 : ¬(PrespectralSpace (sp49)) :=
  propLogic45 _ _ _ Shared03.fact60 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact799 : ¬(TopologyByExample.CoherentSpace (sp49)) :=
  propLogic47 _ _ _ Shared03.fact804 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact800 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic45 _ _ _ Shared03.fact66 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact801 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic47 _ _ _ Shared02.fact819 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact802 : ¬(Finite (sp49)) :=
  propLogic45 _ _ _ Shared03.fact65 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact803 : Countable (sp49) :=
  propLogic65 _ _ _ Shared03.fact43 Shared03.fact812 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact804 : ¬(FirstCountableTopology (sp49)) :=
  propLogic45 _ _ _ Shared03.fact41 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact805 : ¬(SecondCountableTopology (sp49)) :=
  propLogic45 _ _ _ Shared03.fact44 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact806 : BaireSpace (sp49) :=
  propLogic65 _ _ _ Shared03.fact48 Shared03.fact801 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact807 : T0Space (sp49) :=
  propLogic65 _ _ _ Shared03.fact50 Shared03.fact825 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact808 : PrespectralSpace (TopologyByExample.ClosedExtension (sp0)) :=
  propLogic29 _ _ fact205 («conditional_rule.closed-extension-compact-open-basis» (X := (sp0)))
private theorem fact809 : TopologyByExample.TDSpace (sp2) :=
  propLogic29 _ _ fact209 («conditional_rule.closed-extension-t-d» (X := (sp6)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition810 : Nonempty ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) := by
  have h1733 : Nonempty TopologyByExample.KhalimskyLine := condition485
  let : Nonempty TopologyByExample.KhalimskyLine := h1733
  have h1734 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition130
  let : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := h1734
  have h1732 : Nonempty ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) := inferInstance
  exact h1732
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition811 : Nonempty (sp6) := by
  have h1735 : Nonempty ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) := condition810
  let : Nonempty ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) := h1735
  have h1731 : Nonempty (sp6) := inferInstance
  exact h1731
private theorem fact812 : ¬(T1Space (sp2)) :=
  have _h1736 : Nonempty (sp6) := condition811
  propLogic30 _ («conditional_rule.closed-extension-not-t1» (X := (sp6)))
private theorem fact813 : ¬(TopologyByExample.KCSpace (sp2)) :=
  have _h1739 : Nonempty (sp6) := condition811
  propLogic30 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp6)))
private theorem fact814 : ¬(T2Space (sp2)) :=
  have _h1742 : Nonempty (sp6) := condition811
  propLogic30 _ («conditional_rule.closed-extension-not-t2» (X := (sp6)))
private theorem fact815 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic28 _ _ Shared02.fact1049 («conditional_rule.closed-extension-d-space» (X := (sp6)))
private theorem fact816 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic28 _ _ Shared02.fact1074 («conditional_rule.closed-extension-well-filtered» (X := (sp6)))
private theorem fact817 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic28 _ _ Shared02.fact1067 («conditional_rule.closed-extension-sober» (X := (sp6)))
private theorem fact818 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic70 _ _ fact213 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp6)))
private theorem fact819 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic71 _ _ _ Shared02.fact1060 («conditional_rule.closed-extension-scott» (X := (sp6)))
private theorem fact820 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic28 _ _ Shared02.fact1030 («conditional_rule.closed-extension-b-space» (X := (sp6)))
private theorem fact821 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic28 _ _ Shared02.fact1032 («conditional_rule.closed-extension-c-space» (X := (sp6)))
private theorem fact822 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic29 _ _ Shared02.fact1043 («conditional_rule.closed-extension-core-compact» (X := (sp6)))
private theorem fact823 : ¬(CompactSpace (sp2)) :=
  propLogic28 _ _ Shared02.fact1037 («conditional_rule.closed-extension-compact» (X := (sp6)))
private theorem fact824 : LocallyCompactSpace (sp2) :=
  propLogic29 _ _ Shared02.fact1055 («conditional_rule.closed-extension-locally-compact» (X := (sp6)))
private theorem fact825 : PrespectralSpace (sp2) :=
  propLogic29 _ _ fact204 («conditional_rule.closed-extension-compact-open-basis» (X := (sp6)))
private theorem fact826 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic28 _ _ Shared02.fact1035 («conditional_rule.closed-extension-coherent» (X := (sp6)))
private theorem fact827 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic28 _ _ Shared02.fact1057 («conditional_rule.closed-extension-noetherian» (X := (sp6)))
private theorem fact828 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h1771 : Nonempty (sp6) := condition811
  propLogic30 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp6)))
private theorem fact829 : ¬(Finite (sp2)) :=
  propLogic28 _ _ fact215 («conditional_rule.closed-extension-finite» (X := (sp6)))
private theorem fact830 : Countable (sp2) :=
  propLogic29 _ _ Shared02.fact1047 («conditional_rule.closed-extension-countable» (X := (sp6)))
private theorem fact831 : ¬(FirstCountableTopology (sp2)) :=
  propLogic28 _ _ Shared02.fact1052 («conditional_rule.closed-extension-first-countable» (X := (sp6)))
private theorem fact832 : ¬(SecondCountableTopology (sp2)) :=
  propLogic28 _ _ Shared02.fact1063 («conditional_rule.closed-extension-second-countable» (X := (sp6)))
private theorem fact833 : BaireSpace (sp2) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp6)))
private theorem fact834 : T0Space (sp2) :=
  propLogic29 _ _ Shared02.fact1072 («conditional_rule.closed-extension-t0» (X := (sp6)))
private theorem fact835 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic28 _ _ fact216 («conditional_rule.closed-extension-t-d» (X := (sp5)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition836 : Nonempty (sp5) := by
  have h1789 : Nonempty ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) := condition810
  let : Nonempty ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) := h1789
  have h1788 : Nonempty (sp5) := inferInstance
  exact h1788
private theorem fact837 : ¬(T1Space (sp1)) :=
  have _h1790 : Nonempty (sp5) := condition836
  propLogic30 _ («conditional_rule.closed-extension-not-t1» (X := (sp5)))
private theorem fact838 : ¬(TopologyByExample.KCSpace (sp1)) :=
  have _h1793 : Nonempty (sp5) := condition836
  propLogic30 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp5)))
private theorem fact839 : ¬(T2Space (sp1)) :=
  have _h1796 : Nonempty (sp5) := condition836
  propLogic30 _ («conditional_rule.closed-extension-not-t2» (X := (sp5)))
private theorem fact840 : TopologyByExample.DSpace (sp1) :=
  propLogic29 _ _ fact225 («conditional_rule.closed-extension-d-space» (X := (sp5)))
private theorem fact841 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic28 _ _ fact227 («conditional_rule.closed-extension-well-filtered» (X := (sp5)))
private theorem fact842 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic28 _ _ fact229 («conditional_rule.closed-extension-sober» (X := (sp5)))
private theorem fact843 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic70 _ _ fact230 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp5)))
private theorem fact844 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic71 _ _ _ fact232 («conditional_rule.closed-extension-scott» (X := (sp5)))
private theorem fact845 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic28 _ _ fact233 («conditional_rule.closed-extension-b-space» (X := (sp5)))
private theorem fact846 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic28 _ _ fact234 («conditional_rule.closed-extension-c-space» (X := (sp5)))
private theorem fact847 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic29 _ _ fact235 («conditional_rule.closed-extension-core-compact» (X := (sp5)))
private theorem fact848 : ¬(CompactSpace (sp1)) :=
  propLogic28 _ _ fact236 («conditional_rule.closed-extension-compact» (X := (sp5)))
private theorem fact849 : LocallyCompactSpace (sp1) :=
  propLogic29 _ _ fact237 («conditional_rule.closed-extension-locally-compact» (X := (sp5)))
private theorem fact850 : PrespectralSpace (sp1) :=
  propLogic29 _ _ fact238 («conditional_rule.closed-extension-compact-open-basis» (X := (sp5)))
private theorem fact851 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic28 _ _ fact239 («conditional_rule.closed-extension-coherent» (X := (sp5)))
private theorem fact852 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic28 _ _ fact240 («conditional_rule.closed-extension-noetherian» (X := (sp5)))
private theorem fact853 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h1825 : Nonempty (sp5) := condition836
  propLogic30 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp5)))
private theorem fact854 : ¬(Finite (sp1)) :=
  propLogic28 _ _ fact244 («conditional_rule.closed-extension-finite» (X := (sp5)))
private theorem fact855 : Countable (sp1) :=
  propLogic29 _ _ fact245 («conditional_rule.closed-extension-countable» (X := (sp5)))
private theorem fact856 : ¬(FirstCountableTopology (sp1)) :=
  propLogic28 _ _ fact246 («conditional_rule.closed-extension-first-countable» (X := (sp5)))
private theorem fact857 : ¬(SecondCountableTopology (sp1)) :=
  propLogic28 _ _ fact247 («conditional_rule.closed-extension-second-countable» (X := (sp5)))
private theorem fact858 : BaireSpace (sp1) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp5)))
private theorem fact859 : T0Space (sp1) :=
  propLogic29 _ _ fact249 («conditional_rule.closed-extension-t0» (X := (sp5)))
private theorem fact860 : TopologyByExample.TDSpace (sp14) :=
  propLogic29 _ _ fact250 («conditional_rule.closed-extension-t-d» (X := (sp24)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition861 : Nonempty (sp24) := by
  have h1843 : Nonempty TopologyByExample.KhalimskyLine := condition485
  let : Nonempty TopologyByExample.KhalimskyLine := h1843
  have h1842 : Nonempty (sp24) := inferInstance
  exact h1842
private theorem fact862 : ¬(T1Space (sp14)) :=
  have _h1844 : Nonempty (sp24) := condition861
  propLogic30 _ («conditional_rule.closed-extension-not-t1» (X := (sp24)))
private theorem fact863 : ¬(TopologyByExample.KCSpace (sp14)) :=
  have _h1847 : Nonempty (sp24) := condition861
  propLogic30 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp24)))
private theorem fact864 : ¬(T2Space (sp14)) :=
  have _h1850 : Nonempty (sp24) := condition861
  propLogic30 _ («conditional_rule.closed-extension-not-t2» (X := (sp24)))
private theorem fact865 : TopologyByExample.DSpace (sp14) :=
  propLogic29 _ _ fact254 («conditional_rule.closed-extension-d-space» (X := (sp24)))
private theorem fact866 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic28 _ _ fact255 («conditional_rule.closed-extension-well-filtered» (X := (sp24)))
private theorem fact867 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic28 _ _ fact256 («conditional_rule.closed-extension-sober» (X := (sp24)))
private theorem fact868 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic70 _ _ fact257 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp24)))
private theorem fact869 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic71 _ _ _ fact258 («conditional_rule.closed-extension-scott» (X := (sp24)))
private theorem fact870 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic28 _ _ fact259 («conditional_rule.closed-extension-b-space» (X := (sp24)))
private theorem fact871 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic28 _ _ fact260 («conditional_rule.closed-extension-c-space» (X := (sp24)))
private theorem fact872 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic29 _ _ fact261 («conditional_rule.closed-extension-core-compact» (X := (sp24)))
private theorem fact873 : ¬(CompactSpace (sp14)) :=
  propLogic28 _ _ fact262 («conditional_rule.closed-extension-compact» (X := (sp24)))
private theorem fact874 : LocallyCompactSpace (sp14) :=
  propLogic29 _ _ fact263 («conditional_rule.closed-extension-locally-compact» (X := (sp24)))
private theorem fact875 : PrespectralSpace (sp14) :=
  propLogic29 _ _ fact264 («conditional_rule.closed-extension-compact-open-basis» (X := (sp24)))
private theorem fact876 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic28 _ _ fact265 («conditional_rule.closed-extension-coherent» (X := (sp24)))
private theorem fact877 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic28 _ _ fact266 («conditional_rule.closed-extension-noetherian» (X := (sp24)))
private theorem fact878 : ¬(ZeroDimensionalSpace (sp14)) :=
  have _h1879 : Nonempty (sp24) := condition861
  propLogic30 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp24)))
private theorem fact879 : ¬(Finite (sp14)) :=
  propLogic28 _ _ fact268 («conditional_rule.closed-extension-finite» (X := (sp24)))
private theorem fact880 : Countable (sp14) :=
  propLogic29 _ _ fact269 («conditional_rule.closed-extension-countable» (X := (sp24)))
private theorem fact881 : ¬(FirstCountableTopology (sp14)) :=
  propLogic28 _ _ fact270 («conditional_rule.closed-extension-first-countable» (X := (sp24)))
private theorem fact882 : ¬(SecondCountableTopology (sp14)) :=
  propLogic28 _ _ fact271 («conditional_rule.closed-extension-second-countable» (X := (sp24)))
private theorem fact883 : BaireSpace (sp14) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp24)))
private theorem fact884 : T0Space (sp14) :=
  propLogic29 _ _ fact273 («conditional_rule.closed-extension-t0» (X := (sp24)))
private theorem fact885 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic28 _ _ fact274 («conditional_rule.closed-extension-t-d» (X := (sp7)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition886 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h1898 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h1898
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition887 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := by
  have h1899 : Nonempty TopologyByExample.PosetTwoZeros := condition886
  let : Nonempty TopologyByExample.PosetTwoZeros := h1899
  have h1900 : Nonempty TopologyByExample.NatTopScottSpace := condition217
  let : Nonempty TopologyByExample.NatTopScottSpace := h1900
  have h1897 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h1897
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition888 : Nonempty (sp7) := by
  have h1901 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := condition887
  let : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := h1901
  have h1896 : Nonempty (sp7) := inferInstance
  exact h1896
private theorem fact889 : ¬(T1Space (sp3)) :=
  have _h1902 : Nonempty (sp7) := condition888
  propLogic30 _ («conditional_rule.closed-extension-not-t1» (X := (sp7)))
private theorem fact890 : ¬(TopologyByExample.KCSpace (sp3)) :=
  have _h1905 : Nonempty (sp7) := condition888
  propLogic30 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp7)))
private theorem fact891 : ¬(T2Space (sp3)) :=
  have _h1908 : Nonempty (sp7) := condition888
  propLogic30 _ («conditional_rule.closed-extension-not-t2» (X := (sp7)))
private theorem fact892 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic28 _ _ fact278 («conditional_rule.closed-extension-d-space» (X := (sp7)))
private theorem fact893 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic28 _ _ fact279 («conditional_rule.closed-extension-well-filtered» (X := (sp7)))
private theorem fact894 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic28 _ _ fact280 («conditional_rule.closed-extension-sober» (X := (sp7)))
private theorem fact895 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic70 _ _ fact281 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp7)))
private theorem fact896 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic71 _ _ _ fact282 («conditional_rule.closed-extension-scott» (X := (sp7)))
private theorem fact897 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic28 _ _ fact283 («conditional_rule.closed-extension-b-space» (X := (sp7)))
private theorem fact898 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic28 _ _ fact284 («conditional_rule.closed-extension-c-space» (X := (sp7)))
private theorem fact899 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic29 _ _ fact285 («conditional_rule.closed-extension-core-compact» (X := (sp7)))
private theorem fact900 : CompactSpace (sp3) :=
  propLogic29 _ _ fact287 («conditional_rule.closed-extension-compact» (X := (sp7)))
private theorem fact901 : LocallyCompactSpace (sp3) :=
  propLogic29 _ _ fact288 («conditional_rule.closed-extension-locally-compact» (X := (sp7)))
private theorem fact902 : PrespectralSpace (sp3) :=
  propLogic29 _ _ fact289 («conditional_rule.closed-extension-compact-open-basis» (X := (sp7)))
private theorem fact903 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic28 _ _ fact290 («conditional_rule.closed-extension-coherent» (X := (sp7)))
private theorem fact904 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic28 _ _ fact291 («conditional_rule.closed-extension-noetherian» (X := (sp7)))
private theorem fact905 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h1937 : Nonempty (sp7) := condition888
  propLogic30 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp7)))
private theorem fact906 : ¬(Finite (sp3)) :=
  propLogic28 _ _ fact293 («conditional_rule.closed-extension-finite» (X := (sp7)))
private theorem fact907 : Countable (sp3) :=
  propLogic29 _ _ fact294 («conditional_rule.closed-extension-countable» (X := (sp7)))
private theorem fact908 : ¬(FirstCountableTopology (sp3)) :=
  propLogic28 _ _ fact295 («conditional_rule.closed-extension-first-countable» (X := (sp7)))
private theorem fact909 : ¬(SecondCountableTopology (sp3)) :=
  propLogic28 _ _ fact296 («conditional_rule.closed-extension-second-countable» (X := (sp7)))
private theorem fact910 : BaireSpace (sp3) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp7)))
private theorem fact911 : T0Space (sp3) :=
  propLogic29 _ _ fact298 («conditional_rule.closed-extension-t0» (X := (sp7)))
private theorem fact912 : TopologyByExample.TDSpace (sp15) :=
  propLogic29 _ _ fact299 («conditional_rule.closed-extension-t-d» (X := (sp25)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition913 : Nonempty (sp25) := by
  have h1955 : Nonempty TopologyByExample.PosetTwoZeros := condition886
  let : Nonempty TopologyByExample.PosetTwoZeros := h1955
  have h1954 : Nonempty (sp25) := inferInstance
  exact h1954
private theorem fact914 : ¬(T1Space (sp15)) :=
  have _h1956 : Nonempty (sp25) := condition913
  propLogic30 _ («conditional_rule.closed-extension-not-t1» (X := (sp25)))
private theorem fact915 : ¬(TopologyByExample.KCSpace (sp15)) :=
  have _h1959 : Nonempty (sp25) := condition913
  propLogic30 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp25)))
private theorem fact916 : ¬(T2Space (sp15)) :=
  have _h1962 : Nonempty (sp25) := condition913
  propLogic30 _ («conditional_rule.closed-extension-not-t2» (X := (sp25)))
private theorem fact917 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic28 _ _ fact303 («conditional_rule.closed-extension-d-space» (X := (sp25)))
private theorem fact918 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic28 _ _ fact304 («conditional_rule.closed-extension-well-filtered» (X := (sp25)))
private theorem fact919 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic28 _ _ fact305 («conditional_rule.closed-extension-sober» (X := (sp25)))
private theorem fact920 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic70 _ _ fact306 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp25)))
private theorem fact921 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic71 _ _ _ fact307 («conditional_rule.closed-extension-scott» (X := (sp25)))
private theorem fact922 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic28 _ _ fact308 («conditional_rule.closed-extension-b-space» (X := (sp25)))
private theorem fact923 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic28 _ _ fact309 («conditional_rule.closed-extension-c-space» (X := (sp25)))
private theorem fact924 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic29 _ _ fact310 («conditional_rule.closed-extension-core-compact» (X := (sp25)))
private theorem fact925 : CompactSpace (sp15) :=
  propLogic29 _ _ fact311 («conditional_rule.closed-extension-compact» (X := (sp25)))
private theorem fact926 : LocallyCompactSpace (sp15) :=
  propLogic29 _ _ fact312 («conditional_rule.closed-extension-locally-compact» (X := (sp25)))
private theorem fact927 : PrespectralSpace (sp15) :=
  propLogic29 _ _ fact313 («conditional_rule.closed-extension-compact-open-basis» (X := (sp25)))
private theorem fact928 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic28 _ _ fact314 («conditional_rule.closed-extension-coherent» (X := (sp25)))
private theorem fact929 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic28 _ _ fact315 («conditional_rule.closed-extension-noetherian» (X := (sp25)))
private theorem fact930 : ¬(ZeroDimensionalSpace (sp15)) :=
  have _h1991 : Nonempty (sp25) := condition913
  propLogic30 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp25)))
private theorem fact931 : ¬(Finite (sp15)) :=
  propLogic28 _ _ fact317 («conditional_rule.closed-extension-finite» (X := (sp25)))
private theorem fact932 : Countable (sp15) :=
  propLogic29 _ _ fact318 («conditional_rule.closed-extension-countable» (X := (sp25)))
private theorem fact933 : ¬(FirstCountableTopology (sp15)) :=
  propLogic28 _ _ fact319 («conditional_rule.closed-extension-first-countable» (X := (sp25)))
private theorem fact934 : ¬(SecondCountableTopology (sp15)) :=
  propLogic28 _ _ fact320 («conditional_rule.closed-extension-second-countable» (X := (sp25)))
private theorem fact935 : BaireSpace (sp15) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp25)))
private theorem fact936 : T0Space (sp15) :=
  propLogic29 _ _ fact322 («conditional_rule.closed-extension-t0» (X := (sp25)))
private theorem fact937 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic28 _ _ fact323 («conditional_rule.closed-extension-t-d» (X := (sp21)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition938 : Nonempty (sp21) := by
  have h2009 : Nonempty TopologyByExample.NatTopScottSpace := condition217
  let : Nonempty TopologyByExample.NatTopScottSpace := h2009
  have h2008 : Nonempty (sp21) := inferInstance
  exact h2008
private theorem fact939 : ¬(T1Space (sp11)) :=
  have _h2010 : Nonempty (sp21) := condition938
  propLogic30 _ («conditional_rule.closed-extension-not-t1» (X := (sp21)))
private theorem fact940 : ¬(TopologyByExample.KCSpace (sp11)) :=
  have _h2013 : Nonempty (sp21) := condition938
  propLogic30 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp21)))
private theorem fact941 : ¬(T2Space (sp11)) :=
  have _h2016 : Nonempty (sp21) := condition938
  propLogic30 _ («conditional_rule.closed-extension-not-t2» (X := (sp21)))
private theorem fact942 : TopologyByExample.DSpace (sp11) :=
  propLogic29 _ _ fact327 («conditional_rule.closed-extension-d-space» (X := (sp21)))
private theorem fact943 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic28 _ _ fact328 («conditional_rule.closed-extension-well-filtered» (X := (sp21)))
private theorem fact944 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic28 _ _ fact329 («conditional_rule.closed-extension-sober» (X := (sp21)))
private theorem fact945 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic70 _ _ fact330 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp21)))
private theorem fact946 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic71 _ _ _ fact331 («conditional_rule.closed-extension-scott» (X := (sp21)))
private theorem fact947 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic28 _ _ fact332 («conditional_rule.closed-extension-b-space» (X := (sp21)))
private theorem fact948 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic28 _ _ fact333 («conditional_rule.closed-extension-c-space» (X := (sp21)))
private theorem fact949 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic29 _ _ fact334 («conditional_rule.closed-extension-core-compact» (X := (sp21)))
private theorem fact950 : CompactSpace (sp11) :=
  propLogic29 _ _ fact336 («conditional_rule.closed-extension-compact» (X := (sp21)))
private theorem fact951 : LocallyCompactSpace (sp11) :=
  propLogic29 _ _ fact337 («conditional_rule.closed-extension-locally-compact» (X := (sp21)))
private theorem fact952 : PrespectralSpace (sp11) :=
  propLogic29 _ _ fact338 («conditional_rule.closed-extension-compact-open-basis» (X := (sp21)))
private theorem fact953 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic28 _ _ fact339 («conditional_rule.closed-extension-coherent» (X := (sp21)))
private theorem fact954 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic28 _ _ fact340 («conditional_rule.closed-extension-noetherian» (X := (sp21)))
private theorem fact955 : ¬(ZeroDimensionalSpace (sp11)) :=
  have _h2045 : Nonempty (sp21) := condition938
  propLogic30 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp21)))
private theorem fact956 : ¬(Finite (sp11)) :=
  propLogic28 _ _ fact342 («conditional_rule.closed-extension-finite» (X := (sp21)))
private theorem fact957 : Countable (sp11) :=
  propLogic29 _ _ fact343 («conditional_rule.closed-extension-countable» (X := (sp21)))
private theorem fact958 : ¬(FirstCountableTopology (sp11)) :=
  propLogic28 _ _ fact344 («conditional_rule.closed-extension-first-countable» (X := (sp21)))
private theorem fact959 : ¬(SecondCountableTopology (sp11)) :=
  propLogic28 _ _ fact345 («conditional_rule.closed-extension-second-countable» (X := (sp21)))
private theorem fact960 : BaireSpace (sp11) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp21)))
private theorem fact961 : T0Space (sp11) :=
  propLogic29 _ _ fact347 («conditional_rule.closed-extension-t0» (X := (sp21)))
private theorem fact962 : TopologyByExample.TDSpace (sp28) :=
  propLogic29 _ _ Shared00.fact680 («conditional_rule.closed-extension-t-d» (X := (sp39)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition963 : Nonempty (sp39) := by
  have h2063 : Nonempty TopologyByExample.PosetTwoZeros := condition886
  let : Nonempty TopologyByExample.PosetTwoZeros := h2063
  have h2064 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h2064
  have h2062 : Nonempty (sp39) := inferInstance
  exact h2062
private theorem fact964 : ¬(T1Space (sp28)) :=
  have _h2065 : Nonempty (sp39) := condition963
  propLogic30 _ («conditional_rule.closed-extension-not-t1» (X := (sp39)))
private theorem fact965 : ¬(TopologyByExample.KCSpace (sp28)) :=
  have _h2068 : Nonempty (sp39) := condition963
  propLogic30 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp39)))
private theorem fact966 : ¬(T2Space (sp28)) :=
  have _h2071 : Nonempty (sp39) := condition963
  propLogic30 _ («conditional_rule.closed-extension-not-t2» (X := (sp39)))
private theorem fact967 : TopologyByExample.DSpace (sp28) :=
  propLogic29 _ _ Shared00.fact667 («conditional_rule.closed-extension-d-space» (X := (sp39)))
private theorem fact968 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic28 _ _ Shared00.fact688 («conditional_rule.closed-extension-well-filtered» (X := (sp39)))
private theorem fact969 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic28 _ _ Shared00.fact676 («conditional_rule.closed-extension-sober» (X := (sp39)))
private theorem fact970 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic70 _ _ Shared00.fact651 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp39)))
private theorem fact971 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic71 _ _ _ Shared00.fact674 («conditional_rule.closed-extension-scott» (X := (sp39)))
private theorem fact972 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic28 _ _ Shared00.fact652 («conditional_rule.closed-extension-b-space» (X := (sp39)))
private theorem fact973 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic28 _ _ Shared00.fact654 («conditional_rule.closed-extension-c-space» (X := (sp39)))
private theorem fact974 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic29 _ _ Shared00.fact663 («conditional_rule.closed-extension-core-compact» (X := (sp39)))
private theorem fact975 : CompactSpace (sp28) :=
  propLogic29 _ _ fact335 («conditional_rule.closed-extension-compact» (X := (sp39)))
private theorem fact976 : LocallyCompactSpace (sp28) :=
  propLogic29 _ _ Shared00.fact671 («conditional_rule.closed-extension-locally-compact» (X := (sp39)))
private theorem fact977 : PrespectralSpace (sp28) :=
  propLogic29 _ _ Shared00.fact660 («conditional_rule.closed-extension-compact-open-basis» (X := (sp39)))
private theorem fact978 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic28 _ _ Shared00.fact656 («conditional_rule.closed-extension-coherent» (X := (sp39)))
private theorem fact979 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic28 _ _ Shared00.fact673 («conditional_rule.closed-extension-noetherian» (X := (sp39)))
private theorem fact980 : ¬(ZeroDimensionalSpace (sp28)) :=
  have _h2100 : Nonempty (sp39) := condition963
  propLogic30 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp39)))
private theorem fact981 : ¬(Finite (sp28)) :=
  propLogic28 _ _ Shared00.fact668 («conditional_rule.closed-extension-finite» (X := (sp39)))
private theorem fact982 : Countable (sp28) :=
  propLogic29 _ _ Shared00.fact665 («conditional_rule.closed-extension-countable» (X := (sp39)))
private theorem fact983 : ¬(FirstCountableTopology (sp28)) :=
  propLogic28 _ _ Shared00.fact669 («conditional_rule.closed-extension-first-countable» (X := (sp39)))
private theorem fact984 : ¬(SecondCountableTopology (sp28)) :=
  propLogic28 _ _ Shared00.fact675 («conditional_rule.closed-extension-second-countable» (X := (sp39)))
private theorem fact985 : BaireSpace (sp28) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp39)))
private theorem fact986 : T0Space (sp28) :=
  propLogic29 _ _ Shared00.fact681 («conditional_rule.closed-extension-t0» (X := (sp39)))
private theorem fact987 : ¬(TopologyByExample.TDSpace (sp48)) :=
  propLogic47 _ _ _ Shared03.fact579 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact988 : ¬(T1Space (sp48)) :=
  propLogic47 _ _ _ Shared03.fact584 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact989 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic47 _ _ _ Shared03.fact696 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact990 : ¬(T2Space (sp48)) :=
  propLogic47 _ _ _ Shared03.fact710 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact991 : TopologyByExample.DSpace (sp48) :=
  propLogic65 _ _ _ Shared03.fact64 Shared03.fact560 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact992 : TopologyByExample.WellFilteredSpace (sp48) :=
  propLogic65 _ _ _ Shared03.fact69 Shared03.fact675 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact993 : TopologyByExample.SoberSpace (sp48) :=
  propLogic65 _ _ _ Shared03.fact61 Shared03.fact674 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact994 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic45 _ _ _ Shared03.fact42 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact995 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic45 _ _ _ Shared03.fact68 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact996 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic45 _ _ _ Shared03.fact46 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact997 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic45 _ _ _ Shared03.fact45 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact998 : ¬(TopologyByExample.CoreCompactSpace (sp48)) :=
  propLogic45 _ _ _ Shared03.fact62 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact999 : ¬(CompactSpace (sp48)) :=
  propLogic45 _ _ _ Shared03.fact58 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1000 : ¬(LocallyCompactSpace (sp48)) :=
  propLogic45 _ _ _ Shared03.fact59 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1001 : ¬(PrespectralSpace (sp48)) :=
  propLogic45 _ _ _ Shared03.fact60 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1002 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic65 _ _ _ Shared03.fact54 Shared03.fact955 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1003 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic45 _ _ _ Shared03.fact66 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1004 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic47 _ _ _ Shared03.fact714 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1005 : ¬(Finite (sp48)) :=
  propLogic45 _ _ _ Shared03.fact65 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1006 : Countable (sp48) :=
  propLogic65 _ _ _ Shared03.fact43 Shared03.fact558 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1007 : ¬(FirstCountableTopology (sp48)) :=
  propLogic45 _ _ _ Shared03.fact41 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1008 : ¬(SecondCountableTopology (sp48)) :=
  propLogic45 _ _ _ Shared03.fact44 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1009 : BaireSpace (sp48) :=
  propLogic65 _ _ _ Shared03.fact48 Shared01.fact379 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1010 : T0Space (sp48) :=
  propLogic65 _ _ _ Shared03.fact50 Shared03.fact582 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1011 : TopologyByExample.TDSpace (sp52) :=
  propLogic29 _ _ Shared03.fact67 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.ArensSpace)))
private theorem fact1012 : ¬(T1Space (sp52)) :=
  have _h2165 : Nonempty TopologyByExample.ArensSpace := condition94
  propLogic30 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.ArensSpace)))
private theorem fact1013 : ¬(TopologyByExample.KCSpace (sp52)) :=
  have _h2168 : Nonempty TopologyByExample.ArensSpace := condition94
  propLogic30 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.ArensSpace)))
private theorem fact1014 : ¬(T2Space (sp52)) :=
  have _h2171 : Nonempty TopologyByExample.ArensSpace := condition94
  propLogic30 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.ArensSpace)))
private theorem fact1015 : TopologyByExample.DSpace (sp52) :=
  propLogic29 _ _ Shared03.fact64 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.ArensSpace)))
private theorem fact1016 : TopologyByExample.WellFilteredSpace (sp52) :=
  propLogic29 _ _ Shared03.fact69 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.ArensSpace)))
private theorem fact1017 : TopologyByExample.SoberSpace (sp52) :=
  propLogic29 _ _ Shared03.fact61 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.ArensSpace)))
private theorem fact1018 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic70 _ _ Shared03.fact42 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.ArensSpace)))
private theorem fact1019 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic71 _ _ _ Shared03.fact68 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.ArensSpace)))
private theorem fact1020 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic28 _ _ Shared03.fact46 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.ArensSpace)))
private theorem fact1021 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic28 _ _ Shared03.fact45 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.ArensSpace)))
private theorem fact1022 : ¬(TopologyByExample.CoreCompactSpace (sp52)) :=
  propLogic28 _ _ Shared03.fact62 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.ArensSpace)))
private theorem fact1023 : ¬(CompactSpace (sp52)) :=
  propLogic28 _ _ Shared03.fact58 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.ArensSpace)))
private theorem fact1024 : ¬(LocallyCompactSpace (sp52)) :=
  propLogic28 _ _ Shared03.fact59 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.ArensSpace)))
private theorem fact1025 : ¬(PrespectralSpace (sp52)) :=
  propLogic28 _ _ Shared03.fact60 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.ArensSpace)))
private theorem fact1026 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic29 _ _ Shared03.fact54 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.ArensSpace)))
private theorem fact1027 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic28 _ _ Shared03.fact66 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.ArensSpace)))
private theorem fact1028 : ¬(ZeroDimensionalSpace (sp52)) :=
  have _h2200 : Nonempty TopologyByExample.ArensSpace := condition94
  propLogic30 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.ArensSpace)))
private theorem fact1029 : ¬(Finite (sp52)) :=
  propLogic28 _ _ Shared03.fact65 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.ArensSpace)))
private theorem fact1030 : Countable (sp52) :=
  propLogic29 _ _ Shared03.fact43 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.ArensSpace)))
private theorem fact1031 : ¬(FirstCountableTopology (sp52)) :=
  propLogic28 _ _ Shared03.fact41 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.ArensSpace)))
private theorem fact1032 : ¬(SecondCountableTopology (sp52)) :=
  propLogic28 _ _ Shared03.fact44 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.ArensSpace)))
private theorem fact1033 : BaireSpace (sp52) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.ArensSpace)))
private theorem fact1034 : T0Space (sp52) :=
  propLogic29 _ _ Shared03.fact50 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.ArensSpace)))
private theorem fact1035 : CompactSpace (sp53) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.ArensSpace)))
private theorem fact1036 : BaireSpace (sp53) :=
  propLogic29 _ _ Shared03.fact48 («conditional_rule.open-extension-baire» (X := (TopologyByExample.ArensSpace)))
private theorem fact1037 : PrespectralSpace (TopologyByExample.ClosedExtension (sp8)) :=
  propLogic29 _ _ fact425 («conditional_rule.closed-extension-compact-open-basis» (X := (sp8)))
private theorem fact1038 : TopologyByExample.TDSpace (sp13) :=
  propLogic29 _ _ fact429 («conditional_rule.closed-extension-t-d» (X := (sp23)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1039 : Nonempty (sp23) := by
  have h2224 : Nonempty TopologyByExample.KhalimskyLine := condition485
  let : Nonempty TopologyByExample.KhalimskyLine := h2224
  have h2223 : Nonempty (sp23) := inferInstance
  exact h2223
private theorem fact1040 : ¬(T1Space (sp13)) :=
  have _h2225 : Nonempty (sp23) := condition1039
  propLogic30 _ («conditional_rule.closed-extension-not-t1» (X := (sp23)))
private theorem fact1041 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have _h2228 : Nonempty (sp23) := condition1039
  propLogic30 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp23)))
private theorem fact1042 : ¬(T2Space (sp13)) :=
  have _h2231 : Nonempty (sp23) := condition1039
  propLogic30 _ («conditional_rule.closed-extension-not-t2» (X := (sp23)))
private theorem fact1043 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic28 _ _ Shared03.fact1004 («conditional_rule.closed-extension-d-space» (X := (sp23)))
private theorem fact1044 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic28 _ _ Shared03.fact1032 («conditional_rule.closed-extension-well-filtered» (X := (sp23)))
private theorem fact1045 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic28 _ _ Shared03.fact1023 («conditional_rule.closed-extension-sober» (X := (sp23)))
private theorem fact1046 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic70 _ _ fact433 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp23)))
private theorem fact1047 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic71 _ _ _ Shared03.fact1017 («conditional_rule.closed-extension-scott» (X := (sp23)))
private theorem fact1048 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic28 _ _ Shared03.fact978 («conditional_rule.closed-extension-b-space» (X := (sp23)))
private theorem fact1049 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic28 _ _ Shared03.fact981 («conditional_rule.closed-extension-c-space» (X := (sp23)))
private theorem fact1050 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic29 _ _ Shared03.fact997 («conditional_rule.closed-extension-core-compact» (X := (sp23)))
private theorem fact1051 : ¬(CompactSpace (sp13)) :=
  propLogic28 _ _ Shared03.fact991 («conditional_rule.closed-extension-compact» (X := (sp23)))
private theorem fact1052 : LocallyCompactSpace (sp13) :=
  propLogic29 _ _ Shared03.fact1011 («conditional_rule.closed-extension-locally-compact» (X := (sp23)))
private theorem fact1053 : PrespectralSpace (sp13) :=
  propLogic29 _ _ fact424 («conditional_rule.closed-extension-compact-open-basis» (X := (sp23)))
private theorem fact1054 : TopologyByExample.CoherentSpace (sp13) :=
  propLogic29 _ _ Shared03.fact986 («conditional_rule.closed-extension-coherent» (X := (sp23)))
private theorem fact1055 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic28 _ _ Shared03.fact1014 («conditional_rule.closed-extension-noetherian» (X := (sp23)))
private theorem fact1056 : ¬(ZeroDimensionalSpace (sp13)) :=
  have _h2260 : Nonempty (sp23) := condition1039
  propLogic30 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp23)))
private theorem fact1057 : ¬(Finite (sp13)) :=
  propLogic28 _ _ fact435 («conditional_rule.closed-extension-finite» (X := (sp23)))
private theorem fact1058 : Countable (sp13) :=
  propLogic29 _ _ Shared03.fact1001 («conditional_rule.closed-extension-countable» (X := (sp23)))
private theorem fact1059 : ¬(FirstCountableTopology (sp13)) :=
  propLogic28 _ _ Shared03.fact1008 («conditional_rule.closed-extension-first-countable» (X := (sp23)))
private theorem fact1060 : ¬(SecondCountableTopology (sp13)) :=
  propLogic28 _ _ Shared03.fact1020 («conditional_rule.closed-extension-second-countable» (X := (sp23)))
private theorem fact1061 : BaireSpace (sp13) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp23)))
private theorem fact1062 : T0Space (sp13) :=
  propLogic29 _ _ Shared03.fact1029 («conditional_rule.closed-extension-t0» (X := (sp23)))
private theorem fact1063 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic28 _ _ fact436 («conditional_rule.closed-extension-t-d» (X := (sp19)))
private theorem fact1064 : ¬(T1Space (sp9)) :=
  have _h2277 : Nonempty (sp19) := condition486
  propLogic30 _ («conditional_rule.closed-extension-not-t1» (X := (sp19)))
private theorem fact1065 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have _h2280 : Nonempty (sp19) := condition486
  propLogic30 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp19)))
private theorem fact1066 : ¬(T2Space (sp9)) :=
  have _h2283 : Nonempty (sp19) := condition486
  propLogic30 _ («conditional_rule.closed-extension-not-t2» (X := (sp19)))
private theorem fact1067 : TopologyByExample.DSpace (sp9) :=
  propLogic29 _ _ fact440 («conditional_rule.closed-extension-d-space» (X := (sp19)))
private theorem fact1068 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic28 _ _ fact441 («conditional_rule.closed-extension-well-filtered» (X := (sp19)))
private theorem fact1069 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic28 _ _ fact442 («conditional_rule.closed-extension-sober» (X := (sp19)))
private theorem fact1070 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic70 _ _ fact443 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp19)))
private theorem fact1071 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic71 _ _ _ fact444 («conditional_rule.closed-extension-scott» (X := (sp19)))
private theorem fact1072 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic28 _ _ fact445 («conditional_rule.closed-extension-b-space» (X := (sp19)))
private theorem fact1073 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic28 _ _ fact446 («conditional_rule.closed-extension-c-space» (X := (sp19)))
private theorem fact1074 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic29 _ _ fact447 («conditional_rule.closed-extension-core-compact» (X := (sp19)))
private theorem fact1075 : ¬(CompactSpace (sp9)) :=
  propLogic28 _ _ fact448 («conditional_rule.closed-extension-compact» (X := (sp19)))
private theorem fact1076 : LocallyCompactSpace (sp9) :=
  propLogic29 _ _ fact449 («conditional_rule.closed-extension-locally-compact» (X := (sp19)))
private theorem fact1077 : PrespectralSpace (sp9) :=
  propLogic29 _ _ fact450 («conditional_rule.closed-extension-compact-open-basis» (X := (sp19)))
private theorem fact1078 : TopologyByExample.CoherentSpace (sp9) :=
  propLogic29 _ _ fact451 («conditional_rule.closed-extension-coherent» (X := (sp19)))
private theorem fact1079 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic28 _ _ fact452 («conditional_rule.closed-extension-noetherian» (X := (sp19)))
private theorem fact1080 : ¬(ZeroDimensionalSpace (sp9)) :=
  have _h2312 : Nonempty (sp19) := condition486
  propLogic30 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp19)))
private theorem fact1081 : ¬(Finite (sp9)) :=
  propLogic28 _ _ fact454 («conditional_rule.closed-extension-finite» (X := (sp19)))
private theorem fact1082 : Countable (sp9) :=
  propLogic29 _ _ fact455 («conditional_rule.closed-extension-countable» (X := (sp19)))
private theorem fact1083 : ¬(FirstCountableTopology (sp9)) :=
  propLogic28 _ _ fact456 («conditional_rule.closed-extension-first-countable» (X := (sp19)))
private theorem fact1084 : ¬(SecondCountableTopology (sp9)) :=
  propLogic28 _ _ fact457 («conditional_rule.closed-extension-second-countable» (X := (sp19)))
private theorem fact1085 : BaireSpace (sp9) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp19)))
private theorem fact1086 : T0Space (sp9) :=
  propLogic29 _ _ fact459 («conditional_rule.closed-extension-t0» (X := (sp19)))
private theorem fact1087 : TopologyByExample.TDSpace (sp27) :=
  propLogic29 _ _ fact460 («conditional_rule.closed-extension-t-d» (X := (sp38)))
private theorem fact1088 : ¬(T1Space (sp27)) :=
  have _h2329 : Nonempty (sp38) := condition511
  propLogic30 _ («conditional_rule.closed-extension-not-t1» (X := (sp38)))
private theorem fact1089 : ¬(TopologyByExample.KCSpace (sp27)) :=
  have _h2332 : Nonempty (sp38) := condition511
  propLogic30 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp38)))
private theorem fact1090 : ¬(T2Space (sp27)) :=
  have _h2335 : Nonempty (sp38) := condition511
  propLogic30 _ («conditional_rule.closed-extension-not-t2» (X := (sp38)))
private theorem fact1091 : TopologyByExample.DSpace (sp27) :=
  propLogic29 _ _ fact464 («conditional_rule.closed-extension-d-space» (X := (sp38)))
private theorem fact1092 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic28 _ _ fact465 («conditional_rule.closed-extension-well-filtered» (X := (sp38)))
private theorem fact1093 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic28 _ _ fact466 («conditional_rule.closed-extension-sober» (X := (sp38)))
private theorem fact1094 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic70 _ _ fact467 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp38)))
private theorem fact1095 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic71 _ _ _ fact468 («conditional_rule.closed-extension-scott» (X := (sp38)))
private theorem fact1096 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic28 _ _ fact469 («conditional_rule.closed-extension-b-space» (X := (sp38)))
private theorem fact1097 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic28 _ _ fact470 («conditional_rule.closed-extension-c-space» (X := (sp38)))
private theorem fact1098 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic29 _ _ fact471 («conditional_rule.closed-extension-core-compact» (X := (sp38)))
private theorem fact1099 : ¬(CompactSpace (sp27)) :=
  propLogic28 _ _ fact472 («conditional_rule.closed-extension-compact» (X := (sp38)))
private theorem fact1100 : LocallyCompactSpace (sp27) :=
  propLogic29 _ _ fact473 («conditional_rule.closed-extension-locally-compact» (X := (sp38)))
private theorem fact1101 : PrespectralSpace (sp27) :=
  propLogic29 _ _ fact474 («conditional_rule.closed-extension-compact-open-basis» (X := (sp38)))
private theorem fact1102 : TopologyByExample.CoherentSpace (sp27) :=
  propLogic29 _ _ fact475 («conditional_rule.closed-extension-coherent» (X := (sp38)))
private theorem fact1103 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic28 _ _ fact476 («conditional_rule.closed-extension-noetherian» (X := (sp38)))
private theorem fact1104 : ¬(ZeroDimensionalSpace (sp27)) :=
  have _h2364 : Nonempty (sp38) := condition511
  propLogic30 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp38)))
private theorem fact1105 : ¬(Finite (sp27)) :=
  propLogic28 _ _ fact478 («conditional_rule.closed-extension-finite» (X := (sp38)))
private theorem fact1106 : Countable (sp27) :=
  propLogic29 _ _ fact479 («conditional_rule.closed-extension-countable» (X := (sp38)))
private theorem fact1107 : ¬(FirstCountableTopology (sp27)) :=
  propLogic28 _ _ fact480 («conditional_rule.closed-extension-first-countable» (X := (sp38)))
private theorem fact1108 : ¬(SecondCountableTopology (sp27)) :=
  propLogic28 _ _ fact481 («conditional_rule.closed-extension-second-countable» (X := (sp38)))
private theorem fact1109 : BaireSpace (sp27) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp38)))
private theorem fact1110 : T0Space (sp27) :=
  propLogic29 _ _ fact483 («conditional_rule.closed-extension-t0» (X := (sp38)))
private theorem fact1111 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic31 _ _ fact484 («conditional_rule.closed-extension-t-d» (X := (sp12)))
private theorem fact1112 : ¬(T1Space (sp4)) :=
  propLogic5 _ _ fact1111 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp4)))
private theorem fact1113 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic31 _ _ fact491 («conditional_rule.closed-extension-well-filtered» (X := (sp12)))
private theorem fact1114 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic0 _ _ fact1113 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp4)))
private theorem fact1115 : TopologyByExample.PathPreconnectedSpace (sp4) :=
  propLogic33 _ («conditional_rule.closed-extension-path-connected» (X := (sp12)))
private theorem fact1116 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp12)) :=
  have _h2391 : Nonempty (sp19) := condition486
  propLogic30 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp19)))
private theorem fact1117 : ¬(TopologyByExample.ArcConnectedSpace (sp4)) :=
  propLogic43 _ _ fact1116 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp12)))
private theorem fact1118 : ¬(T2Space (sp4)) :=
  propLogic19 _ _ _ fact1115 fact1117 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp4)))
private theorem fact1119 : TopologyByExample.DSpace (sp4) :=
  propLogic32 _ _ fact490 («conditional_rule.closed-extension-d-space» (X := (sp12)))
private theorem fact1120 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic31 _ _ fact492 («conditional_rule.closed-extension-sober» (X := (sp12)))
private theorem fact1121 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic43 _ _ fact493 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp12)))
private theorem fact1122 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic98 _ _ _ fact494 («conditional_rule.closed-extension-scott» (X := (sp12)))
private theorem fact1123 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic31 _ _ fact495 («conditional_rule.closed-extension-b-space» (X := (sp12)))
private theorem fact1124 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic31 _ _ fact496 («conditional_rule.closed-extension-c-space» (X := (sp12)))
private theorem fact1125 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic32 _ _ fact497 («conditional_rule.closed-extension-core-compact» (X := (sp12)))
private theorem fact1126 : CompactSpace (sp4) :=
  propLogic32 _ _ fact498 («conditional_rule.closed-extension-compact» (X := (sp12)))
private theorem fact1127 : LocallyCompactSpace (sp4) :=
  propLogic32 _ _ fact499 («conditional_rule.closed-extension-locally-compact» (X := (sp12)))
private theorem fact1128 : PrespectralSpace (sp4) :=
  propLogic32 _ _ fact500 («conditional_rule.closed-extension-compact-open-basis» (X := (sp12)))
private theorem fact1129 : TopologyByExample.CoherentSpace (sp4) :=
  propLogic32 _ _ fact501 («conditional_rule.closed-extension-coherent» (X := (sp12)))
private theorem fact1130 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic31 _ _ fact502 («conditional_rule.closed-extension-noetherian» (X := (sp12)))
private theorem fact1131 : LocallyPathConnectedSpace (sp4) :=
  propLogic33 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp12)))
private theorem fact1132 : LocallyConnectedSpace (sp4) :=
  propLogic4 _ _ fact1131 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp4)))
private theorem fact1133 : CountablyCompactSpace (sp12) :=
  propLogic33 _ («conditional_rule.open-extension-countably-compact» (X := (sp19)))
private theorem fact1134 : CountablyCompactSpace (sp4) :=
  propLogic32 _ _ fact1133 («conditional_rule.closed-extension-countably-compact» (X := (sp12)))
private theorem fact1135 : ¬(FirstCountableTopology (sp4)) :=
  propLogic31 _ _ fact506 («conditional_rule.closed-extension-first-countable» (X := (sp12)))
private theorem fact1136 : ¬(PerfectlyNormalSpace (sp4)) :=
  propLogic17 _ _ _ fact1134 fact1135 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp4)))
private theorem fact1137 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic17 _ _ _ fact1132 fact1136 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp4)))
private theorem fact1138 : ¬(Finite (sp4)) :=
  propLogic31 _ _ fact504 («conditional_rule.closed-extension-finite» (X := (sp12)))
private theorem fact1139 : Countable (sp4) :=
  propLogic32 _ _ fact505 («conditional_rule.closed-extension-countable» (X := (sp12)))
private theorem fact1140 : ¬(SecondCountableTopology (sp4)) :=
  propLogic31 _ _ fact507 («conditional_rule.closed-extension-second-countable» (X := (sp12)))
private theorem fact1141 : BaireSpace (sp4) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp12)))
private theorem fact1142 : T0Space (sp4) :=
  propLogic32 _ _ fact509 («conditional_rule.closed-extension-t0» (X := (sp12)))
private theorem fact1143 : TopologyByExample.TDSpace (sp16) :=
  propLogic32 _ _ fact510 («conditional_rule.closed-extension-t-d» (X := (sp29)))
private theorem fact1144 : Countable (sp16) :=
  propLogic32 _ _ fact530 («conditional_rule.closed-extension-countable» (X := (sp29)))
private theorem fact1145 : TopologyByExample.UltraconnectedSpace (sp29) :=
  propLogic33 _ («conditional_rule.open-extension-ultraconnected» (X := (sp38)))
private theorem fact1146 : TopologyByExample.UltraconnectedSpace (sp16) :=
  propLogic32 _ _ fact1145 («conditional_rule.closed-extension-ultraconnected» (X := (sp29)))
private theorem fact1147 : NormalSpace (sp16) :=
  propLogic4 _ _ fact1146 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (sp16)))
private theorem fact1148 : CountablyCompactSpace (sp29) :=
  propLogic33 _ («conditional_rule.open-extension-countably-compact» (X := (sp38)))
private theorem fact1149 : CountablyCompactSpace (sp16) :=
  propLogic32 _ _ fact1148 («conditional_rule.closed-extension-countably-compact» (X := (sp29)))
private theorem fact1150 : ¬(FirstCountableTopology (sp16)) :=
  propLogic31 _ _ fact531 («conditional_rule.closed-extension-first-countable» (X := (sp29)))
private theorem fact1151 : ¬(PerfectlyNormalSpace (sp16)) :=
  propLogic17 _ _ _ fact1149 fact1150 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp16)))
private theorem fact1152 : ¬(T1Space (sp16)) :=
  propLogic34 _ _ _ _ fact1144 fact1147 fact1151 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (sp16)))
private theorem fact1153 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic31 _ _ fact516 («conditional_rule.closed-extension-well-filtered» (X := (sp29)))
private theorem fact1154 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic0 _ _ fact1153 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp16)))
private theorem fact1155 : TopologyByExample.PathPreconnectedSpace (sp16) :=
  propLogic33 _ («conditional_rule.closed-extension-path-connected» (X := (sp29)))
private theorem fact1156 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp29)) :=
  have _h2472 : Nonempty (sp38) := condition511
  propLogic30 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp38)))
private theorem fact1157 : ¬(TopologyByExample.ArcConnectedSpace (sp16)) :=
  propLogic43 _ _ fact1156 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp29)))
private theorem fact1158 : ¬(T2Space (sp16)) :=
  propLogic19 _ _ _ fact1155 fact1157 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp16)))
private theorem fact1159 : TopologyByExample.DSpace (sp16) :=
  propLogic32 _ _ fact515 («conditional_rule.closed-extension-d-space» (X := (sp29)))
private theorem fact1160 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic31 _ _ fact517 («conditional_rule.closed-extension-sober» (X := (sp29)))
private theorem fact1161 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic43 _ _ fact518 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp29)))
private theorem fact1162 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic98 _ _ _ fact519 («conditional_rule.closed-extension-scott» (X := (sp29)))
private theorem fact1163 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic31 _ _ fact520 («conditional_rule.closed-extension-b-space» (X := (sp29)))
private theorem fact1164 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic31 _ _ fact521 («conditional_rule.closed-extension-c-space» (X := (sp29)))
private theorem fact1165 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic32 _ _ fact522 («conditional_rule.closed-extension-core-compact» (X := (sp29)))
private theorem fact1166 : CompactSpace (sp16) :=
  propLogic32 _ _ fact523 («conditional_rule.closed-extension-compact» (X := (sp29)))
private theorem fact1167 : LocallyCompactSpace (sp16) :=
  propLogic32 _ _ fact524 («conditional_rule.closed-extension-locally-compact» (X := (sp29)))
private theorem fact1168 : PrespectralSpace (sp16) :=
  propLogic32 _ _ fact525 («conditional_rule.closed-extension-compact-open-basis» (X := (sp29)))
private theorem fact1169 : TopologyByExample.CoherentSpace (sp16) :=
  propLogic32 _ _ fact526 («conditional_rule.closed-extension-coherent» (X := (sp29)))
private theorem fact1170 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic31 _ _ fact527 («conditional_rule.closed-extension-noetherian» (X := (sp29)))
private theorem fact1171 : LocallyPathConnectedSpace (sp16) :=
  propLogic33 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp29)))
private theorem fact1172 : LocallyConnectedSpace (sp16) :=
  propLogic4 _ _ fact1171 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp16)))
private theorem fact1173 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic17 _ _ _ fact1172 fact1151 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp16)))
private theorem fact1174 : ¬(Finite (sp16)) :=
  propLogic31 _ _ fact529 («conditional_rule.closed-extension-finite» (X := (sp29)))
private theorem fact1175 : ¬(SecondCountableTopology (sp16)) :=
  propLogic31 _ _ fact532 («conditional_rule.closed-extension-second-countable» (X := (sp29)))
private theorem fact1176 : BaireSpace (sp16) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp29)))
private theorem fact1177 : T0Space (sp16) :=
  propLogic32 _ _ fact534 («conditional_rule.closed-extension-t0» (X := (sp29)))
private theorem fact1178 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic28 _ _ fact535 («conditional_rule.closed-extension-t-d» (X := (sp20)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1179 : Nonempty (sp20) := by
  have h2518 : Nonempty TopologyByExample.NatTopScottSpace := condition217
  let : Nonempty TopologyByExample.NatTopScottSpace := h2518
  have h2517 : Nonempty (sp20) := inferInstance
  exact h2517
private theorem fact1180 : ¬(T1Space (sp10)) :=
  have _h2519 : Nonempty (sp20) := condition1179
  propLogic30 _ («conditional_rule.closed-extension-not-t1» (X := (sp20)))
private theorem fact1181 : ¬(TopologyByExample.KCSpace (sp10)) :=
  have _h2522 : Nonempty (sp20) := condition1179
  propLogic30 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp20)))
private theorem fact1182 : ¬(T2Space (sp10)) :=
  have _h2525 : Nonempty (sp20) := condition1179
  propLogic30 _ («conditional_rule.closed-extension-not-t2» (X := (sp20)))
private theorem fact1183 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic28 _ _ fact539 («conditional_rule.closed-extension-d-space» (X := (sp20)))
private theorem fact1184 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic28 _ _ fact540 («conditional_rule.closed-extension-well-filtered» (X := (sp20)))
private theorem fact1185 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic28 _ _ fact541 («conditional_rule.closed-extension-sober» (X := (sp20)))
private theorem fact1186 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic70 _ _ fact542 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp20)))
private theorem fact1187 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic71 _ _ _ fact543 («conditional_rule.closed-extension-scott» (X := (sp20)))
private theorem fact1188 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic28 _ _ fact544 («conditional_rule.closed-extension-b-space» (X := (sp20)))
private theorem fact1189 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic28 _ _ fact545 («conditional_rule.closed-extension-c-space» (X := (sp20)))
private theorem fact1190 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic29 _ _ fact546 («conditional_rule.closed-extension-core-compact» (X := (sp20)))
private theorem fact1191 : CompactSpace (sp10) :=
  propLogic29 _ _ fact547 («conditional_rule.closed-extension-compact» (X := (sp20)))
private theorem fact1192 : LocallyCompactSpace (sp10) :=
  propLogic29 _ _ fact548 («conditional_rule.closed-extension-locally-compact» (X := (sp20)))
private theorem fact1193 : PrespectralSpace (sp10) :=
  propLogic29 _ _ fact549 («conditional_rule.closed-extension-compact-open-basis» (X := (sp20)))
private theorem fact1194 : TopologyByExample.CoherentSpace (sp10) :=
  propLogic29 _ _ fact550 («conditional_rule.closed-extension-coherent» (X := (sp20)))
private theorem fact1195 : TopologicalSpace.NoetherianSpace (sp10) :=
  propLogic29 _ _ fact551 («conditional_rule.closed-extension-noetherian» (X := (sp20)))
private theorem fact1196 : ¬(ZeroDimensionalSpace (sp10)) :=
  have _h2554 : Nonempty (sp20) := condition1179
  propLogic30 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp20)))
private theorem fact1197 : ¬(Finite (sp10)) :=
  propLogic28 _ _ fact553 («conditional_rule.closed-extension-finite» (X := (sp20)))
private theorem fact1198 : Countable (sp10) :=
  propLogic29 _ _ fact554 («conditional_rule.closed-extension-countable» (X := (sp20)))
private theorem fact1199 : ¬(FirstCountableTopology (sp10)) :=
  propLogic28 _ _ fact555 («conditional_rule.closed-extension-first-countable» (X := (sp20)))
private theorem fact1200 : ¬(SecondCountableTopology (sp10)) :=
  propLogic28 _ _ fact556 («conditional_rule.closed-extension-second-countable» (X := (sp20)))
private theorem fact1201 : BaireSpace (sp10) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp20)))
private theorem fact1202 : T0Space (sp10) :=
  propLogic29 _ _ fact558 («conditional_rule.closed-extension-t0» (X := (sp20)))
private theorem fact1203 : TopologyByExample.TDSpace (sp26) :=
  propLogic29 _ _ Shared00.fact441 («conditional_rule.closed-extension-t-d» (X := (sp37)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1204 : Nonempty TopologyByExample.NatUpperSpace := by
  have h2573 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  exact h2573
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1205 : Nonempty (sp37) := by
  have h2572 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h2572
  have h2574 : Nonempty TopologyByExample.NatUpperSpace := condition1204
  let : Nonempty TopologyByExample.NatUpperSpace := h2574
  have h2571 : Nonempty (sp37) := inferInstance
  exact h2571
private theorem fact1206 : ¬(T1Space (sp26)) :=
  have _h2575 : Nonempty (sp37) := condition1205
  propLogic30 _ («conditional_rule.closed-extension-not-t1» (X := (sp37)))
private theorem fact1207 : ¬(TopologyByExample.KCSpace (sp26)) :=
  have _h2578 : Nonempty (sp37) := condition1205
  propLogic30 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp37)))
private theorem fact1208 : ¬(T2Space (sp26)) :=
  have _h2581 : Nonempty (sp37) := condition1205
  propLogic30 _ («conditional_rule.closed-extension-not-t2» (X := (sp37)))
private theorem fact1209 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic28 _ _ Shared03.fact1003 («conditional_rule.closed-extension-d-space» (X := (sp37)))
private theorem fact1210 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic28 _ _ Shared03.fact1031 («conditional_rule.closed-extension-well-filtered» (X := (sp37)))
private theorem fact1211 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic28 _ _ Shared03.fact1022 («conditional_rule.closed-extension-sober» (X := (sp37)))
private theorem fact1212 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic70 _ _ Shared00.fact417 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp37)))
private theorem fact1213 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic71 _ _ _ Shared03.fact1016 («conditional_rule.closed-extension-scott» (X := (sp37)))
private theorem fact1214 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic28 _ _ Shared03.fact977 («conditional_rule.closed-extension-b-space» (X := (sp37)))
private theorem fact1215 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic28 _ _ Shared03.fact980 («conditional_rule.closed-extension-c-space» (X := (sp37)))
private theorem fact1216 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic29 _ _ Shared03.fact996 («conditional_rule.closed-extension-core-compact» (X := (sp37)))
private theorem fact1217 : CompactSpace (sp26) :=
  propLogic29 _ _ fact286 («conditional_rule.closed-extension-compact» (X := (sp37)))
private theorem fact1218 : LocallyCompactSpace (sp26) :=
  propLogic29 _ _ Shared03.fact1010 («conditional_rule.closed-extension-locally-compact» (X := (sp37)))
private theorem fact1219 : PrespectralSpace (sp26) :=
  propLogic29 _ _ fact203 («conditional_rule.closed-extension-compact-open-basis» (X := (sp37)))
private theorem fact1220 : TopologyByExample.CoherentSpace (sp26) :=
  propLogic29 _ _ Shared03.fact985 («conditional_rule.closed-extension-coherent» (X := (sp37)))
private theorem fact1221 : TopologicalSpace.NoetherianSpace (sp26) :=
  propLogic29 _ _ Shared03.fact984 («conditional_rule.closed-extension-noetherian» (X := (sp37)))
private theorem fact1222 : ¬(ZeroDimensionalSpace (sp26)) :=
  have _h2610 : Nonempty (sp37) := condition1205
  propLogic30 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp37)))
private theorem fact1223 : ¬(Finite (sp26)) :=
  propLogic28 _ _ Shared00.fact432 («conditional_rule.closed-extension-finite» (X := (sp37)))
private theorem fact1224 : Countable (sp26) :=
  propLogic29 _ _ Shared03.fact1000 («conditional_rule.closed-extension-countable» (X := (sp37)))
private theorem fact1225 : ¬(FirstCountableTopology (sp26)) :=
  propLogic28 _ _ Shared03.fact1007 («conditional_rule.closed-extension-first-countable» (X := (sp37)))
private theorem fact1226 : ¬(SecondCountableTopology (sp26)) :=
  propLogic28 _ _ Shared03.fact1019 («conditional_rule.closed-extension-second-countable» (X := (sp37)))
private theorem fact1227 : BaireSpace (sp26) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp37)))
private theorem fact1228 : T0Space (sp26) :=
  propLogic29 _ _ Shared03.fact1028 («conditional_rule.closed-extension-t0» (X := (sp37)))
private theorem fact1229 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic28 _ _ Shared01.fact571 («conditional_rule.closed-extension-t-d» (X := (sp36)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1230 : Nonempty (sp36) := by
  have h2628 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h2628
  have h2629 : Nonempty TopologyByExample.NatTopScottSpace := condition217
  let : Nonempty TopologyByExample.NatTopScottSpace := h2629
  have h2627 : Nonempty (sp36) := inferInstance
  exact h2627
private theorem fact1231 : ¬(T1Space (sp22)) :=
  have _h2630 : Nonempty (sp36) := condition1230
  propLogic30 _ («conditional_rule.closed-extension-not-t1» (X := (sp36)))
private theorem fact1232 : ¬(TopologyByExample.KCSpace (sp22)) :=
  have _h2633 : Nonempty (sp36) := condition1230
  propLogic30 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp36)))
private theorem fact1233 : ¬(T2Space (sp22)) :=
  have _h2636 : Nonempty (sp36) := condition1230
  propLogic30 _ («conditional_rule.closed-extension-not-t2» (X := (sp36)))
private theorem fact1234 : TopologyByExample.DSpace (sp22) :=
  propLogic29 _ _ fact224 («conditional_rule.closed-extension-d-space» (X := (sp36)))
private theorem fact1235 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic28 _ _ fact226 («conditional_rule.closed-extension-well-filtered» (X := (sp36)))
private theorem fact1236 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic28 _ _ fact228 («conditional_rule.closed-extension-sober» (X := (sp36)))
private theorem fact1237 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic70 _ _ Shared01.fact556 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp36)))
private theorem fact1238 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic71 _ _ _ fact231 («conditional_rule.closed-extension-scott» (X := (sp36)))
private theorem fact1239 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic28 _ _ Shared01.fact557 («conditional_rule.closed-extension-b-space» (X := (sp36)))
private theorem fact1240 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic28 _ _ Shared01.fact560 («conditional_rule.closed-extension-c-space» (X := (sp36)))
private theorem fact1241 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic29 _ _ Shared01.fact566 («conditional_rule.closed-extension-core-compact» (X := (sp36)))
private theorem fact1242 : CompactSpace (sp22) :=
  propLogic29 _ _ Shared01.fact564 («conditional_rule.closed-extension-compact» (X := (sp36)))
private theorem fact1243 : LocallyCompactSpace (sp22) :=
  propLogic29 _ _ Shared01.fact569 («conditional_rule.closed-extension-locally-compact» (X := (sp36)))
private theorem fact1244 : PrespectralSpace (sp22) :=
  propLogic29 _ _ Shared01.fact565 («conditional_rule.closed-extension-compact-open-basis» (X := (sp36)))
private theorem fact1245 : TopologyByExample.CoherentSpace (sp22) :=
  propLogic29 _ _ Shared01.fact562 («conditional_rule.closed-extension-coherent» (X := (sp36)))
private theorem fact1246 : TopologicalSpace.NoetherianSpace (sp22) :=
  propLogic29 _ _ Shared01.fact561 («conditional_rule.closed-extension-noetherian» (X := (sp36)))
private theorem fact1247 : ¬(ZeroDimensionalSpace (sp22)) :=
  have _h2665 : Nonempty (sp36) := condition1230
  propLogic30 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp36)))
private theorem fact1248 : ¬(Finite (sp22)) :=
  propLogic28 _ _ fact243 («conditional_rule.closed-extension-finite» (X := (sp36)))
private theorem fact1249 : Countable (sp22) :=
  propLogic29 _ _ Shared01.fact567 («conditional_rule.closed-extension-countable» (X := (sp36)))
private theorem fact1250 : ¬(FirstCountableTopology (sp22)) :=
  propLogic28 _ _ Shared01.fact568 («conditional_rule.closed-extension-first-countable» (X := (sp36)))
private theorem fact1251 : ¬(SecondCountableTopology (sp22)) :=
  propLogic28 _ _ Shared01.fact570 («conditional_rule.closed-extension-second-countable» (X := (sp36)))
private theorem fact1252 : BaireSpace (sp22) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp36)))
private theorem fact1253 : T0Space (sp22) :=
  propLogic29 _ _ Shared01.fact572 («conditional_rule.closed-extension-t0» (X := (sp36)))
private theorem fact1254 : TopologyByExample.TDSpace (sp40) :=
  propLogic29 _ _ Shared03.fact21 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1255 : ¬(T1Space (sp40)) :=
  have _h2682 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1
  propLogic30 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1256 : ¬(TopologyByExample.KCSpace (sp40)) :=
  have _h2685 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1
  propLogic30 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1257 : ¬(T2Space (sp40)) :=
  have _h2688 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1
  propLogic30 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1258 : TopologyByExample.DSpace (sp40) :=
  propLogic29 _ _ Shared03.fact13 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1259 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic28 _ _ Shared03.fact15 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1260 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic28 _ _ Shared03.fact20 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1261 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic70 _ _ Shared03.fact1 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1262 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic71 _ _ _ Shared03.fact18 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1263 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic28 _ _ Shared03.fact3 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1264 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic28 _ _ Shared03.fact2 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1265 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic29 _ _ Shared03.fact10 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1266 : CompactSpace (sp40) :=
  propLogic29 _ _ Shared03.fact7 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1267 : LocallyCompactSpace (sp40) :=
  propLogic29 _ _ Shared03.fact9 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1268 : PrespectralSpace (sp40) :=
  propLogic29 _ _ Shared03.fact8 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1269 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic29 _ _ Shared03.fact6 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1270 : TopologicalSpace.NoetherianSpace (sp40) :=
  propLogic29 _ _ Shared03.fact5 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1271 : ¬(ZeroDimensionalSpace (sp40)) :=
  have _h2717 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1
  propLogic30 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1272 : ¬(Finite (sp40)) :=
  propLogic28 _ _ Shared03.fact14 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1273 : Countable (sp40) :=
  propLogic29 _ _ Shared03.fact11 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1274 : ¬(FirstCountableTopology (sp40)) :=
  propLogic28 _ _ Shared03.fact0 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1275 : ¬(SecondCountableTopology (sp40)) :=
  propLogic28 _ _ Shared03.fact19 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1276 : BaireSpace (sp40) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1277 : T0Space (sp40) :=
  propLogic29 _ _ Shared03.fact22 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1278 : T1Space (ℕ → ℕ) :=
  propLogic29 _ _ Shared03.fact647 («conditional_rule.countable-power-t1» (X := (ℕ)))
private theorem fact1279 : TopologyByExample.TDSpace (ℕ → ℕ) :=
  propLogic4 _ _ fact1278 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (ℕ → ℕ)))
private theorem fact1280 : TopologyByExample.TDSpace (sp55) :=
  propLogic14 _ _ _ fact1279 Shared03.fact280 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1281 : Nonempty (ℕ → ℕ) := by
  have h2738 : Nonempty (ℕ → ℕ) := inferInstance
  exact h2738
private theorem fact1282 : ¬(T1Space (sp55)) :=
  have _h2739 : Nonempty (ℕ → ℕ) := condition1281
  have _h2740 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition130
  propLogic56 _ _ _ Shared03.fact281 («conditional_rule.product-t1» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1283 : ¬(TopologyByExample.KCSpace (sp55)) :=
  have _h2743 : Nonempty (ℕ → ℕ) := condition1281
  have _h2744 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition130
  propLogic59 _ _ _ Shared03.fact275 («conditional_rule.product-kc-space-factors» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1284 : ¬(T2Space (sp55)) :=
  have _h2747 : Nonempty (ℕ → ℕ) := condition1281
  have _h2748 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition130
  propLogic56 _ _ _ Shared03.fact282 («conditional_rule.product-t2» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1285 : TopologyByExample.DSpace (ℕ → ℕ) :=
  propLogic4 _ _ fact1278 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℕ → ℕ)))
private theorem fact1286 : TopologyByExample.DSpace (sp55) :=
  propLogic14 _ _ _ fact1285 Shared03.fact272 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1287 : T2Space (ℕ → ℕ) :=
  propLogic29 _ _ Shared03.fact631 («conditional_rule.countable-power-t2» (X := (ℕ)))
private theorem fact1288 : TopologyByExample.SoberSpace (ℕ → ℕ) :=
  propLogic4 _ _ fact1287 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (ℕ → ℕ)))
private theorem fact1289 : TopologyByExample.SoberSpace (sp55) :=
  propLogic14 _ _ _ fact1288 Shared03.fact278 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1290 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic2 _ _ fact1289 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp55)))
private theorem fact1291 : ¬(Subsingleton ℕ) :=
  propLogic5 _ _ Shared03.fact635 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
private theorem fact1292 : ¬(PreconnectedSpace ℕ) :=
  propLogic7 _ _ _ Shared03.fact625 fact1291 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
private theorem fact1293 : ¬(TopologyByExample.PathPreconnectedSpace ℕ) :=
  propLogic5 _ _ fact1292 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℕ)))
private theorem fact1294 : ¬(LocallyPathConnectedSpace (ℕ → ℕ)) :=
  propLogic91 _ _ _ fact1293 («conditional_rule.countable-power-locally-path-connected» (X := (ℕ)))
private theorem fact1295 : ¬(AlexandrovDiscrete (ℕ → ℕ)) :=
  propLogic0 _ _ fact1294 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (ℕ → ℕ)))
private theorem fact1296 : ¬(AlexandrovDiscrete (sp55)) :=
  have _h2773 : Nonempty (ℕ → ℕ) := condition1281
  have _h2774 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition130
  propLogic55 _ _ _ fact1295 («conditional_rule.product-alexandrov» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1297 : ¬(TopologyByExample.ScottTopologySpace (ℕ → ℕ)) :=
  propLogic8 _ _ _ fact1279 fact1295 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (ℕ → ℕ)))
private theorem fact1298 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  have _h2779 : Nonempty (ℕ → ℕ) := condition1281
  have _h2780 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition130
  propLogic63 _ _ _ _ _ fact1297 («conditional_rule.product-scott-transfers» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1299 : ¬(WeaklyLocallyCompactSpace (ℕ → ℕ)) :=
  propLogic99 _ _ Shared03.fact636 («conditional_rule.countable-power-weakly-locally-compact» (X := (ℕ)))
private theorem fact1300 : ¬(LocallyCompactSpace (ℕ → ℕ)) :=
  propLogic0 _ _ fact1299 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℕ → ℕ)))
private theorem fact1301 : ¬(TopologyByExample.CSpace (ℕ → ℕ)) :=
  propLogic0 _ _ fact1300 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (ℕ → ℕ)))
private theorem fact1302 : ¬(TopologyByExample.BSpace (ℕ → ℕ)) :=
  propLogic0 _ _ fact1301 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (ℕ → ℕ)))
private theorem fact1303 : ¬(TopologyByExample.BSpace (sp55)) :=
  have _h2791 : Nonempty (ℕ → ℕ) := condition1281
  have _h2792 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition130
  propLogic55 _ _ _ fact1302 («conditional_rule.product-b-space» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1304 : ¬(TopologyByExample.CSpace (sp55)) :=
  have _h2795 : Nonempty (ℕ → ℕ) := condition1281
  have _h2796 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition130
  propLogic55 _ _ _ fact1301 («conditional_rule.product-c-space» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1305 : ¬(TopologyByExample.CoreCompactSpace (ℕ → ℕ)) :=
  propLogic15 _ _ _ fact1288 fact1300 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (ℕ → ℕ)))
private theorem fact1306 : ¬(TopologyByExample.CoreCompactSpace (sp55)) :=
  have _h2801 : Nonempty (ℕ → ℕ) := condition1281
  have _h2802 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition130
  propLogic55 _ _ _ fact1305 («conditional_rule.product-core-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1307 : ¬(CompactSpace (ℕ → ℕ)) :=
  propLogic28 _ _ Shared03.fact636 («conditional_rule.countable-power-compact» (X := (ℕ)))
private theorem fact1308 : ¬(CompactSpace (sp55)) :=
  have _h2807 : Nonempty (ℕ → ℕ) := condition1281
  have _h2808 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition130
  propLogic55 _ _ _ fact1307 («conditional_rule.product-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1309 : ¬(LocallyCompactSpace (sp55)) :=
  have _h2811 : Nonempty (ℕ → ℕ) := condition1281
  have _h2812 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition130
  propLogic100 _ _ _ fact1300 («conditional_rule.product-locally-compact-factors» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1310 : ¬(PrespectralSpace (ℕ → ℕ)) :=
  propLogic0 _ _ fact1300 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (ℕ → ℕ)))
private theorem fact1311 : ¬(PrespectralSpace (sp55)) :=
  have _h2817 : Nonempty (ℕ → ℕ) := condition1281
  have _h2818 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition130
  propLogic55 _ _ _ fact1310 («conditional_rule.product-compact-open-basis» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1312 : ¬(TopologyByExample.CoherentSpace (sp55)) :=
  have _h2821 : Nonempty (ℕ → ℕ) := condition1281
  have _h2822 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition130
  propLogic54 _ _ _ _ _ Shared03.fact266 («conditional_rule.product-coherent-transfers» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1313 : ¬(TopologicalSpace.NoetherianSpace (ℕ → ℕ)) :=
  propLogic5 _ _ fact1307 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (ℕ → ℕ)))
private theorem fact1314 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  have _h2827 : Nonempty (ℕ → ℕ) := condition1281
  have _h2828 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition130
  propLogic55 _ _ _ fact1313 («conditional_rule.product-noetherian» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1315 : ¬(ZeroDimensionalSpace (sp55)) :=
  have _h2831 : Nonempty (ℕ → ℕ) := condition1281
  have _h2832 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition130
  propLogic56 _ _ _ Shared03.fact285 («conditional_rule.product-zero-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1316 : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → ℕ)) := TopologyByExample.HomeoGroups.baire_not_compactOpenHomeoGroup
private theorem fact1317 : ¬(Finite (ℕ → ℕ)) :=
  propLogic5 _ _ fact1316 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (ℕ → ℕ)))
private theorem fact1318 : ¬(Finite (sp55)) :=
  have _h2837 : Nonempty (ℕ → ℕ) := condition1281
  have _h2838 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition130
  propLogic55 _ _ _ fact1317 («conditional_rule.product-finite» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1319 : ¬(SigmaCompactSpace (ℕ → ℕ)) :=
  propLogic99 _ _ Shared03.fact636 («conditional_rule.countable-power-sigma-compact» (X := (ℕ)))
private theorem fact1320 : ¬(Countable (ℕ → ℕ)) :=
  propLogic0 _ _ fact1319 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ → ℕ)))
private theorem fact1321 : ¬(Countable (sp55)) :=
  have _h2845 : Nonempty (ℕ → ℕ) := condition1281
  have _h2846 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition130
  propLogic55 _ _ _ fact1320 («conditional_rule.product-countable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1322 : FirstCountableTopology (ℕ → ℕ) :=
  propLogic29 _ _ Shared03.fact651 («conditional_rule.countable-power-first-countable» (X := (ℕ)))
private theorem fact1323 : FirstCountableTopology (sp55) :=
  propLogic14 _ _ _ fact1322 Shared03.fact274 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1324 : SecondCountableTopology (ℕ → ℕ) :=
  propLogic29 _ _ Shared03.fact650 («conditional_rule.countable-power-second-countable» (X := (ℕ)))
private theorem fact1325 : SecondCountableTopology (sp55) :=
  propLogic14 _ _ _ fact1324 Shared03.fact277 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1326 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℕ) :=
  propLogic29 _ _ Shared03.fact626 («conditional_rule.countable-power-completely-metrizable» (X := (ℕ)))
private theorem fact1327 : BaireSpace (ℕ → ℕ) :=
  propLogic4 _ _ fact1326 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → ℕ)))
private theorem fact1328 : BaireSpace (sp55) :=
  have _h2861 : Nonempty (ℕ → ℕ) := condition1281
  have _h2862 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition130
  propLogic53 _ _ _ _ _ _ _ fact1327 Shared03.fact269 Shared03.fact284 («conditional_rule.product-baire-transfers» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1329 : T0Space (ℕ → ℕ) :=
  propLogic29 _ _ Shared03.fact660 («conditional_rule.countable-power-t0» (X := (ℕ)))
private theorem fact1330 : T0Space (sp55) :=
  propLogic14 _ _ _ fact1329 Shared03.fact279 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1331 : TopologyByExample.TDSpace (sp59) :=
  propLogic32 _ _ fact1279 («conditional_rule.closed-extension-t-d» (X := (ℕ → ℕ)))
private theorem fact1332 : ¬(T1Space (sp59)) :=
  have _h2871 : Nonempty (ℕ → ℕ) := condition1281
  propLogic30 _ («conditional_rule.closed-extension-not-t1» (X := (ℕ → ℕ)))
private theorem fact1333 : ¬(TopologyByExample.KCSpace (sp59)) :=
  have _h2874 : Nonempty (ℕ → ℕ) := condition1281
  propLogic30 _ («conditional_rule.closed-extension-not-kc-space» (X := (ℕ → ℕ)))
private theorem fact1334 : ¬(T2Space (sp59)) :=
  have _h2877 : Nonempty (ℕ → ℕ) := condition1281
  propLogic30 _ («conditional_rule.closed-extension-not-t2» (X := (ℕ → ℕ)))
private theorem fact1335 : TopologyByExample.DSpace (sp59) :=
  propLogic32 _ _ fact1285 («conditional_rule.closed-extension-d-space» (X := (ℕ → ℕ)))
private theorem fact1336 : TopologyByExample.KCSpace (ℕ → ℕ) :=
  propLogic4 _ _ fact1287 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℕ → ℕ)))
private theorem fact1337 : TopologyByExample.WellFilteredSpace (ℕ → ℕ) :=
  propLogic2 _ _ fact1336 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (ℕ → ℕ)))
private theorem fact1338 : TopologyByExample.WellFilteredSpace (sp59) :=
  propLogic32 _ _ fact1337 («conditional_rule.closed-extension-well-filtered» (X := (ℕ → ℕ)))
private theorem fact1339 : TopologyByExample.SoberSpace (sp59) :=
  propLogic32 _ _ fact1288 («conditional_rule.closed-extension-sober» (X := (ℕ → ℕ)))
private theorem fact1340 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic43 _ _ fact1295 («conditional_rule.closed-extension-alexandrov-reflection» (X := (ℕ → ℕ)))
private theorem fact1341 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic98 _ _ _ fact1297 («conditional_rule.closed-extension-scott» (X := (ℕ → ℕ)))
private theorem fact1342 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic31 _ _ fact1302 («conditional_rule.closed-extension-b-space» (X := (ℕ → ℕ)))
private theorem fact1343 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic31 _ _ fact1301 («conditional_rule.closed-extension-c-space» (X := (ℕ → ℕ)))
private theorem fact1344 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  propLogic31 _ _ fact1305 («conditional_rule.closed-extension-core-compact» (X := (ℕ → ℕ)))
private theorem fact1345 : ¬(CompactSpace (sp59)) :=
  propLogic31 _ _ fact1307 («conditional_rule.closed-extension-compact» (X := (ℕ → ℕ)))
private theorem fact1346 : ¬(LocallyCompactSpace (sp59)) :=
  propLogic31 _ _ fact1300 («conditional_rule.closed-extension-locally-compact» (X := (ℕ → ℕ)))
private theorem fact1347 : ¬(PrespectralSpace (sp59)) :=
  propLogic31 _ _ fact1310 («conditional_rule.closed-extension-compact-open-basis» (X := (ℕ → ℕ)))
private theorem fact1348 : TopologyByExample.CoherentSpace (ℕ → ℕ) :=
  propLogic4 _ _ fact1336 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℕ → ℕ)))
private theorem fact1349 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic32 _ _ fact1348 («conditional_rule.closed-extension-coherent» (X := (ℕ → ℕ)))
private theorem fact1350 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic31 _ _ fact1313 («conditional_rule.closed-extension-noetherian» (X := (ℕ → ℕ)))
private theorem fact1351 : ¬(ZeroDimensionalSpace (sp59)) :=
  have _h2912 : Nonempty (ℕ → ℕ) := condition1281
  propLogic30 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (ℕ → ℕ)))
private theorem fact1352 : ¬(Finite (sp59)) :=
  propLogic31 _ _ fact1317 («conditional_rule.closed-extension-finite» (X := (ℕ → ℕ)))
private theorem fact1353 : ¬(Countable (sp59)) :=
  propLogic31 _ _ fact1320 («conditional_rule.closed-extension-countable» (X := (ℕ → ℕ)))
private theorem fact1354 : FirstCountableTopology (sp59) :=
  propLogic32 _ _ fact1322 («conditional_rule.closed-extension-first-countable» (X := (ℕ → ℕ)))
private theorem fact1355 : SecondCountableTopology (sp59) :=
  propLogic32 _ _ fact1324 («conditional_rule.closed-extension-second-countable» (X := (ℕ → ℕ)))
private theorem fact1356 : BaireSpace (sp59) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (ℕ → ℕ)))
private theorem fact1357 : T0Space (sp59) :=
  propLogic32 _ _ fact1329 («conditional_rule.closed-extension-t0» (X := (ℕ → ℕ)))
private theorem fact1358 : TopologyByExample.TDSpace (sp45) :=
  propLogic29 _ _ fact613 («conditional_rule.closed-extension-t-d» (X := (sp58)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1359 : Nonempty (CofiniteTopology ℕ) := by
  have h2931 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2931
  have h2930 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2931
    exact (inferInstance))
  exact h2930
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1360 : Nonempty (sp58) := by
  have h2932 : Nonempty (CofiniteTopology ℕ) := condition1359
  let : Nonempty (CofiniteTopology ℕ) := h2932
  have h2929 : Nonempty (sp58) := inferInstance
  exact h2929
private theorem fact1361 : ¬(T1Space (sp45)) :=
  have _h2933 : Nonempty (sp58) := condition1360
  propLogic30 _ («conditional_rule.closed-extension-not-t1» (X := (sp58)))
private theorem fact1362 : ¬(TopologyByExample.KCSpace (sp45)) :=
  have _h2936 : Nonempty (sp58) := condition1360
  propLogic30 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp58)))
private theorem fact1363 : ¬(T2Space (sp45)) :=
  have _h2939 : Nonempty (sp58) := condition1360
  propLogic30 _ («conditional_rule.closed-extension-not-t2» (X := (sp58)))
private theorem fact1364 : TopologyByExample.DSpace (sp45) :=
  propLogic29 _ _ fact618 («conditional_rule.closed-extension-d-space» (X := (sp58)))
private theorem fact1365 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic28 _ _ fact619 («conditional_rule.closed-extension-well-filtered» (X := (sp58)))
private theorem fact1366 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic28 _ _ fact620 («conditional_rule.closed-extension-sober» (X := (sp58)))
private theorem fact1367 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic70 _ _ fact621 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp58)))
private theorem fact1368 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic71 _ _ _ fact622 («conditional_rule.closed-extension-scott» (X := (sp58)))
private theorem fact1369 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic28 _ _ fact623 («conditional_rule.closed-extension-b-space» (X := (sp58)))
private theorem fact1370 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic28 _ _ fact624 («conditional_rule.closed-extension-c-space» (X := (sp58)))
private theorem fact1371 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic29 _ _ fact625 («conditional_rule.closed-extension-core-compact» (X := (sp58)))
private theorem fact1372 : ¬(CompactSpace (sp45)) :=
  propLogic28 _ _ fact626 («conditional_rule.closed-extension-compact» (X := (sp58)))
private theorem fact1373 : LocallyCompactSpace (sp45) :=
  propLogic29 _ _ fact627 («conditional_rule.closed-extension-locally-compact» (X := (sp58)))
private theorem fact1374 : PrespectralSpace (sp45) :=
  propLogic29 _ _ fact628 («conditional_rule.closed-extension-compact-open-basis» (X := (sp58)))
private theorem fact1375 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic29 _ _ fact629 («conditional_rule.closed-extension-coherent» (X := (sp58)))
private theorem fact1376 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic28 _ _ fact630 («conditional_rule.closed-extension-noetherian» (X := (sp58)))
private theorem fact1377 : ¬(ZeroDimensionalSpace (sp45)) :=
  have _h2968 : Nonempty (sp58) := condition1360
  propLogic30 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp58)))
private theorem fact1378 : ¬(Finite (sp45)) :=
  propLogic28 _ _ fact632 («conditional_rule.closed-extension-finite» (X := (sp58)))
private theorem fact1379 : ¬(Countable (sp45)) :=
  propLogic28 _ _ fact633 («conditional_rule.closed-extension-countable» (X := (sp58)))
private theorem fact1380 : FirstCountableTopology (sp45) :=
  propLogic29 _ _ fact634 («conditional_rule.closed-extension-first-countable» (X := (sp58)))
private theorem fact1381 : SecondCountableTopology (sp45) :=
  propLogic29 _ _ fact635 («conditional_rule.closed-extension-second-countable» (X := (sp58)))
private theorem fact1382 : BaireSpace (sp45) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp58)))
private theorem fact1383 : T0Space (sp45) :=
  propLogic29 _ _ fact637 («conditional_rule.closed-extension-t0» (X := (sp58)))
private theorem fact1384 : TopologyByExample.WellFilteredSpace (sp56) :=
  propLogic29 _ _ Shared03.fact665 («conditional_rule.closed-extension-well-filtered» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact1385 : TopologyByExample.SoberSpace (sp56) :=
  propLogic29 _ _ Shared03.fact658 («conditional_rule.closed-extension-sober» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact1386 : BaireSpace (sp56) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact1387 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic28 _ _ fact638 («conditional_rule.closed-extension-t-d» (X := (sp46)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1388 : Nonempty (sp46) := by
  have h2992 : Nonempty (ℕ → Bool) := condition567
  let : Nonempty (ℕ → Bool) := h2992
  have h2991 : Nonempty (sp46) := inferInstance
  exact h2991
private theorem fact1389 : ¬(T1Space (sp31)) :=
  have _h2993 : Nonempty (sp46) := condition1388
  propLogic30 _ («conditional_rule.closed-extension-not-t1» (X := (sp46)))
private theorem fact1390 : ¬(TopologyByExample.KCSpace (sp31)) :=
  have _h2996 : Nonempty (sp46) := condition1388
  propLogic30 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp46)))
private theorem fact1391 : ¬(T2Space (sp31)) :=
  have _h2999 : Nonempty (sp46) := condition1388
  propLogic30 _ («conditional_rule.closed-extension-not-t2» (X := (sp46)))
private theorem fact1392 : TopologyByExample.DSpace (sp31) :=
  propLogic29 _ _ fact642 («conditional_rule.closed-extension-d-space» (X := (sp46)))
private theorem fact1393 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic28 _ _ fact643 («conditional_rule.closed-extension-well-filtered» (X := (sp46)))
private theorem fact1394 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic28 _ _ fact644 («conditional_rule.closed-extension-sober» (X := (sp46)))
private theorem fact1395 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic70 _ _ fact645 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp46)))
private theorem fact1396 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic71 _ _ _ fact646 («conditional_rule.closed-extension-scott» (X := (sp46)))
private theorem fact1397 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic28 _ _ fact647 («conditional_rule.closed-extension-b-space» (X := (sp46)))
private theorem fact1398 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic28 _ _ fact648 («conditional_rule.closed-extension-c-space» (X := (sp46)))
private theorem fact1399 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic29 _ _ fact649 («conditional_rule.closed-extension-core-compact» (X := (sp46)))
private theorem fact1400 : CompactSpace (sp31) :=
  propLogic29 _ _ fact650 («conditional_rule.closed-extension-compact» (X := (sp46)))
private theorem fact1401 : LocallyCompactSpace (sp31) :=
  propLogic29 _ _ fact651 («conditional_rule.closed-extension-locally-compact» (X := (sp46)))
private theorem fact1402 : PrespectralSpace (sp31) :=
  propLogic29 _ _ fact652 («conditional_rule.closed-extension-compact-open-basis» (X := (sp46)))
private theorem fact1403 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic29 _ _ fact653 («conditional_rule.closed-extension-coherent» (X := (sp46)))
private theorem fact1404 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic28 _ _ fact654 («conditional_rule.closed-extension-noetherian» (X := (sp46)))
private theorem fact1405 : ¬(ZeroDimensionalSpace (sp31)) :=
  have _h3028 : Nonempty (sp46) := condition1388
  propLogic30 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp46)))
private theorem fact1406 : ¬(Finite (sp31)) :=
  propLogic28 _ _ fact656 («conditional_rule.closed-extension-finite» (X := (sp46)))
private theorem fact1407 : ¬(Countable (sp31)) :=
  propLogic28 _ _ fact657 («conditional_rule.closed-extension-countable» (X := (sp46)))
private theorem fact1408 : FirstCountableTopology (sp31) :=
  propLogic29 _ _ fact658 («conditional_rule.closed-extension-first-countable» (X := (sp46)))
private theorem fact1409 : SecondCountableTopology (sp31) :=
  propLogic29 _ _ fact659 («conditional_rule.closed-extension-second-countable» (X := (sp46)))
private theorem fact1410 : BaireSpace (sp31) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp46)))
private theorem fact1411 : T0Space (sp31) :=
  propLogic29 _ _ fact661 («conditional_rule.closed-extension-t0» (X := (sp46)))
private theorem fact1412 : TopologyByExample.TDSpace (sp50) :=
  propLogic29 _ _ fact662 («conditional_rule.closed-extension-t-d» (X := (sp61)))
private theorem fact1413 : ¬(T1Space (sp50)) :=
  have _h3045 : Nonempty (sp61) := condition664
  propLogic30 _ («conditional_rule.closed-extension-not-t1» (X := (sp61)))
private theorem fact1414 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have _h3048 : Nonempty (sp61) := condition664
  propLogic30 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp61)))
private theorem fact1415 : ¬(T2Space (sp50)) :=
  have _h3051 : Nonempty (sp61) := condition664
  propLogic30 _ («conditional_rule.closed-extension-not-t2» (X := (sp61)))
private theorem fact1416 : TopologyByExample.DSpace (sp50) :=
  propLogic29 _ _ fact668 («conditional_rule.closed-extension-d-space» (X := (sp61)))
private theorem fact1417 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic28 _ _ fact670 («conditional_rule.closed-extension-well-filtered» (X := (sp61)))
private theorem fact1418 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic28 _ _ fact672 («conditional_rule.closed-extension-sober» (X := (sp61)))
private theorem fact1419 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic70 _ _ fact674 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp61)))
private theorem fact1420 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic71 _ _ _ fact676 («conditional_rule.closed-extension-scott» (X := (sp61)))
private theorem fact1421 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic28 _ _ fact678 («conditional_rule.closed-extension-b-space» (X := (sp61)))
private theorem fact1422 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic28 _ _ fact680 («conditional_rule.closed-extension-c-space» (X := (sp61)))
private theorem fact1423 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic29 _ _ fact682 («conditional_rule.closed-extension-core-compact» (X := (sp61)))
private theorem fact1424 : CompactSpace (sp50) :=
  propLogic29 _ _ fact709 («conditional_rule.closed-extension-compact» (X := (sp61)))
private theorem fact1425 : LocallyCompactSpace (sp50) :=
  propLogic29 _ _ fact685 («conditional_rule.closed-extension-locally-compact» (X := (sp61)))
private theorem fact1426 : PrespectralSpace (sp50) :=
  propLogic29 _ _ fact687 («conditional_rule.closed-extension-compact-open-basis» (X := (sp61)))
private theorem fact1427 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic29 _ _ fact689 («conditional_rule.closed-extension-coherent» (X := (sp61)))
private theorem fact1428 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic28 _ _ fact691 («conditional_rule.closed-extension-noetherian» (X := (sp61)))
private theorem fact1429 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h3080 : Nonempty (sp61) := condition664
  propLogic30 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp61)))
private theorem fact1430 : ¬(Finite (sp50)) :=
  propLogic28 _ _ fact694 («conditional_rule.closed-extension-finite» (X := (sp61)))
private theorem fact1431 : ¬(Countable (sp50)) :=
  propLogic28 _ _ fact696 («conditional_rule.closed-extension-countable» (X := (sp61)))
private theorem fact1432 : FirstCountableTopology (sp50) :=
  propLogic29 _ _ fact698 («conditional_rule.closed-extension-first-countable» (X := (sp61)))
private theorem fact1433 : SecondCountableTopology (sp50) :=
  propLogic29 _ _ fact700 («conditional_rule.closed-extension-second-countable» (X := (sp61)))
private theorem fact1434 : BaireSpace (sp50) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp61)))
private theorem fact1435 : T0Space (sp50) :=
  propLogic29 _ _ fact704 («conditional_rule.closed-extension-t0» (X := (sp61)))
private theorem fact1436 : TopologyByExample.TDSpace (sp57) :=
  propLogic32 _ _ Shared03.fact80 («conditional_rule.open-extension-t-d» (X := (ℕ → Bool)))
private theorem fact1437 : ¬(T1Space (sp57)) :=
  have _h3097 : Nonempty (ℕ → Bool) := condition567
  propLogic30 _ («conditional_rule.open-extension-not-t1» (X := (ℕ → Bool)))
private theorem fact1438 : ¬(TopologyByExample.KCSpace (sp57)) :=
  have _h3100 : Nonempty (ℕ → Bool) := condition567
  propLogic30 _ («conditional_rule.open-extension-not-kc-space» (X := (ℕ → Bool)))
private theorem fact1439 : ¬(T2Space (sp57)) :=
  have _h3103 : Nonempty (ℕ → Bool) := condition567
  propLogic30 _ («conditional_rule.open-extension-not-t2» (X := (ℕ → Bool)))
private theorem fact1440 : TopologyByExample.DSpace (sp57) :=
  propLogic32 _ _ Shared03.fact101 («conditional_rule.open-extension-d-space» (X := (ℕ → Bool)))
private theorem fact1441 : TopologyByExample.WellFilteredSpace (sp57) :=
  propLogic32 _ _ Shared03.fact114 («conditional_rule.open-extension-well-filtered» (X := (ℕ → Bool)))
private theorem fact1442 : TopologyByExample.SoberSpace (sp57) :=
  propLogic32 _ _ Shared03.fact113 («conditional_rule.open-extension-sober» (X := (ℕ → Bool)))
private theorem fact1443 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic31 _ _ Shared03.fact75 («conditional_rule.open-extension-alexandrov» (X := (ℕ → Bool)))
private theorem fact1444 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic31 _ _ Shared03.fact112 («conditional_rule.open-extension-scott» (X := (ℕ → Bool)))
private theorem fact1445 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic31 _ _ Shared03.fact82 («conditional_rule.open-extension-b-space» (X := (ℕ → Bool)))
private theorem fact1446 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic31 _ _ Shared03.fact81 («conditional_rule.open-extension-c-space» (X := (ℕ → Bool)))
private theorem fact1447 : TopologyByExample.CoreCompactSpace (sp57) :=
  propLogic32 _ _ Shared03.fact99 («conditional_rule.open-extension-core-compact» (X := (ℕ → Bool)))
private theorem fact1448 : CompactSpace (sp57) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (ℕ → Bool)))
private theorem fact1449 : LocallyCompactSpace (sp57) :=
  propLogic32 _ _ Shared03.fact97 («conditional_rule.open-extension-locally-compact» (X := (ℕ → Bool)))
private theorem fact1450 : PrespectralSpace (sp57) :=
  propLogic32 _ _ Shared03.fact98 («conditional_rule.open-extension-compact-open-basis» (X := (ℕ → Bool)))
private theorem fact1451 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic32 _ _ Shared03.fact88 («conditional_rule.open-extension-coherent» (X := (ℕ → Bool)))
private theorem fact1452 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic31 _ _ Shared03.fact111 («conditional_rule.open-extension-noetherian» (X := (ℕ → Bool)))
private theorem fact1453 : ¬(ZeroDimensionalSpace (sp57)) :=
  have _h3132 : Nonempty (ℕ → Bool) := condition567
  propLogic30 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (ℕ → Bool)))
private theorem fact1454 : ¬(Finite (sp57)) :=
  propLogic31 _ _ Shared03.fact102 («conditional_rule.open-extension-finite» (X := (ℕ → Bool)))
private theorem fact1455 : ¬(Countable (sp57)) :=
  propLogic31 _ _ Shared03.fact100 («conditional_rule.open-extension-countable» (X := (ℕ → Bool)))
private theorem fact1456 : FirstCountableTopology (sp57) :=
  propLogic32 _ _ Shared03.fact106 («conditional_rule.open-extension-first-countable» (X := (ℕ → Bool)))
private theorem fact1457 : SecondCountableTopology (sp57) :=
  propLogic32 _ _ Shared03.fact110 («conditional_rule.open-extension-second-countable» (X := (ℕ → Bool)))
private theorem fact1458 : BaireSpace (sp57) :=
  propLogic32 _ _ Shared03.fact85 («conditional_rule.open-extension-baire» (X := (ℕ → Bool)))
private theorem fact1459 : T0Space (sp57) :=
  propLogic32 _ _ Shared03.fact109 («conditional_rule.open-extension-t0» (X := (ℕ → Bool)))
private theorem fact1460 : ZeroDimensionalSpace (ℕ → ℕ) :=
  propLogic29 _ _ Shared03.fact638 («conditional_rule.countable-power-zero-dimensional» (X := (ℕ)))
private theorem fact1461 : ZeroDimensionalSpace ((ℕ) × (ℕ → Bool)) :=
  propLogic3 _ _ _ Shared03.fact638 Shared03.fact93 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ)) (Y := (ℕ → Bool)))
-- 10001000000111100000000: open-extension(product(almost-disjoint-noetherian-nat, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness54 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact0, fact4, fact5, fact6, fact7, fact8, fact9, fact11, fact13, fact15, fact17, fact18, fact19, fact20, fact21, fact22, fact24, fact25, fact27, fact29, fact30, fact32, fact33⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises54 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (30737 : Nat).testBit i.val) :=
  Core.mk_realises 30737 (dec_true fact0) (dec_false fact4) (dec_false fact5) (dec_false fact6) (dec_true fact7) (dec_false fact8) (dec_false fact9) (dec_false fact11) (dec_false fact13) (dec_false fact15) (dec_false fact17) (dec_true fact18) (dec_true fact19) (dec_true fact20) (dec_true fact21) (dec_false fact22) (dec_false fact24) (dec_false fact25) (dec_false fact27) (dec_false fact29) (dec_false fact30) (dec_false fact32) (dec_false fact33)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow54 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (30737 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact34, realises54⟩
-- 11001000000111100000000: product(almost-disjoint-noetherian-nat, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness55 : (TopologyByExample.TDSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨Shared00.fact405, Shared00.fact407, Shared00.fact402, Shared00.fact411, Shared00.fact399, Shared00.fact412, Shared00.fact404, fact10, fact12, fact14, fact16, Shared00.fact398, fact35, Shared00.fact403, Shared00.fact397, Shared00.fact396, fact23, Shared00.fact415, fact26, fact28, Shared00.fact400, fact31, Shared00.fact395⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises55 : Core.studyRow ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (30739 : Nat).testBit i.val) :=
  Core.mk_realises 30739 (dec_true Shared00.fact405) (dec_true Shared00.fact407) (dec_false Shared00.fact402) (dec_false Shared00.fact411) (dec_true Shared00.fact399) (dec_false Shared00.fact412) (dec_false Shared00.fact404) (dec_false fact10) (dec_false fact12) (dec_false fact14) (dec_false fact16) (dec_true Shared00.fact398) (dec_true fact35) (dec_true Shared00.fact403) (dec_true Shared00.fact397) (dec_false Shared00.fact396) (dec_false fact23) (dec_false Shared00.fact415) (dec_false fact26) (dec_false fact28) (dec_false Shared00.fact400) (dec_false fact31) (dec_false Shared00.fact395)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow55 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (30739 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, Shared00.fact406, realises55⟩
-- 11001000000111110000000: sum(cantor-set, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness118 : (TopologyByExample.TDSpace ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (T1Space ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.KCSpace ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (PrespectralSpace ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (TopologyByExample.CoherentSpace ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact36, fact37, fact38, fact39, fact40, fact41, fact42, fact43, fact44, fact45, fact46, fact47, fact48, fact49, fact50, fact51, fact52, fact53, fact54, fact55, fact56, fact57, fact58⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises118 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (63507 : Nat).testBit i.val) :=
  Core.mk_realises 63507 (dec_true fact36) (dec_true fact37) (dec_false fact38) (dec_false fact39) (dec_true fact40) (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_false fact44) (dec_false fact45) (dec_false fact46) (dec_true fact47) (dec_true fact48) (dec_true fact49) (dec_true fact50) (dec_true fact51) (dec_false fact52) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_false fact58)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow118 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (63507 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact59, realises118⟩
-- 10000000000000000001000: sum(arens-space, product(two-limit-sequence, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness132 : (TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) := ⟨fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact75, fact76, fact77, fact78, fact79, fact80, fact81, fact82⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises132 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (524289 : Nat).testBit i.val) :=
  Core.mk_realises 524289 (dec_true fact60) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_true fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow132 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524289 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))), inferInstance, fact83, realises132⟩
-- 00001110000000000001000: sum(product(arens-space, rationals), product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness139 : (¬(TopologyByExample.TDSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(FirstCountableTopology (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact84, fact85, fact86, fact87, fact89, fact92, fact93, fact97, fact99, fact101, fact103, fact105, fact107, fact109, fact111, fact112, fact114, fact115, fact117, fact119, fact121, fact123, fact125⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises139 : Core.studyRow (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (524400 : Nat).testBit i.val) :=
  Core.mk_realises 524400 (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_true fact89) (dec_true fact92) (dec_true fact93) (dec_false fact97) (dec_false fact99) (dec_false fact101) (dec_false fact103) (dec_false fact105) (dec_false fact107) (dec_false fact109) (dec_false fact111) (dec_false fact112) (dec_false fact114) (dec_false fact115) (dec_false fact117) (dec_true fact119) (dec_false fact121) (dec_false fact123) (dec_false fact125)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow139 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524400 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact127, realises139⟩
-- 10001110000000000001000: sum(rationals, product(arens-space, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness140 : (TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact129, fact132, fact134, fact136, fact138, fact141, fact142, fact144, fact146, fact148, fact150, fact152, fact154, fact156, fact158, fact160, fact162, fact164, fact166, fact168, fact170, fact172, fact173⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises140 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (524401 : Nat).testBit i.val) :=
  Core.mk_realises 524401 (dec_true fact129) (dec_false fact132) (dec_false fact134) (dec_false fact136) (dec_true fact138) (dec_true fact141) (dec_true fact142) (dec_false fact144) (dec_false fact146) (dec_false fact148) (dec_false fact150) (dec_false fact152) (dec_false fact154) (dec_false fact156) (dec_false fact158) (dec_false fact160) (dec_false fact162) (dec_false fact164) (dec_false fact166) (dec_true fact168) (dec_false fact170) (dec_false fact172) (dec_false fact173)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow140 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524401 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact175, realises140⟩
-- 11001110000000000001000: sum(arens-space, product(two-limit-sequence, rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness141 : (TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (T1Space ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(T2Space ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (Countable ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(BaireSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) := ⟨fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises141 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))) = (fun i ↦ (524403 : Nat).testBit i.val) :=
  Core.mk_realises 524403 (dec_true fact176) (dec_true fact177) (dec_false fact178) (dec_false fact179) (dec_true fact180) (dec_true fact181) (dec_true fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_true fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow141 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524403 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))), inferInstance, fact199, realises141⟩
-- 00000000000101100001000: sum(nat-top-scott, sum(product(khalimsky-line, non-coherent-alexandrov), product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness156 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) := ⟨Shared01.fact176, fact200, fact201, fact202, Shared01.fact150, Shared01.fact186, Shared01.fact174, Shared01.fact117, Shared01.fact168, Shared01.fact120, Shared01.fact124, Shared01.fact142, Shared01.fact135, Shared01.fact161, fact205, Shared01.fact131, Shared01.fact165, fact206, Shared01.fact152, Shared01.fact147, Shared01.fact155, Shared01.fact171, fact208⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises156 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (550912 : Nat).testBit i.val) :=
  Core.mk_realises 550912 (dec_false Shared01.fact176) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_false Shared01.fact150) (dec_false Shared01.fact186) (dec_false Shared01.fact174) (dec_false Shared01.fact117) (dec_false Shared01.fact168) (dec_false Shared01.fact120) (dec_false Shared01.fact124) (dec_true Shared01.fact142) (dec_false Shared01.fact135) (dec_true Shared01.fact161) (dec_true fact205) (dec_false Shared01.fact131) (dec_false Shared01.fact165) (dec_false fact206) (dec_false Shared01.fact152) (dec_true Shared01.fact147) (dec_false Shared01.fact155) (dec_false Shared01.fact171) (dec_false fact208)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow156 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (550912 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))), inferInstance, Shared01.fact181, realises156⟩
-- 10000000000101100001000: sum(product(khalimsky-line, non-coherent-alexandrov), product(almost-disjoint-noetherian-nat, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness157 : (TopologyByExample.TDSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact209, fact210, fact211, fact212, Shared02.fact1049, Shared02.fact1074, Shared02.fact1067, fact213, Shared02.fact1060, Shared02.fact1030, Shared02.fact1032, Shared02.fact1043, Shared02.fact1037, Shared02.fact1055, fact204, Shared02.fact1035, Shared02.fact1057, fact214, fact215, Shared02.fact1047, Shared02.fact1052, Shared02.fact1063, fact207⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises157 : Core.studyRow (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (550913 : Nat).testBit i.val) :=
  Core.mk_realises 550913 (dec_true fact209) (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_false Shared02.fact1049) (dec_false Shared02.fact1074) (dec_false Shared02.fact1067) (dec_false fact213) (dec_false Shared02.fact1060) (dec_false Shared02.fact1030) (dec_false Shared02.fact1032) (dec_true Shared02.fact1043) (dec_false Shared02.fact1037) (dec_true Shared02.fact1055) (dec_true fact204) (dec_false Shared02.fact1035) (dec_false Shared02.fact1057) (dec_false fact214) (dec_false fact215) (dec_true Shared02.fact1047) (dec_false Shared02.fact1052) (dec_false Shared02.fact1063) (dec_false fact207)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow157 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (550913 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))), inferInstance, Shared02.fact1072, realises157⟩
-- 00001000000101100001000: sum(product(khalimsky-line, non-coherent-alexandrov), product(almost-disjoint-noetherian-nat, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness158 : (¬(TopologyByExample.TDSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(FirstCountableTopology (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact216, fact219, fact221, fact223, fact225, fact227, fact229, fact230, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact242, fact244, fact245, fact246, fact247, fact248⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises158 : Core.studyRow (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (550928 : Nat).testBit i.val) :=
  Core.mk_realises 550928 (dec_false fact216) (dec_false fact219) (dec_false fact221) (dec_false fact223) (dec_true fact225) (dec_false fact227) (dec_false fact229) (dec_false fact230) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_true fact235) (dec_false fact236) (dec_true fact237) (dec_true fact238) (dec_false fact239) (dec_false fact240) (dec_false fact242) (dec_false fact244) (dec_true fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow158 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (550928 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact249, realises158⟩
-- 10001000000101100001000: sum(khalimsky-line, product(poset-two-zeros, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness159 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises159 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (550929 : Nat).testBit i.val) :=
  Core.mk_realises 550929 (dec_true fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_true fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_true fact261) (dec_false fact262) (dec_true fact263) (dec_true fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_true fact269) (dec_false fact270) (dec_false fact271) (dec_false fact272)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow159 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (550929 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact273, realises159⟩
-- 00000000000111100001000: sum(product(poset-two-zeros, nat-top-scott), product(almost-disjoint-noetherian-nat, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness161 : (¬(TopologyByExample.TDSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises161 : Core.studyRow (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (555008 : Nat).testBit i.val) :=
  Core.mk_realises 555008 (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_true fact285) (dec_true fact287) (dec_true fact288) (dec_true fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_true fact294) (dec_false fact295) (dec_false fact296) (dec_false fact297)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow161 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (555008 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))), inferInstance, fact298, realises161⟩
-- 10000000000111100001000: sum(poset-two-zeros, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness162 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises162 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (555009 : Nat).testBit i.val) :=
  Core.mk_realises 555009 (dec_true fact299) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_false fact309) (dec_true fact310) (dec_true fact311) (dec_true fact312) (dec_true fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_true fact318) (dec_false fact319) (dec_false fact320) (dec_false fact321)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow162 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (555009 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))), inferInstance, fact322, realises162⟩
-- 00001000000111100001000: sum(nat-top-scott, product(poset-two-zeros, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness163 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises163 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (555024 : Nat).testBit i.val) :=
  Core.mk_realises 555024 (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_true fact327) (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_true fact334) (dec_true fact336) (dec_true fact337) (dec_true fact338) (dec_false fact339) (dec_false fact340) (dec_false fact341) (dec_false fact342) (dec_true fact343) (dec_false fact344) (dec_false fact345) (dec_false fact346)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow163 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (555024 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact347, realises163⟩
-- 10001000000111100001000: product(poset-two-zeros, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness164 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨Shared00.fact680, Shared00.fact686, Shared00.fact670, Shared00.fact687, Shared00.fact667, Shared00.fact688, Shared00.fact676, Shared00.fact651, Shared00.fact674, Shared00.fact652, Shared00.fact654, Shared00.fact663, fact335, Shared00.fact671, Shared00.fact660, Shared00.fact656, Shared00.fact673, Shared00.fact689, Shared00.fact668, Shared00.fact665, Shared00.fact669, Shared00.fact675, Shared00.fact653⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises164 : Core.studyRow ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (555025 : Nat).testBit i.val) :=
  Core.mk_realises 555025 (dec_true Shared00.fact680) (dec_false Shared00.fact686) (dec_false Shared00.fact670) (dec_false Shared00.fact687) (dec_true Shared00.fact667) (dec_false Shared00.fact688) (dec_false Shared00.fact676) (dec_false Shared00.fact651) (dec_false Shared00.fact674) (dec_false Shared00.fact652) (dec_false Shared00.fact654) (dec_true Shared00.fact663) (dec_true fact335) (dec_true Shared00.fact671) (dec_true Shared00.fact660) (dec_false Shared00.fact656) (dec_false Shared00.fact673) (dec_false Shared00.fact689) (dec_false Shared00.fact668) (dec_true Shared00.fact665) (dec_false Shared00.fact669) (dec_false Shared00.fact675) (dec_false Shared00.fact653)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow164 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (555025 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, Shared00.fact681, realises164⟩
-- 00001110000000010001000: sum(nat-top-scott, product(arens-space, rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness175 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) := ⟨fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises175 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))) = (fun i ↦ (557168 : Nat).testBit i.val) :=
  Core.mk_realises 557168 (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_true fact352) (dec_true fact353) (dec_true fact354) (dec_false fact355) (dec_false fact356) (dec_false fact357) (dec_false fact358) (dec_false fact359) (dec_false fact360) (dec_false fact361) (dec_false fact362) (dec_true fact366) (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_true fact370) (dec_false fact371) (dec_false fact372) (dec_false fact373)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow175 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557168 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))), inferInstance, fact374, realises175⟩
-- 10001110000000010001000: sum(rationals, open-extension(arens-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness176 : (TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) := ⟨fact376, fact378, fact380, fact382, fact384, fact386, fact388, fact390, fact392, fact394, fact396, fact398, fact399, fact401, fact403, fact405, fact407, fact409, fact411, fact413, fact415, fact417, fact418⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises176 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))) = (fun i ↦ (557169 : Nat).testBit i.val) :=
  Core.mk_realises 557169 (dec_true fact376) (dec_false fact378) (dec_false fact380) (dec_false fact382) (dec_true fact384) (dec_true fact386) (dec_true fact388) (dec_false fact390) (dec_false fact392) (dec_false fact394) (dec_false fact396) (dec_false fact398) (dec_false fact399) (dec_false fact401) (dec_false fact403) (dec_true fact405) (dec_false fact407) (dec_false fact409) (dec_false fact411) (dec_true fact413) (dec_false fact415) (dec_false fact417) (dec_false fact418)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow176 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557169 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))), inferInstance, fact420, realises176⟩
-- 00000000000101110001000: sum(nat-top-scott, sum(khalimsky-line, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness195 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) := ⟨Shared03.fact1025, fact421, fact422, fact423, Shared03.fact1005, Shared03.fact1033, Shared03.fact1024, Shared03.fact975, Shared03.fact1018, Shared03.fact979, Shared03.fact982, Shared03.fact998, Shared03.fact992, Shared03.fact1012, fact425, Shared03.fact987, Shared03.fact1015, fact426, Shared03.fact1006, Shared03.fact1002, Shared03.fact1009, Shared03.fact1021, fact428⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises195 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (583680 : Nat).testBit i.val) :=
  Core.mk_realises 583680 (dec_false Shared03.fact1025) (dec_false fact421) (dec_false fact422) (dec_false fact423) (dec_false Shared03.fact1005) (dec_false Shared03.fact1033) (dec_false Shared03.fact1024) (dec_false Shared03.fact975) (dec_false Shared03.fact1018) (dec_false Shared03.fact979) (dec_false Shared03.fact982) (dec_true Shared03.fact998) (dec_false Shared03.fact992) (dec_true Shared03.fact1012) (dec_true fact425) (dec_true Shared03.fact987) (dec_false Shared03.fact1015) (dec_false fact426) (dec_false Shared03.fact1006) (dec_true Shared03.fact1002) (dec_false Shared03.fact1009) (dec_false Shared03.fact1021) (dec_false fact428)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow195 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (583680 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))), inferInstance, Shared03.fact1030, realises195⟩
-- 10000000000101110001000: sum(khalimsky-line, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness196 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact429, fact430, fact431, fact432, Shared03.fact1004, Shared03.fact1032, Shared03.fact1023, fact433, Shared03.fact1017, Shared03.fact978, Shared03.fact981, Shared03.fact997, Shared03.fact991, Shared03.fact1011, fact424, Shared03.fact986, Shared03.fact1014, fact434, fact435, Shared03.fact1001, Shared03.fact1008, Shared03.fact1020, fact427⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises196 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (583681 : Nat).testBit i.val) :=
  Core.mk_realises 583681 (dec_true fact429) (dec_false fact430) (dec_false fact431) (dec_false fact432) (dec_false Shared03.fact1004) (dec_false Shared03.fact1032) (dec_false Shared03.fact1023) (dec_false fact433) (dec_false Shared03.fact1017) (dec_false Shared03.fact978) (dec_false Shared03.fact981) (dec_true Shared03.fact997) (dec_false Shared03.fact991) (dec_true Shared03.fact1011) (dec_true fact424) (dec_true Shared03.fact986) (dec_false Shared03.fact1014) (dec_false fact434) (dec_false fact435) (dec_true Shared03.fact1001) (dec_false Shared03.fact1008) (dec_false Shared03.fact1020) (dec_false fact427)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow196 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (583681 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))), inferInstance, Shared03.fact1029, realises196⟩
-- 00001000000101110001000: sum(khalimsky-line, product(almost-disjoint-noetherian-nat, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness197 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact436, fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact451, fact452, fact453, fact454, fact455, fact456, fact457, fact458⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises197 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (583696 : Nat).testBit i.val) :=
  Core.mk_realises 583696 (dec_false fact436) (dec_false fact437) (dec_false fact438) (dec_false fact439) (dec_true fact440) (dec_false fact441) (dec_false fact442) (dec_false fact443) (dec_false fact444) (dec_false fact445) (dec_false fact446) (dec_true fact447) (dec_false fact448) (dec_true fact449) (dec_true fact450) (dec_true fact451) (dec_false fact452) (dec_false fact453) (dec_false fact454) (dec_true fact455) (dec_false fact456) (dec_false fact457) (dec_false fact458)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow197 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (583696 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact459, realises197⟩
-- 10001000000101110001000: sum(khalimsky-line, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness198 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact460, fact461, fact462, fact463, fact464, fact465, fact466, fact467, fact468, fact469, fact470, fact471, fact472, fact473, fact474, fact475, fact476, fact477, fact478, fact479, fact480, fact481, fact482⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises198 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (583697 : Nat).testBit i.val) :=
  Core.mk_realises 583697 (dec_true fact460) (dec_false fact461) (dec_false fact462) (dec_false fact463) (dec_true fact464) (dec_false fact465) (dec_false fact466) (dec_false fact467) (dec_false fact468) (dec_false fact469) (dec_false fact470) (dec_true fact471) (dec_false fact472) (dec_true fact473) (dec_true fact474) (dec_true fact475) (dec_false fact476) (dec_false fact477) (dec_false fact478) (dec_true fact479) (dec_false fact480) (dec_false fact481) (dec_false fact482)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow198 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (583697 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact483, realises198⟩
-- 00001000000111110001000: open-extension(sum(khalimsky-line, product(almost-disjoint-noetherian-nat, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness202 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact484, fact487, fact488, fact489, fact490, fact491, fact492, fact493, fact494, fact495, fact496, fact497, fact498, fact499, fact500, fact501, fact502, fact503, fact504, fact505, fact506, fact507, fact508⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises202 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (587792 : Nat).testBit i.val) :=
  Core.mk_realises 587792 (dec_false fact484) (dec_false fact487) (dec_false fact488) (dec_false fact489) (dec_true fact490) (dec_false fact491) (dec_false fact492) (dec_false fact493) (dec_false fact494) (dec_false fact495) (dec_false fact496) (dec_true fact497) (dec_true fact498) (dec_true fact499) (dec_true fact500) (dec_true fact501) (dec_false fact502) (dec_false fact503) (dec_false fact504) (dec_true fact505) (dec_false fact506) (dec_false fact507) (dec_false fact508)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow202 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (587792 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact509, realises202⟩
-- 10001000000111110001000: open-extension(sum(khalimsky-line, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness203 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact510, fact512, fact513, fact514, fact515, fact516, fact517, fact518, fact519, fact520, fact521, fact522, fact523, fact524, fact525, fact526, fact527, fact528, fact529, fact530, fact531, fact532, fact533⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises203 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (587793 : Nat).testBit i.val) :=
  Core.mk_realises 587793 (dec_true fact510) (dec_false fact512) (dec_false fact513) (dec_false fact514) (dec_true fact515) (dec_false fact516) (dec_false fact517) (dec_false fact518) (dec_false fact519) (dec_false fact520) (dec_false fact521) (dec_true fact522) (dec_true fact523) (dec_true fact524) (dec_true fact525) (dec_true fact526) (dec_false fact527) (dec_false fact528) (dec_false fact529) (dec_true fact530) (dec_false fact531) (dec_false fact532) (dec_false fact533)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow203 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (587793 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact534, realises203⟩
-- 00000000000111111001000: sum(nat-top-scott, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness205 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact535, fact536, fact537, fact538, fact539, fact540, fact541, fact542, fact543, fact544, fact545, fact546, fact547, fact548, fact549, fact550, fact551, fact552, fact553, fact554, fact555, fact556, fact557⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises205 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (653312 : Nat).testBit i.val) :=
  Core.mk_realises 653312 (dec_false fact535) (dec_false fact536) (dec_false fact537) (dec_false fact538) (dec_false fact539) (dec_false fact540) (dec_false fact541) (dec_false fact542) (dec_false fact543) (dec_false fact544) (dec_false fact545) (dec_true fact546) (dec_true fact547) (dec_true fact548) (dec_true fact549) (dec_true fact550) (dec_true fact551) (dec_false fact552) (dec_false fact553) (dec_true fact554) (dec_false fact555) (dec_false fact556) (dec_false fact557)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow205 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (653312 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))), inferInstance, fact558, realises205⟩
-- 10000000000111111001000: product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness206 : (TopologyByExample.TDSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := ⟨Shared00.fact441, Shared00.fact444, Shared00.fact434, Shared00.fact445, Shared03.fact1003, Shared03.fact1031, Shared03.fact1022, Shared00.fact417, Shared03.fact1016, Shared03.fact977, Shared03.fact980, Shared03.fact996, fact286, Shared03.fact1010, fact203, Shared03.fact985, Shared03.fact984, Shared00.fact447, Shared00.fact432, Shared03.fact1000, Shared03.fact1007, Shared03.fact1019, Shared00.fact419⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises206 : Core.studyRow ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (653313 : Nat).testBit i.val) :=
  Core.mk_realises 653313 (dec_true Shared00.fact441) (dec_false Shared00.fact444) (dec_false Shared00.fact434) (dec_false Shared00.fact445) (dec_false Shared03.fact1003) (dec_false Shared03.fact1031) (dec_false Shared03.fact1022) (dec_false Shared00.fact417) (dec_false Shared03.fact1016) (dec_false Shared03.fact977) (dec_false Shared03.fact980) (dec_true Shared03.fact996) (dec_true fact286) (dec_true Shared03.fact1010) (dec_true fact203) (dec_true Shared03.fact985) (dec_true Shared03.fact984) (dec_false Shared00.fact447) (dec_false Shared00.fact432) (dec_true Shared03.fact1000) (dec_false Shared03.fact1007) (dec_false Shared03.fact1019) (dec_false Shared00.fact419)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow206 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (653313 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)), inferInstance, Shared03.fact1028, realises206⟩
-- 00001000000111111001000: product(almost-disjoint-noetherian-nat, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness207 : (¬(TopologyByExample.TDSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) := ⟨Shared01.fact571, fact218, fact220, fact222, fact224, fact226, fact228, Shared01.fact556, fact231, Shared01.fact557, Shared01.fact560, Shared01.fact566, Shared01.fact564, Shared01.fact569, Shared01.fact565, Shared01.fact562, Shared01.fact561, fact241, fact243, Shared01.fact567, Shared01.fact568, Shared01.fact570, Shared01.fact559⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises207 : Core.studyRow ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (653328 : Nat).testBit i.val) :=
  Core.mk_realises 653328 (dec_false Shared01.fact571) (dec_false fact218) (dec_false fact220) (dec_false fact222) (dec_true fact224) (dec_false fact226) (dec_false fact228) (dec_false Shared01.fact556) (dec_false fact231) (dec_false Shared01.fact557) (dec_false Shared01.fact560) (dec_true Shared01.fact566) (dec_true Shared01.fact564) (dec_true Shared01.fact569) (dec_true Shared01.fact565) (dec_true Shared01.fact562) (dec_true Shared01.fact561) (dec_false fact241) (dec_false fact243) (dec_true Shared01.fact567) (dec_false Shared01.fact568) (dec_false Shared01.fact570) (dec_false Shared01.fact559)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow207 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (653328 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)), inferInstance, Shared01.fact572, realises207⟩
-- 10001000000111111001000: open-extension(almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness208 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨Shared00.fact295, Shared00.fact298, Shared00.fact285, Shared00.fact299, Shared00.fact280, Shared00.fact300, Shared00.fact293, Shared00.fact261, Shared00.fact288, Shared00.fact264, Shared00.fact267, Shared00.fact275, fact559, Shared00.fact286, Shared00.fact272, Shared00.fact270, fact560, Shared00.fact301, Shared00.fact282, Shared00.fact277, Shared00.fact283, Shared00.fact290, Shared00.fact266⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises208 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (653329 : Nat).testBit i.val) :=
  Core.mk_realises 653329 (dec_true Shared00.fact295) (dec_false Shared00.fact298) (dec_false Shared00.fact285) (dec_false Shared00.fact299) (dec_true Shared00.fact280) (dec_false Shared00.fact300) (dec_false Shared00.fact293) (dec_false Shared00.fact261) (dec_false Shared00.fact288) (dec_false Shared00.fact264) (dec_false Shared00.fact267) (dec_true Shared00.fact275) (dec_true fact559) (dec_true Shared00.fact286) (dec_true Shared00.fact272) (dec_true Shared00.fact270) (dec_true fact560) (dec_false Shared00.fact301) (dec_false Shared00.fact282) (dec_true Shared00.fact277) (dec_false Shared00.fact283) (dec_false Shared00.fact290) (dec_false Shared00.fact266)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow208 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (653329 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, Shared00.fact297, realises208⟩
-- 11001000000111111001000: almost-disjoint-noetherian-nat
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness209 : (TopologyByExample.TDSpace TopologyByExample.AlmostDisjointNoetherianNat) ∧ (T1Space TopologyByExample.AlmostDisjointNoetherianNat) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.AlmostDisjointNoetherianNat)) ∧ (¬(T2Space TopologyByExample.AlmostDisjointNoetherianNat)) ∧ (TopologyByExample.DSpace TopologyByExample.AlmostDisjointNoetherianNat) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.AlmostDisjointNoetherianNat)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.AlmostDisjointNoetherianNat)) ∧ (¬(AlexandrovDiscrete TopologyByExample.AlmostDisjointNoetherianNat)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.AlmostDisjointNoetherianNat)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.AlmostDisjointNoetherianNat)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.AlmostDisjointNoetherianNat)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.AlmostDisjointNoetherianNat) ∧ (CompactSpace TopologyByExample.AlmostDisjointNoetherianNat) ∧ (LocallyCompactSpace TopologyByExample.AlmostDisjointNoetherianNat) ∧ (PrespectralSpace TopologyByExample.AlmostDisjointNoetherianNat) ∧ (TopologyByExample.CoherentSpace TopologyByExample.AlmostDisjointNoetherianNat) ∧ (TopologicalSpace.NoetherianSpace TopologyByExample.AlmostDisjointNoetherianNat) ∧ (¬(ZeroDimensionalSpace TopologyByExample.AlmostDisjointNoetherianNat)) ∧ (¬(Finite TopologyByExample.AlmostDisjointNoetherianNat)) ∧ (Countable TopologyByExample.AlmostDisjointNoetherianNat) ∧ (¬(FirstCountableTopology TopologyByExample.AlmostDisjointNoetherianNat)) ∧ (¬(SecondCountableTopology TopologyByExample.AlmostDisjointNoetherianNat)) ∧ (¬(BaireSpace TopologyByExample.AlmostDisjointNoetherianNat)) := ⟨Shared03.fact21, Shared03.fact12, Shared03.fact16, Shared03.fact23, Shared03.fact13, Shared03.fact15, Shared03.fact20, Shared03.fact1, Shared03.fact18, Shared03.fact3, Shared03.fact2, Shared03.fact10, Shared03.fact7, Shared03.fact9, Shared03.fact8, Shared03.fact6, Shared03.fact5, Shared03.fact25, Shared03.fact14, Shared03.fact11, Shared03.fact0, Shared03.fact19, Shared03.fact4⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises209 : Core.studyRow (TopologyByExample.AlmostDisjointNoetherianNat) = (fun i ↦ (653331 : Nat).testBit i.val) :=
  Core.mk_realises 653331 (dec_true Shared03.fact21) (dec_true Shared03.fact12) (dec_false Shared03.fact16) (dec_false Shared03.fact23) (dec_true Shared03.fact13) (dec_false Shared03.fact15) (dec_false Shared03.fact20) (dec_false Shared03.fact1) (dec_false Shared03.fact18) (dec_false Shared03.fact3) (dec_false Shared03.fact2) (dec_true Shared03.fact10) (dec_true Shared03.fact7) (dec_true Shared03.fact9) (dec_true Shared03.fact8) (dec_true Shared03.fact6) (dec_true Shared03.fact5) (dec_false Shared03.fact25) (dec_false Shared03.fact14) (dec_true Shared03.fact11) (dec_false Shared03.fact0) (dec_false Shared03.fact19) (dec_false Shared03.fact4)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow209 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (653331 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.AlmostDisjointNoetherianNat), inferInstance, Shared03.fact22, realises209⟩
-- 11111110000000010101000: product(arens-space, rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness210 : (TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) × (ℚ))) ∧ (T1Space ((TopologyByExample.ArensSpace) × (ℚ))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) × (ℚ))) ∧ (T2Space ((TopologyByExample.ArensSpace) × (ℚ))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ArensSpace) × (ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) × (ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) × (ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) × (ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.ArensSpace) × (ℚ))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (Countable ((TopologyByExample.ArensSpace) × (ℚ))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(BaireSpace ((TopologyByExample.ArensSpace) × (ℚ)))) := ⟨fact561, fact562, fact364, fact363, fact88, fact91, fact90, fact96, fact98, fact100, fact102, fact104, fact106, fact108, fact110, fact365, fact113, fact563, fact116, fact118, fact120, fact122, fact124⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises210 : Core.studyRow ((TopologyByExample.ArensSpace) × (ℚ)) = (fun i ↦ (688255 : Nat).testBit i.val) :=
  Core.mk_realises 688255 (dec_true fact561) (dec_true fact562) (dec_true fact364) (dec_true fact363) (dec_true fact88) (dec_true fact91) (dec_true fact90) (dec_false fact96) (dec_false fact98) (dec_false fact100) (dec_false fact102) (dec_false fact104) (dec_false fact106) (dec_false fact108) (dec_false fact110) (dec_true fact365) (dec_false fact113) (dec_true fact563) (dec_false fact116) (dec_true fact118) (dec_false fact120) (dec_false fact122) (dec_false fact124)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow210 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (688255 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) × (ℚ)), inferInstance, fact126, realises210⟩
-- 10001000000101110000110: sum(cofinite-naturals, closed-extension(product(discrete-naturals, cantor-set)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness406 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (¬(T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))))) ∧ (¬(Countable ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))))) := ⟨fact565, fact570, fact572, fact574, fact576, fact577, fact578, fact580, fact582, fact584, fact586, fact588, fact590, fact592, fact594, fact596, fact598, fact600, fact603, fact605, fact607, fact609, fact610⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises406 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))) = (fun i ↦ (3205137 : Nat).testBit i.val) :=
  Core.mk_realises 3205137 (dec_true fact565) (dec_false fact570) (dec_false fact572) (dec_false fact574) (dec_true fact576) (dec_false fact577) (dec_false fact578) (dec_false fact580) (dec_false fact582) (dec_false fact584) (dec_false fact586) (dec_true fact588) (dec_false fact590) (dec_true fact592) (dec_true fact594) (dec_true fact596) (dec_false fact598) (dec_false fact600) (dec_false fact603) (dec_false fact605) (dec_true fact607) (dec_true fact609) (dec_false fact610)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow406 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3205137 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))), inferInstance, fact612, realises406⟩
-- 11001000000101110000110: sum(cofinite-naturals, product(discrete-naturals, cantor-set))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness407 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(Countable ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) := ⟨fact613, fact615, fact616, fact617, fact618, fact619, fact620, fact621, fact622, fact623, fact624, fact625, fact626, fact627, fact628, fact629, fact630, fact631, fact632, fact633, fact634, fact635, fact636⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises407 : Core.studyRow ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))) = (fun i ↦ (3205139 : Nat).testBit i.val) :=
  Core.mk_realises 3205139 (dec_true fact613) (dec_true fact615) (dec_false fact616) (dec_false fact617) (dec_true fact618) (dec_false fact619) (dec_false fact620) (dec_false fact621) (dec_false fact622) (dec_false fact623) (dec_false fact624) (dec_true fact625) (dec_false fact626) (dec_true fact627) (dec_true fact628) (dec_true fact629) (dec_false fact630) (dec_false fact631) (dec_false fact632) (dec_false fact633) (dec_true fact634) (dec_true fact635) (dec_false fact636)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow407 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3205139 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))), inferInstance, fact637, realises407⟩
-- 00001000000111110000110: sum(cantor-set, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness413 : (¬(TopologyByExample.TDSpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact638, fact639, fact640, fact641, fact642, fact643, fact644, fact645, fact646, fact647, fact648, fact649, fact650, fact651, fact652, fact653, fact654, fact655, fact656, fact657, fact658, fact659, fact660⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises413 : Core.studyRow ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3209232 : Nat).testBit i.val) :=
  Core.mk_realises 3209232 (dec_false fact638) (dec_false fact639) (dec_false fact640) (dec_false fact641) (dec_true fact642) (dec_false fact643) (dec_false fact644) (dec_false fact645) (dec_false fact646) (dec_false fact647) (dec_false fact648) (dec_true fact649) (dec_true fact650) (dec_true fact651) (dec_true fact652) (dec_true fact653) (dec_false fact654) (dec_false fact655) (dec_false fact656) (dec_false fact657) (dec_true fact658) (dec_true fact659) (dec_false fact660)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow413 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3209232 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact661, realises413⟩
-- 10001000000111110000110: open-extension(sum(cantor-set, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness414 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) := ⟨fact663, fact665, fact666, fact667, fact669, fact671, fact673, fact675, fact677, fact679, fact681, fact683, fact684, fact686, fact688, fact690, fact692, fact693, fact695, fact697, fact699, fact701, fact703⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises414 : Core.studyRow (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (3209233 : Nat).testBit i.val) :=
  Core.mk_realises 3209233 (dec_true fact663) (dec_false fact665) (dec_false fact666) (dec_false fact667) (dec_true fact669) (dec_false fact671) (dec_false fact673) (dec_false fact675) (dec_false fact677) (dec_false fact679) (dec_false fact681) (dec_true fact683) (dec_true fact684) (dec_true fact686) (dec_true fact688) (dec_true fact690) (dec_false fact692) (dec_false fact693) (dec_false fact695) (dec_false fact697) (dec_true fact699) (dec_true fact701) (dec_false fact703)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow414 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3209233 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))), inferInstance, fact705, realises414⟩
-- 11001000000111110000110: sum(cantor-set, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness415 : (TopologyByExample.TDSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))) ∧ (PrespectralSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) := ⟨fact662, fact706, fact707, fact708, fact668, fact670, fact672, fact674, fact676, fact678, fact680, fact682, fact709, fact685, fact687, fact689, fact691, fact710, fact694, fact696, fact698, fact700, fact702⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises415 : Core.studyRow ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3209235 : Nat).testBit i.val) :=
  Core.mk_realises 3209235 (dec_true fact662) (dec_true fact706) (dec_false fact707) (dec_false fact708) (dec_true fact668) (dec_false fact670) (dec_false fact672) (dec_false fact674) (dec_false fact676) (dec_false fact678) (dec_false fact680) (dec_true fact682) (dec_true fact709) (dec_true fact685) (dec_true fact687) (dec_true fact689) (dec_false fact691) (dec_false fact710) (dec_false fact694) (dec_false fact696) (dec_true fact698) (dec_true fact700) (dec_false fact702)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow415 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3209235 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (CofiniteTopology ℕ)), inferInstance, fact704, realises415⟩
-- 11001000000111110000001: sum(cantor-set, cofinite-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness651 : (TopologyByExample.TDSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℝ))) ∧ (T1Space ((ℕ → Bool) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(T2Space ((ℕ → Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((ℕ → Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ → Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℝ))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℝ))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℝ))) ∧ (PrespectralSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℝ))) ∧ (TopologyByExample.CoherentSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Finite ((ℕ → Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((ℕ → Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (BaireSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℝ))) := ⟨fact711, fact712, fact713, fact714, fact715, fact716, fact717, fact718, fact719, fact720, fact721, fact722, fact723, fact724, fact725, fact726, fact727, fact728, fact729, fact730, fact731, fact732, fact733⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises651 : Core.studyRow ((ℕ → Bool) ⊕ (CofiniteTopology ℝ)) = (fun i ↦ (4257811 : Nat).testBit i.val) :=
  Core.mk_realises 4257811 (dec_true fact711) (dec_true fact712) (dec_false fact713) (dec_false fact714) (dec_true fact715) (dec_false fact716) (dec_false fact717) (dec_false fact718) (dec_false fact719) (dec_false fact720) (dec_false fact721) (dec_true fact722) (dec_true fact723) (dec_true fact724) (dec_true fact725) (dec_true fact726) (dec_false fact727) (dec_false fact728) (dec_false fact729) (dec_false fact730) (dec_false fact731) (dec_false fact732) (dec_true fact733)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow651 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4257811 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (CofiniteTopology ℝ)), inferInstance, fact734, realises651⟩
-- 10000000000000000001001: sum(arens-space, product(closed-ray-bounded-rationals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness674 : (TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact735, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact746, fact747, fact748, fact749, fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises674 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (4718593 : Nat).testBit i.val) :=
  Core.mk_realises 4718593 (dec_true fact735) (dec_false fact736) (dec_false fact737) (dec_false fact738) (dec_false fact739) (dec_false fact740) (dec_false fact741) (dec_false fact742) (dec_false fact743) (dec_false fact744) (dec_false fact745) (dec_false fact746) (dec_false fact747) (dec_false fact748) (dec_false fact749) (dec_false fact750) (dec_false fact751) (dec_false fact752) (dec_false fact753) (dec_true fact754) (dec_false fact755) (dec_false fact756) (dec_true fact757)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow674 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718593 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact758, realises674⟩
-- 00001110000000000001001: sum(arens-space, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness679 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779, fact780, fact781⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises679 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (4718704 : Nat).testBit i.val) :=
  Core.mk_realises 4718704 (dec_false fact759) (dec_false fact760) (dec_false fact761) (dec_false fact762) (dec_true fact763) (dec_true fact764) (dec_true fact765) (dec_false fact766) (dec_false fact767) (dec_false fact768) (dec_false fact769) (dec_false fact770) (dec_false fact771) (dec_false fact772) (dec_false fact773) (dec_false fact774) (dec_false fact775) (dec_false fact776) (dec_false fact777) (dec_true fact778) (dec_false fact779) (dec_false fact780) (dec_true fact781)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow679 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718704 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact782, realises679⟩
-- 10001110000000000001001: product(arens-space, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness680 : (TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact128, fact131, fact133, fact135, fact137, fact140, fact139, fact143, fact145, fact147, fact149, fact151, fact153, fact155, fact157, fact159, fact161, fact163, fact165, fact167, fact169, fact171, fact783⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises680 : Core.studyRow ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4718705 : Nat).testBit i.val) :=
  Core.mk_realises 4718705 (dec_true fact128) (dec_false fact131) (dec_false fact133) (dec_false fact135) (dec_true fact137) (dec_true fact140) (dec_true fact139) (dec_false fact143) (dec_false fact145) (dec_false fact147) (dec_false fact149) (dec_false fact151) (dec_false fact153) (dec_false fact155) (dec_false fact157) (dec_false fact159) (dec_false fact161) (dec_false fact163) (dec_false fact165) (dec_true fact167) (dec_false fact169) (dec_false fact171) (dec_true fact783)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow680 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718705 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact174, realises680⟩
-- 11001110000000000001001: sum(arens-space, two-limit-sequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness681 : (TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (T1Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T2Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (Countable ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (BaireSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence))) := ⟨fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact806⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises681 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)) = (fun i ↦ (4718707 : Nat).testBit i.val) :=
  Core.mk_realises 4718707 (dec_true fact784) (dec_true fact785) (dec_false fact786) (dec_false fact787) (dec_true fact788) (dec_true fact789) (dec_true fact790) (dec_false fact791) (dec_false fact792) (dec_false fact793) (dec_false fact794) (dec_false fact795) (dec_false fact796) (dec_false fact797) (dec_false fact798) (dec_false fact799) (dec_false fact800) (dec_false fact801) (dec_false fact802) (dec_true fact803) (dec_false fact804) (dec_false fact805) (dec_true fact806)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow681 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718707 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)), inferInstance, fact807, realises681⟩
-- 00000000000101100001001: closed-extension(sum(nat-top-scott, sum(product(khalimsky-line, non-coherent-alexandrov), product(almost-disjoint-noetherian-nat, nat-upper-alexandrov))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness695 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) := ⟨Shared01.fact177, Shared01.fact183, Shared01.fact158, Shared01.fact184, Shared01.fact151, Shared01.fact187, Shared01.fact175, Shared01.fact118, Shared01.fact169, Shared01.fact121, Shared01.fact125, Shared01.fact143, Shared01.fact136, Shared01.fact162, fact808, Shared01.fact132, Shared01.fact166, Shared01.fact188, Shared01.fact153, Shared01.fact148, Shared01.fact156, Shared01.fact172, Shared01.fact122⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises695 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) = (fun i ↦ (4745216 : Nat).testBit i.val) :=
  Core.mk_realises 4745216 (dec_false Shared01.fact177) (dec_false Shared01.fact183) (dec_false Shared01.fact158) (dec_false Shared01.fact184) (dec_false Shared01.fact151) (dec_false Shared01.fact187) (dec_false Shared01.fact175) (dec_false Shared01.fact118) (dec_false Shared01.fact169) (dec_false Shared01.fact121) (dec_false Shared01.fact125) (dec_true Shared01.fact143) (dec_false Shared01.fact136) (dec_true Shared01.fact162) (dec_true fact808) (dec_false Shared01.fact132) (dec_false Shared01.fact166) (dec_false Shared01.fact188) (dec_false Shared01.fact153) (dec_true Shared01.fact148) (dec_false Shared01.fact156) (dec_false Shared01.fact172) (dec_true Shared01.fact122)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow695 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4745216 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))), inferInstance, Shared01.fact182, realises695⟩
-- 10000000000101100001001: closed-extension(sum(product(khalimsky-line, non-coherent-alexandrov), product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness696 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact809, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises696 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4745217 : Nat).testBit i.val) :=
  Core.mk_realises 4745217 (dec_true fact809) (dec_false fact812) (dec_false fact813) (dec_false fact814) (dec_false fact815) (dec_false fact816) (dec_false fact817) (dec_false fact818) (dec_false fact819) (dec_false fact820) (dec_false fact821) (dec_true fact822) (dec_false fact823) (dec_true fact824) (dec_true fact825) (dec_false fact826) (dec_false fact827) (dec_false fact828) (dec_false fact829) (dec_true fact830) (dec_false fact831) (dec_false fact832) (dec_true fact833)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow696 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4745217 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact834, realises696⟩
-- 00001000000101100001001: closed-extension(sum(product(khalimsky-line, non-coherent-alexandrov), product(almost-disjoint-noetherian-nat, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness697 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact835, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856, fact857, fact858⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises697 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (4745232 : Nat).testBit i.val) :=
  Core.mk_realises 4745232 (dec_false fact835) (dec_false fact837) (dec_false fact838) (dec_false fact839) (dec_true fact840) (dec_false fact841) (dec_false fact842) (dec_false fact843) (dec_false fact844) (dec_false fact845) (dec_false fact846) (dec_true fact847) (dec_false fact848) (dec_true fact849) (dec_true fact850) (dec_false fact851) (dec_false fact852) (dec_false fact853) (dec_false fact854) (dec_true fact855) (dec_false fact856) (dec_false fact857) (dec_true fact858)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow697 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4745232 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact859, realises697⟩
-- 10001000000101100001001: closed-extension(sum(khalimsky-line, product(poset-two-zeros, almost-disjoint-noetherian-nat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness698 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact860, fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879, fact880, fact881, fact882, fact883⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises698 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) = (fun i ↦ (4745233 : Nat).testBit i.val) :=
  Core.mk_realises 4745233 (dec_true fact860) (dec_false fact862) (dec_false fact863) (dec_false fact864) (dec_true fact865) (dec_false fact866) (dec_false fact867) (dec_false fact868) (dec_false fact869) (dec_false fact870) (dec_false fact871) (dec_true fact872) (dec_false fact873) (dec_true fact874) (dec_true fact875) (dec_false fact876) (dec_false fact877) (dec_false fact878) (dec_false fact879) (dec_true fact880) (dec_false fact881) (dec_false fact882) (dec_true fact883)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow698 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4745233 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))), inferInstance, fact884, realises698⟩
-- 00000000000111100001001: closed-extension(sum(product(poset-two-zeros, nat-top-scott), product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness699 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact885, fact889, fact890, fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact901, fact902, fact903, fact904, fact905, fact906, fact907, fact908, fact909, fact910⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises699 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4749312 : Nat).testBit i.val) :=
  Core.mk_realises 4749312 (dec_false fact885) (dec_false fact889) (dec_false fact890) (dec_false fact891) (dec_false fact892) (dec_false fact893) (dec_false fact894) (dec_false fact895) (dec_false fact896) (dec_false fact897) (dec_false fact898) (dec_true fact899) (dec_true fact900) (dec_true fact901) (dec_true fact902) (dec_false fact903) (dec_false fact904) (dec_false fact905) (dec_false fact906) (dec_true fact907) (dec_false fact908) (dec_false fact909) (dec_true fact910)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow699 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4749312 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact911, realises699⟩
-- 10000000000111100001001: closed-extension(sum(poset-two-zeros, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness700 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact912, fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact931, fact932, fact933, fact934, fact935⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises700 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4749313 : Nat).testBit i.val) :=
  Core.mk_realises 4749313 (dec_true fact912) (dec_false fact914) (dec_false fact915) (dec_false fact916) (dec_false fact917) (dec_false fact918) (dec_false fact919) (dec_false fact920) (dec_false fact921) (dec_false fact922) (dec_false fact923) (dec_true fact924) (dec_true fact925) (dec_true fact926) (dec_true fact927) (dec_false fact928) (dec_false fact929) (dec_false fact930) (dec_false fact931) (dec_true fact932) (dec_false fact933) (dec_false fact934) (dec_true fact935)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow700 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4749313 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact936, realises700⟩
-- 00001000000111100001001: closed-extension(sum(nat-top-scott, product(poset-two-zeros, almost-disjoint-noetherian-nat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness701 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact937, fact939, fact940, fact941, fact942, fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955, fact956, fact957, fact958, fact959, fact960⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises701 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) = (fun i ↦ (4749328 : Nat).testBit i.val) :=
  Core.mk_realises 4749328 (dec_false fact937) (dec_false fact939) (dec_false fact940) (dec_false fact941) (dec_true fact942) (dec_false fact943) (dec_false fact944) (dec_false fact945) (dec_false fact946) (dec_false fact947) (dec_false fact948) (dec_true fact949) (dec_true fact950) (dec_true fact951) (dec_true fact952) (dec_false fact953) (dec_false fact954) (dec_false fact955) (dec_false fact956) (dec_true fact957) (dec_false fact958) (dec_false fact959) (dec_true fact960)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow701 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4749328 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))), inferInstance, fact961, realises701⟩
-- 10001000000111100001001: closed-extension(product(poset-two-zeros, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness702 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact962, fact964, fact965, fact966, fact967, fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980, fact981, fact982, fact983, fact984, fact985⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises702 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (4749329 : Nat).testBit i.val) :=
  Core.mk_realises 4749329 (dec_true fact962) (dec_false fact964) (dec_false fact965) (dec_false fact966) (dec_true fact967) (dec_false fact968) (dec_false fact969) (dec_false fact970) (dec_false fact971) (dec_false fact972) (dec_false fact973) (dec_true fact974) (dec_true fact975) (dec_true fact976) (dec_true fact977) (dec_false fact978) (dec_false fact979) (dec_false fact980) (dec_false fact981) (dec_true fact982) (dec_false fact983) (dec_false fact984) (dec_true fact985)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow702 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4749329 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact986, realises702⟩
-- 00001110000000010001001: sum(arens-space, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness709 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact987, fact988, fact989, fact990, fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises709 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (4751472 : Nat).testBit i.val) :=
  Core.mk_realises 4751472 (dec_false fact987) (dec_false fact988) (dec_false fact989) (dec_false fact990) (dec_true fact991) (dec_true fact992) (dec_true fact993) (dec_false fact994) (dec_false fact995) (dec_false fact996) (dec_false fact997) (dec_false fact998) (dec_false fact999) (dec_false fact1000) (dec_false fact1001) (dec_true fact1002) (dec_false fact1003) (dec_false fact1004) (dec_false fact1005) (dec_true fact1006) (dec_false fact1007) (dec_false fact1008) (dec_true fact1009)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow709 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751472 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1010, realises709⟩
-- 10001110000000010001001: closed-extension(arens-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness710 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace))) := ⟨fact1011, fact1012, fact1013, fact1014, fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises710 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)) = (fun i ↦ (4751473 : Nat).testBit i.val) :=
  Core.mk_realises 4751473 (dec_true fact1011) (dec_false fact1012) (dec_false fact1013) (dec_false fact1014) (dec_true fact1015) (dec_true fact1016) (dec_true fact1017) (dec_false fact1018) (dec_false fact1019) (dec_false fact1020) (dec_false fact1021) (dec_false fact1022) (dec_false fact1023) (dec_false fact1024) (dec_false fact1025) (dec_true fact1026) (dec_false fact1027) (dec_false fact1028) (dec_false fact1029) (dec_true fact1030) (dec_false fact1031) (dec_false fact1032) (dec_true fact1033)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow710 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751473 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)), inferInstance, fact1034, realises710⟩
-- 10001110000010010001001: open-extension(arens-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness723 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))) := ⟨fact375, fact377, fact379, fact381, fact383, fact385, fact387, fact389, fact391, fact393, fact395, fact397, fact1035, fact400, fact402, fact404, fact406, fact408, fact410, fact412, fact414, fact416, fact1036⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises723 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)) = (fun i ↦ (4755569 : Nat).testBit i.val) :=
  Core.mk_realises 4755569 (dec_true fact375) (dec_false fact377) (dec_false fact379) (dec_false fact381) (dec_true fact383) (dec_true fact385) (dec_true fact387) (dec_false fact389) (dec_false fact391) (dec_false fact393) (dec_false fact395) (dec_false fact397) (dec_true fact1035) (dec_false fact400) (dec_false fact402) (dec_true fact404) (dec_false fact406) (dec_false fact408) (dec_false fact410) (dec_true fact412) (dec_false fact414) (dec_false fact416) (dec_true fact1036)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow723 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755569 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)), inferInstance, fact419, realises723⟩
-- 00000000000101110001001: closed-extension(sum(nat-top-scott, sum(khalimsky-line, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness728 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) := ⟨Shared01.fact100, Shared01.fact110, Shared01.fact74, Shared01.fact111, Shared01.fact63, Shared01.fact115, Shared01.fact98, Shared01.fact4, Shared01.fact87, Shared01.fact12, Shared01.fact17, Shared01.fact50, Shared01.fact33, Shared01.fact78, fact1037, Shared01.fact27, Shared01.fact82, Shared01.fact116, Shared01.fact66, Shared01.fact58, Shared01.fact71, Shared01.fact92, Shared01.fact13⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises728 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) = (fun i ↦ (4777984 : Nat).testBit i.val) :=
  Core.mk_realises 4777984 (dec_false Shared01.fact100) (dec_false Shared01.fact110) (dec_false Shared01.fact74) (dec_false Shared01.fact111) (dec_false Shared01.fact63) (dec_false Shared01.fact115) (dec_false Shared01.fact98) (dec_false Shared01.fact4) (dec_false Shared01.fact87) (dec_false Shared01.fact12) (dec_false Shared01.fact17) (dec_true Shared01.fact50) (dec_false Shared01.fact33) (dec_true Shared01.fact78) (dec_true fact1037) (dec_true Shared01.fact27) (dec_false Shared01.fact82) (dec_false Shared01.fact116) (dec_false Shared01.fact66) (dec_true Shared01.fact58) (dec_false Shared01.fact71) (dec_false Shared01.fact92) (dec_true Shared01.fact13)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow728 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4777984 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))), inferInstance, Shared01.fact109, realises728⟩
-- 10000000000101110001001: closed-extension(sum(khalimsky-line, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness729 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1038, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises729 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4777985 : Nat).testBit i.val) :=
  Core.mk_realises 4777985 (dec_true fact1038) (dec_false fact1040) (dec_false fact1041) (dec_false fact1042) (dec_false fact1043) (dec_false fact1044) (dec_false fact1045) (dec_false fact1046) (dec_false fact1047) (dec_false fact1048) (dec_false fact1049) (dec_true fact1050) (dec_false fact1051) (dec_true fact1052) (dec_true fact1053) (dec_true fact1054) (dec_false fact1055) (dec_false fact1056) (dec_false fact1057) (dec_true fact1058) (dec_false fact1059) (dec_false fact1060) (dec_true fact1061)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow729 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4777985 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1062, realises729⟩
-- 00001000000101110001001: closed-extension(sum(khalimsky-line, product(almost-disjoint-noetherian-nat, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness730 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084, fact1085⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises730 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (4778000 : Nat).testBit i.val) :=
  Core.mk_realises 4778000 (dec_false fact1063) (dec_false fact1064) (dec_false fact1065) (dec_false fact1066) (dec_true fact1067) (dec_false fact1068) (dec_false fact1069) (dec_false fact1070) (dec_false fact1071) (dec_false fact1072) (dec_false fact1073) (dec_true fact1074) (dec_false fact1075) (dec_true fact1076) (dec_true fact1077) (dec_true fact1078) (dec_false fact1079) (dec_false fact1080) (dec_false fact1081) (dec_true fact1082) (dec_false fact1083) (dec_false fact1084) (dec_true fact1085)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow730 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4778000 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1086, realises730⟩
-- 10001000000101110001001: closed-extension(sum(khalimsky-line, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness731 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises731 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (4778001 : Nat).testBit i.val) :=
  Core.mk_realises 4778001 (dec_true fact1087) (dec_false fact1088) (dec_false fact1089) (dec_false fact1090) (dec_true fact1091) (dec_false fact1092) (dec_false fact1093) (dec_false fact1094) (dec_false fact1095) (dec_false fact1096) (dec_false fact1097) (dec_true fact1098) (dec_false fact1099) (dec_true fact1100) (dec_true fact1101) (dec_true fact1102) (dec_false fact1103) (dec_false fact1104) (dec_false fact1105) (dec_true fact1106) (dec_false fact1107) (dec_false fact1108) (dec_true fact1109)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow731 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4778001 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact1110, realises731⟩
-- 00001000000111110001001: closed-extension(open-extension(sum(khalimsky-line, product(almost-disjoint-noetherian-nat, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness734 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1111, fact1112, fact1114, fact1118, fact1119, fact1113, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1137, fact1138, fact1139, fact1135, fact1140, fact1141⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises734 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (4782096 : Nat).testBit i.val) :=
  Core.mk_realises 4782096 (dec_false fact1111) (dec_false fact1112) (dec_false fact1114) (dec_false fact1118) (dec_true fact1119) (dec_false fact1113) (dec_false fact1120) (dec_false fact1121) (dec_false fact1122) (dec_false fact1123) (dec_false fact1124) (dec_true fact1125) (dec_true fact1126) (dec_true fact1127) (dec_true fact1128) (dec_true fact1129) (dec_false fact1130) (dec_false fact1137) (dec_false fact1138) (dec_true fact1139) (dec_false fact1135) (dec_false fact1140) (dec_true fact1141)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow734 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4782096 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1142, realises734⟩
-- 10001000000111110001001: closed-extension(open-extension(sum(khalimsky-line, almost-disjoint-noetherian-nat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness735 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact1143, fact1152, fact1154, fact1158, fact1159, fact1153, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169, fact1170, fact1173, fact1174, fact1144, fact1150, fact1175, fact1176⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises735 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) = (fun i ↦ (4782097 : Nat).testBit i.val) :=
  Core.mk_realises 4782097 (dec_true fact1143) (dec_false fact1152) (dec_false fact1154) (dec_false fact1158) (dec_true fact1159) (dec_false fact1153) (dec_false fact1160) (dec_false fact1161) (dec_false fact1162) (dec_false fact1163) (dec_false fact1164) (dec_true fact1165) (dec_true fact1166) (dec_true fact1167) (dec_true fact1168) (dec_true fact1169) (dec_false fact1170) (dec_false fact1173) (dec_false fact1174) (dec_true fact1144) (dec_false fact1150) (dec_false fact1175) (dec_true fact1176)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow735 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4782097 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))), inferInstance, fact1177, realises735⟩
-- 00000000000111111001001: closed-extension(sum(nat-top-scott, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness736 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1178, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises736 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4847616 : Nat).testBit i.val) :=
  Core.mk_realises 4847616 (dec_false fact1178) (dec_false fact1180) (dec_false fact1181) (dec_false fact1182) (dec_false fact1183) (dec_false fact1184) (dec_false fact1185) (dec_false fact1186) (dec_false fact1187) (dec_false fact1188) (dec_false fact1189) (dec_true fact1190) (dec_true fact1191) (dec_true fact1192) (dec_true fact1193) (dec_true fact1194) (dec_true fact1195) (dec_false fact1196) (dec_false fact1197) (dec_true fact1198) (dec_false fact1199) (dec_false fact1200) (dec_true fact1201)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow736 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4847616 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1202, realises736⟩
-- 10000000000111111001001: closed-extension(product(almost-disjoint-noetherian-nat, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness737 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := ⟨fact1203, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises737 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (4847617 : Nat).testBit i.val) :=
  Core.mk_realises 4847617 (dec_true fact1203) (dec_false fact1206) (dec_false fact1207) (dec_false fact1208) (dec_false fact1209) (dec_false fact1210) (dec_false fact1211) (dec_false fact1212) (dec_false fact1213) (dec_false fact1214) (dec_false fact1215) (dec_true fact1216) (dec_true fact1217) (dec_true fact1218) (dec_true fact1219) (dec_true fact1220) (dec_true fact1221) (dec_false fact1222) (dec_false fact1223) (dec_true fact1224) (dec_false fact1225) (dec_false fact1226) (dec_true fact1227)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow737 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4847617 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))), inferInstance, fact1228, realises737⟩
-- 00001000000111111001001: closed-extension(product(almost-disjoint-noetherian-nat, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness738 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1229, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises738 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (4847632 : Nat).testBit i.val) :=
  Core.mk_realises 4847632 (dec_false fact1229) (dec_false fact1231) (dec_false fact1232) (dec_false fact1233) (dec_true fact1234) (dec_false fact1235) (dec_false fact1236) (dec_false fact1237) (dec_false fact1238) (dec_false fact1239) (dec_false fact1240) (dec_true fact1241) (dec_true fact1242) (dec_true fact1243) (dec_true fact1244) (dec_true fact1245) (dec_true fact1246) (dec_false fact1247) (dec_false fact1248) (dec_true fact1249) (dec_false fact1250) (dec_false fact1251) (dec_true fact1252)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow738 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4847632 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1253, realises738⟩
-- 10001000000111111001001: closed-extension(almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness739 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat))) := ⟨fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises739 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (4847633 : Nat).testBit i.val) :=
  Core.mk_realises 4847633 (dec_true fact1254) (dec_false fact1255) (dec_false fact1256) (dec_false fact1257) (dec_true fact1258) (dec_false fact1259) (dec_false fact1260) (dec_false fact1261) (dec_false fact1262) (dec_false fact1263) (dec_false fact1264) (dec_true fact1265) (dec_true fact1266) (dec_true fact1267) (dec_true fact1268) (dec_true fact1269) (dec_true fact1270) (dec_false fact1271) (dec_false fact1272) (dec_true fact1273) (dec_false fact1274) (dec_false fact1275) (dec_true fact1276)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow739 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4847633 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact1277, realises739⟩
-- 11111110000000010101001: arens-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness740 : (TopologyByExample.TDSpace TopologyByExample.ArensSpace) ∧ (T1Space TopologyByExample.ArensSpace) ∧ (TopologyByExample.KCSpace TopologyByExample.ArensSpace) ∧ (T2Space TopologyByExample.ArensSpace) ∧ (TopologyByExample.DSpace TopologyByExample.ArensSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.ArensSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.ArensSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.ArensSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.ArensSpace)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.ArensSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.ArensSpace)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.ArensSpace)) ∧ (¬(CompactSpace TopologyByExample.ArensSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.ArensSpace)) ∧ (¬(PrespectralSpace TopologyByExample.ArensSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.ArensSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.ArensSpace)) ∧ (ZeroDimensionalSpace TopologyByExample.ArensSpace) ∧ (¬(Finite TopologyByExample.ArensSpace)) ∧ (Countable TopologyByExample.ArensSpace) ∧ (¬(FirstCountableTopology TopologyByExample.ArensSpace)) ∧ (¬(SecondCountableTopology TopologyByExample.ArensSpace)) ∧ (BaireSpace TopologyByExample.ArensSpace) := ⟨Shared03.fact67, Shared03.fact63, Shared03.fact53, Shared03.fact52, Shared03.fact64, Shared03.fact69, Shared03.fact61, Shared03.fact42, Shared03.fact68, Shared03.fact46, Shared03.fact45, Shared03.fact62, Shared03.fact58, Shared03.fact59, Shared03.fact60, Shared03.fact54, Shared03.fact66, Shared03.fact49, Shared03.fact65, Shared03.fact43, Shared03.fact41, Shared03.fact44, Shared03.fact48⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises740 : Core.studyRow (TopologyByExample.ArensSpace) = (fun i ↦ (4882559 : Nat).testBit i.val) :=
  Core.mk_realises 4882559 (dec_true Shared03.fact67) (dec_true Shared03.fact63) (dec_true Shared03.fact53) (dec_true Shared03.fact52) (dec_true Shared03.fact64) (dec_true Shared03.fact69) (dec_true Shared03.fact61) (dec_false Shared03.fact42) (dec_false Shared03.fact68) (dec_false Shared03.fact46) (dec_false Shared03.fact45) (dec_false Shared03.fact62) (dec_false Shared03.fact58) (dec_false Shared03.fact59) (dec_false Shared03.fact60) (dec_true Shared03.fact54) (dec_false Shared03.fact66) (dec_true Shared03.fact49) (dec_false Shared03.fact65) (dec_true Shared03.fact43) (dec_false Shared03.fact41) (dec_false Shared03.fact44) (dec_true Shared03.fact48)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow740 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4882559 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ArensSpace), inferInstance, Shared03.fact50, realises740⟩
-- 10001110000000000000111: product(baire-space, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness893 : (TopologyByExample.TDSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (SecondCountableTopology ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (BaireSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact1280, fact1282, fact1283, fact1284, fact1286, fact1290, fact1289, fact1296, fact1298, fact1303, fact1304, fact1306, fact1308, fact1309, fact1311, fact1312, fact1314, fact1315, fact1318, fact1321, fact1323, fact1325, fact1328⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises893 : Core.studyRow ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (7340145 : Nat).testBit i.val) :=
  Core.mk_realises 7340145 (dec_true fact1280) (dec_false fact1282) (dec_false fact1283) (dec_false fact1284) (dec_true fact1286) (dec_true fact1290) (dec_true fact1289) (dec_false fact1296) (dec_false fact1298) (dec_false fact1303) (dec_false fact1304) (dec_false fact1306) (dec_false fact1308) (dec_false fact1309) (dec_false fact1311) (dec_false fact1312) (dec_false fact1314) (dec_false fact1315) (dec_false fact1318) (dec_false fact1321) (dec_true fact1323) (dec_true fact1325) (dec_true fact1328)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow893 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340145 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1330, realises893⟩
-- 10001110000000010000111: closed-extension(baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness956 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (ℕ → ℕ))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (ℕ → ℕ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (ℕ → ℕ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (ℕ → ℕ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (ℕ → ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (ℕ → ℕ))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (ℕ → ℕ))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (ℕ → ℕ))) := ⟨fact1331, fact1332, fact1333, fact1334, fact1335, fact1338, fact1339, fact1340, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises956 : Core.studyRow (TopologyByExample.ClosedExtension (ℕ → ℕ)) = (fun i ↦ (7372913 : Nat).testBit i.val) :=
  Core.mk_realises 7372913 (dec_true fact1331) (dec_false fact1332) (dec_false fact1333) (dec_false fact1334) (dec_true fact1335) (dec_true fact1338) (dec_true fact1339) (dec_false fact1340) (dec_false fact1341) (dec_false fact1342) (dec_false fact1343) (dec_false fact1344) (dec_false fact1345) (dec_false fact1346) (dec_false fact1347) (dec_true fact1349) (dec_false fact1350) (dec_false fact1351) (dec_false fact1352) (dec_false fact1353) (dec_true fact1354) (dec_true fact1355) (dec_true fact1356)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow956 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372913 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (ℕ → ℕ)), inferInstance, fact1357, realises956⟩
-- 10001000000101110000111: closed-extension(sum(cofinite-naturals, product(discrete-naturals, cantor-set)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness993 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) := ⟨fact1358, fact1361, fact1362, fact1363, fact1364, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises993 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))) = (fun i ↦ (7399441 : Nat).testBit i.val) :=
  Core.mk_realises 7399441 (dec_true fact1358) (dec_false fact1361) (dec_false fact1362) (dec_false fact1363) (dec_true fact1364) (dec_false fact1365) (dec_false fact1366) (dec_false fact1367) (dec_false fact1368) (dec_false fact1369) (dec_false fact1370) (dec_true fact1371) (dec_false fact1372) (dec_true fact1373) (dec_true fact1374) (dec_true fact1375) (dec_false fact1376) (dec_false fact1377) (dec_false fact1378) (dec_false fact1379) (dec_true fact1380) (dec_true fact1381) (dec_true fact1382)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow993 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7399441 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))), inferInstance, fact1383, realises993⟩
-- 10001110000101110000111: closed-extension(product(discrete-naturals, cantor-set))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness995 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))) := ⟨fact564, fact569, fact571, fact573, fact575, fact1384, fact1385, fact579, fact581, fact583, fact585, fact587, fact589, fact591, fact593, fact595, fact597, fact599, fact602, fact604, fact606, fact608, fact1386⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises995 : Core.studyRow (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))) = (fun i ↦ (7399537 : Nat).testBit i.val) :=
  Core.mk_realises 7399537 (dec_true fact564) (dec_false fact569) (dec_false fact571) (dec_false fact573) (dec_true fact575) (dec_true fact1384) (dec_true fact1385) (dec_false fact579) (dec_false fact581) (dec_false fact583) (dec_false fact585) (dec_true fact587) (dec_false fact589) (dec_true fact591) (dec_true fact593) (dec_true fact595) (dec_false fact597) (dec_false fact599) (dec_false fact602) (dec_false fact604) (dec_true fact606) (dec_true fact608) (dec_true fact1386)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow995 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7399537 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))), inferInstance, fact611, realises995⟩
-- 00001000000111110000111: closed-extension(sum(cantor-set, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1003 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1387, fact1389, fact1390, fact1391, fact1392, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1003 : Core.studyRow (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7403536 : Nat).testBit i.val) :=
  Core.mk_realises 7403536 (dec_false fact1387) (dec_false fact1389) (dec_false fact1390) (dec_false fact1391) (dec_true fact1392) (dec_false fact1393) (dec_false fact1394) (dec_false fact1395) (dec_false fact1396) (dec_false fact1397) (dec_false fact1398) (dec_true fact1399) (dec_true fact1400) (dec_true fact1401) (dec_true fact1402) (dec_true fact1403) (dec_false fact1404) (dec_false fact1405) (dec_false fact1406) (dec_false fact1407) (dec_true fact1408) (dec_true fact1409) (dec_true fact1410)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1003 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7403536 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1411, realises1003⟩
-- 10001000000111110000111: closed-extension(sum(cantor-set, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1004 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1412, fact1413, fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1004 : Core.studyRow (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (7403537 : Nat).testBit i.val) :=
  Core.mk_realises 7403537 (dec_true fact1412) (dec_false fact1413) (dec_false fact1414) (dec_false fact1415) (dec_true fact1416) (dec_false fact1417) (dec_false fact1418) (dec_false fact1419) (dec_false fact1420) (dec_false fact1421) (dec_false fact1422) (dec_true fact1423) (dec_true fact1424) (dec_true fact1425) (dec_true fact1426) (dec_true fact1427) (dec_false fact1428) (dec_false fact1429) (dec_false fact1430) (dec_false fact1431) (dec_true fact1432) (dec_true fact1433) (dec_true fact1434)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1004 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7403537 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1435, realises1004⟩
-- 10001110000111110000111: open-extension(cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1006 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (CompactSpace (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (BaireSpace (TopologyByExample.OpenExtension (ℕ → Bool))) := ⟨fact1436, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1006 : Core.studyRow (TopologyByExample.OpenExtension (ℕ → Bool)) = (fun i ↦ (7403633 : Nat).testBit i.val) :=
  Core.mk_realises 7403633 (dec_true fact1436) (dec_false fact1437) (dec_false fact1438) (dec_false fact1439) (dec_true fact1440) (dec_true fact1441) (dec_true fact1442) (dec_false fact1443) (dec_false fact1444) (dec_false fact1445) (dec_false fact1446) (dec_true fact1447) (dec_true fact1448) (dec_true fact1449) (dec_true fact1450) (dec_true fact1451) (dec_false fact1452) (dec_false fact1453) (dec_false fact1454) (dec_false fact1455) (dec_true fact1456) (dec_true fact1457) (dec_true fact1458)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1006 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7403633 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (ℕ → Bool)), inferInstance, fact1459, realises1006⟩
-- 11111110000000010100111: baire-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1012 : (TopologyByExample.TDSpace (ℕ → ℕ)) ∧ (T1Space (ℕ → ℕ)) ∧ (TopologyByExample.KCSpace (ℕ → ℕ)) ∧ (T2Space (ℕ → ℕ)) ∧ (TopologyByExample.DSpace (ℕ → ℕ)) ∧ (TopologyByExample.WellFilteredSpace (ℕ → ℕ)) ∧ (TopologyByExample.SoberSpace (ℕ → ℕ)) ∧ (¬(AlexandrovDiscrete (ℕ → ℕ))) ∧ (¬(TopologyByExample.ScottTopologySpace (ℕ → ℕ))) ∧ (¬(TopologyByExample.BSpace (ℕ → ℕ))) ∧ (¬(TopologyByExample.CSpace (ℕ → ℕ))) ∧ (¬(TopologyByExample.CoreCompactSpace (ℕ → ℕ))) ∧ (¬(CompactSpace (ℕ → ℕ))) ∧ (¬(LocallyCompactSpace (ℕ → ℕ))) ∧ (¬(PrespectralSpace (ℕ → ℕ))) ∧ (TopologyByExample.CoherentSpace (ℕ → ℕ)) ∧ (¬(TopologicalSpace.NoetherianSpace (ℕ → ℕ))) ∧ (ZeroDimensionalSpace (ℕ → ℕ)) ∧ (¬(Finite (ℕ → ℕ))) ∧ (¬(Countable (ℕ → ℕ))) ∧ (FirstCountableTopology (ℕ → ℕ)) ∧ (SecondCountableTopology (ℕ → ℕ)) ∧ (BaireSpace (ℕ → ℕ)) := ⟨fact1279, fact1278, fact1336, fact1287, fact1285, fact1337, fact1288, fact1295, fact1297, fact1302, fact1301, fact1305, fact1307, fact1300, fact1310, fact1348, fact1313, fact1460, fact1317, fact1320, fact1322, fact1324, fact1327⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1012 : Core.studyRow (ℕ → ℕ) = (fun i ↦ (7503999 : Nat).testBit i.val) :=
  Core.mk_realises 7503999 (dec_true fact1279) (dec_true fact1278) (dec_true fact1336) (dec_true fact1287) (dec_true fact1285) (dec_true fact1337) (dec_true fact1288) (dec_false fact1295) (dec_false fact1297) (dec_false fact1302) (dec_false fact1301) (dec_false fact1305) (dec_false fact1307) (dec_false fact1300) (dec_false fact1310) (dec_true fact1348) (dec_false fact1313) (dec_true fact1460) (dec_false fact1317) (dec_false fact1320) (dec_true fact1322) (dec_true fact1324) (dec_true fact1327)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1012 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7503999 : Nat).testBit i.val) :=
  ⟨(ℕ → ℕ), inferInstance, fact1329, realises1012⟩
-- 11111110000101110100111: product(discrete-naturals, cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1013 : (TopologyByExample.TDSpace ((ℕ) × (ℕ → Bool))) ∧ (T1Space ((ℕ) × (ℕ → Bool))) ∧ (TopologyByExample.KCSpace ((ℕ) × (ℕ → Bool))) ∧ (T2Space ((ℕ) × (ℕ → Bool))) ∧ (TopologyByExample.DSpace ((ℕ) × (ℕ → Bool))) ∧ (TopologyByExample.WellFilteredSpace ((ℕ) × (ℕ → Bool))) ∧ (TopologyByExample.SoberSpace ((ℕ) × (ℕ → Bool))) ∧ (¬(AlexandrovDiscrete ((ℕ) × (ℕ → Bool)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ) × (ℕ → Bool)))) ∧ (¬(TopologyByExample.BSpace ((ℕ) × (ℕ → Bool)))) ∧ (¬(TopologyByExample.CSpace ((ℕ) × (ℕ → Bool)))) ∧ (TopologyByExample.CoreCompactSpace ((ℕ) × (ℕ → Bool))) ∧ (¬(CompactSpace ((ℕ) × (ℕ → Bool)))) ∧ (LocallyCompactSpace ((ℕ) × (ℕ → Bool))) ∧ (PrespectralSpace ((ℕ) × (ℕ → Bool))) ∧ (TopologyByExample.CoherentSpace ((ℕ) × (ℕ → Bool))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ) × (ℕ → Bool)))) ∧ (ZeroDimensionalSpace ((ℕ) × (ℕ → Bool))) ∧ (¬(Finite ((ℕ) × (ℕ → Bool)))) ∧ (¬(Countable ((ℕ) × (ℕ → Bool)))) ∧ (FirstCountableTopology ((ℕ) × (ℕ → Bool))) ∧ (SecondCountableTopology ((ℕ) × (ℕ → Bool))) ∧ (BaireSpace ((ℕ) × (ℕ → Bool))) := ⟨Shared03.fact663, fact614, Shared03.fact633, Shared03.fact632, Shared03.fact649, Shared03.fact665, Shared03.fact658, Shared03.fact623, Shared03.fact655, Shared03.fact624, Shared03.fact629, Shared03.fact645, Shared03.fact637, Shared03.fact653, Shared03.fact643, Shared03.fact634, Shared03.fact654, fact1461, fact601, Shared03.fact646, Shared03.fact652, Shared03.fact656, Shared03.fact628⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1013 : Core.studyRow ((ℕ) × (ℕ → Bool)) = (fun i ↦ (7530623 : Nat).testBit i.val) :=
  Core.mk_realises 7530623 (dec_true Shared03.fact663) (dec_true fact614) (dec_true Shared03.fact633) (dec_true Shared03.fact632) (dec_true Shared03.fact649) (dec_true Shared03.fact665) (dec_true Shared03.fact658) (dec_false Shared03.fact623) (dec_false Shared03.fact655) (dec_false Shared03.fact624) (dec_false Shared03.fact629) (dec_true Shared03.fact645) (dec_false Shared03.fact637) (dec_true Shared03.fact653) (dec_true Shared03.fact643) (dec_true Shared03.fact634) (dec_false Shared03.fact654) (dec_true fact1461) (dec_false fact601) (dec_false Shared03.fact646) (dec_true Shared03.fact652) (dec_true Shared03.fact656) (dec_true Shared03.fact628)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1013 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7530623 : Nat).testBit i.val) :=
  ⟨((ℕ) × (ℕ → Bool)), inferInstance, Shared03.fact664, realises1013⟩
-- 11111110000111110100111: cantor-set
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1014 : (TopologyByExample.TDSpace (ℕ → Bool)) ∧ (T1Space (ℕ → Bool)) ∧ (TopologyByExample.KCSpace (ℕ → Bool)) ∧ (T2Space (ℕ → Bool)) ∧ (TopologyByExample.DSpace (ℕ → Bool)) ∧ (TopologyByExample.WellFilteredSpace (ℕ → Bool)) ∧ (TopologyByExample.SoberSpace (ℕ → Bool)) ∧ (¬(AlexandrovDiscrete (ℕ → Bool))) ∧ (¬(TopologyByExample.ScottTopologySpace (ℕ → Bool))) ∧ (¬(TopologyByExample.BSpace (ℕ → Bool))) ∧ (¬(TopologyByExample.CSpace (ℕ → Bool))) ∧ (TopologyByExample.CoreCompactSpace (ℕ → Bool)) ∧ (CompactSpace (ℕ → Bool)) ∧ (LocallyCompactSpace (ℕ → Bool)) ∧ (PrespectralSpace (ℕ → Bool)) ∧ (TopologyByExample.CoherentSpace (ℕ → Bool)) ∧ (¬(TopologicalSpace.NoetherianSpace (ℕ → Bool))) ∧ (ZeroDimensionalSpace (ℕ → Bool)) ∧ (¬(Finite (ℕ → Bool))) ∧ (¬(Countable (ℕ → Bool))) ∧ (FirstCountableTopology (ℕ → Bool)) ∧ (SecondCountableTopology (ℕ → Bool)) ∧ (BaireSpace (ℕ → Bool)) := ⟨Shared03.fact80, Shared03.fact79, Shared03.fact87, Shared03.fact86, Shared03.fact101, Shared03.fact114, Shared03.fact113, Shared03.fact75, Shared03.fact112, Shared03.fact82, Shared03.fact81, Shared03.fact99, Shared03.fact91, Shared03.fact97, Shared03.fact98, Shared03.fact88, Shared03.fact111, Shared03.fact93, Shared03.fact102, Shared03.fact100, Shared03.fact106, Shared03.fact110, Shared03.fact85⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1014 : Core.studyRow (ℕ → Bool) = (fun i ↦ (7534719 : Nat).testBit i.val) :=
  Core.mk_realises 7534719 (dec_true Shared03.fact80) (dec_true Shared03.fact79) (dec_true Shared03.fact87) (dec_true Shared03.fact86) (dec_true Shared03.fact101) (dec_true Shared03.fact114) (dec_true Shared03.fact113) (dec_false Shared03.fact75) (dec_false Shared03.fact112) (dec_false Shared03.fact82) (dec_false Shared03.fact81) (dec_true Shared03.fact99) (dec_true Shared03.fact91) (dec_true Shared03.fact97) (dec_true Shared03.fact98) (dec_true Shared03.fact88) (dec_false Shared03.fact111) (dec_true Shared03.fact93) (dec_false Shared03.fact102) (dec_false Shared03.fact100) (dec_true Shared03.fact106) (dec_true Shared03.fact110) (dec_true Shared03.fact85)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1014 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7534719 : Nat).testBit i.val) :=
  ⟨(ℕ → Bool), inferInstance, Shared03.fact109, realises1014⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
