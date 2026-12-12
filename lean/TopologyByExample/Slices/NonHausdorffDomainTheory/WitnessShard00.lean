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
import TopologyByExample.Theorems.HurewiczCubeSimplex
import TopologyByExample.Theorems.HurewiczSingKan
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.KanHomotopyAbelian
import TopologyByExample.Theorems.KanHomotopyGroup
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
private noncomputable abbrev sp60 := (ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp61 := (ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp62 := (ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp63 := TopologyByExample.OpenExtension (ℕ → Bool)
private noncomputable abbrev sp64 := TopologyByExample.ClosedExtension (ℕ → ℕ)
private noncomputable abbrev sp65 := (TopologyByExample.ArensSpace) × (ℚ)
private theorem fact0 : TopologyByExample.TDSpace (sp51) :=
  propLogic27 _ _ _ Shared03.fact818 Shared02.fact443 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1 : TopologyByExample.TDSpace (sp36) :=
  propLogic42 _ _ fact0 («conditional_rule.open-extension-t-d» (X := (sp51)))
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
  propLogic44 _ («conditional_rule.open-extension-not-t1» (X := (sp51)))
private theorem fact6 : ¬(TopologyByExample.KCSpace (sp36)) :=
  have _h14 : Nonempty (sp51) := condition4
  propLogic44 _ («conditional_rule.open-extension-not-kc-space» (X := (sp51)))
private theorem fact7 : ¬(T2Space (sp36)) :=
  have _h17 : Nonempty (sp51) := condition4
  propLogic44 _ («conditional_rule.open-extension-not-t2» (X := (sp51)))
private theorem fact8 : TopologyByExample.DSpace (sp51) :=
  propLogic27 _ _ _ Shared03.fact830 Shared02.fact431 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact9 : TopologyByExample.DSpace (sp36) :=
  propLogic42 _ _ fact8 («conditional_rule.open-extension-d-space» (X := (sp51)))
private theorem fact10 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  have _h25 : Nonempty TopologyByExample.Telophase := condition2
  have _h26 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  propLogic62 _ _ _ _ _ Shared02.fact437 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact11 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic41 _ _ fact10 («conditional_rule.open-extension-well-filtered» (X := (sp51)))
private theorem fact12 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  have _h31 : Nonempty TopologyByExample.Telophase := condition2
  have _h32 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  propLogic59 _ _ _ Shared02.fact441 («conditional_rule.product-sober» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact13 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic41 _ _ fact12 («conditional_rule.open-extension-sober» (X := (sp51)))
private theorem fact14 : ¬(AlexandrovDiscrete (sp51)) :=
  have _h37 : Nonempty TopologyByExample.Telophase := condition2
  have _h38 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  propLogic59 _ _ _ Shared03.fact335 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact15 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic41 _ _ fact14 («conditional_rule.open-extension-alexandrov» (X := (sp51)))
private theorem fact16 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  have _h43 : Nonempty TopologyByExample.Telophase := condition2
  have _h44 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  propLogic62 _ _ _ _ _ Shared01.fact18 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact17 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic41 _ _ fact16 («conditional_rule.open-extension-scott» (X := (sp51)))
private theorem fact18 : ¬(TopologyByExample.BSpace (sp51)) :=
  have _h49 : Nonempty TopologyByExample.Telophase := condition2
  have _h50 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  propLogic59 _ _ _ Shared03.fact340 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact19 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic41 _ _ fact18 («conditional_rule.open-extension-b-space» (X := (sp51)))
private theorem fact20 : ¬(TopologyByExample.CSpace (sp51)) :=
  have _h55 : Nonempty TopologyByExample.Telophase := condition2
  have _h56 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  propLogic59 _ _ _ Shared03.fact339 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact21 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic41 _ _ fact20 («conditional_rule.open-extension-c-space» (X := (sp51)))
private theorem fact22 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic27 _ _ _ Shared03.fact828 Shared03.fact357 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact23 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic42 _ _ fact22 («conditional_rule.open-extension-core-compact» (X := (sp51)))
private theorem fact24 : CompactSpace (sp36) :=
  propLogic31 _ («conditional_rule.open-extension-compact» (X := (sp51)))
private theorem fact25 : LocallyCompactSpace (sp51) :=
  propLogic27 _ _ _ Shared03.fact827 Shared03.fact356 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact26 : LocallyCompactSpace (sp36) :=
  propLogic42 _ _ fact25 («conditional_rule.open-extension-locally-compact» (X := (sp51)))
private theorem fact27 : ¬(PrespectralSpace (sp51)) :=
  have _h71 : Nonempty TopologyByExample.Telophase := condition2
  have _h72 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  propLogic61 _ _ _ Shared03.fact809 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact28 : ¬(PrespectralSpace (sp36)) :=
  propLogic41 _ _ fact27 («conditional_rule.open-extension-compact-open-basis» (X := (sp51)))
private theorem fact29 : ¬(TopologyByExample.CoherentSpace (sp51)) :=
  have _h77 : Nonempty TopologyByExample.Telophase := condition2
  have _h78 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  propLogic57 _ _ _ _ _ Shared03.fact822 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact30 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  propLogic41 _ _ fact29 («conditional_rule.open-extension-coherent» (X := (sp51)))
private theorem fact31 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  have _h83 : Nonempty TopologyByExample.Telophase := condition2
  have _h84 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  propLogic61 _ _ _ Shared02.fact1098 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact32 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic41 _ _ fact31 («conditional_rule.open-extension-noetherian» (X := (sp51)))
private theorem fact33 : ¬(ZeroDimensionalSpace (sp36)) :=
  have _h88 : Nonempty (sp51) := condition4
  propLogic44 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp51)))
private theorem fact34 : ¬(Finite (sp51)) :=
  have _h92 : Nonempty TopologyByExample.Telophase := condition2
  have _h93 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  propLogic59 _ _ _ Shared01.fact14 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact35 : ¬(Finite (sp36)) :=
  propLogic41 _ _ fact34 («conditional_rule.open-extension-finite» (X := (sp51)))
private theorem fact36 : ¬(Countable (sp51)) :=
  have _h98 : Nonempty TopologyByExample.Telophase := condition2
  have _h99 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  propLogic61 _ _ _ Shared02.fact1093 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact37 : ¬(Countable (sp36)) :=
  propLogic41 _ _ fact36 («conditional_rule.open-extension-countable» (X := (sp51)))
private theorem fact38 : ¬(FirstCountableTopology (sp51)) :=
  have _h104 : Nonempty TopologyByExample.Telophase := condition2
  propLogic38 _ _ Shared03.fact334 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact39 : ¬(FirstCountableTopology (sp36)) :=
  propLogic41 _ _ fact38 («conditional_rule.open-extension-first-countable» (X := (sp51)))
private theorem fact40 : ¬(SecondCountableTopology (sp51)) :=
  have _h109 : Nonempty TopologyByExample.Telophase := condition2
  propLogic38 _ _ Shared03.fact367 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact41 : ¬(SecondCountableTopology (sp36)) :=
  propLogic41 _ _ fact40 («conditional_rule.open-extension-second-countable» (X := (sp51)))
private theorem fact42 : ¬(BaireSpace (sp51)) :=
  have _h114 : Nonempty TopologyByExample.Telophase := condition2
  have _h115 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  propLogic56 _ _ _ _ _ _ _ Shared03.fact342 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact43 : ¬(BaireSpace (sp36)) :=
  propLogic41 _ _ fact42 («conditional_rule.open-extension-baire» (X := (sp51)))
private theorem fact44 : T0Space (sp51) :=
  propLogic27 _ _ _ Shared03.fact847 Shared03.fact372 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact45 : T0Space (sp36) :=
  propLogic42 _ _ fact44 («conditional_rule.open-extension-t0» (X := (sp51)))
private theorem fact46 : T1Space (sp51) :=
  propLogic27 _ _ _ Shared03.fact817 Shared03.fact371 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact47 : ¬(TopologyByExample.KCSpace (sp51)) :=
  have _h125 : Nonempty TopologyByExample.Telophase := condition2
  have _h126 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  propLogic58 _ _ _ Shared02.fact438 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact48 : ¬(T2Space (sp51)) :=
  have _h129 : Nonempty TopologyByExample.Telophase := condition2
  have _h130 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  propLogic59 _ _ _ Shared02.fact454 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact49 : CompactSpace (sp51) :=
  propLogic27 _ _ _ Shared03.fact824 Shared03.fact349 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact50 : ¬(ZeroDimensionalSpace (sp51)) :=
  have _h135 : Nonempty TopologyByExample.Telophase := condition2
  have _h136 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  propLogic59 _ _ _ Shared02.fact458 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact51 : TopologyByExample.TDSpace (sp22) :=
  propLogic42 _ _ Shared02.fact445 («conditional_rule.open-extension-t-d» (X := (sp39)))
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
  propLogic44 _ («conditional_rule.open-extension-not-t1» (X := (sp39)))
private theorem fact55 : ¬(TopologyByExample.KCSpace (sp22)) :=
  have _h148 : Nonempty (sp39) := condition53
  propLogic44 _ («conditional_rule.open-extension-not-kc-space» (X := (sp39)))
private theorem fact56 : ¬(T2Space (sp22)) :=
  have _h151 : Nonempty (sp39) := condition53
  propLogic44 _ («conditional_rule.open-extension-not-t2» (X := (sp39)))
private theorem fact57 : TopologyByExample.DSpace (sp22) :=
  propLogic42 _ _ Shared02.fact434 («conditional_rule.open-extension-d-space» (X := (sp39)))
private theorem fact58 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic41 _ _ Shared02.fact456 («conditional_rule.open-extension-well-filtered» (X := (sp39)))
private theorem fact59 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic41 _ _ Shared02.fact442 («conditional_rule.open-extension-sober» (X := (sp39)))
private theorem fact60 : ¬(AlexandrovDiscrete (sp39)) :=
  have _h161 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  have _h162 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition52
  propLogic48 _ _ _ Shared03.fact335 («conditional_rule.product-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact61 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic41 _ _ fact60 («conditional_rule.open-extension-alexandrov» (X := (sp39)))
private theorem fact62 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  have _h167 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  have _h168 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition52
  propLogic50 _ _ _ _ _ Shared01.fact18 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact63 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic41 _ _ fact62 («conditional_rule.open-extension-scott» (X := (sp39)))
private theorem fact64 : ¬(TopologyByExample.BSpace (sp39)) :=
  have _h173 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  have _h174 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition52
  propLogic48 _ _ _ Shared03.fact340 («conditional_rule.product-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact65 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic41 _ _ fact64 («conditional_rule.open-extension-b-space» (X := (sp39)))
private theorem fact66 : ¬(TopologyByExample.CSpace (sp39)) :=
  have _h179 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  have _h180 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition52
  propLogic48 _ _ _ Shared03.fact339 («conditional_rule.product-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact67 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic41 _ _ fact66 («conditional_rule.open-extension-c-space» (X := (sp39)))
private theorem fact68 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic42 _ _ Shared02.fact429 («conditional_rule.open-extension-core-compact» (X := (sp39)))
private theorem fact69 : CompactSpace (sp22) :=
  propLogic31 _ («conditional_rule.open-extension-compact» (X := (sp39)))
private theorem fact70 : LocallyCompactSpace (sp22) :=
  propLogic42 _ _ Shared02.fact440 («conditional_rule.open-extension-locally-compact» (X := (sp39)))
private theorem fact71 : PrespectralSpace (sp22) :=
  propLogic42 _ _ Shared02.fact424 («conditional_rule.open-extension-compact-open-basis» (X := (sp39)))
private theorem fact72 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic41 _ _ Shared02.fact421 («conditional_rule.open-extension-coherent» (X := (sp39)))
private theorem fact73 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  have _h195 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  have _h196 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition52
  propLogic51 _ _ _ Shared03.fact409 («conditional_rule.product-noetherian» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact74 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic41 _ _ fact73 («conditional_rule.open-extension-noetherian» (X := (sp39)))
private theorem fact75 : ¬(ZeroDimensionalSpace (sp22)) :=
  have _h200 : Nonempty (sp39) := condition53
  propLogic44 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp39)))
private theorem fact76 : ¬(Finite (sp39)) :=
  have _h204 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  have _h205 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition52
  propLogic48 _ _ _ Shared01.fact14 («conditional_rule.product-finite» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact77 : ¬(Finite (sp22)) :=
  propLogic41 _ _ fact76 («conditional_rule.open-extension-finite» (X := (sp39)))
private theorem fact78 : ¬(Countable (sp39)) :=
  have _h210 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  have _h211 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition52
  propLogic51 _ _ _ Shared03.fact398 («conditional_rule.product-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact79 : ¬(Countable (sp22)) :=
  propLogic41 _ _ fact78 («conditional_rule.open-extension-countable» (X := (sp39)))
private theorem fact80 : ¬(FirstCountableTopology (sp22)) :=
  propLogic41 _ _ Shared02.fact436 («conditional_rule.open-extension-first-countable» (X := (sp39)))
private theorem fact81 : ¬(SecondCountableTopology (sp39)) :=
  have _h218 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition52
  propLogic38 _ _ Shared03.fact367 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact82 : ¬(SecondCountableTopology (sp22)) :=
  propLogic41 _ _ fact81 («conditional_rule.open-extension-second-countable» (X := (sp39)))
private theorem fact83 : ¬(BaireSpace (sp22)) :=
  propLogic41 _ _ Shared02.fact419 («conditional_rule.open-extension-baire» (X := (sp39)))
private theorem fact84 : T0Space (sp22) :=
  propLogic42 _ _ Shared02.fact448 («conditional_rule.open-extension-t0» (X := (sp39)))
private theorem fact85 : CompactSpace (sp39) :=
  propLogic24 _ _ _ Shared03.fact349 Shared03.fact393 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact86 : TopologyByExample.TDSpace (sp60) :=
  propLogic69 _ _ _ Shared02.fact10 Shared02.fact443 («conditional_rule.sum-t-d» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact87 : T1Space (sp60) :=
  propLogic69 _ _ _ Shared02.fact9 Shared03.fact371 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact88 : ¬(TopologyByExample.KCSpace (sp60)) :=
  propLogic59 _ _ _ Shared02.fact438 («conditional_rule.sum-kc-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact89 : ¬(T2Space (sp60)) :=
  propLogic59 _ _ _ Shared02.fact454 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact90 : TopologyByExample.DSpace (sp60) :=
  propLogic69 _ _ _ Shared02.fact31 Shared02.fact431 («conditional_rule.sum-d-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact91 : ¬(TopologyByExample.WellFilteredSpace (sp60)) :=
  propLogic59 _ _ _ Shared02.fact437 («conditional_rule.sum-well-filtered» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact92 : ¬(TopologyByExample.SoberSpace (sp60)) :=
  propLogic59 _ _ _ Shared02.fact441 («conditional_rule.sum-sober» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact93 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic59 _ _ _ Shared03.fact335 («conditional_rule.sum-alexandrov» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact94 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic59 _ _ _ Shared01.fact18 («conditional_rule.sum-scott» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact95 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic59 _ _ _ Shared03.fact340 («conditional_rule.sum-b-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact96 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic59 _ _ _ Shared03.fact339 («conditional_rule.sum-c-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact97 : TopologyByExample.CoreCompactSpace (sp60) :=
  propLogic69 _ _ _ Shared02.fact29 Shared03.fact357 («conditional_rule.sum-core-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact98 : CompactSpace (sp60) :=
  propLogic69 _ _ _ Shared02.fact21 Shared03.fact349 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact99 : LocallyCompactSpace (sp60) :=
  propLogic69 _ _ _ Shared02.fact27 Shared03.fact356 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact100 : PrespectralSpace (sp60) :=
  propLogic69 _ _ _ Shared02.fact28 Shared03.fact352 («conditional_rule.sum-compact-open-basis» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact101 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic69 _ _ _ Shared02.fact18 Shared01.fact6 («conditional_rule.sum-coherent» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact102 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic61 _ _ _ Shared02.fact41 («conditional_rule.sum-noetherian» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact103 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic59 _ _ _ Shared02.fact458 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact104 : ¬(Finite (sp60)) :=
  propLogic59 _ _ _ Shared01.fact14 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact105 : ¬(Countable (sp60)) :=
  propLogic61 _ _ _ Shared02.fact30 («conditional_rule.sum-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact106 : ¬(FirstCountableTopology (sp60)) :=
  propLogic59 _ _ _ Shared03.fact334 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact107 : ¬(SecondCountableTopology (sp60)) :=
  propLogic59 _ _ _ Shared03.fact367 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact108 : ¬(BaireSpace (sp60)) :=
  propLogic59 _ _ _ Shared03.fact342 («conditional_rule.sum-baire» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact109 : T0Space (sp60) :=
  propLogic69 _ _ _ Shared02.fact39 Shared03.fact372 («conditional_rule.sum-t0» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact110 : TopologyByExample.TDSpace (sp38) :=
  propLogic69 _ _ _ Shared00.fact27 Shared03.fact893 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact111 : ¬(T1Space (sp38)) :=
  propLogic59 _ _ _ Shared03.fact897 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact112 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic59 _ _ _ Shared03.fact885 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact113 : ¬(T2Space (sp38)) :=
  propLogic59 _ _ _ Shared03.fact899 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact114 : ¬(TopologyByExample.DSpace (sp38)) :=
  propLogic59 _ _ _ Shared03.fact880 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact115 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic59 _ _ _ Shared03.fact900 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact116 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic59 _ _ _ Shared03.fact892 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact117 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic61 _ _ _ Shared00.fact2 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact118 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic61 _ _ _ Shared00.fact28 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact119 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic61 _ _ _ Shared00.fact6 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact120 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic61 _ _ _ Shared00.fact5 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact121 : ¬(TopologyByExample.CoreCompactSpace (sp38)) :=
  propLogic61 _ _ _ Shared00.fact22 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact122 : ¬(CompactSpace (sp38)) :=
  propLogic61 _ _ _ Shared00.fact18 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact123 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic61 _ _ _ Shared00.fact19 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact124 : ¬(PrespectralSpace (sp38)) :=
  propLogic61 _ _ _ Shared00.fact20 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact125 : ¬(TopologyByExample.CoherentSpace (sp38)) :=
  propLogic59 _ _ _ Shared03.fact868 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact126 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic61 _ _ _ Shared00.fact26 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact127 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic59 _ _ _ Shared03.fact903 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact128 : ¬(Finite (sp38)) :=
  propLogic61 _ _ _ Shared00.fact25 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact129 : Countable (sp38) :=
  propLogic69 _ _ _ Shared00.fact3 Shared03.fact879 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact130 : ¬(FirstCountableTopology (sp38)) :=
  propLogic61 _ _ _ Shared00.fact1 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact131 : ¬(SecondCountableTopology (sp38)) :=
  propLogic61 _ _ _ Shared00.fact4 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact132 : ¬(BaireSpace (sp38)) :=
  propLogic59 _ _ _ Shared03.fact865 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact133 : T0Space (sp38) :=
  propLogic69 _ _ _ Shared00.fact10 Shared03.fact895 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact134 : TopologyByExample.TDSpace (sp41) :=
  propLogic90 _ _ _ Shared01.fact694 Shared00.fact547 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp48)))
private theorem fact135 : ¬(T1Space (sp41)) :=
  propLogic91 _ _ _ Shared00.fact555 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp48)))
private theorem fact136 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic91 _ _ _ Shared00.fact537 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp48)))
private theorem fact137 : ¬(T2Space (sp41)) :=
  propLogic91 _ _ _ Shared00.fact561 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp48)))
private theorem fact138 : TopologyByExample.DSpace (sp41) :=
  propLogic90 _ _ _ Shared01.fact690 Shared00.fact532 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp48)))
private theorem fact139 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic91 _ _ _ Shared00.fact562 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp48)))
private theorem fact140 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic91 _ _ _ Shared00.fact542 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp48)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition141 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h339 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h339
private theorem fact142 : ¬(AlexandrovDiscrete (sp48)) :=
  have _h340 : Nonempty TopologyByExample.PosetTwoZeros := condition141
  have _h341 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  propLogic59 _ _ _ Shared03.fact335 («conditional_rule.product-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact143 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic91 _ _ _ fact142 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp48)))
private theorem fact144 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  have _h346 : Nonempty TopologyByExample.PosetTwoZeros := condition141
  have _h347 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  propLogic62 _ _ _ _ _ Shared01.fact18 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact145 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic91 _ _ _ fact144 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp48)))
private theorem fact146 : ¬(TopologyByExample.BSpace (sp48)) :=
  have _h352 : Nonempty TopologyByExample.PosetTwoZeros := condition141
  have _h353 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  propLogic59 _ _ _ Shared03.fact340 («conditional_rule.product-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact147 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic91 _ _ _ fact146 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp48)))
private theorem fact148 : ¬(TopologyByExample.CSpace (sp48)) :=
  have _h358 : Nonempty TopologyByExample.PosetTwoZeros := condition141
  have _h359 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  propLogic59 _ _ _ Shared03.fact339 («conditional_rule.product-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact149 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic91 _ _ _ fact148 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp48)))
private theorem fact150 : ¬(TopologyByExample.CoreCompactSpace (sp41)) :=
  propLogic92 _ _ _ Shared01.fact688 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp48)))
private theorem fact151 : ¬(CompactSpace (sp41)) :=
  propLogic92 _ _ _ Shared01.fact679 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp48)))
private theorem fact152 : ¬(LocallyCompactSpace (sp41)) :=
  propLogic92 _ _ _ Shared02.fact693 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp48)))
private theorem fact153 : ¬(PrespectralSpace (sp41)) :=
  propLogic92 _ _ _ Shared01.fact680 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp48)))
private theorem fact154 : ¬(TopologyByExample.CoherentSpace (sp41)) :=
  propLogic91 _ _ _ Shared00.fact518 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp48)))
private theorem fact155 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  have _h374 : Nonempty TopologyByExample.PosetTwoZeros := condition141
  have _h375 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  propLogic61 _ _ _ Shared03.fact322 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact156 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic91 _ _ _ fact155 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp48)))
private theorem fact157 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic91 _ _ _ Shared00.fact565 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp48)))
private theorem fact158 : ¬(Finite (sp48)) :=
  have _h382 : Nonempty TopologyByExample.PosetTwoZeros := condition141
  have _h383 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  propLogic59 _ _ _ Shared01.fact14 («conditional_rule.product-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact159 : ¬(Finite (sp41)) :=
  propLogic91 _ _ _ fact158 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp48)))
private theorem fact160 : Countable (sp48) :=
  propLogic27 _ _ _ Shared03.fact315 Shared03.fact362 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact161 : Countable (sp41) :=
  propLogic90 _ _ _ Shared02.fact688 fact160 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp48)))
private theorem fact162 : ¬(FirstCountableTopology (sp41)) :=
  propLogic91 _ _ _ Shared00.fact534 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp48)))
private theorem fact163 : ¬(SecondCountableTopology (sp41)) :=
  propLogic91 _ _ _ Shared00.fact540 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp48)))
private theorem fact164 : ¬(BaireSpace (sp41)) :=
  propLogic91 _ _ _ Shared00.fact516 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp48)))
private theorem fact165 : T0Space (sp41) :=
  propLogic90 _ _ _ Shared02.fact722 Shared00.fact549 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp48)))
private theorem fact166 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic51 _ _ _ Shared02.fact766 («conditional_rule.sum-t-d» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact167 : ¬(T1Space (sp34)) :=
  propLogic51 _ _ _ Shared02.fact769 («conditional_rule.sum-t1» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact168 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic51 _ _ _ Shared02.fact757 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact169 : ¬(T2Space (sp34)) :=
  propLogic51 _ _ _ Shared02.fact771 («conditional_rule.sum-t2» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact170 : TopologyByExample.DSpace (sp65) :=
  propLogic24 _ _ _ Shared00.fact24 Shared01.fact690 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact171 : TopologyByExample.DSpace (sp34) :=
  propLogic67 _ _ _ fact170 Shared02.fact751 («conditional_rule.sum-d-space» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact172 : TopologyByExample.SoberSpace (sp65) :=
  propLogic24 _ _ _ Shared00.fact21 Shared01.fact687 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact173 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic4 _ _ fact172 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp65)))
private theorem fact174 : TopologyByExample.WellFilteredSpace (sp34) :=
  propLogic67 _ _ _ fact173 Shared02.fact772 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact175 : TopologyByExample.SoberSpace (sp34) :=
  propLogic67 _ _ _ fact172 Shared02.fact765 («conditional_rule.sum-sober» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition176 : Nonempty TopologyByExample.ArensSpace := by
  have h420 : Nonempty TopologyByExample.ArensSpace := inferInstance
  exact h420
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition177 : Nonempty ℚ := by
  have h422 : Nonempty ℚ := inferInstance
  exact h422
private theorem fact178 : ¬(AlexandrovDiscrete (sp65)) :=
  have _h421 : Nonempty TopologyByExample.ArensSpace := condition176
  have _h423 : Nonempty ℚ := condition177
  propLogic48 _ _ _ Shared00.fact2 («conditional_rule.product-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact179 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic48 _ _ _ fact178 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact180 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  have _h428 : Nonempty TopologyByExample.ArensSpace := condition176
  have _h429 : Nonempty ℚ := condition177
  propLogic50 _ _ _ _ _ Shared00.fact28 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact181 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic48 _ _ _ fact180 («conditional_rule.sum-scott» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact182 : ¬(TopologyByExample.BSpace (sp65)) :=
  have _h434 : Nonempty TopologyByExample.ArensSpace := condition176
  have _h435 : Nonempty ℚ := condition177
  propLogic48 _ _ _ Shared00.fact6 («conditional_rule.product-b-space» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact183 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic48 _ _ _ fact182 («conditional_rule.sum-b-space» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact184 : ¬(TopologyByExample.CSpace (sp65)) :=
  have _h440 : Nonempty TopologyByExample.ArensSpace := condition176
  have _h441 : Nonempty ℚ := condition177
  propLogic48 _ _ _ Shared00.fact5 («conditional_rule.product-c-space» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact185 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic48 _ _ _ fact184 («conditional_rule.sum-c-space» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact186 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  have _h446 : Nonempty TopologyByExample.ArensSpace := condition176
  have _h447 : Nonempty ℚ := condition177
  propLogic48 _ _ _ Shared00.fact22 («conditional_rule.product-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact187 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic48 _ _ _ fact186 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact188 : ¬(CompactSpace (sp65)) :=
  have _h452 : Nonempty TopologyByExample.ArensSpace := condition176
  have _h453 : Nonempty ℚ := condition177
  propLogic48 _ _ _ Shared00.fact18 («conditional_rule.product-compact» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact189 : ¬(CompactSpace (sp34)) :=
  propLogic48 _ _ _ fact188 («conditional_rule.sum-compact» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact190 : ¬(LocallyCompactSpace (sp65)) :=
  have _h458 : Nonempty TopologyByExample.ArensSpace := condition176
  have _h459 : Nonempty ℚ := condition177
  propLogic49 _ _ _ Shared00.fact19 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact191 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic48 _ _ _ fact190 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact192 : ¬(PrespectralSpace (sp65)) :=
  have _h464 : Nonempty TopologyByExample.ArensSpace := condition176
  have _h465 : Nonempty ℚ := condition177
  propLogic48 _ _ _ Shared00.fact20 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact193 : ¬(PrespectralSpace (sp34)) :=
  propLogic48 _ _ _ fact192 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact194 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic51 _ _ _ Shared02.fact740 («conditional_rule.sum-coherent» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact195 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  have _h472 : Nonempty TopologyByExample.ArensSpace := condition176
  have _h473 : Nonempty ℚ := condition177
  propLogic48 _ _ _ Shared00.fact26 («conditional_rule.product-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact196 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic48 _ _ _ fact195 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact197 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic51 _ _ _ Shared02.fact775 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact198 : ¬(Finite (sp65)) :=
  have _h480 : Nonempty TopologyByExample.ArensSpace := condition176
  have _h481 : Nonempty ℚ := condition177
  propLogic48 _ _ _ Shared00.fact25 («conditional_rule.product-finite» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact199 : ¬(Finite (sp34)) :=
  propLogic48 _ _ _ fact198 («conditional_rule.sum-finite» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact200 : Countable (sp65) :=
  propLogic24 _ _ _ Shared00.fact3 Shared02.fact688 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact201 : Countable (sp34) :=
  propLogic67 _ _ _ fact200 Shared02.fact749 («conditional_rule.sum-countable» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact202 : ¬(FirstCountableTopology (sp65)) :=
  have _h490 : Nonempty ℚ := condition177
  propLogic38 _ _ Shared00.fact1 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact203 : ¬(FirstCountableTopology (sp34)) :=
  propLogic48 _ _ _ fact202 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact204 : ¬(SecondCountableTopology (sp65)) :=
  have _h495 : Nonempty ℚ := condition177
  propLogic38 _ _ Shared00.fact4 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact205 : ¬(SecondCountableTopology (sp34)) :=
  propLogic48 _ _ _ fact204 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact206 : ¬(BaireSpace (sp65)) :=
  have _h500 : Nonempty TopologyByExample.ArensSpace := condition176
  have _h501 : Nonempty ℚ := condition177
  propLogic66 _ _ _ _ _ _ _ Shared02.fact694 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact207 : ¬(BaireSpace (sp34)) :=
  propLogic48 _ _ _ fact206 («conditional_rule.sum-baire» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact208 : T0Space (sp65) :=
  propLogic24 _ _ _ Shared00.fact10 Shared02.fact722 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact209 : T0Space (sp34) :=
  propLogic67 _ _ _ fact208 Shared02.fact768 («conditional_rule.sum-t0» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact210 : TopologyByExample.TDSpace (sp50) :=
  propLogic24 _ _ _ Shared00.fact27 Shared03.fact457 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact211 : TopologyByExample.TDSpace (sp43) :=
  propLogic90 _ _ _ Shared01.fact694 fact210 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp50)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition212 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h515 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h515
private theorem fact213 : ¬(T1Space (sp50)) :=
  have _h514 : Nonempty TopologyByExample.ArensSpace := condition176
  have _h516 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition212
  propLogic51 _ _ _ Shared03.fact602 («conditional_rule.product-t1» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact214 : ¬(T1Space (sp43)) :=
  propLogic91 _ _ _ fact213 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp50)))
private theorem fact215 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have _h521 : Nonempty TopologyByExample.ArensSpace := condition176
  have _h522 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition212
  propLogic54 _ _ _ Shared01.fact222 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact216 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic91 _ _ _ fact215 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp50)))
private theorem fact217 : ¬(T2Space (sp50)) :=
  have _h527 : Nonempty TopologyByExample.ArensSpace := condition176
  have _h528 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition212
  propLogic51 _ _ _ Shared01.fact229 («conditional_rule.product-t2» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact218 : ¬(T2Space (sp43)) :=
  propLogic91 _ _ _ fact217 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp50)))
private theorem fact219 : TopologyByExample.DSpace (sp50) :=
  propLogic24 _ _ _ Shared00.fact24 Shared03.fact430 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact220 : TopologyByExample.DSpace (sp43) :=
  propLogic90 _ _ _ Shared01.fact690 fact219 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp50)))
private theorem fact221 : TopologyByExample.SoberSpace (sp50) :=
  propLogic24 _ _ _ Shared00.fact21 Shared03.fact431 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact222 : TopologyByExample.WellFilteredSpace (sp50) :=
  propLogic4 _ _ fact221 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp50)))
private theorem fact223 : TopologyByExample.WellFilteredSpace (sp43) :=
  propLogic90 _ _ _ Shared01.fact698 fact222 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp50)))
private theorem fact224 : TopologyByExample.SoberSpace (sp43) :=
  propLogic90 _ _ _ Shared01.fact687 fact221 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp50)))
private theorem fact225 : ¬(AlexandrovDiscrete (sp50)) :=
  have _h545 : Nonempty TopologyByExample.ArensSpace := condition176
  have _h546 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition212
  propLogic48 _ _ _ Shared00.fact2 («conditional_rule.product-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact226 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic91 _ _ _ fact225 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp50)))
private theorem fact227 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  have _h551 : Nonempty TopologyByExample.ArensSpace := condition176
  have _h552 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition212
  propLogic50 _ _ _ _ _ Shared00.fact28 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact228 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic91 _ _ _ fact227 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp50)))
private theorem fact229 : ¬(TopologyByExample.BSpace (sp50)) :=
  have _h557 : Nonempty TopologyByExample.ArensSpace := condition176
  have _h558 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition212
  propLogic48 _ _ _ Shared00.fact6 («conditional_rule.product-b-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact230 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic91 _ _ _ fact229 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp50)))
private theorem fact231 : ¬(TopologyByExample.CSpace (sp50)) :=
  have _h563 : Nonempty TopologyByExample.ArensSpace := condition176
  have _h564 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition212
  propLogic48 _ _ _ Shared00.fact5 («conditional_rule.product-c-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact232 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic91 _ _ _ fact231 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp50)))
private theorem fact233 : ¬(TopologyByExample.CoreCompactSpace (sp50)) :=
  have _h569 : Nonempty TopologyByExample.ArensSpace := condition176
  have _h570 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition212
  propLogic48 _ _ _ Shared00.fact22 («conditional_rule.product-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact234 : ¬(TopologyByExample.CoreCompactSpace (sp43)) :=
  propLogic91 _ _ _ fact233 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp50)))
private theorem fact235 : ¬(CompactSpace (sp50)) :=
  have _h575 : Nonempty TopologyByExample.ArensSpace := condition176
  have _h576 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition212
  propLogic48 _ _ _ Shared00.fact18 («conditional_rule.product-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact236 : ¬(CompactSpace (sp43)) :=
  propLogic91 _ _ _ fact235 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp50)))
private theorem fact237 : ¬(LocallyCompactSpace (sp50)) :=
  have _h581 : Nonempty TopologyByExample.ArensSpace := condition176
  have _h582 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition212
  propLogic49 _ _ _ Shared00.fact19 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact238 : ¬(LocallyCompactSpace (sp43)) :=
  propLogic91 _ _ _ fact237 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp50)))
private theorem fact239 : ¬(PrespectralSpace (sp50)) :=
  have _h587 : Nonempty TopologyByExample.ArensSpace := condition176
  have _h588 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition212
  propLogic48 _ _ _ Shared00.fact20 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact240 : ¬(PrespectralSpace (sp43)) :=
  propLogic91 _ _ _ fact239 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp50)))
private theorem fact241 : ¬(TopologyByExample.CoherentSpace (sp50)) :=
  have _h593 : Nonempty TopologyByExample.ArensSpace := condition176
  have _h594 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition212
  propLogic47 _ _ _ _ _ Shared03.fact436 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact242 : ¬(TopologyByExample.CoherentSpace (sp43)) :=
  propLogic91 _ _ _ fact241 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp50)))
private theorem fact243 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  have _h599 : Nonempty TopologyByExample.ArensSpace := condition176
  have _h600 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition212
  propLogic48 _ _ _ Shared00.fact26 («conditional_rule.product-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact244 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic91 _ _ _ fact243 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp50)))
private theorem fact245 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h605 : Nonempty TopologyByExample.ArensSpace := condition176
  have _h606 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition212
  propLogic51 _ _ _ Shared01.fact232 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact246 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic91 _ _ _ fact245 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp50)))
private theorem fact247 : ¬(Finite (sp50)) :=
  have _h611 : Nonempty TopologyByExample.ArensSpace := condition176
  have _h612 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition212
  propLogic48 _ _ _ Shared00.fact25 («conditional_rule.product-finite» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact248 : ¬(Finite (sp43)) :=
  propLogic91 _ _ _ fact247 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp50)))
private theorem fact249 : Countable (sp50) :=
  propLogic24 _ _ _ Shared00.fact3 Shared03.fact584 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact250 : Countable (sp43) :=
  propLogic90 _ _ _ Shared02.fact688 fact249 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp50)))
private theorem fact251 : ¬(FirstCountableTopology (sp50)) :=
  have _h621 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition212
  propLogic38 _ _ Shared00.fact1 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact252 : ¬(FirstCountableTopology (sp43)) :=
  propLogic91 _ _ _ fact251 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp50)))
private theorem fact253 : ¬(SecondCountableTopology (sp50)) :=
  have _h626 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition212
  propLogic38 _ _ Shared00.fact4 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact254 : ¬(SecondCountableTopology (sp43)) :=
  propLogic91 _ _ _ fact253 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp50)))
private theorem fact255 : ¬(BaireSpace (sp43)) :=
  propLogic92 _ _ _ Shared02.fact694 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp50)))
private theorem fact256 : T0Space (sp50) :=
  propLogic24 _ _ _ Shared00.fact10 Shared03.fact456 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact257 : T0Space (sp43) :=
  propLogic90 _ _ _ Shared02.fact722 fact256 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp50)))
private theorem fact258 : TopologyByExample.TDSpace (sp53) :=
  propLogic69 _ _ _ Shared00.fact27 Shared00.fact872 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact259 : T1Space (sp53) :=
  propLogic69 _ _ _ Shared00.fact23 Shared00.fact874 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact260 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic59 _ _ _ Shared00.fact868 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact261 : ¬(T2Space (sp53)) :=
  propLogic59 _ _ _ Shared00.fact876 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact262 : TopologyByExample.DSpace (sp53) :=
  propLogic69 _ _ _ Shared00.fact24 Shared00.fact866 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact263 : TopologyByExample.WellFilteredSpace (sp53) :=
  propLogic69 _ _ _ Shared00.fact29 Shared00.fact877 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact264 : TopologyByExample.SoberSpace (sp53) :=
  propLogic69 _ _ _ Shared00.fact21 Shared00.fact870 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact265 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic61 _ _ _ Shared00.fact2 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact266 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic61 _ _ _ Shared00.fact28 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact267 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic61 _ _ _ Shared00.fact6 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact268 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic61 _ _ _ Shared00.fact5 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact269 : ¬(TopologyByExample.CoreCompactSpace (sp53)) :=
  propLogic61 _ _ _ Shared00.fact22 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact270 : ¬(CompactSpace (sp53)) :=
  propLogic61 _ _ _ Shared00.fact18 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact271 : ¬(LocallyCompactSpace (sp53)) :=
  propLogic61 _ _ _ Shared00.fact19 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact272 : ¬(PrespectralSpace (sp53)) :=
  propLogic61 _ _ _ Shared00.fact20 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact273 : ¬(TopologyByExample.CoherentSpace (sp53)) :=
  propLogic59 _ _ _ Shared00.fact863 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact274 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic61 _ _ _ Shared00.fact26 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact275 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic59 _ _ _ Shared00.fact880 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact276 : ¬(Finite (sp53)) :=
  propLogic61 _ _ _ Shared00.fact25 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact277 : Countable (sp53) :=
  propLogic69 _ _ _ Shared00.fact3 Shared00.fact864 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact278 : ¬(FirstCountableTopology (sp53)) :=
  propLogic61 _ _ _ Shared00.fact1 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact279 : ¬(SecondCountableTopology (sp53)) :=
  propLogic61 _ _ _ Shared00.fact4 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact280 : ¬(BaireSpace (sp53)) :=
  propLogic59 _ _ _ Shared00.fact862 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact281 : T0Space (sp53) :=
  propLogic69 _ _ _ Shared00.fact10 Shared00.fact873 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact282 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic92 _ _ _ Shared03.fact369 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact283 : ¬(T1Space (sp1)) :=
  propLogic92 _ _ _ Shared03.fact849 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact284 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic92 _ _ _ Shared03.fact838 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact285 : ¬(T2Space (sp1)) :=
  propLogic92 _ _ _ Shared03.fact851 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition286 : Nonempty TopologyByExample.NatUpperSpace := by
  have h695 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  exact h695
private theorem fact287 : ¬(TopologyByExample.DSpace (sp46)) :=
  have _h694 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  have _h696 : Nonempty TopologyByExample.NatUpperSpace := condition286
  propLogic51 _ _ _ Shared03.fact557 («conditional_rule.product-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact288 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic59 _ _ _ fact287 («conditional_rule.sum-d-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact289 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic91 _ _ _ fact288 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact290 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  have _h703 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  have _h704 : Nonempty TopologyByExample.NatUpperSpace := condition286
  propLogic50 _ _ _ _ _ Shared02.fact437 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact291 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic59 _ _ _ fact290 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact292 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic91 _ _ _ fact291 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact293 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  have _h711 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  have _h712 : Nonempty TopologyByExample.NatUpperSpace := condition286
  propLogic48 _ _ _ Shared02.fact441 («conditional_rule.product-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact294 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic59 _ _ _ fact293 («conditional_rule.sum-sober» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact295 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic91 _ _ _ fact294 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact296 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic92 _ _ _ Shared03.fact806 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact297 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  have _h721 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  have _h722 : Nonempty TopologyByExample.NatUpperSpace := condition286
  propLogic50 _ _ _ _ _ Shared01.fact18 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact298 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic59 _ _ _ fact297 («conditional_rule.sum-scott» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact299 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic91 _ _ _ fact298 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact300 : ¬(TopologyByExample.BSpace (sp46)) :=
  have _h729 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  have _h730 : Nonempty TopologyByExample.NatUpperSpace := condition286
  propLogic48 _ _ _ Shared03.fact340 («conditional_rule.product-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact301 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic59 _ _ _ fact300 («conditional_rule.sum-b-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact302 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic91 _ _ _ fact301 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact303 : ¬(TopologyByExample.CSpace (sp46)) :=
  have _h737 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  have _h738 : Nonempty TopologyByExample.NatUpperSpace := condition286
  propLogic48 _ _ _ Shared03.fact339 («conditional_rule.product-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact304 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic59 _ _ _ fact303 («conditional_rule.sum-c-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact305 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic91 _ _ _ fact304 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact306 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic24 _ _ _ Shared03.fact357 Shared03.fact553 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact307 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic69 _ _ _ Shared03.fact1009 fact306 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact308 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic90 _ _ _ Shared03.fact360 fact307 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact309 : ¬(CompactSpace (sp8)) :=
  propLogic61 _ _ _ Shared03.fact1004 («conditional_rule.sum-compact» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact310 : ¬(CompactSpace (sp1)) :=
  propLogic91 _ _ _ fact309 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact311 : LocallyCompactSpace (sp46) :=
  propLogic24 _ _ _ Shared03.fact356 Shared03.fact552 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact312 : LocallyCompactSpace (sp8) :=
  propLogic69 _ _ _ Shared03.fact1020 fact311 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact313 : LocallyCompactSpace (sp1) :=
  propLogic90 _ _ _ Shared03.fact359 fact312 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact314 : PrespectralSpace (sp46) :=
  propLogic24 _ _ _ Shared03.fact352 Shared03.fact547 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact315 : PrespectralSpace (sp8) :=
  propLogic69 _ _ _ Shared03.fact1007 fact314 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact316 : PrespectralSpace (sp1) :=
  propLogic90 _ _ _ Shared03.fact354 fact315 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact317 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic61 _ _ _ Shared03.fact1002 («conditional_rule.sum-coherent» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact318 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic91 _ _ _ fact317 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact319 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic61 _ _ _ Shared03.fact1022 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact320 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic91 _ _ _ fact319 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact321 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic92 _ _ _ Shared02.fact774 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact322 : ¬(Finite (sp1)) :=
  propLogic92 _ _ _ Shared03.fact837 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact323 : Countable (sp46) :=
  propLogic24 _ _ _ Shared03.fact362 Shared03.fact555 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact324 : Countable (sp8) :=
  propLogic69 _ _ _ Shared03.fact1012 fact323 («conditional_rule.sum-countable» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact325 : Countable (sp1) :=
  propLogic90 _ _ _ Shared03.fact363 fact324 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact326 : ¬(FirstCountableTopology (sp46)) :=
  have _h785 : Nonempty TopologyByExample.NatUpperSpace := condition286
  propLogic38 _ _ Shared03.fact334 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact327 : ¬(FirstCountableTopology (sp8)) :=
  propLogic59 _ _ _ fact326 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact328 : ¬(FirstCountableTopology (sp1)) :=
  propLogic91 _ _ _ fact327 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact329 : ¬(SecondCountableTopology (sp46)) :=
  have _h792 : Nonempty TopologyByExample.NatUpperSpace := condition286
  propLogic38 _ _ Shared03.fact367 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact330 : ¬(SecondCountableTopology (sp8)) :=
  propLogic59 _ _ _ fact329 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact331 : ¬(SecondCountableTopology (sp1)) :=
  propLogic91 _ _ _ fact330 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact332 : ¬(BaireSpace (sp46)) :=
  have _h799 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  have _h800 : Nonempty TopologyByExample.NatUpperSpace := condition286
  propLogic53 _ _ _ _ _ _ _ Shared03.fact342 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact333 : ¬(BaireSpace (sp8)) :=
  propLogic59 _ _ _ fact332 («conditional_rule.sum-baire» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact334 : ¬(BaireSpace (sp1)) :=
  propLogic91 _ _ _ fact333 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact335 : T0Space (sp46) :=
  propLogic24 _ _ _ Shared03.fact372 Shared03.fact570 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact336 : T0Space (sp8) :=
  propLogic69 _ _ _ Shared03.fact1032 fact335 («conditional_rule.sum-t0» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact337 : T0Space (sp1) :=
  propLogic90 _ _ _ Shared03.fact373 fact336 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp8)))
private theorem fact338 : TopologyByExample.TDSpace (sp46) :=
  propLogic24 _ _ _ Shared02.fact443 Shared03.fact571 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact339 : TopologyByExample.TDSpace (sp8) :=
  propLogic69 _ _ _ Shared01.fact607 fact338 («conditional_rule.sum-t-d» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact340 : ¬(T1Space (sp46)) :=
  have _h816 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  have _h817 : Nonempty TopologyByExample.NatUpperSpace := condition286
  propLogic51 _ _ _ Shared03.fact896 («conditional_rule.product-t1» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact341 : ¬(T1Space (sp8)) :=
  propLogic59 _ _ _ fact340 («conditional_rule.sum-t1» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact342 : ¬(TopologyByExample.KCSpace (sp46)) :=
  have _h822 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  have _h823 : Nonempty TopologyByExample.NatUpperSpace := condition286
  propLogic49 _ _ _ Shared02.fact438 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact343 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic59 _ _ _ fact342 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact344 : ¬(T2Space (sp46)) :=
  have _h828 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  have _h829 : Nonempty TopologyByExample.NatUpperSpace := condition286
  propLogic48 _ _ _ Shared02.fact454 («conditional_rule.product-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact345 : ¬(T2Space (sp8)) :=
  propLogic59 _ _ _ fact344 («conditional_rule.sum-t2» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact346 : ¬(AlexandrovDiscrete (sp46)) :=
  have _h834 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  have _h835 : Nonempty TopologyByExample.NatUpperSpace := condition286
  propLogic48 _ _ _ Shared03.fact335 («conditional_rule.product-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact347 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic59 _ _ _ fact346 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact348 : ¬(ZeroDimensionalSpace (sp46)) :=
  have _h840 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  have _h841 : Nonempty TopologyByExample.NatUpperSpace := condition286
  propLogic48 _ _ _ Shared02.fact458 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact349 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic59 _ _ _ fact348 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact350 : ¬(Finite (sp46)) :=
  have _h846 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  have _h847 : Nonempty TopologyByExample.NatUpperSpace := condition286
  propLogic48 _ _ _ Shared01.fact14 («conditional_rule.product-finite» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact351 : ¬(Finite (sp8)) :=
  propLogic59 _ _ _ fact350 («conditional_rule.sum-finite» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp46)))
private theorem fact352 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic59 _ _ _ Shared03.fact370 («conditional_rule.sum-t-d» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition353 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h855 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h855
private theorem fact354 : ¬(T1Space (sp45)) :=
  have _h854 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  have _h856 : Nonempty TopologyByExample.NatTopScottSpace := condition353
  propLogic51 _ _ _ Shared03.fact849 («conditional_rule.product-t1» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact355 : ¬(T1Space (sp7)) :=
  propLogic59 _ _ _ fact354 («conditional_rule.sum-t1» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact356 : ¬(TopologyByExample.KCSpace (sp45)) :=
  have _h861 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  have _h862 : Nonempty TopologyByExample.NatTopScottSpace := condition353
  propLogic49 _ _ _ Shared02.fact438 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact357 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic59 _ _ _ fact356 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact358 : ¬(T2Space (sp45)) :=
  have _h867 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  have _h868 : Nonempty TopologyByExample.NatTopScottSpace := condition353
  propLogic48 _ _ _ Shared02.fact454 («conditional_rule.product-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact359 : ¬(T2Space (sp7)) :=
  propLogic59 _ _ _ fact358 («conditional_rule.sum-t2» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact360 : TopologyByExample.DSpace (sp45) :=
  propLogic24 _ _ _ Shared02.fact431 Shared03.fact813 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact361 : TopologyByExample.DSpace (sp7) :=
  propLogic69 _ _ _ Shared03.fact1025 fact360 («conditional_rule.sum-d-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact362 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  have _h877 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  have _h878 : Nonempty TopologyByExample.NatTopScottSpace := condition353
  propLogic50 _ _ _ _ _ Shared02.fact437 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact363 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic59 _ _ _ fact362 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact364 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  have _h883 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  have _h884 : Nonempty TopologyByExample.NatTopScottSpace := condition353
  propLogic48 _ _ _ Shared02.fact441 («conditional_rule.product-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact365 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic59 _ _ _ fact364 («conditional_rule.sum-sober» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact366 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic59 _ _ _ Shared03.fact338 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact367 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  have _h891 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  have _h892 : Nonempty TopologyByExample.NatTopScottSpace := condition353
  propLogic50 _ _ _ _ _ Shared01.fact18 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact368 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic59 _ _ _ fact367 («conditional_rule.sum-scott» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact369 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic59 _ _ _ Shared03.fact341 («conditional_rule.sum-b-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact370 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic59 _ _ _ Shared03.fact344 («conditional_rule.sum-c-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact371 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic69 _ _ _ Shared03.fact1009 Shared03.fact361 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact372 : ¬(CompactSpace (sp7)) :=
  propLogic61 _ _ _ Shared03.fact1004 («conditional_rule.sum-compact» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact373 : LocallyCompactSpace (sp7) :=
  propLogic69 _ _ _ Shared03.fact1020 Shared03.fact366 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact374 : PrespectralSpace (sp7) :=
  propLogic69 _ _ _ Shared03.fact1007 Shared03.fact355 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact375 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic61 _ _ _ Shared03.fact1002 («conditional_rule.sum-coherent» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact376 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic61 _ _ _ Shared03.fact1022 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact377 : ¬(ZeroDimensionalSpace (sp45)) :=
  have _h913 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  have _h914 : Nonempty TopologyByExample.NatTopScottSpace := condition353
  propLogic48 _ _ _ Shared02.fact458 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact378 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic59 _ _ _ fact377 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact379 : ¬(Finite (sp45)) :=
  have _h919 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  have _h920 : Nonempty TopologyByExample.NatTopScottSpace := condition353
  propLogic48 _ _ _ Shared01.fact14 («conditional_rule.product-finite» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact380 : ¬(Finite (sp7)) :=
  propLogic59 _ _ _ fact379 («conditional_rule.sum-finite» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact381 : Countable (sp7) :=
  propLogic69 _ _ _ Shared03.fact1012 Shared03.fact364 («conditional_rule.sum-countable» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact382 : ¬(FirstCountableTopology (sp7)) :=
  propLogic59 _ _ _ Shared03.fact365 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact383 : ¬(SecondCountableTopology (sp7)) :=
  propLogic59 _ _ _ Shared03.fact368 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact384 : ¬(BaireSpace (sp7)) :=
  propLogic59 _ _ _ Shared03.fact343 («conditional_rule.sum-baire» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact385 : T0Space (sp7) :=
  propLogic69 _ _ _ Shared03.fact1032 Shared03.fact374 («conditional_rule.sum-t0» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp45)))
private theorem fact386 : TopologyByExample.TDSpace (sp28) :=
  propLogic69 _ _ _ Shared03.fact180 Shared00.fact547 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact387 : ¬(T1Space (sp28)) :=
  propLogic61 _ _ _ Shared03.fact182 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact388 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic61 _ _ _ Shared03.fact170 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact389 : ¬(T2Space (sp28)) :=
  propLogic61 _ _ _ Shared03.fact183 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact390 : TopologyByExample.DSpace (sp28) :=
  propLogic69 _ _ _ Shared03.fact164 Shared00.fact532 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact391 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic59 _ _ _ Shared00.fact562 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact392 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic59 _ _ _ Shared00.fact542 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact393 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic59 _ _ _ fact142 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact394 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic59 _ _ _ fact144 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact395 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic59 _ _ _ fact146 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact396 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic59 _ _ _ fact148 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact397 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic69 _ _ _ Shared03.fact162 Shared00.fact528 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact398 : ¬(CompactSpace (sp28)) :=
  propLogic61 _ _ _ Shared03.fact158 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact399 : LocallyCompactSpace (sp28) :=
  propLogic69 _ _ _ Shared03.fact161 Shared00.fact538 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact400 : PrespectralSpace (sp28) :=
  propLogic69 _ _ _ Shared03.fact159 Shared00.fact523 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact401 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic59 _ _ _ Shared00.fact518 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact402 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic61 _ _ _ Shared03.fact171 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact403 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic61 _ _ _ Shared03.fact169 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact404 : ¬(Finite (sp28)) :=
  propLogic61 _ _ _ Shared03.fact165 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact405 : Countable (sp28) :=
  propLogic69 _ _ _ Shared03.fact163 fact160 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact406 : ¬(FirstCountableTopology (sp28)) :=
  propLogic59 _ _ _ Shared00.fact534 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact407 : ¬(SecondCountableTopology (sp28)) :=
  propLogic59 _ _ _ Shared00.fact540 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact408 : ¬(BaireSpace (sp28)) :=
  propLogic59 _ _ _ Shared00.fact516 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact409 : T0Space (sp28) :=
  propLogic69 _ _ _ Shared03.fact179 Shared00.fact549 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact410 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic61 _ _ _ Shared02.fact766 («conditional_rule.sum-t-d» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact411 : ¬(T1Space (sp9)) :=
  propLogic59 _ _ _ fact340 («conditional_rule.sum-t1» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact412 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic59 _ _ _ fact342 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact413 : ¬(T2Space (sp9)) :=
  propLogic59 _ _ _ fact344 («conditional_rule.sum-t2» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact414 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic59 _ _ _ fact287 («conditional_rule.sum-d-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact415 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic59 _ _ _ fact290 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact416 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic59 _ _ _ fact293 («conditional_rule.sum-sober» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact417 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic59 _ _ _ fact346 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact418 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic59 _ _ _ fact297 («conditional_rule.sum-scott» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact419 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic59 _ _ _ fact300 («conditional_rule.sum-b-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact420 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic59 _ _ _ fact303 («conditional_rule.sum-c-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact421 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic69 _ _ _ Shared02.fact747 fact306 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact422 : CompactSpace (sp46) :=
  propLogic24 _ _ _ Shared03.fact349 Shared03.fact544 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact423 : CompactSpace (sp9) :=
  propLogic69 _ _ _ Shared02.fact742 fact422 («conditional_rule.sum-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact424 : LocallyCompactSpace (sp9) :=
  propLogic69 _ _ _ Shared02.fact758 fact311 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact425 : PrespectralSpace (sp9) :=
  propLogic69 _ _ _ Shared02.fact744 fact314 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact426 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic61 _ _ _ Shared02.fact740 («conditional_rule.sum-coherent» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact427 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic61 _ _ _ Shared02.fact760 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact428 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic59 _ _ _ fact348 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact429 : ¬(Finite (sp9)) :=
  propLogic59 _ _ _ fact350 («conditional_rule.sum-finite» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact430 : Countable (sp9) :=
  propLogic69 _ _ _ Shared02.fact749 fact323 («conditional_rule.sum-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact431 : ¬(FirstCountableTopology (sp9)) :=
  propLogic59 _ _ _ fact326 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact432 : ¬(SecondCountableTopology (sp9)) :=
  propLogic59 _ _ _ fact329 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact433 : ¬(BaireSpace (sp9)) :=
  propLogic59 _ _ _ fact332 («conditional_rule.sum-baire» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact434 : T0Space (sp9) :=
  propLogic69 _ _ _ Shared02.fact768 fact335 («conditional_rule.sum-t0» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp46)))
private theorem fact435 : TopologyByExample.TDSpace (sp29) :=
  propLogic90 _ _ _ Shared03.fact329 fact338 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact436 : ¬(T1Space (sp29)) :=
  propLogic92 _ _ _ Shared03.fact330 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact437 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic92 _ _ _ Shared03.fact320 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact438 : ¬(T2Space (sp29)) :=
  propLogic92 _ _ _ Shared03.fact331 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact439 : ¬(TopologyByExample.DSpace (sp29)) :=
  propLogic91 _ _ _ fact287 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact440 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic91 _ _ _ fact290 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact441 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic91 _ _ _ fact293 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact442 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic91 _ _ _ fact346 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact443 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic91 _ _ _ fact297 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact444 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic91 _ _ _ fact300 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact445 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic91 _ _ _ fact303 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact446 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic90 _ _ _ Shared03.fact314 fact306 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact447 : CompactSpace (sp29) :=
  propLogic90 _ _ _ Shared03.fact310 fact422 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact448 : LocallyCompactSpace (sp29) :=
  propLogic90 _ _ _ Shared03.fact313 fact311 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact449 : PrespectralSpace (sp29) :=
  propLogic90 _ _ _ Shared03.fact311 fact314 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact450 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic92 _ _ _ Shared03.fact309 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact451 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic92 _ _ _ Shared03.fact322 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact452 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic92 _ _ _ Shared03.fact333 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact453 : ¬(Finite (sp29)) :=
  propLogic92 _ _ _ Shared03.fact317 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact454 : Countable (sp29) :=
  propLogic90 _ _ _ Shared03.fact315 fact323 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact455 : ¬(FirstCountableTopology (sp29)) :=
  propLogic91 _ _ _ fact326 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact456 : ¬(SecondCountableTopology (sp29)) :=
  propLogic91 _ _ _ fact329 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact457 : ¬(BaireSpace (sp29)) :=
  propLogic91 _ _ _ fact332 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact458 : T0Space (sp29) :=
  propLogic90 _ _ _ Shared03.fact328 fact335 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp46)))
private theorem fact459 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic61 _ _ _ Shared03.fact369 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact460 : ¬(T1Space (sp25)) :=
  propLogic61 _ _ _ Shared03.fact849 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact461 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic61 _ _ _ Shared03.fact838 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact462 : ¬(T2Space (sp25)) :=
  propLogic61 _ _ _ Shared03.fact851 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact463 : TopologyByExample.DSpace (sp25) :=
  propLogic69 _ _ _ Shared03.fact813 Shared00.fact532 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact464 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic59 _ _ _ Shared00.fact562 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact465 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic59 _ _ _ Shared00.fact542 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact466 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic61 _ _ _ Shared03.fact806 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact467 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic59 _ _ _ fact144 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact468 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic59 _ _ _ fact146 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact469 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic59 _ _ _ fact148 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact470 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic69 _ _ _ Shared03.fact360 Shared00.fact528 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact471 : CompactSpace (sp48) :=
  propLogic27 _ _ _ Shared03.fact310 Shared03.fact349 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact472 : CompactSpace (sp25) :=
  propLogic69 _ _ _ Shared03.fact350 fact471 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact473 : LocallyCompactSpace (sp25) :=
  propLogic69 _ _ _ Shared03.fact359 Shared00.fact538 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact474 : PrespectralSpace (sp25) :=
  propLogic69 _ _ _ Shared03.fact354 Shared00.fact523 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact475 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic59 _ _ _ Shared00.fact518 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact476 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic59 _ _ _ fact155 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact477 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic61 _ _ _ Shared02.fact774 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact478 : ¬(Finite (sp25)) :=
  propLogic61 _ _ _ Shared03.fact837 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact479 : Countable (sp25) :=
  propLogic69 _ _ _ Shared03.fact363 fact160 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact480 : ¬(FirstCountableTopology (sp25)) :=
  propLogic59 _ _ _ Shared00.fact534 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact481 : ¬(SecondCountableTopology (sp25)) :=
  propLogic59 _ _ _ Shared00.fact540 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact482 : ¬(BaireSpace (sp25)) :=
  propLogic59 _ _ _ Shared00.fact516 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact483 : T0Space (sp25) :=
  propLogic69 _ _ _ Shared03.fact373 Shared00.fact549 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact484 : TopologyByExample.TDSpace (sp40) :=
  propLogic90 _ _ _ Shared01.fact694 fact338 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp46)))
private theorem fact485 : ¬(T1Space (sp40)) :=
  propLogic91 _ _ _ fact340 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp46)))
private theorem fact486 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic91 _ _ _ fact342 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp46)))
private theorem fact487 : ¬(T2Space (sp40)) :=
  propLogic91 _ _ _ fact344 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp46)))
private theorem fact488 : ¬(TopologyByExample.DSpace (sp40)) :=
  propLogic91 _ _ _ fact287 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp46)))
private theorem fact489 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic91 _ _ _ fact290 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp46)))
private theorem fact490 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic91 _ _ _ fact293 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp46)))
private theorem fact491 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic91 _ _ _ fact346 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp46)))
private theorem fact492 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic91 _ _ _ fact297 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp46)))
private theorem fact493 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic91 _ _ _ fact300 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp46)))
private theorem fact494 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic91 _ _ _ fact303 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp46)))
private theorem fact495 : ¬(TopologyByExample.CoreCompactSpace (sp40)) :=
  propLogic92 _ _ _ Shared01.fact688 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp46)))
private theorem fact496 : ¬(CompactSpace (sp40)) :=
  propLogic92 _ _ _ Shared01.fact679 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp46)))
private theorem fact497 : ¬(LocallyCompactSpace (sp40)) :=
  propLogic92 _ _ _ Shared02.fact693 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp46)))
private theorem fact498 : ¬(PrespectralSpace (sp40)) :=
  propLogic92 _ _ _ Shared01.fact680 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp46)))
private theorem fact499 : TopologicalSpace.NoetherianSpace (sp46) :=
  propLogic24 _ _ _ Shared03.fact345 Shared03.fact540 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact500 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic3 _ _ fact499 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (sp46)))
private theorem fact501 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic90 _ _ _ Shared01.fact678 fact500 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp46)))
private theorem fact502 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic92 _ _ _ Shared01.fact693 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp46)))
private theorem fact503 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic91 _ _ _ fact348 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp46)))
private theorem fact504 : ¬(Finite (sp40)) :=
  propLogic91 _ _ _ fact350 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp46)))
private theorem fact505 : Countable (sp40) :=
  propLogic90 _ _ _ Shared02.fact688 fact323 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp46)))
private theorem fact506 : ¬(FirstCountableTopology (sp40)) :=
  propLogic91 _ _ _ fact326 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp46)))
private theorem fact507 : ¬(SecondCountableTopology (sp40)) :=
  propLogic91 _ _ _ fact329 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp46)))
private theorem fact508 : ¬(BaireSpace (sp40)) :=
  propLogic91 _ _ _ fact332 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp46)))
private theorem fact509 : T0Space (sp40) :=
  propLogic90 _ _ _ Shared02.fact722 fact335 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp46)))
private theorem fact510 : TopologyByExample.TDSpace (sp44) :=
  propLogic69 _ _ _ Shared01.fact694 Shared01.fact265 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp52)))
private theorem fact511 : ¬(T1Space (sp44)) :=
  propLogic59 _ _ _ Shared01.fact267 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp52)))
private theorem fact512 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic59 _ _ _ Shared01.fact260 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp52)))
private theorem fact513 : ¬(T2Space (sp44)) :=
  propLogic59 _ _ _ Shared01.fact268 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp52)))
private theorem fact514 : TopologyByExample.DSpace (sp44) :=
  propLogic69 _ _ _ Shared01.fact690 Shared01.fact256 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp52)))
private theorem fact515 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic59 _ _ _ Shared01.fact269 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp52)))
private theorem fact516 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic59 _ _ _ Shared01.fact264 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp52)))
private theorem fact517 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic59 _ _ _ Shared01.fact249 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp52)))
private theorem fact518 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic59 _ _ _ Shared01.fact262 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp52)))
private theorem fact519 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic59 _ _ _ Shared01.fact250 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp52)))
private theorem fact520 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic59 _ _ _ Shared01.fact252 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp52)))
private theorem fact521 : ¬(TopologyByExample.CoreCompactSpace (sp44)) :=
  propLogic61 _ _ _ Shared01.fact688 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp52)))
private theorem fact522 : ¬(CompactSpace (sp44)) :=
  propLogic61 _ _ _ Shared01.fact679 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp52)))
private theorem fact523 : ¬(LocallyCompactSpace (sp44)) :=
  propLogic61 _ _ _ Shared02.fact693 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp52)))
private theorem fact524 : ¬(PrespectralSpace (sp44)) :=
  propLogic61 _ _ _ Shared01.fact680 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp52)))
private theorem fact525 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic69 _ _ _ Shared01.fact678 Shared01.fact253 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp52)))
private theorem fact526 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic61 _ _ _ Shared01.fact693 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp52)))
private theorem fact527 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic59 _ _ _ Shared01.fact270 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp52)))
private theorem fact528 : ¬(Finite (sp44)) :=
  propLogic59 _ _ _ Shared01.fact257 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp52)))
private theorem fact529 : Countable (sp52) :=
  propLogic42 _ _ Shared03.fact362 («conditional_rule.open-extension-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact530 : Countable (sp44) :=
  propLogic69 _ _ _ Shared02.fact688 fact529 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp52)))
private theorem fact531 : ¬(FirstCountableTopology (sp44)) :=
  propLogic59 _ _ _ Shared01.fact258 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp52)))
private theorem fact532 : ¬(SecondCountableTopology (sp44)) :=
  propLogic59 _ _ _ Shared01.fact263 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp52)))
private theorem fact533 : ¬(BaireSpace (sp44)) :=
  propLogic59 _ _ _ Shared01.fact251 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp52)))
private theorem fact534 : T0Space (sp44) :=
  propLogic69 _ _ _ Shared02.fact722 Shared01.fact266 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp52)))
private theorem fact535 : TopologyByExample.TDSpace (sp62) :=
  propLogic69 _ _ _ Shared01.fact694 Shared02.fact443 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact536 : T1Space (sp62) :=
  propLogic69 _ _ _ Shared02.fact708 Shared03.fact371 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact537 : ¬(TopologyByExample.KCSpace (sp62)) :=
  propLogic59 _ _ _ Shared02.fact438 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact538 : ¬(T2Space (sp62)) :=
  propLogic59 _ _ _ Shared02.fact454 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact539 : TopologyByExample.DSpace (sp62) :=
  propLogic69 _ _ _ Shared01.fact690 Shared02.fact431 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact540 : ¬(TopologyByExample.WellFilteredSpace (sp62)) :=
  propLogic59 _ _ _ Shared02.fact437 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact541 : ¬(TopologyByExample.SoberSpace (sp62)) :=
  propLogic59 _ _ _ Shared02.fact441 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact542 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic59 _ _ _ Shared03.fact335 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact543 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic59 _ _ _ Shared01.fact18 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact544 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic59 _ _ _ Shared03.fact340 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact545 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic59 _ _ _ Shared03.fact339 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact546 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  propLogic61 _ _ _ Shared01.fact688 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact547 : ¬(CompactSpace (sp62)) :=
  propLogic61 _ _ _ Shared01.fact679 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact548 : ¬(LocallyCompactSpace (sp62)) :=
  propLogic61 _ _ _ Shared02.fact693 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact549 : ¬(PrespectralSpace (sp62)) :=
  propLogic61 _ _ _ Shared01.fact680 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact550 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic69 _ _ _ Shared01.fact678 Shared01.fact6 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact551 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic61 _ _ _ Shared01.fact693 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact552 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic59 _ _ _ Shared02.fact458 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact553 : ¬(Finite (sp62)) :=
  propLogic59 _ _ _ Shared01.fact14 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact554 : Countable (sp62) :=
  propLogic69 _ _ _ Shared02.fact688 Shared03.fact362 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact555 : ¬(FirstCountableTopology (sp62)) :=
  propLogic59 _ _ _ Shared03.fact334 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact556 : ¬(SecondCountableTopology (sp62)) :=
  propLogic59 _ _ _ Shared03.fact367 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact557 : ¬(BaireSpace (sp62)) :=
  propLogic59 _ _ _ Shared03.fact342 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact558 : T0Space (sp62) :=
  propLogic69 _ _ _ Shared02.fact722 Shared03.fact372 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact559 : ¬(TopologyByExample.TDSpace (sp54)) :=
  propLogic92 _ _ _ Shared03.fact369 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact560 : ¬(T1Space (sp54)) :=
  propLogic92 _ _ _ Shared03.fact849 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact561 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic92 _ _ _ Shared03.fact838 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact562 : ¬(T2Space (sp54)) :=
  propLogic92 _ _ _ Shared03.fact851 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact563 : TopologyByExample.DSpace (sp54) :=
  propLogic90 _ _ _ Shared03.fact813 fact170 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact564 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic90 _ _ _ Shared03.fact815 fact173 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact565 : TopologyByExample.SoberSpace (sp54) :=
  propLogic90 _ _ _ Shared03.fact814 fact172 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact566 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic92 _ _ _ Shared03.fact806 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact567 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic91 _ _ _ fact180 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact568 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic91 _ _ _ fact182 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact569 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic91 _ _ _ fact184 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact570 : ¬(TopologyByExample.CoreCompactSpace (sp54)) :=
  propLogic91 _ _ _ fact186 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact571 : ¬(CompactSpace (sp54)) :=
  propLogic91 _ _ _ fact188 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact572 : ¬(LocallyCompactSpace (sp54)) :=
  propLogic91 _ _ _ fact190 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact573 : ¬(PrespectralSpace (sp54)) :=
  propLogic91 _ _ _ fact192 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact574 : T2Space (sp65) :=
  propLogic24 _ _ _ Shared00.fact12 Shared02.fact691 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact575 : TopologyByExample.KCSpace (sp65) :=
  propLogic3 _ _ fact574 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (sp65)))
private theorem fact576 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic3 _ _ fact575 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp65)))
private theorem fact577 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic90 _ _ _ Shared02.fact306 fact576 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact578 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic91 _ _ _ fact195 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact579 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic92 _ _ _ Shared02.fact774 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact580 : ¬(Finite (sp54)) :=
  propLogic92 _ _ _ Shared03.fact837 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact581 : Countable (sp54) :=
  propLogic90 _ _ _ Shared03.fact363 fact200 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact582 : ¬(FirstCountableTopology (sp54)) :=
  propLogic91 _ _ _ fact202 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact583 : ¬(SecondCountableTopology (sp54)) :=
  propLogic91 _ _ _ fact204 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact584 : ¬(BaireSpace (sp54)) :=
  propLogic91 _ _ _ fact206 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact585 : T0Space (sp54) :=
  propLogic90 _ _ _ Shared03.fact373 fact208 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact586 : TopologyByExample.TDSpace (sp59) :=
  propLogic42 _ _ Shared00.fact27 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.ArensSpace)))
private theorem fact587 : TopologyByExample.TDSpace (sp55) :=
  propLogic69 _ _ _ Shared01.fact694 fact586 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp59)))
private theorem fact588 : ¬(T1Space (sp59)) :=
  have _h1339 : Nonempty TopologyByExample.ArensSpace := condition176
  propLogic44 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.ArensSpace)))
private theorem fact589 : ¬(T1Space (sp55)) :=
  propLogic59 _ _ _ fact588 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp59)))
private theorem fact590 : ¬(TopologyByExample.KCSpace (sp59)) :=
  have _h1344 : Nonempty TopologyByExample.ArensSpace := condition176
  propLogic44 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.ArensSpace)))
private theorem fact591 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic59 _ _ _ fact590 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp59)))
private theorem fact592 : ¬(T2Space (sp59)) :=
  have _h1349 : Nonempty TopologyByExample.ArensSpace := condition176
  propLogic44 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.ArensSpace)))
private theorem fact593 : ¬(T2Space (sp55)) :=
  propLogic59 _ _ _ fact592 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp59)))
private theorem fact594 : TopologyByExample.DSpace (sp59) :=
  propLogic42 _ _ Shared00.fact24 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.ArensSpace)))
private theorem fact595 : TopologyByExample.DSpace (sp55) :=
  propLogic69 _ _ _ Shared01.fact690 fact594 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp59)))
private theorem fact596 : TopologyByExample.WellFilteredSpace (sp59) :=
  propLogic42 _ _ Shared00.fact29 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.ArensSpace)))
private theorem fact597 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic69 _ _ _ Shared01.fact698 fact596 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp59)))
private theorem fact598 : TopologyByExample.SoberSpace (sp59) :=
  propLogic42 _ _ Shared00.fact21 («conditional_rule.open-extension-sober» (X := (TopologyByExample.ArensSpace)))
private theorem fact599 : TopologyByExample.SoberSpace (sp55) :=
  propLogic69 _ _ _ Shared01.fact687 fact598 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp59)))
private theorem fact600 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic41 _ _ Shared00.fact2 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.ArensSpace)))
private theorem fact601 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic59 _ _ _ fact600 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp59)))
private theorem fact602 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic41 _ _ Shared00.fact28 («conditional_rule.open-extension-scott» (X := (TopologyByExample.ArensSpace)))
private theorem fact603 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic59 _ _ _ fact602 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp59)))
private theorem fact604 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic41 _ _ Shared00.fact6 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.ArensSpace)))
private theorem fact605 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic59 _ _ _ fact604 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp59)))
private theorem fact606 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic41 _ _ Shared00.fact5 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.ArensSpace)))
private theorem fact607 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic59 _ _ _ fact606 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp59)))
private theorem fact608 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  propLogic41 _ _ Shared00.fact22 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.ArensSpace)))
private theorem fact609 : ¬(TopologyByExample.CoreCompactSpace (sp55)) :=
  propLogic59 _ _ _ fact608 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp59)))
private theorem fact610 : ¬(CompactSpace (sp55)) :=
  propLogic61 _ _ _ Shared01.fact679 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp59)))
private theorem fact611 : ¬(LocallyCompactSpace (sp59)) :=
  propLogic41 _ _ Shared00.fact19 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.ArensSpace)))
private theorem fact612 : ¬(LocallyCompactSpace (sp55)) :=
  propLogic59 _ _ _ fact611 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp59)))
private theorem fact613 : ¬(PrespectralSpace (sp59)) :=
  propLogic41 _ _ Shared00.fact20 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.ArensSpace)))
private theorem fact614 : ¬(PrespectralSpace (sp55)) :=
  propLogic59 _ _ _ fact613 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp59)))
private theorem fact615 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic42 _ _ Shared00.fact14 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.ArensSpace)))
private theorem fact616 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic69 _ _ _ Shared01.fact678 fact615 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp59)))
private theorem fact617 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic41 _ _ Shared00.fact26 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.ArensSpace)))
private theorem fact618 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic59 _ _ _ fact617 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp59)))
private theorem fact619 : ¬(ZeroDimensionalSpace (sp59)) :=
  have _h1404 : Nonempty TopologyByExample.ArensSpace := condition176
  propLogic44 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.ArensSpace)))
private theorem fact620 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic59 _ _ _ fact619 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp59)))
private theorem fact621 : ¬(Finite (sp59)) :=
  propLogic41 _ _ Shared00.fact25 («conditional_rule.open-extension-finite» (X := (TopologyByExample.ArensSpace)))
private theorem fact622 : ¬(Finite (sp55)) :=
  propLogic59 _ _ _ fact621 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp59)))
private theorem fact623 : Countable (sp59) :=
  propLogic42 _ _ Shared00.fact3 («conditional_rule.open-extension-countable» (X := (TopologyByExample.ArensSpace)))
private theorem fact624 : Countable (sp55) :=
  propLogic69 _ _ _ Shared02.fact688 fact623 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp59)))
private theorem fact625 : ¬(FirstCountableTopology (sp59)) :=
  propLogic41 _ _ Shared00.fact1 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.ArensSpace)))
private theorem fact626 : ¬(FirstCountableTopology (sp55)) :=
  propLogic59 _ _ _ fact625 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp59)))
private theorem fact627 : ¬(SecondCountableTopology (sp59)) :=
  propLogic41 _ _ Shared00.fact4 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.ArensSpace)))
private theorem fact628 : ¬(SecondCountableTopology (sp55)) :=
  propLogic59 _ _ _ fact627 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp59)))
private theorem fact629 : ¬(BaireSpace (sp55)) :=
  propLogic61 _ _ _ Shared02.fact694 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp59)))
private theorem fact630 : T0Space (sp59) :=
  propLogic42 _ _ Shared00.fact10 («conditional_rule.open-extension-t0» (X := (TopologyByExample.ArensSpace)))
private theorem fact631 : T0Space (sp55) :=
  propLogic69 _ _ _ Shared02.fact722 fact630 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp59)))
private theorem fact632 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic92 _ _ _ Shared03.fact369 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact633 : ¬(T1Space (sp10)) :=
  propLogic92 _ _ _ Shared03.fact849 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact634 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic92 _ _ _ Shared03.fact838 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact635 : ¬(T2Space (sp10)) :=
  propLogic92 _ _ _ Shared03.fact851 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact636 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic91 _ _ _ fact287 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact637 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic91 _ _ _ fact636 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact638 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic91 _ _ _ fact290 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact639 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic91 _ _ _ fact638 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact640 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic91 _ _ _ fact293 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact641 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic91 _ _ _ fact640 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact642 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic92 _ _ _ Shared03.fact806 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact643 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic91 _ _ _ fact297 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact644 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic91 _ _ _ fact643 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact645 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic91 _ _ _ fact300 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact646 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic91 _ _ _ fact645 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact647 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic91 _ _ _ fact303 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact648 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic91 _ _ _ fact647 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact649 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic90 _ _ _ Shared03.fact162 fact306 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact650 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic90 _ _ _ Shared03.fact360 fact649 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact651 : ¬(CompactSpace (sp27)) :=
  propLogic92 _ _ _ Shared03.fact158 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact652 : ¬(CompactSpace (sp10)) :=
  propLogic91 _ _ _ fact651 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact653 : LocallyCompactSpace (sp27) :=
  propLogic90 _ _ _ Shared03.fact161 fact311 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact654 : LocallyCompactSpace (sp10) :=
  propLogic90 _ _ _ Shared03.fact359 fact653 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact655 : PrespectralSpace (sp27) :=
  propLogic90 _ _ _ Shared03.fact159 fact314 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact656 : PrespectralSpace (sp10) :=
  propLogic90 _ _ _ Shared03.fact354 fact655 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact657 : TopologyByExample.CoherentSpace (sp27) :=
  propLogic90 _ _ _ Shared03.fact155 fact500 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact658 : TopologyByExample.CoherentSpace (sp10) :=
  propLogic90 _ _ _ Shared02.fact306 fact657 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact659 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic92 _ _ _ Shared03.fact171 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact660 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic91 _ _ _ fact659 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact661 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic92 _ _ _ Shared02.fact774 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact662 : ¬(Finite (sp10)) :=
  propLogic92 _ _ _ Shared03.fact837 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact663 : Countable (sp27) :=
  propLogic90 _ _ _ Shared03.fact163 fact323 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact664 : Countable (sp10) :=
  propLogic90 _ _ _ Shared03.fact363 fact663 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact665 : ¬(FirstCountableTopology (sp27)) :=
  propLogic91 _ _ _ fact326 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact666 : ¬(FirstCountableTopology (sp10)) :=
  propLogic91 _ _ _ fact665 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact667 : ¬(SecondCountableTopology (sp27)) :=
  propLogic91 _ _ _ fact329 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact668 : ¬(SecondCountableTopology (sp10)) :=
  propLogic91 _ _ _ fact667 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact669 : ¬(BaireSpace (sp27)) :=
  propLogic91 _ _ _ fact332 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact670 : ¬(BaireSpace (sp10)) :=
  propLogic91 _ _ _ fact669 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact671 : T0Space (sp27) :=
  propLogic90 _ _ _ Shared03.fact179 fact335 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact672 : T0Space (sp10) :=
  propLogic90 _ _ _ Shared03.fact373 fact671 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact673 : TopologyByExample.TDSpace (sp27) :=
  propLogic90 _ _ _ Shared03.fact180 fact338 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact674 : ¬(T1Space (sp27)) :=
  propLogic92 _ _ _ Shared03.fact182 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact675 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic92 _ _ _ Shared03.fact170 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact676 : ¬(T2Space (sp27)) :=
  propLogic92 _ _ _ Shared03.fact183 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact677 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic91 _ _ _ fact346 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact678 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic92 _ _ _ Shared03.fact169 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact679 : ¬(Finite (sp27)) :=
  propLogic92 _ _ _ Shared03.fact165 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact680 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic91 _ _ _ Shared03.fact370 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact681 : ¬(T1Space (sp23)) :=
  propLogic92 _ _ _ Shared03.fact182 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact682 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic92 _ _ _ Shared03.fact170 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact683 : ¬(T2Space (sp23)) :=
  propLogic92 _ _ _ Shared03.fact183 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact684 : TopologyByExample.DSpace (sp23) :=
  propLogic90 _ _ _ Shared03.fact164 fact360 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact685 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic91 _ _ _ fact362 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact686 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic91 _ _ _ fact364 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact687 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic91 _ _ _ Shared03.fact338 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact688 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic91 _ _ _ fact367 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact689 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic91 _ _ _ Shared03.fact341 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact690 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic91 _ _ _ Shared03.fact344 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact691 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic90 _ _ _ Shared03.fact162 Shared03.fact361 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact692 : ¬(CompactSpace (sp23)) :=
  propLogic92 _ _ _ Shared03.fact158 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact693 : LocallyCompactSpace (sp23) :=
  propLogic90 _ _ _ Shared03.fact161 Shared03.fact366 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact694 : PrespectralSpace (sp23) :=
  propLogic90 _ _ _ Shared03.fact159 Shared03.fact355 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact695 : TopologyByExample.CoherentSpace (sp23) :=
  propLogic90 _ _ _ Shared03.fact155 Shared03.fact348 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact696 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic92 _ _ _ Shared03.fact171 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact697 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic92 _ _ _ Shared03.fact169 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact698 : ¬(Finite (sp23)) :=
  propLogic92 _ _ _ Shared03.fact165 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact699 : Countable (sp23) :=
  propLogic90 _ _ _ Shared03.fact163 Shared03.fact364 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact700 : ¬(FirstCountableTopology (sp23)) :=
  propLogic91 _ _ _ Shared03.fact365 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact701 : ¬(SecondCountableTopology (sp23)) :=
  propLogic91 _ _ _ Shared03.fact368 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact702 : ¬(BaireSpace (sp23)) :=
  propLogic91 _ _ _ Shared03.fact343 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact703 : T0Space (sp23) :=
  propLogic90 _ _ _ Shared03.fact179 Shared03.fact374 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact704 : TopologyByExample.TDSpace (sp47) :=
  propLogic69 _ _ _ Shared03.fact180 Shared02.fact443 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact705 : ¬(T1Space (sp47)) :=
  propLogic61 _ _ _ Shared03.fact182 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact706 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic59 _ _ _ Shared02.fact438 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact707 : ¬(T2Space (sp47)) :=
  propLogic59 _ _ _ Shared02.fact454 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact708 : TopologyByExample.DSpace (sp47) :=
  propLogic69 _ _ _ Shared03.fact164 Shared02.fact431 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact709 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic59 _ _ _ Shared02.fact437 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact710 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic59 _ _ _ Shared02.fact441 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact711 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic59 _ _ _ Shared03.fact335 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact712 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic59 _ _ _ Shared01.fact18 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact713 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic59 _ _ _ Shared03.fact340 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact714 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic59 _ _ _ Shared03.fact339 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact715 : TopologyByExample.CoreCompactSpace (sp47) :=
  propLogic69 _ _ _ Shared03.fact162 Shared03.fact357 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact716 : ¬(CompactSpace (sp47)) :=
  propLogic61 _ _ _ Shared03.fact158 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact717 : LocallyCompactSpace (sp47) :=
  propLogic69 _ _ _ Shared03.fact161 Shared03.fact356 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact718 : PrespectralSpace (sp47) :=
  propLogic69 _ _ _ Shared03.fact159 Shared03.fact352 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact719 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic69 _ _ _ Shared03.fact155 Shared01.fact6 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact720 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic61 _ _ _ Shared03.fact171 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact721 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic59 _ _ _ Shared02.fact458 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact722 : ¬(Finite (sp47)) :=
  propLogic59 _ _ _ Shared01.fact14 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact723 : Countable (sp47) :=
  propLogic69 _ _ _ Shared03.fact163 Shared03.fact362 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact724 : ¬(FirstCountableTopology (sp47)) :=
  propLogic59 _ _ _ Shared03.fact334 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact725 : ¬(SecondCountableTopology (sp47)) :=
  propLogic59 _ _ _ Shared03.fact367 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact726 : ¬(BaireSpace (sp47)) :=
  propLogic59 _ _ _ Shared03.fact342 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact727 : T0Space (sp47) :=
  propLogic69 _ _ _ Shared03.fact179 Shared03.fact372 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact728 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic41 _ _ fact680 («conditional_rule.open-extension-t-d» (X := (sp23)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition729 : Nonempty TopologyByExample.KhalimskyLine := by
  have h1625 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  exact h1625
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition730 : Nonempty (sp23) := by
  have h1626 : Nonempty TopologyByExample.KhalimskyLine := condition729
  let : Nonempty TopologyByExample.KhalimskyLine := h1626
  have h1624 : Nonempty (sp23) := inferInstance
  exact h1624
private theorem fact731 : ¬(T1Space (sp14)) :=
  have _h1627 : Nonempty (sp23) := condition730
  propLogic44 _ («conditional_rule.open-extension-not-t1» (X := (sp23)))
private theorem fact732 : ¬(TopologyByExample.KCSpace (sp14)) :=
  have _h1630 : Nonempty (sp23) := condition730
  propLogic44 _ («conditional_rule.open-extension-not-kc-space» (X := (sp23)))
private theorem fact733 : ¬(T2Space (sp14)) :=
  have _h1633 : Nonempty (sp23) := condition730
  propLogic44 _ («conditional_rule.open-extension-not-t2» (X := (sp23)))
private theorem fact734 : TopologyByExample.DSpace (sp14) :=
  propLogic42 _ _ fact684 («conditional_rule.open-extension-d-space» (X := (sp23)))
private theorem fact735 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic41 _ _ fact685 («conditional_rule.open-extension-well-filtered» (X := (sp23)))
private theorem fact736 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic41 _ _ fact686 («conditional_rule.open-extension-sober» (X := (sp23)))
private theorem fact737 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic41 _ _ fact687 («conditional_rule.open-extension-alexandrov» (X := (sp23)))
private theorem fact738 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic41 _ _ fact688 («conditional_rule.open-extension-scott» (X := (sp23)))
private theorem fact739 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic41 _ _ fact689 («conditional_rule.open-extension-b-space» (X := (sp23)))
private theorem fact740 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic41 _ _ fact690 («conditional_rule.open-extension-c-space» (X := (sp23)))
private theorem fact741 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic42 _ _ fact691 («conditional_rule.open-extension-core-compact» (X := (sp23)))
private theorem fact742 : CompactSpace (sp14) :=
  propLogic31 _ («conditional_rule.open-extension-compact» (X := (sp23)))
private theorem fact743 : LocallyCompactSpace (sp14) :=
  propLogic42 _ _ fact693 («conditional_rule.open-extension-locally-compact» (X := (sp23)))
private theorem fact744 : PrespectralSpace (sp14) :=
  propLogic42 _ _ fact694 («conditional_rule.open-extension-compact-open-basis» (X := (sp23)))
private theorem fact745 : TopologyByExample.CoherentSpace (sp14) :=
  propLogic42 _ _ fact695 («conditional_rule.open-extension-coherent» (X := (sp23)))
private theorem fact746 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic41 _ _ fact696 («conditional_rule.open-extension-noetherian» (X := (sp23)))
private theorem fact747 : ¬(ZeroDimensionalSpace (sp14)) :=
  have _h1662 : Nonempty (sp23) := condition730
  propLogic44 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp23)))
private theorem fact748 : ¬(Finite (sp14)) :=
  propLogic41 _ _ fact698 («conditional_rule.open-extension-finite» (X := (sp23)))
private theorem fact749 : Countable (sp14) :=
  propLogic42 _ _ fact699 («conditional_rule.open-extension-countable» (X := (sp23)))
private theorem fact750 : ¬(FirstCountableTopology (sp14)) :=
  propLogic41 _ _ fact700 («conditional_rule.open-extension-first-countable» (X := (sp23)))
private theorem fact751 : ¬(SecondCountableTopology (sp14)) :=
  propLogic41 _ _ fact701 («conditional_rule.open-extension-second-countable» (X := (sp23)))
private theorem fact752 : ¬(BaireSpace (sp14)) :=
  propLogic41 _ _ fact702 («conditional_rule.open-extension-baire» (X := (sp23)))
private theorem fact753 : T0Space (sp14) :=
  propLogic42 _ _ fact703 («conditional_rule.open-extension-t0» (X := (sp23)))
private theorem fact754 : TopologyByExample.TDSpace (sp33) :=
  propLogic42 _ _ fact704 («conditional_rule.open-extension-t-d» (X := (sp47)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition755 : Nonempty (sp47) := by
  have h1680 : Nonempty TopologyByExample.KhalimskyLine := condition729
  let : Nonempty TopologyByExample.KhalimskyLine := h1680
  have h1679 : Nonempty (sp47) := inferInstance
  exact h1679
private theorem fact756 : ¬(T1Space (sp33)) :=
  have _h1681 : Nonempty (sp47) := condition755
  propLogic44 _ («conditional_rule.open-extension-not-t1» (X := (sp47)))
private theorem fact757 : ¬(TopologyByExample.KCSpace (sp33)) :=
  have _h1684 : Nonempty (sp47) := condition755
  propLogic44 _ («conditional_rule.open-extension-not-kc-space» (X := (sp47)))
private theorem fact758 : ¬(T2Space (sp33)) :=
  have _h1687 : Nonempty (sp47) := condition755
  propLogic44 _ («conditional_rule.open-extension-not-t2» (X := (sp47)))
private theorem fact759 : TopologyByExample.DSpace (sp33) :=
  propLogic42 _ _ fact708 («conditional_rule.open-extension-d-space» (X := (sp47)))
private theorem fact760 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic41 _ _ fact709 («conditional_rule.open-extension-well-filtered» (X := (sp47)))
private theorem fact761 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic41 _ _ fact710 («conditional_rule.open-extension-sober» (X := (sp47)))
private theorem fact762 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic41 _ _ fact711 («conditional_rule.open-extension-alexandrov» (X := (sp47)))
private theorem fact763 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic41 _ _ fact712 («conditional_rule.open-extension-scott» (X := (sp47)))
private theorem fact764 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic41 _ _ fact713 («conditional_rule.open-extension-b-space» (X := (sp47)))
private theorem fact765 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic41 _ _ fact714 («conditional_rule.open-extension-c-space» (X := (sp47)))
private theorem fact766 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic42 _ _ fact715 («conditional_rule.open-extension-core-compact» (X := (sp47)))
private theorem fact767 : CompactSpace (sp33) :=
  propLogic31 _ («conditional_rule.open-extension-compact» (X := (sp47)))
private theorem fact768 : LocallyCompactSpace (sp33) :=
  propLogic42 _ _ fact717 («conditional_rule.open-extension-locally-compact» (X := (sp47)))
private theorem fact769 : PrespectralSpace (sp33) :=
  propLogic42 _ _ fact718 («conditional_rule.open-extension-compact-open-basis» (X := (sp47)))
private theorem fact770 : TopologyByExample.CoherentSpace (sp33) :=
  propLogic42 _ _ fact719 («conditional_rule.open-extension-coherent» (X := (sp47)))
private theorem fact771 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic41 _ _ fact720 («conditional_rule.open-extension-noetherian» (X := (sp47)))
private theorem fact772 : ¬(ZeroDimensionalSpace (sp33)) :=
  have _h1716 : Nonempty (sp47) := condition755
  propLogic44 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp47)))
private theorem fact773 : ¬(Finite (sp33)) :=
  propLogic41 _ _ fact722 («conditional_rule.open-extension-finite» (X := (sp47)))
private theorem fact774 : Countable (sp33) :=
  propLogic42 _ _ fact723 («conditional_rule.open-extension-countable» (X := (sp47)))
private theorem fact775 : ¬(FirstCountableTopology (sp33)) :=
  propLogic41 _ _ fact724 («conditional_rule.open-extension-first-countable» (X := (sp47)))
private theorem fact776 : ¬(SecondCountableTopology (sp33)) :=
  propLogic41 _ _ fact725 («conditional_rule.open-extension-second-countable» (X := (sp47)))
private theorem fact777 : ¬(BaireSpace (sp33)) :=
  propLogic41 _ _ fact726 («conditional_rule.open-extension-baire» (X := (sp47)))
private theorem fact778 : T0Space (sp33) :=
  propLogic42 _ _ fact727 («conditional_rule.open-extension-t0» (X := (sp47)))
private theorem fact779 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic92 _ _ _ Shared03.fact369 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact780 : ¬(T1Space (sp24)) :=
  propLogic92 _ _ _ Shared03.fact849 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact781 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic92 _ _ _ Shared03.fact838 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact782 : ¬(T2Space (sp24)) :=
  propLogic92 _ _ _ Shared03.fact851 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact783 : ¬(TopologyByExample.DSpace (sp24)) :=
  propLogic91 _ _ _ fact287 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact784 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic91 _ _ _ fact290 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact785 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic91 _ _ _ fact293 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact786 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic92 _ _ _ Shared03.fact806 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact787 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic91 _ _ _ fact297 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact788 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic91 _ _ _ fact300 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact789 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic91 _ _ _ fact303 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact790 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic90 _ _ _ Shared03.fact360 fact306 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact791 : CompactSpace (sp24) :=
  propLogic90 _ _ _ Shared03.fact350 fact422 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact792 : LocallyCompactSpace (sp24) :=
  propLogic90 _ _ _ Shared03.fact359 fact311 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact793 : PrespectralSpace (sp24) :=
  propLogic90 _ _ _ Shared03.fact354 fact314 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact794 : TopologyByExample.CoherentSpace (sp24) :=
  propLogic90 _ _ _ Shared02.fact306 fact500 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact795 : TopologicalSpace.NoetherianSpace (sp24) :=
  propLogic90 _ _ _ Shared03.fact346 fact499 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact796 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic92 _ _ _ Shared02.fact774 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact797 : ¬(Finite (sp24)) :=
  propLogic92 _ _ _ Shared03.fact837 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact798 : Countable (sp24) :=
  propLogic90 _ _ _ Shared03.fact363 fact323 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact799 : ¬(FirstCountableTopology (sp24)) :=
  propLogic91 _ _ _ fact326 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact800 : ¬(SecondCountableTopology (sp24)) :=
  propLogic91 _ _ _ fact329 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact801 : ¬(BaireSpace (sp24)) :=
  propLogic91 _ _ _ fact332 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact802 : T0Space (sp24) :=
  propLogic90 _ _ _ Shared03.fact373 fact335 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact803 : CompactSpace (sp52) :=
  propLogic31 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact804 : TopologicalSpace.NoetherianSpace (sp52) :=
  propLogic42 _ _ Shared03.fact345 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact805 : TopologyByExample.TDSpace (sp65) :=
  propLogic24 _ _ _ Shared00.fact27 Shared01.fact694 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact806 : T1Space (sp65) :=
  propLogic24 _ _ _ Shared00.fact23 Shared02.fact708 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact807 : ZeroDimensionalSpace (sp65) :=
  propLogic24 _ _ _ Shared00.fact9 Shared01.fact699 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact808 : TopologyByExample.TDSpace (sp35) :=
  propLogic42 _ _ fact0 («conditional_rule.closed-extension-t-d» (X := (sp51)))
private theorem fact809 : ¬(T1Space (sp35)) :=
  have _h1791 : Nonempty (sp51) := condition4
  propLogic44 _ («conditional_rule.closed-extension-not-t1» (X := (sp51)))
private theorem fact810 : ¬(TopologyByExample.KCSpace (sp35)) :=
  have _h1794 : Nonempty (sp51) := condition4
  propLogic44 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp51)))
private theorem fact811 : ¬(T2Space (sp35)) :=
  have _h1797 : Nonempty (sp51) := condition4
  propLogic44 _ («conditional_rule.closed-extension-not-t2» (X := (sp51)))
private theorem fact812 : TopologyByExample.DSpace (sp35) :=
  propLogic42 _ _ fact8 («conditional_rule.closed-extension-d-space» (X := (sp51)))
private theorem fact813 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic41 _ _ fact10 («conditional_rule.closed-extension-well-filtered» (X := (sp51)))
private theorem fact814 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic41 _ _ fact12 («conditional_rule.closed-extension-sober» (X := (sp51)))
private theorem fact815 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic93 _ _ fact14 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp51)))
private theorem fact816 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic94 _ _ _ fact16 («conditional_rule.closed-extension-scott» (X := (sp51)))
private theorem fact817 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic41 _ _ fact18 («conditional_rule.closed-extension-b-space» (X := (sp51)))
private theorem fact818 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic41 _ _ fact20 («conditional_rule.closed-extension-c-space» (X := (sp51)))
private theorem fact819 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic42 _ _ fact22 («conditional_rule.closed-extension-core-compact» (X := (sp51)))
private theorem fact820 : CompactSpace (sp35) :=
  propLogic42 _ _ fact49 («conditional_rule.closed-extension-compact» (X := (sp51)))
private theorem fact821 : LocallyCompactSpace (sp35) :=
  propLogic42 _ _ fact25 («conditional_rule.closed-extension-locally-compact» (X := (sp51)))
private theorem fact822 : ¬(PrespectralSpace (sp35)) :=
  propLogic41 _ _ fact27 («conditional_rule.closed-extension-compact-open-basis» (X := (sp51)))
private theorem fact823 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic41 _ _ fact29 («conditional_rule.closed-extension-coherent» (X := (sp51)))
private theorem fact824 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic41 _ _ fact31 («conditional_rule.closed-extension-noetherian» (X := (sp51)))
private theorem fact825 : ¬(ZeroDimensionalSpace (sp35)) :=
  have _h1826 : Nonempty (sp51) := condition4
  propLogic44 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp51)))
private theorem fact826 : ¬(Finite (sp35)) :=
  propLogic41 _ _ fact34 («conditional_rule.closed-extension-finite» (X := (sp51)))
private theorem fact827 : ¬(Countable (sp35)) :=
  propLogic41 _ _ fact36 («conditional_rule.closed-extension-countable» (X := (sp51)))
private theorem fact828 : ¬(FirstCountableTopology (sp35)) :=
  propLogic41 _ _ fact38 («conditional_rule.closed-extension-first-countable» (X := (sp51)))
private theorem fact829 : ¬(SecondCountableTopology (sp35)) :=
  propLogic41 _ _ fact40 («conditional_rule.closed-extension-second-countable» (X := (sp51)))
private theorem fact830 : BaireSpace (sp35) :=
  propLogic31 _ («conditional_rule.closed-extension-baire» (X := (sp51)))
private theorem fact831 : T0Space (sp35) :=
  propLogic42 _ _ fact44 («conditional_rule.closed-extension-t0» (X := (sp51)))
private theorem fact832 : TopologyByExample.TDSpace (sp19) :=
  propLogic90 _ _ _ Shared00.fact27 Shared00.fact361 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact833 : ¬(T1Space (sp19)) :=
  propLogic91 _ _ _ Shared00.fact363 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact834 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic91 _ _ _ Shared00.fact355 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact835 : ¬(T2Space (sp19)) :=
  propLogic91 _ _ _ Shared00.fact364 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact836 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic91 _ _ _ Shared00.fact352 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact837 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic91 _ _ _ Shared00.fact365 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact838 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic91 _ _ _ Shared00.fact358 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact839 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic92 _ _ _ Shared00.fact2 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact840 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic92 _ _ _ Shared00.fact28 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact841 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic92 _ _ _ Shared00.fact6 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact842 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic92 _ _ _ Shared00.fact5 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact843 : ¬(TopologyByExample.CoreCompactSpace (sp19)) :=
  propLogic92 _ _ _ Shared00.fact22 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact844 : ¬(CompactSpace (sp19)) :=
  propLogic92 _ _ _ Shared00.fact18 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact845 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic92 _ _ _ Shared00.fact19 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact846 : ¬(PrespectralSpace (sp19)) :=
  propLogic92 _ _ _ Shared00.fact20 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact847 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic91 _ _ _ Shared00.fact347 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact848 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic92 _ _ _ Shared00.fact26 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact849 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic91 _ _ _ Shared00.fact366 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact850 : ¬(Finite (sp19)) :=
  propLogic92 _ _ _ Shared00.fact25 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact851 : Countable (sp19) :=
  propLogic90 _ _ _ Shared00.fact3 Shared00.fact351 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact852 : ¬(FirstCountableTopology (sp19)) :=
  propLogic92 _ _ _ Shared00.fact1 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact853 : ¬(SecondCountableTopology (sp19)) :=
  propLogic92 _ _ _ Shared00.fact4 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact854 : BaireSpace (sp19) :=
  propLogic90 _ _ _ Shared00.fact8 Shared00.fact345 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact855 : T0Space (sp19) :=
  propLogic90 _ _ _ Shared00.fact10 Shared00.fact362 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact856 : TopologyByExample.TDSpace (sp21) :=
  propLogic42 _ _ fact134 («conditional_rule.closed-extension-t-d» (X := (sp41)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition857 : Nonempty (sp41) := by
  have h1892 : Nonempty ℚ := condition177
  let : Nonempty ℚ := h1892
  have h1891 : Nonempty (sp41) := inferInstance
  exact h1891
private theorem fact858 : ¬(T1Space (sp21)) :=
  have _h1893 : Nonempty (sp41) := condition857
  propLogic44 _ («conditional_rule.closed-extension-not-t1» (X := (sp41)))
private theorem fact859 : ¬(TopologyByExample.KCSpace (sp21)) :=
  have _h1896 : Nonempty (sp41) := condition857
  propLogic44 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp41)))
private theorem fact860 : ¬(T2Space (sp21)) :=
  have _h1899 : Nonempty (sp41) := condition857
  propLogic44 _ («conditional_rule.closed-extension-not-t2» (X := (sp41)))
private theorem fact861 : TopologyByExample.DSpace (sp21) :=
  propLogic42 _ _ fact138 («conditional_rule.closed-extension-d-space» (X := (sp41)))
private theorem fact862 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic41 _ _ fact139 («conditional_rule.closed-extension-well-filtered» (X := (sp41)))
private theorem fact863 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic41 _ _ fact140 («conditional_rule.closed-extension-sober» (X := (sp41)))
private theorem fact864 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic93 _ _ fact143 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp41)))
private theorem fact865 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic94 _ _ _ fact145 («conditional_rule.closed-extension-scott» (X := (sp41)))
private theorem fact866 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic41 _ _ fact147 («conditional_rule.closed-extension-b-space» (X := (sp41)))
private theorem fact867 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic41 _ _ fact149 («conditional_rule.closed-extension-c-space» (X := (sp41)))
private theorem fact868 : ¬(TopologyByExample.CoreCompactSpace (sp21)) :=
  propLogic41 _ _ fact150 («conditional_rule.closed-extension-core-compact» (X := (sp41)))
private theorem fact869 : ¬(CompactSpace (sp21)) :=
  propLogic41 _ _ fact151 («conditional_rule.closed-extension-compact» (X := (sp41)))
private theorem fact870 : ¬(LocallyCompactSpace (sp21)) :=
  propLogic41 _ _ fact152 («conditional_rule.closed-extension-locally-compact» (X := (sp41)))
private theorem fact871 : ¬(PrespectralSpace (sp21)) :=
  propLogic41 _ _ fact153 («conditional_rule.closed-extension-compact-open-basis» (X := (sp41)))
private theorem fact872 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic41 _ _ fact154 («conditional_rule.closed-extension-coherent» (X := (sp41)))
private theorem fact873 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic41 _ _ fact156 («conditional_rule.closed-extension-noetherian» (X := (sp41)))
private theorem fact874 : ¬(ZeroDimensionalSpace (sp21)) :=
  have _h1928 : Nonempty (sp41) := condition857
  propLogic44 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp41)))
private theorem fact875 : ¬(Finite (sp21)) :=
  propLogic41 _ _ fact159 («conditional_rule.closed-extension-finite» (X := (sp41)))
private theorem fact876 : Countable (sp21) :=
  propLogic42 _ _ fact161 («conditional_rule.closed-extension-countable» (X := (sp41)))
private theorem fact877 : ¬(FirstCountableTopology (sp21)) :=
  propLogic41 _ _ fact162 («conditional_rule.closed-extension-first-countable» (X := (sp41)))
private theorem fact878 : ¬(SecondCountableTopology (sp21)) :=
  propLogic41 _ _ fact163 («conditional_rule.closed-extension-second-countable» (X := (sp41)))
private theorem fact879 : BaireSpace (sp21) :=
  propLogic31 _ («conditional_rule.closed-extension-baire» (X := (sp41)))
private theorem fact880 : T0Space (sp21) :=
  propLogic42 _ _ fact165 («conditional_rule.closed-extension-t0» (X := (sp41)))
private theorem fact881 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic59 _ _ _ Shared02.fact766 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact882 : ¬(T1Space (sp37)) :=
  propLogic59 _ _ _ Shared02.fact769 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact883 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic59 _ _ _ Shared02.fact757 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact884 : ¬(T2Space (sp37)) :=
  propLogic59 _ _ _ Shared02.fact771 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact885 : TopologyByExample.DSpace (sp37) :=
  propLogic69 _ _ _ Shared00.fact24 Shared02.fact751 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact886 : TopologyByExample.WellFilteredSpace (sp37) :=
  propLogic69 _ _ _ Shared00.fact29 Shared02.fact772 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact887 : TopologyByExample.SoberSpace (sp37) :=
  propLogic69 _ _ _ Shared00.fact21 Shared02.fact765 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact888 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic61 _ _ _ Shared00.fact2 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact889 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic61 _ _ _ Shared00.fact28 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact890 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic61 _ _ _ Shared00.fact6 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact891 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic61 _ _ _ Shared00.fact5 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact892 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic61 _ _ _ Shared00.fact22 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact893 : ¬(CompactSpace (sp37)) :=
  propLogic61 _ _ _ Shared00.fact18 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact894 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic61 _ _ _ Shared00.fact19 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact895 : ¬(PrespectralSpace (sp37)) :=
  propLogic61 _ _ _ Shared00.fact20 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact896 : ¬(TopologyByExample.CoherentSpace (sp37)) :=
  propLogic59 _ _ _ Shared02.fact740 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact897 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic61 _ _ _ Shared00.fact26 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact898 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic59 _ _ _ Shared02.fact775 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact899 : ¬(Finite (sp37)) :=
  propLogic61 _ _ _ Shared00.fact25 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact900 : Countable (sp37) :=
  propLogic69 _ _ _ Shared00.fact3 Shared02.fact749 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact901 : ¬(FirstCountableTopology (sp37)) :=
  propLogic61 _ _ _ Shared00.fact1 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact902 : ¬(SecondCountableTopology (sp37)) :=
  propLogic61 _ _ _ Shared00.fact4 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact903 : BaireSpace (sp37) :=
  propLogic69 _ _ _ Shared00.fact8 Shared02.fact736 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact904 : T0Space (sp37) :=
  propLogic69 _ _ _ Shared00.fact10 Shared02.fact768 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact905 : BaireSpace (sp50) :=
  have _h1991 : Nonempty TopologyByExample.ArensSpace := condition176
  have _h1992 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition212
  propLogic46 _ _ _ _ _ _ _ Shared00.fact8 Shared03.fact428 Shared03.fact432 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact906 : TopologyByExample.TDSpace (sp57) :=
  propLogic67 _ _ _ Shared00.fact27 Shared03.fact860 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact907 : T1Space (sp57) :=
  propLogic67 _ _ _ Shared00.fact23 Shared03.fact854 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact908 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic51 _ _ _ Shared03.fact1129 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact909 : ¬(T2Space (sp57)) :=
  propLogic51 _ _ _ Shared03.fact1132 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact910 : TopologyByExample.DSpace (sp57) :=
  propLogic67 _ _ _ Shared00.fact24 Shared03.fact1128 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact911 : TopologyByExample.WellFilteredSpace (sp57) :=
  propLogic67 _ _ _ Shared00.fact29 Shared03.fact1134 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact912 : TopologyByExample.SoberSpace (sp57) :=
  propLogic67 _ _ _ Shared00.fact21 Shared03.fact1131 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact913 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic48 _ _ _ Shared00.fact2 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact914 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic48 _ _ _ Shared00.fact28 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact915 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic48 _ _ _ Shared00.fact6 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact916 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic48 _ _ _ Shared00.fact5 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact917 : ¬(TopologyByExample.CoreCompactSpace (sp57)) :=
  propLogic48 _ _ _ Shared00.fact22 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact918 : ¬(CompactSpace (sp57)) :=
  propLogic48 _ _ _ Shared00.fact18 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact919 : ¬(LocallyCompactSpace (sp57)) :=
  propLogic48 _ _ _ Shared00.fact19 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact920 : ¬(PrespectralSpace (sp57)) :=
  propLogic48 _ _ _ Shared00.fact20 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact921 : ¬(TopologyByExample.CoherentSpace (sp57)) :=
  propLogic51 _ _ _ Shared03.fact867 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact922 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic48 _ _ _ Shared00.fact26 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact923 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic51 _ _ _ Shared03.fact1135 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact924 : ¬(Finite (sp57)) :=
  propLogic48 _ _ _ Shared00.fact25 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact925 : Countable (sp57) :=
  propLogic67 _ _ _ Shared00.fact3 Shared03.fact878 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact926 : ¬(FirstCountableTopology (sp57)) :=
  propLogic48 _ _ _ Shared00.fact1 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact927 : ¬(SecondCountableTopology (sp57)) :=
  propLogic48 _ _ _ Shared00.fact4 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact928 : BaireSpace (sp57) :=
  propLogic67 _ _ _ Shared00.fact8 Shared03.fact1127 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact929 : T0Space (sp57) :=
  propLogic67 _ _ _ Shared00.fact10 Shared03.fact894 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact930 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic41 _ _ fact282 («conditional_rule.closed-extension-t-d» (X := (sp1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition931 : Nonempty (sp1) := by
  have h2046 : Nonempty TopologyByExample.NatTopScottSpace := condition353
  let : Nonempty TopologyByExample.NatTopScottSpace := h2046
  have h2045 : Nonempty (sp1) := inferInstance
  exact h2045
private theorem fact932 : ¬(T1Space (sp0)) :=
  have _h2047 : Nonempty (sp1) := condition931
  propLogic44 _ («conditional_rule.closed-extension-not-t1» (X := (sp1)))
private theorem fact933 : ¬(TopologyByExample.KCSpace (sp0)) :=
  have _h2050 : Nonempty (sp1) := condition931
  propLogic44 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp1)))
private theorem fact934 : ¬(T2Space (sp0)) :=
  have _h2053 : Nonempty (sp1) := condition931
  propLogic44 _ («conditional_rule.closed-extension-not-t2» (X := (sp1)))
private theorem fact935 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic41 _ _ fact289 («conditional_rule.closed-extension-d-space» (X := (sp1)))
private theorem fact936 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic41 _ _ fact292 («conditional_rule.closed-extension-well-filtered» (X := (sp1)))
private theorem fact937 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic41 _ _ fact295 («conditional_rule.closed-extension-sober» (X := (sp1)))
private theorem fact938 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic93 _ _ fact296 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp1)))
private theorem fact939 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic94 _ _ _ fact299 («conditional_rule.closed-extension-scott» (X := (sp1)))
private theorem fact940 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic41 _ _ fact302 («conditional_rule.closed-extension-b-space» (X := (sp1)))
private theorem fact941 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic41 _ _ fact305 («conditional_rule.closed-extension-c-space» (X := (sp1)))
private theorem fact942 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic42 _ _ fact308 («conditional_rule.closed-extension-core-compact» (X := (sp1)))
private theorem fact943 : ¬(CompactSpace (sp0)) :=
  propLogic41 _ _ fact310 («conditional_rule.closed-extension-compact» (X := (sp1)))
private theorem fact944 : LocallyCompactSpace (sp0) :=
  propLogic42 _ _ fact313 («conditional_rule.closed-extension-locally-compact» (X := (sp1)))
private theorem fact945 : PrespectralSpace (sp0) :=
  propLogic42 _ _ fact316 («conditional_rule.closed-extension-compact-open-basis» (X := (sp1)))
private theorem fact946 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic41 _ _ fact318 («conditional_rule.closed-extension-coherent» (X := (sp1)))
private theorem fact947 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic41 _ _ fact320 («conditional_rule.closed-extension-noetherian» (X := (sp1)))
private theorem fact948 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h2082 : Nonempty (sp1) := condition931
  propLogic44 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp1)))
private theorem fact949 : ¬(Finite (sp0)) :=
  propLogic41 _ _ fact322 («conditional_rule.closed-extension-finite» (X := (sp1)))
private theorem fact950 : Countable (sp0) :=
  propLogic42 _ _ fact325 («conditional_rule.closed-extension-countable» (X := (sp1)))
private theorem fact951 : ¬(FirstCountableTopology (sp0)) :=
  propLogic41 _ _ fact328 («conditional_rule.closed-extension-first-countable» (X := (sp1)))
private theorem fact952 : ¬(SecondCountableTopology (sp0)) :=
  propLogic41 _ _ fact331 («conditional_rule.closed-extension-second-countable» (X := (sp1)))
private theorem fact953 : BaireSpace (sp0) :=
  propLogic31 _ («conditional_rule.closed-extension-baire» (X := (sp1)))
private theorem fact954 : T0Space (sp0) :=
  propLogic42 _ _ fact337 («conditional_rule.closed-extension-t0» (X := (sp1)))
private theorem fact955 : TopologyByExample.TDSpace (sp3) :=
  propLogic42 _ _ fact339 («conditional_rule.closed-extension-t-d» (X := (sp8)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition956 : Nonempty ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) := by
  have h2101 : Nonempty TopologyByExample.KhalimskyLine := condition729
  let : Nonempty TopologyByExample.KhalimskyLine := h2101
  have h2102 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition212
  let : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := h2102
  have h2100 : Nonempty ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) := inferInstance
  exact h2100
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition957 : Nonempty (sp8) := by
  have h2103 : Nonempty ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) := condition956
  let : Nonempty ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) := h2103
  have h2099 : Nonempty (sp8) := inferInstance
  exact h2099
private theorem fact958 : ¬(T1Space (sp3)) :=
  have _h2104 : Nonempty (sp8) := condition957
  propLogic44 _ («conditional_rule.closed-extension-not-t1» (X := (sp8)))
private theorem fact959 : ¬(TopologyByExample.KCSpace (sp3)) :=
  have _h2107 : Nonempty (sp8) := condition957
  propLogic44 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp8)))
private theorem fact960 : ¬(T2Space (sp3)) :=
  have _h2110 : Nonempty (sp8) := condition957
  propLogic44 _ («conditional_rule.closed-extension-not-t2» (X := (sp8)))
private theorem fact961 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic41 _ _ fact288 («conditional_rule.closed-extension-d-space» (X := (sp8)))
private theorem fact962 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic41 _ _ fact291 («conditional_rule.closed-extension-well-filtered» (X := (sp8)))
private theorem fact963 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic41 _ _ fact294 («conditional_rule.closed-extension-sober» (X := (sp8)))
private theorem fact964 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic93 _ _ fact347 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp8)))
private theorem fact965 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic94 _ _ _ fact298 («conditional_rule.closed-extension-scott» (X := (sp8)))
private theorem fact966 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic41 _ _ fact301 («conditional_rule.closed-extension-b-space» (X := (sp8)))
private theorem fact967 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic41 _ _ fact304 («conditional_rule.closed-extension-c-space» (X := (sp8)))
private theorem fact968 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic42 _ _ fact307 («conditional_rule.closed-extension-core-compact» (X := (sp8)))
private theorem fact969 : ¬(CompactSpace (sp3)) :=
  propLogic41 _ _ fact309 («conditional_rule.closed-extension-compact» (X := (sp8)))
private theorem fact970 : LocallyCompactSpace (sp3) :=
  propLogic42 _ _ fact312 («conditional_rule.closed-extension-locally-compact» (X := (sp8)))
private theorem fact971 : PrespectralSpace (sp3) :=
  propLogic42 _ _ fact315 («conditional_rule.closed-extension-compact-open-basis» (X := (sp8)))
private theorem fact972 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic41 _ _ fact317 («conditional_rule.closed-extension-coherent» (X := (sp8)))
private theorem fact973 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic41 _ _ fact319 («conditional_rule.closed-extension-noetherian» (X := (sp8)))
private theorem fact974 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h2139 : Nonempty (sp8) := condition957
  propLogic44 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp8)))
private theorem fact975 : ¬(Finite (sp3)) :=
  propLogic41 _ _ fact351 («conditional_rule.closed-extension-finite» (X := (sp8)))
private theorem fact976 : Countable (sp3) :=
  propLogic42 _ _ fact324 («conditional_rule.closed-extension-countable» (X := (sp8)))
private theorem fact977 : ¬(FirstCountableTopology (sp3)) :=
  propLogic41 _ _ fact327 («conditional_rule.closed-extension-first-countable» (X := (sp8)))
private theorem fact978 : ¬(SecondCountableTopology (sp3)) :=
  propLogic41 _ _ fact330 («conditional_rule.closed-extension-second-countable» (X := (sp8)))
private theorem fact979 : BaireSpace (sp3) :=
  propLogic31 _ («conditional_rule.closed-extension-baire» (X := (sp8)))
private theorem fact980 : T0Space (sp3) :=
  propLogic42 _ _ fact336 («conditional_rule.closed-extension-t0» (X := (sp8)))
private theorem fact981 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic41 _ _ fact352 («conditional_rule.closed-extension-t-d» (X := (sp7)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition982 : Nonempty (sp7) := by
  have h2157 : Nonempty ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) := condition956
  let : Nonempty ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) := h2157
  have h2156 : Nonempty (sp7) := inferInstance
  exact h2156
private theorem fact983 : ¬(T1Space (sp2)) :=
  have _h2158 : Nonempty (sp7) := condition982
  propLogic44 _ («conditional_rule.closed-extension-not-t1» (X := (sp7)))
private theorem fact984 : ¬(TopologyByExample.KCSpace (sp2)) :=
  have _h2161 : Nonempty (sp7) := condition982
  propLogic44 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp7)))
private theorem fact985 : ¬(T2Space (sp2)) :=
  have _h2164 : Nonempty (sp7) := condition982
  propLogic44 _ («conditional_rule.closed-extension-not-t2» (X := (sp7)))
private theorem fact986 : TopologyByExample.DSpace (sp2) :=
  propLogic42 _ _ fact361 («conditional_rule.closed-extension-d-space» (X := (sp7)))
private theorem fact987 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic41 _ _ fact363 («conditional_rule.closed-extension-well-filtered» (X := (sp7)))
private theorem fact988 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic41 _ _ fact365 («conditional_rule.closed-extension-sober» (X := (sp7)))
private theorem fact989 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic93 _ _ fact366 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp7)))
private theorem fact990 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic94 _ _ _ fact368 («conditional_rule.closed-extension-scott» (X := (sp7)))
private theorem fact991 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic41 _ _ fact369 («conditional_rule.closed-extension-b-space» (X := (sp7)))
private theorem fact992 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic41 _ _ fact370 («conditional_rule.closed-extension-c-space» (X := (sp7)))
private theorem fact993 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic42 _ _ fact371 («conditional_rule.closed-extension-core-compact» (X := (sp7)))
private theorem fact994 : ¬(CompactSpace (sp2)) :=
  propLogic41 _ _ fact372 («conditional_rule.closed-extension-compact» (X := (sp7)))
private theorem fact995 : LocallyCompactSpace (sp2) :=
  propLogic42 _ _ fact373 («conditional_rule.closed-extension-locally-compact» (X := (sp7)))
private theorem fact996 : PrespectralSpace (sp2) :=
  propLogic42 _ _ fact374 («conditional_rule.closed-extension-compact-open-basis» (X := (sp7)))
private theorem fact997 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic41 _ _ fact375 («conditional_rule.closed-extension-coherent» (X := (sp7)))
private theorem fact998 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic41 _ _ fact376 («conditional_rule.closed-extension-noetherian» (X := (sp7)))
private theorem fact999 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h2193 : Nonempty (sp7) := condition982
  propLogic44 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp7)))
private theorem fact1000 : ¬(Finite (sp2)) :=
  propLogic41 _ _ fact380 («conditional_rule.closed-extension-finite» (X := (sp7)))
private theorem fact1001 : Countable (sp2) :=
  propLogic42 _ _ fact381 («conditional_rule.closed-extension-countable» (X := (sp7)))
private theorem fact1002 : ¬(FirstCountableTopology (sp2)) :=
  propLogic41 _ _ fact382 («conditional_rule.closed-extension-first-countable» (X := (sp7)))
private theorem fact1003 : ¬(SecondCountableTopology (sp2)) :=
  propLogic41 _ _ fact383 («conditional_rule.closed-extension-second-countable» (X := (sp7)))
private theorem fact1004 : BaireSpace (sp2) :=
  propLogic31 _ («conditional_rule.closed-extension-baire» (X := (sp7)))
private theorem fact1005 : T0Space (sp2) :=
  propLogic42 _ _ fact385 («conditional_rule.closed-extension-t0» (X := (sp7)))
private theorem fact1006 : TopologyByExample.TDSpace (sp16) :=
  propLogic42 _ _ fact386 («conditional_rule.closed-extension-t-d» (X := (sp28)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1007 : Nonempty (sp28) := by
  have h2211 : Nonempty TopologyByExample.KhalimskyLine := condition729
  let : Nonempty TopologyByExample.KhalimskyLine := h2211
  have h2210 : Nonempty (sp28) := inferInstance
  exact h2210
private theorem fact1008 : ¬(T1Space (sp16)) :=
  have _h2212 : Nonempty (sp28) := condition1007
  propLogic44 _ («conditional_rule.closed-extension-not-t1» (X := (sp28)))
private theorem fact1009 : ¬(TopologyByExample.KCSpace (sp16)) :=
  have _h2215 : Nonempty (sp28) := condition1007
  propLogic44 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp28)))
private theorem fact1010 : ¬(T2Space (sp16)) :=
  have _h2218 : Nonempty (sp28) := condition1007
  propLogic44 _ («conditional_rule.closed-extension-not-t2» (X := (sp28)))
private theorem fact1011 : TopologyByExample.DSpace (sp16) :=
  propLogic42 _ _ fact390 («conditional_rule.closed-extension-d-space» (X := (sp28)))
private theorem fact1012 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic41 _ _ fact391 («conditional_rule.closed-extension-well-filtered» (X := (sp28)))
private theorem fact1013 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic41 _ _ fact392 («conditional_rule.closed-extension-sober» (X := (sp28)))
private theorem fact1014 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic93 _ _ fact393 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp28)))
private theorem fact1015 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic94 _ _ _ fact394 («conditional_rule.closed-extension-scott» (X := (sp28)))
private theorem fact1016 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic41 _ _ fact395 («conditional_rule.closed-extension-b-space» (X := (sp28)))
private theorem fact1017 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic41 _ _ fact396 («conditional_rule.closed-extension-c-space» (X := (sp28)))
private theorem fact1018 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic42 _ _ fact397 («conditional_rule.closed-extension-core-compact» (X := (sp28)))
private theorem fact1019 : ¬(CompactSpace (sp16)) :=
  propLogic41 _ _ fact398 («conditional_rule.closed-extension-compact» (X := (sp28)))
private theorem fact1020 : LocallyCompactSpace (sp16) :=
  propLogic42 _ _ fact399 («conditional_rule.closed-extension-locally-compact» (X := (sp28)))
private theorem fact1021 : PrespectralSpace (sp16) :=
  propLogic42 _ _ fact400 («conditional_rule.closed-extension-compact-open-basis» (X := (sp28)))
private theorem fact1022 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic41 _ _ fact401 («conditional_rule.closed-extension-coherent» (X := (sp28)))
private theorem fact1023 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic41 _ _ fact402 («conditional_rule.closed-extension-noetherian» (X := (sp28)))
private theorem fact1024 : ¬(ZeroDimensionalSpace (sp16)) :=
  have _h2247 : Nonempty (sp28) := condition1007
  propLogic44 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp28)))
private theorem fact1025 : ¬(Finite (sp16)) :=
  propLogic41 _ _ fact404 («conditional_rule.closed-extension-finite» (X := (sp28)))
private theorem fact1026 : Countable (sp16) :=
  propLogic42 _ _ fact405 («conditional_rule.closed-extension-countable» (X := (sp28)))
private theorem fact1027 : ¬(FirstCountableTopology (sp16)) :=
  propLogic41 _ _ fact406 («conditional_rule.closed-extension-first-countable» (X := (sp28)))
private theorem fact1028 : ¬(SecondCountableTopology (sp16)) :=
  propLogic41 _ _ fact407 («conditional_rule.closed-extension-second-countable» (X := (sp28)))
private theorem fact1029 : BaireSpace (sp16) :=
  propLogic31 _ («conditional_rule.closed-extension-baire» (X := (sp28)))
private theorem fact1030 : T0Space (sp16) :=
  propLogic42 _ _ fact409 («conditional_rule.closed-extension-t0» (X := (sp28)))
private theorem fact1031 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic41 _ _ fact410 («conditional_rule.closed-extension-t-d» (X := (sp9)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1032 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := by
  have h2266 : Nonempty TopologyByExample.PosetTwoZeros := condition141
  let : Nonempty TopologyByExample.PosetTwoZeros := h2266
  have h2267 : Nonempty TopologyByExample.NatTopScottSpace := condition353
  let : Nonempty TopologyByExample.NatTopScottSpace := h2267
  have h2265 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h2265
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1033 : Nonempty (sp9) := by
  have h2268 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := condition1032
  let : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := h2268
  have h2264 : Nonempty (sp9) := inferInstance
  exact h2264
private theorem fact1034 : ¬(T1Space (sp4)) :=
  have _h2269 : Nonempty (sp9) := condition1033
  propLogic44 _ («conditional_rule.closed-extension-not-t1» (X := (sp9)))
private theorem fact1035 : ¬(TopologyByExample.KCSpace (sp4)) :=
  have _h2272 : Nonempty (sp9) := condition1033
  propLogic44 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp9)))
private theorem fact1036 : ¬(T2Space (sp4)) :=
  have _h2275 : Nonempty (sp9) := condition1033
  propLogic44 _ («conditional_rule.closed-extension-not-t2» (X := (sp9)))
private theorem fact1037 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic41 _ _ fact414 («conditional_rule.closed-extension-d-space» (X := (sp9)))
private theorem fact1038 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic41 _ _ fact415 («conditional_rule.closed-extension-well-filtered» (X := (sp9)))
private theorem fact1039 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic41 _ _ fact416 («conditional_rule.closed-extension-sober» (X := (sp9)))
private theorem fact1040 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic93 _ _ fact417 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp9)))
private theorem fact1041 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic94 _ _ _ fact418 («conditional_rule.closed-extension-scott» (X := (sp9)))
private theorem fact1042 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic41 _ _ fact419 («conditional_rule.closed-extension-b-space» (X := (sp9)))
private theorem fact1043 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic41 _ _ fact420 («conditional_rule.closed-extension-c-space» (X := (sp9)))
private theorem fact1044 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic42 _ _ fact421 («conditional_rule.closed-extension-core-compact» (X := (sp9)))
private theorem fact1045 : CompactSpace (sp4) :=
  propLogic42 _ _ fact423 («conditional_rule.closed-extension-compact» (X := (sp9)))
private theorem fact1046 : LocallyCompactSpace (sp4) :=
  propLogic42 _ _ fact424 («conditional_rule.closed-extension-locally-compact» (X := (sp9)))
private theorem fact1047 : PrespectralSpace (sp4) :=
  propLogic42 _ _ fact425 («conditional_rule.closed-extension-compact-open-basis» (X := (sp9)))
private theorem fact1048 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic41 _ _ fact426 («conditional_rule.closed-extension-coherent» (X := (sp9)))
private theorem fact1049 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic41 _ _ fact427 («conditional_rule.closed-extension-noetherian» (X := (sp9)))
private theorem fact1050 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h2304 : Nonempty (sp9) := condition1033
  propLogic44 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp9)))
private theorem fact1051 : ¬(Finite (sp4)) :=
  propLogic41 _ _ fact429 («conditional_rule.closed-extension-finite» (X := (sp9)))
private theorem fact1052 : Countable (sp4) :=
  propLogic42 _ _ fact430 («conditional_rule.closed-extension-countable» (X := (sp9)))
private theorem fact1053 : ¬(FirstCountableTopology (sp4)) :=
  propLogic41 _ _ fact431 («conditional_rule.closed-extension-first-countable» (X := (sp9)))
private theorem fact1054 : ¬(SecondCountableTopology (sp4)) :=
  propLogic41 _ _ fact432 («conditional_rule.closed-extension-second-countable» (X := (sp9)))
private theorem fact1055 : BaireSpace (sp4) :=
  propLogic31 _ («conditional_rule.closed-extension-baire» (X := (sp9)))
private theorem fact1056 : T0Space (sp4) :=
  propLogic42 _ _ fact434 («conditional_rule.closed-extension-t0» (X := (sp9)))
private theorem fact1057 : TopologyByExample.TDSpace (sp17) :=
  propLogic42 _ _ fact435 («conditional_rule.closed-extension-t-d» (X := (sp29)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1058 : Nonempty (sp29) := by
  have h2322 : Nonempty TopologyByExample.PosetTwoZeros := condition141
  let : Nonempty TopologyByExample.PosetTwoZeros := h2322
  have h2321 : Nonempty (sp29) := inferInstance
  exact h2321
private theorem fact1059 : ¬(T1Space (sp17)) :=
  have _h2323 : Nonempty (sp29) := condition1058
  propLogic44 _ («conditional_rule.closed-extension-not-t1» (X := (sp29)))
private theorem fact1060 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have _h2326 : Nonempty (sp29) := condition1058
  propLogic44 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp29)))
private theorem fact1061 : ¬(T2Space (sp17)) :=
  have _h2329 : Nonempty (sp29) := condition1058
  propLogic44 _ («conditional_rule.closed-extension-not-t2» (X := (sp29)))
private theorem fact1062 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic41 _ _ fact439 («conditional_rule.closed-extension-d-space» (X := (sp29)))
private theorem fact1063 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic41 _ _ fact440 («conditional_rule.closed-extension-well-filtered» (X := (sp29)))
private theorem fact1064 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic41 _ _ fact441 («conditional_rule.closed-extension-sober» (X := (sp29)))
private theorem fact1065 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic93 _ _ fact442 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp29)))
private theorem fact1066 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic94 _ _ _ fact443 («conditional_rule.closed-extension-scott» (X := (sp29)))
private theorem fact1067 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic41 _ _ fact444 («conditional_rule.closed-extension-b-space» (X := (sp29)))
private theorem fact1068 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic41 _ _ fact445 («conditional_rule.closed-extension-c-space» (X := (sp29)))
private theorem fact1069 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic42 _ _ fact446 («conditional_rule.closed-extension-core-compact» (X := (sp29)))
private theorem fact1070 : CompactSpace (sp17) :=
  propLogic42 _ _ fact447 («conditional_rule.closed-extension-compact» (X := (sp29)))
private theorem fact1071 : LocallyCompactSpace (sp17) :=
  propLogic42 _ _ fact448 («conditional_rule.closed-extension-locally-compact» (X := (sp29)))
private theorem fact1072 : PrespectralSpace (sp17) :=
  propLogic42 _ _ fact449 («conditional_rule.closed-extension-compact-open-basis» (X := (sp29)))
private theorem fact1073 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic41 _ _ fact450 («conditional_rule.closed-extension-coherent» (X := (sp29)))
private theorem fact1074 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic41 _ _ fact451 («conditional_rule.closed-extension-noetherian» (X := (sp29)))
private theorem fact1075 : ¬(ZeroDimensionalSpace (sp17)) :=
  have _h2358 : Nonempty (sp29) := condition1058
  propLogic44 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp29)))
private theorem fact1076 : ¬(Finite (sp17)) :=
  propLogic41 _ _ fact453 («conditional_rule.closed-extension-finite» (X := (sp29)))
private theorem fact1077 : Countable (sp17) :=
  propLogic42 _ _ fact454 («conditional_rule.closed-extension-countable» (X := (sp29)))
private theorem fact1078 : ¬(FirstCountableTopology (sp17)) :=
  propLogic41 _ _ fact455 («conditional_rule.closed-extension-first-countable» (X := (sp29)))
private theorem fact1079 : ¬(SecondCountableTopology (sp17)) :=
  propLogic41 _ _ fact456 («conditional_rule.closed-extension-second-countable» (X := (sp29)))
private theorem fact1080 : BaireSpace (sp17) :=
  propLogic31 _ («conditional_rule.closed-extension-baire» (X := (sp29)))
private theorem fact1081 : T0Space (sp17) :=
  propLogic42 _ _ fact458 («conditional_rule.closed-extension-t0» (X := (sp29)))
private theorem fact1082 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic41 _ _ fact459 («conditional_rule.closed-extension-t-d» (X := (sp25)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1083 : Nonempty (sp25) := by
  have h2376 : Nonempty TopologyByExample.NatTopScottSpace := condition353
  let : Nonempty TopologyByExample.NatTopScottSpace := h2376
  have h2375 : Nonempty (sp25) := inferInstance
  exact h2375
private theorem fact1084 : ¬(T1Space (sp13)) :=
  have _h2377 : Nonempty (sp25) := condition1083
  propLogic44 _ («conditional_rule.closed-extension-not-t1» (X := (sp25)))
private theorem fact1085 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have _h2380 : Nonempty (sp25) := condition1083
  propLogic44 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp25)))
private theorem fact1086 : ¬(T2Space (sp13)) :=
  have _h2383 : Nonempty (sp25) := condition1083
  propLogic44 _ («conditional_rule.closed-extension-not-t2» (X := (sp25)))
private theorem fact1087 : TopologyByExample.DSpace (sp13) :=
  propLogic42 _ _ fact463 («conditional_rule.closed-extension-d-space» (X := (sp25)))
private theorem fact1088 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic41 _ _ fact464 («conditional_rule.closed-extension-well-filtered» (X := (sp25)))
private theorem fact1089 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic41 _ _ fact465 («conditional_rule.closed-extension-sober» (X := (sp25)))
private theorem fact1090 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic93 _ _ fact466 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp25)))
private theorem fact1091 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic94 _ _ _ fact467 («conditional_rule.closed-extension-scott» (X := (sp25)))
private theorem fact1092 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic41 _ _ fact468 («conditional_rule.closed-extension-b-space» (X := (sp25)))
private theorem fact1093 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic41 _ _ fact469 («conditional_rule.closed-extension-c-space» (X := (sp25)))
private theorem fact1094 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic42 _ _ fact470 («conditional_rule.closed-extension-core-compact» (X := (sp25)))
private theorem fact1095 : CompactSpace (sp13) :=
  propLogic42 _ _ fact472 («conditional_rule.closed-extension-compact» (X := (sp25)))
private theorem fact1096 : LocallyCompactSpace (sp13) :=
  propLogic42 _ _ fact473 («conditional_rule.closed-extension-locally-compact» (X := (sp25)))
private theorem fact1097 : PrespectralSpace (sp13) :=
  propLogic42 _ _ fact474 («conditional_rule.closed-extension-compact-open-basis» (X := (sp25)))
private theorem fact1098 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic41 _ _ fact475 («conditional_rule.closed-extension-coherent» (X := (sp25)))
private theorem fact1099 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic41 _ _ fact476 («conditional_rule.closed-extension-noetherian» (X := (sp25)))
private theorem fact1100 : ¬(ZeroDimensionalSpace (sp13)) :=
  have _h2412 : Nonempty (sp25) := condition1083
  propLogic44 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp25)))
private theorem fact1101 : ¬(Finite (sp13)) :=
  propLogic41 _ _ fact478 («conditional_rule.closed-extension-finite» (X := (sp25)))
private theorem fact1102 : Countable (sp13) :=
  propLogic42 _ _ fact479 («conditional_rule.closed-extension-countable» (X := (sp25)))
private theorem fact1103 : ¬(FirstCountableTopology (sp13)) :=
  propLogic41 _ _ fact480 («conditional_rule.closed-extension-first-countable» (X := (sp25)))
private theorem fact1104 : ¬(SecondCountableTopology (sp13)) :=
  propLogic41 _ _ fact481 («conditional_rule.closed-extension-second-countable» (X := (sp25)))
private theorem fact1105 : BaireSpace (sp13) :=
  propLogic31 _ («conditional_rule.closed-extension-baire» (X := (sp25)))
private theorem fact1106 : T0Space (sp13) :=
  propLogic42 _ _ fact483 («conditional_rule.closed-extension-t0» (X := (sp25)))
private theorem fact1107 : TopologyByExample.TDSpace (sp32) :=
  propLogic42 _ _ Shared00.fact547 («conditional_rule.closed-extension-t-d» (X := (sp48)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1108 : Nonempty (sp48) := by
  have h2430 : Nonempty TopologyByExample.PosetTwoZeros := condition141
  let : Nonempty TopologyByExample.PosetTwoZeros := h2430
  have h2431 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h2431
  have h2429 : Nonempty (sp48) := inferInstance
  exact h2429
private theorem fact1109 : ¬(T1Space (sp32)) :=
  have _h2432 : Nonempty (sp48) := condition1108
  propLogic44 _ («conditional_rule.closed-extension-not-t1» (X := (sp48)))
private theorem fact1110 : ¬(TopologyByExample.KCSpace (sp32)) :=
  have _h2435 : Nonempty (sp48) := condition1108
  propLogic44 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp48)))
private theorem fact1111 : ¬(T2Space (sp32)) :=
  have _h2438 : Nonempty (sp48) := condition1108
  propLogic44 _ («conditional_rule.closed-extension-not-t2» (X := (sp48)))
private theorem fact1112 : TopologyByExample.DSpace (sp32) :=
  propLogic42 _ _ Shared00.fact532 («conditional_rule.closed-extension-d-space» (X := (sp48)))
private theorem fact1113 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic41 _ _ Shared00.fact562 («conditional_rule.closed-extension-well-filtered» (X := (sp48)))
private theorem fact1114 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic41 _ _ Shared00.fact542 («conditional_rule.closed-extension-sober» (X := (sp48)))
private theorem fact1115 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic93 _ _ fact142 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp48)))
private theorem fact1116 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic94 _ _ _ fact144 («conditional_rule.closed-extension-scott» (X := (sp48)))
private theorem fact1117 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic41 _ _ fact146 («conditional_rule.closed-extension-b-space» (X := (sp48)))
private theorem fact1118 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic41 _ _ fact148 («conditional_rule.closed-extension-c-space» (X := (sp48)))
private theorem fact1119 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic42 _ _ Shared00.fact528 («conditional_rule.closed-extension-core-compact» (X := (sp48)))
private theorem fact1120 : CompactSpace (sp32) :=
  propLogic42 _ _ fact471 («conditional_rule.closed-extension-compact» (X := (sp48)))
private theorem fact1121 : LocallyCompactSpace (sp32) :=
  propLogic42 _ _ Shared00.fact538 («conditional_rule.closed-extension-locally-compact» (X := (sp48)))
private theorem fact1122 : PrespectralSpace (sp32) :=
  propLogic42 _ _ Shared00.fact523 («conditional_rule.closed-extension-compact-open-basis» (X := (sp48)))
private theorem fact1123 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic41 _ _ Shared00.fact518 («conditional_rule.closed-extension-coherent» (X := (sp48)))
private theorem fact1124 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic41 _ _ fact155 («conditional_rule.closed-extension-noetherian» (X := (sp48)))
private theorem fact1125 : ¬(ZeroDimensionalSpace (sp32)) :=
  have _h2467 : Nonempty (sp48) := condition1108
  propLogic44 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp48)))
private theorem fact1126 : ¬(Finite (sp32)) :=
  propLogic41 _ _ fact158 («conditional_rule.closed-extension-finite» (X := (sp48)))
private theorem fact1127 : Countable (sp32) :=
  propLogic42 _ _ fact160 («conditional_rule.closed-extension-countable» (X := (sp48)))
private theorem fact1128 : ¬(FirstCountableTopology (sp32)) :=
  propLogic41 _ _ Shared00.fact534 («conditional_rule.closed-extension-first-countable» (X := (sp48)))
private theorem fact1129 : ¬(SecondCountableTopology (sp32)) :=
  propLogic41 _ _ Shared00.fact540 («conditional_rule.closed-extension-second-countable» (X := (sp48)))
private theorem fact1130 : BaireSpace (sp32) :=
  propLogic31 _ («conditional_rule.closed-extension-baire» (X := (sp48)))
private theorem fact1131 : T0Space (sp32) :=
  propLogic42 _ _ Shared00.fact549 («conditional_rule.closed-extension-t0» (X := (sp48)))
private theorem fact1132 : TopologyByExample.TDSpace (sp20) :=
  propLogic42 _ _ fact484 («conditional_rule.closed-extension-t-d» (X := (sp40)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1133 : Nonempty (sp40) := by
  have h2485 : Nonempty ℚ := condition177
  let : Nonempty ℚ := h2485
  have h2484 : Nonempty (sp40) := inferInstance
  exact h2484
private theorem fact1134 : ¬(T1Space (sp20)) :=
  have _h2486 : Nonempty (sp40) := condition1133
  propLogic44 _ («conditional_rule.closed-extension-not-t1» (X := (sp40)))
private theorem fact1135 : ¬(TopologyByExample.KCSpace (sp20)) :=
  have _h2489 : Nonempty (sp40) := condition1133
  propLogic44 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp40)))
private theorem fact1136 : ¬(T2Space (sp20)) :=
  have _h2492 : Nonempty (sp40) := condition1133
  propLogic44 _ («conditional_rule.closed-extension-not-t2» (X := (sp40)))
private theorem fact1137 : ¬(TopologyByExample.DSpace (sp20)) :=
  propLogic41 _ _ fact488 («conditional_rule.closed-extension-d-space» (X := (sp40)))
private theorem fact1138 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic41 _ _ fact489 («conditional_rule.closed-extension-well-filtered» (X := (sp40)))
private theorem fact1139 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic41 _ _ fact490 («conditional_rule.closed-extension-sober» (X := (sp40)))
private theorem fact1140 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic93 _ _ fact491 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp40)))
private theorem fact1141 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic94 _ _ _ fact492 («conditional_rule.closed-extension-scott» (X := (sp40)))
private theorem fact1142 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic41 _ _ fact493 («conditional_rule.closed-extension-b-space» (X := (sp40)))
private theorem fact1143 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic41 _ _ fact494 («conditional_rule.closed-extension-c-space» (X := (sp40)))
private theorem fact1144 : ¬(TopologyByExample.CoreCompactSpace (sp20)) :=
  propLogic41 _ _ fact495 («conditional_rule.closed-extension-core-compact» (X := (sp40)))
private theorem fact1145 : ¬(CompactSpace (sp20)) :=
  propLogic41 _ _ fact496 («conditional_rule.closed-extension-compact» (X := (sp40)))
private theorem fact1146 : ¬(LocallyCompactSpace (sp20)) :=
  propLogic41 _ _ fact497 («conditional_rule.closed-extension-locally-compact» (X := (sp40)))
private theorem fact1147 : ¬(PrespectralSpace (sp20)) :=
  propLogic41 _ _ fact498 («conditional_rule.closed-extension-compact-open-basis» (X := (sp40)))
private theorem fact1148 : TopologyByExample.CoherentSpace (sp20) :=
  propLogic42 _ _ fact501 («conditional_rule.closed-extension-coherent» (X := (sp40)))
private theorem fact1149 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic41 _ _ fact502 («conditional_rule.closed-extension-noetherian» (X := (sp40)))
private theorem fact1150 : ¬(ZeroDimensionalSpace (sp20)) :=
  have _h2521 : Nonempty (sp40) := condition1133
  propLogic44 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp40)))
private theorem fact1151 : ¬(Finite (sp20)) :=
  propLogic41 _ _ fact504 («conditional_rule.closed-extension-finite» (X := (sp40)))
private theorem fact1152 : Countable (sp20) :=
  propLogic42 _ _ fact505 («conditional_rule.closed-extension-countable» (X := (sp40)))
private theorem fact1153 : ¬(FirstCountableTopology (sp20)) :=
  propLogic41 _ _ fact506 («conditional_rule.closed-extension-first-countable» (X := (sp40)))
private theorem fact1154 : ¬(SecondCountableTopology (sp20)) :=
  propLogic41 _ _ fact507 («conditional_rule.closed-extension-second-countable» (X := (sp40)))
private theorem fact1155 : BaireSpace (sp20) :=
  propLogic31 _ («conditional_rule.closed-extension-baire» (X := (sp40)))
private theorem fact1156 : T0Space (sp20) :=
  propLogic42 _ _ fact509 («conditional_rule.closed-extension-t0» (X := (sp40)))
private theorem fact1157 : TopologyByExample.TDSpace (sp42) :=
  propLogic42 _ _ fact535 («conditional_rule.closed-extension-t-d» (X := (sp62)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1158 : Nonempty (sp62) := by
  have h2539 : Nonempty ℚ := condition177
  let : Nonempty ℚ := h2539
  have h2538 : Nonempty (sp62) := inferInstance
  exact h2538
private theorem fact1159 : ¬(T1Space (sp42)) :=
  have _h2540 : Nonempty (sp62) := condition1158
  propLogic44 _ («conditional_rule.closed-extension-not-t1» (X := (sp62)))
private theorem fact1160 : ¬(TopologyByExample.KCSpace (sp42)) :=
  have _h2543 : Nonempty (sp62) := condition1158
  propLogic44 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp62)))
private theorem fact1161 : ¬(T2Space (sp42)) :=
  have _h2546 : Nonempty (sp62) := condition1158
  propLogic44 _ («conditional_rule.closed-extension-not-t2» (X := (sp62)))
private theorem fact1162 : TopologyByExample.DSpace (sp42) :=
  propLogic42 _ _ fact539 («conditional_rule.closed-extension-d-space» (X := (sp62)))
private theorem fact1163 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic41 _ _ fact540 («conditional_rule.closed-extension-well-filtered» (X := (sp62)))
private theorem fact1164 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic41 _ _ fact541 («conditional_rule.closed-extension-sober» (X := (sp62)))
private theorem fact1165 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic93 _ _ fact542 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp62)))
private theorem fact1166 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic94 _ _ _ fact543 («conditional_rule.closed-extension-scott» (X := (sp62)))
private theorem fact1167 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic41 _ _ fact544 («conditional_rule.closed-extension-b-space» (X := (sp62)))
private theorem fact1168 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic41 _ _ fact545 («conditional_rule.closed-extension-c-space» (X := (sp62)))
private theorem fact1169 : ¬(TopologyByExample.CoreCompactSpace (sp42)) :=
  propLogic41 _ _ fact546 («conditional_rule.closed-extension-core-compact» (X := (sp62)))
private theorem fact1170 : ¬(CompactSpace (sp42)) :=
  propLogic41 _ _ fact547 («conditional_rule.closed-extension-compact» (X := (sp62)))
private theorem fact1171 : ¬(LocallyCompactSpace (sp42)) :=
  propLogic41 _ _ fact548 («conditional_rule.closed-extension-locally-compact» (X := (sp62)))
private theorem fact1172 : ¬(PrespectralSpace (sp42)) :=
  propLogic41 _ _ fact549 («conditional_rule.closed-extension-compact-open-basis» (X := (sp62)))
private theorem fact1173 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic42 _ _ fact550 («conditional_rule.closed-extension-coherent» (X := (sp62)))
private theorem fact1174 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic41 _ _ fact551 («conditional_rule.closed-extension-noetherian» (X := (sp62)))
private theorem fact1175 : ¬(ZeroDimensionalSpace (sp42)) :=
  have _h2575 : Nonempty (sp62) := condition1158
  propLogic44 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp62)))
private theorem fact1176 : ¬(Finite (sp42)) :=
  propLogic41 _ _ fact553 («conditional_rule.closed-extension-finite» (X := (sp62)))
private theorem fact1177 : Countable (sp42) :=
  propLogic42 _ _ fact554 («conditional_rule.closed-extension-countable» (X := (sp62)))
private theorem fact1178 : ¬(FirstCountableTopology (sp42)) :=
  propLogic41 _ _ fact555 («conditional_rule.closed-extension-first-countable» (X := (sp62)))
private theorem fact1179 : ¬(SecondCountableTopology (sp42)) :=
  propLogic41 _ _ fact556 («conditional_rule.closed-extension-second-countable» (X := (sp62)))
private theorem fact1180 : BaireSpace (sp42) :=
  propLogic31 _ («conditional_rule.closed-extension-baire» (X := (sp62)))
private theorem fact1181 : T0Space (sp42) :=
  propLogic42 _ _ fact558 («conditional_rule.closed-extension-t0» (X := (sp62)))
private theorem fact1182 : ¬(TopologyByExample.TDSpace (sp56)) :=
  propLogic51 _ _ _ Shared03.fact369 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1183 : ¬(T1Space (sp56)) :=
  propLogic51 _ _ _ Shared03.fact849 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1184 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic51 _ _ _ Shared03.fact838 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1185 : ¬(T2Space (sp56)) :=
  propLogic51 _ _ _ Shared03.fact851 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1186 : TopologyByExample.DSpace (sp56) :=
  propLogic67 _ _ _ Shared00.fact24 Shared03.fact813 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1187 : TopologyByExample.WellFilteredSpace (sp56) :=
  propLogic67 _ _ _ Shared00.fact29 Shared03.fact815 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1188 : TopologyByExample.SoberSpace (sp56) :=
  propLogic67 _ _ _ Shared00.fact21 Shared03.fact814 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1189 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic48 _ _ _ Shared00.fact2 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1190 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic48 _ _ _ Shared00.fact28 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1191 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic48 _ _ _ Shared00.fact6 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1192 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic48 _ _ _ Shared00.fact5 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1193 : ¬(TopologyByExample.CoreCompactSpace (sp56)) :=
  propLogic48 _ _ _ Shared00.fact22 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1194 : ¬(CompactSpace (sp56)) :=
  propLogic48 _ _ _ Shared00.fact18 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1195 : ¬(LocallyCompactSpace (sp56)) :=
  propLogic48 _ _ _ Shared00.fact19 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1196 : ¬(PrespectralSpace (sp56)) :=
  propLogic48 _ _ _ Shared00.fact20 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1197 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic67 _ _ _ Shared00.fact14 Shared02.fact306 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1198 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic48 _ _ _ Shared00.fact26 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1199 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic51 _ _ _ Shared02.fact774 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1200 : ¬(Finite (sp56)) :=
  propLogic48 _ _ _ Shared00.fact25 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1201 : Countable (sp56) :=
  propLogic67 _ _ _ Shared00.fact3 Shared03.fact363 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1202 : ¬(FirstCountableTopology (sp56)) :=
  propLogic48 _ _ _ Shared00.fact1 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1203 : ¬(SecondCountableTopology (sp56)) :=
  propLogic48 _ _ _ Shared00.fact4 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1204 : BaireSpace (sp56) :=
  propLogic67 _ _ _ Shared00.fact8 Shared00.fact173 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1205 : T0Space (sp56) :=
  propLogic67 _ _ _ Shared00.fact10 Shared03.fact373 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1206 : TopologyByExample.TDSpace (sp58) :=
  propLogic42 _ _ Shared00.fact27 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.ArensSpace)))
private theorem fact1207 : ¬(T1Space (sp58)) :=
  have _h2640 : Nonempty TopologyByExample.ArensSpace := condition176
  propLogic44 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.ArensSpace)))
private theorem fact1208 : ¬(TopologyByExample.KCSpace (sp58)) :=
  have _h2643 : Nonempty TopologyByExample.ArensSpace := condition176
  propLogic44 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.ArensSpace)))
private theorem fact1209 : ¬(T2Space (sp58)) :=
  have _h2646 : Nonempty TopologyByExample.ArensSpace := condition176
  propLogic44 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.ArensSpace)))
private theorem fact1210 : TopologyByExample.DSpace (sp58) :=
  propLogic42 _ _ Shared00.fact24 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.ArensSpace)))
private theorem fact1211 : TopologyByExample.WellFilteredSpace (sp58) :=
  propLogic42 _ _ Shared00.fact29 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.ArensSpace)))
private theorem fact1212 : TopologyByExample.SoberSpace (sp58) :=
  propLogic42 _ _ Shared00.fact21 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.ArensSpace)))
private theorem fact1213 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic93 _ _ Shared00.fact2 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.ArensSpace)))
private theorem fact1214 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic94 _ _ _ Shared00.fact28 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.ArensSpace)))
private theorem fact1215 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic41 _ _ Shared00.fact6 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.ArensSpace)))
private theorem fact1216 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic41 _ _ Shared00.fact5 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.ArensSpace)))
private theorem fact1217 : ¬(TopologyByExample.CoreCompactSpace (sp58)) :=
  propLogic41 _ _ Shared00.fact22 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.ArensSpace)))
private theorem fact1218 : ¬(CompactSpace (sp58)) :=
  propLogic41 _ _ Shared00.fact18 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.ArensSpace)))
private theorem fact1219 : ¬(LocallyCompactSpace (sp58)) :=
  propLogic41 _ _ Shared00.fact19 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.ArensSpace)))
private theorem fact1220 : ¬(PrespectralSpace (sp58)) :=
  propLogic41 _ _ Shared00.fact20 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.ArensSpace)))
private theorem fact1221 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic42 _ _ Shared00.fact14 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.ArensSpace)))
private theorem fact1222 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic41 _ _ Shared00.fact26 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.ArensSpace)))
private theorem fact1223 : ¬(ZeroDimensionalSpace (sp58)) :=
  have _h2675 : Nonempty TopologyByExample.ArensSpace := condition176
  propLogic44 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.ArensSpace)))
private theorem fact1224 : ¬(Finite (sp58)) :=
  propLogic41 _ _ Shared00.fact25 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.ArensSpace)))
private theorem fact1225 : Countable (sp58) :=
  propLogic42 _ _ Shared00.fact3 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.ArensSpace)))
private theorem fact1226 : ¬(FirstCountableTopology (sp58)) :=
  propLogic41 _ _ Shared00.fact1 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.ArensSpace)))
private theorem fact1227 : ¬(SecondCountableTopology (sp58)) :=
  propLogic41 _ _ Shared00.fact4 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.ArensSpace)))
private theorem fact1228 : BaireSpace (sp58) :=
  propLogic31 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.ArensSpace)))
private theorem fact1229 : T0Space (sp58) :=
  propLogic42 _ _ Shared00.fact10 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.ArensSpace)))
private theorem fact1230 : CompactSpace (sp59) :=
  propLogic31 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.ArensSpace)))
private theorem fact1231 : BaireSpace (sp59) :=
  propLogic42 _ _ Shared00.fact8 («conditional_rule.open-extension-baire» (X := (TopologyByExample.ArensSpace)))
private theorem fact1232 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic41 _ _ fact632 («conditional_rule.closed-extension-t-d» (X := (sp10)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1233 : Nonempty (sp10) := by
  have h2697 : Nonempty TopologyByExample.NatTopScottSpace := condition353
  let : Nonempty TopologyByExample.NatTopScottSpace := h2697
  have h2696 : Nonempty (sp10) := inferInstance
  exact h2696
private theorem fact1234 : ¬(T1Space (sp5)) :=
  have _h2698 : Nonempty (sp10) := condition1233
  propLogic44 _ («conditional_rule.closed-extension-not-t1» (X := (sp10)))
private theorem fact1235 : ¬(TopologyByExample.KCSpace (sp5)) :=
  have _h2701 : Nonempty (sp10) := condition1233
  propLogic44 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp10)))
private theorem fact1236 : ¬(T2Space (sp5)) :=
  have _h2704 : Nonempty (sp10) := condition1233
  propLogic44 _ («conditional_rule.closed-extension-not-t2» (X := (sp10)))
private theorem fact1237 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic41 _ _ fact637 («conditional_rule.closed-extension-d-space» (X := (sp10)))
private theorem fact1238 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic41 _ _ fact639 («conditional_rule.closed-extension-well-filtered» (X := (sp10)))
private theorem fact1239 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic41 _ _ fact641 («conditional_rule.closed-extension-sober» (X := (sp10)))
private theorem fact1240 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic93 _ _ fact642 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp10)))
private theorem fact1241 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic94 _ _ _ fact644 («conditional_rule.closed-extension-scott» (X := (sp10)))
private theorem fact1242 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic41 _ _ fact646 («conditional_rule.closed-extension-b-space» (X := (sp10)))
private theorem fact1243 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic41 _ _ fact648 («conditional_rule.closed-extension-c-space» (X := (sp10)))
private theorem fact1244 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic42 _ _ fact650 («conditional_rule.closed-extension-core-compact» (X := (sp10)))
private theorem fact1245 : ¬(CompactSpace (sp5)) :=
  propLogic41 _ _ fact652 («conditional_rule.closed-extension-compact» (X := (sp10)))
private theorem fact1246 : LocallyCompactSpace (sp5) :=
  propLogic42 _ _ fact654 («conditional_rule.closed-extension-locally-compact» (X := (sp10)))
private theorem fact1247 : PrespectralSpace (sp5) :=
  propLogic42 _ _ fact656 («conditional_rule.closed-extension-compact-open-basis» (X := (sp10)))
private theorem fact1248 : TopologyByExample.CoherentSpace (sp5) :=
  propLogic42 _ _ fact658 («conditional_rule.closed-extension-coherent» (X := (sp10)))
private theorem fact1249 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic41 _ _ fact660 («conditional_rule.closed-extension-noetherian» (X := (sp10)))
private theorem fact1250 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h2733 : Nonempty (sp10) := condition1233
  propLogic44 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp10)))
private theorem fact1251 : ¬(Finite (sp5)) :=
  propLogic41 _ _ fact662 («conditional_rule.closed-extension-finite» (X := (sp10)))
private theorem fact1252 : Countable (sp5) :=
  propLogic42 _ _ fact664 («conditional_rule.closed-extension-countable» (X := (sp10)))
private theorem fact1253 : ¬(FirstCountableTopology (sp5)) :=
  propLogic41 _ _ fact666 («conditional_rule.closed-extension-first-countable» (X := (sp10)))
private theorem fact1254 : ¬(SecondCountableTopology (sp5)) :=
  propLogic41 _ _ fact668 («conditional_rule.closed-extension-second-countable» (X := (sp10)))
private theorem fact1255 : BaireSpace (sp5) :=
  propLogic31 _ («conditional_rule.closed-extension-baire» (X := (sp10)))
private theorem fact1256 : T0Space (sp5) :=
  propLogic42 _ _ fact672 («conditional_rule.closed-extension-t0» (X := (sp10)))
private theorem fact1257 : TopologyByExample.TDSpace (sp15) :=
  propLogic42 _ _ fact673 («conditional_rule.closed-extension-t-d» (X := (sp27)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1258 : Nonempty (sp27) := by
  have h2751 : Nonempty TopologyByExample.KhalimskyLine := condition729
  let : Nonempty TopologyByExample.KhalimskyLine := h2751
  have h2750 : Nonempty (sp27) := inferInstance
  exact h2750
private theorem fact1259 : ¬(T1Space (sp15)) :=
  have _h2752 : Nonempty (sp27) := condition1258
  propLogic44 _ («conditional_rule.closed-extension-not-t1» (X := (sp27)))
private theorem fact1260 : ¬(TopologyByExample.KCSpace (sp15)) :=
  have _h2755 : Nonempty (sp27) := condition1258
  propLogic44 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp27)))
private theorem fact1261 : ¬(T2Space (sp15)) :=
  have _h2758 : Nonempty (sp27) := condition1258
  propLogic44 _ («conditional_rule.closed-extension-not-t2» (X := (sp27)))
private theorem fact1262 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic41 _ _ fact636 («conditional_rule.closed-extension-d-space» (X := (sp27)))
private theorem fact1263 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic41 _ _ fact638 («conditional_rule.closed-extension-well-filtered» (X := (sp27)))
private theorem fact1264 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic41 _ _ fact640 («conditional_rule.closed-extension-sober» (X := (sp27)))
private theorem fact1265 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic93 _ _ fact677 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp27)))
private theorem fact1266 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic94 _ _ _ fact643 («conditional_rule.closed-extension-scott» (X := (sp27)))
private theorem fact1267 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic41 _ _ fact645 («conditional_rule.closed-extension-b-space» (X := (sp27)))
private theorem fact1268 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic41 _ _ fact647 («conditional_rule.closed-extension-c-space» (X := (sp27)))
private theorem fact1269 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic42 _ _ fact649 («conditional_rule.closed-extension-core-compact» (X := (sp27)))
private theorem fact1270 : ¬(CompactSpace (sp15)) :=
  propLogic41 _ _ fact651 («conditional_rule.closed-extension-compact» (X := (sp27)))
private theorem fact1271 : LocallyCompactSpace (sp15) :=
  propLogic42 _ _ fact653 («conditional_rule.closed-extension-locally-compact» (X := (sp27)))
private theorem fact1272 : PrespectralSpace (sp15) :=
  propLogic42 _ _ fact655 («conditional_rule.closed-extension-compact-open-basis» (X := (sp27)))
private theorem fact1273 : TopologyByExample.CoherentSpace (sp15) :=
  propLogic42 _ _ fact657 («conditional_rule.closed-extension-coherent» (X := (sp27)))
private theorem fact1274 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic41 _ _ fact659 («conditional_rule.closed-extension-noetherian» (X := (sp27)))
private theorem fact1275 : ¬(ZeroDimensionalSpace (sp15)) :=
  have _h2787 : Nonempty (sp27) := condition1258
  propLogic44 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp27)))
private theorem fact1276 : ¬(Finite (sp15)) :=
  propLogic41 _ _ fact679 («conditional_rule.closed-extension-finite» (X := (sp27)))
private theorem fact1277 : Countable (sp15) :=
  propLogic42 _ _ fact663 («conditional_rule.closed-extension-countable» (X := (sp27)))
private theorem fact1278 : ¬(FirstCountableTopology (sp15)) :=
  propLogic41 _ _ fact665 («conditional_rule.closed-extension-first-countable» (X := (sp27)))
private theorem fact1279 : ¬(SecondCountableTopology (sp15)) :=
  propLogic41 _ _ fact667 («conditional_rule.closed-extension-second-countable» (X := (sp27)))
private theorem fact1280 : BaireSpace (sp15) :=
  propLogic31 _ («conditional_rule.closed-extension-baire» (X := (sp27)))
private theorem fact1281 : T0Space (sp15) :=
  propLogic42 _ _ fact671 («conditional_rule.closed-extension-t0» (X := (sp27)))
private theorem fact1282 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic41 _ _ fact680 («conditional_rule.closed-extension-t-d» (X := (sp23)))
private theorem fact1283 : ¬(T1Space (sp11)) :=
  have _h2804 : Nonempty (sp23) := condition730
  propLogic44 _ («conditional_rule.closed-extension-not-t1» (X := (sp23)))
private theorem fact1284 : ¬(TopologyByExample.KCSpace (sp11)) :=
  have _h2807 : Nonempty (sp23) := condition730
  propLogic44 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp23)))
private theorem fact1285 : ¬(T2Space (sp11)) :=
  have _h2810 : Nonempty (sp23) := condition730
  propLogic44 _ («conditional_rule.closed-extension-not-t2» (X := (sp23)))
private theorem fact1286 : TopologyByExample.DSpace (sp11) :=
  propLogic42 _ _ fact684 («conditional_rule.closed-extension-d-space» (X := (sp23)))
private theorem fact1287 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic41 _ _ fact685 («conditional_rule.closed-extension-well-filtered» (X := (sp23)))
private theorem fact1288 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic41 _ _ fact686 («conditional_rule.closed-extension-sober» (X := (sp23)))
private theorem fact1289 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic93 _ _ fact687 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp23)))
private theorem fact1290 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic94 _ _ _ fact688 («conditional_rule.closed-extension-scott» (X := (sp23)))
private theorem fact1291 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic41 _ _ fact689 («conditional_rule.closed-extension-b-space» (X := (sp23)))
private theorem fact1292 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic41 _ _ fact690 («conditional_rule.closed-extension-c-space» (X := (sp23)))
private theorem fact1293 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic42 _ _ fact691 («conditional_rule.closed-extension-core-compact» (X := (sp23)))
private theorem fact1294 : ¬(CompactSpace (sp11)) :=
  propLogic41 _ _ fact692 («conditional_rule.closed-extension-compact» (X := (sp23)))
private theorem fact1295 : LocallyCompactSpace (sp11) :=
  propLogic42 _ _ fact693 («conditional_rule.closed-extension-locally-compact» (X := (sp23)))
private theorem fact1296 : PrespectralSpace (sp11) :=
  propLogic42 _ _ fact694 («conditional_rule.closed-extension-compact-open-basis» (X := (sp23)))
private theorem fact1297 : TopologyByExample.CoherentSpace (sp11) :=
  propLogic42 _ _ fact695 («conditional_rule.closed-extension-coherent» (X := (sp23)))
private theorem fact1298 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic41 _ _ fact696 («conditional_rule.closed-extension-noetherian» (X := (sp23)))
private theorem fact1299 : ¬(ZeroDimensionalSpace (sp11)) :=
  have _h2839 : Nonempty (sp23) := condition730
  propLogic44 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp23)))
private theorem fact1300 : ¬(Finite (sp11)) :=
  propLogic41 _ _ fact698 («conditional_rule.closed-extension-finite» (X := (sp23)))
private theorem fact1301 : Countable (sp11) :=
  propLogic42 _ _ fact699 («conditional_rule.closed-extension-countable» (X := (sp23)))
private theorem fact1302 : ¬(FirstCountableTopology (sp11)) :=
  propLogic41 _ _ fact700 («conditional_rule.closed-extension-first-countable» (X := (sp23)))
private theorem fact1303 : ¬(SecondCountableTopology (sp11)) :=
  propLogic41 _ _ fact701 («conditional_rule.closed-extension-second-countable» (X := (sp23)))
private theorem fact1304 : BaireSpace (sp11) :=
  propLogic31 _ («conditional_rule.closed-extension-baire» (X := (sp23)))
private theorem fact1305 : T0Space (sp11) :=
  propLogic42 _ _ fact703 («conditional_rule.closed-extension-t0» (X := (sp23)))
private theorem fact1306 : TopologyByExample.TDSpace (sp31) :=
  propLogic42 _ _ fact704 («conditional_rule.closed-extension-t-d» (X := (sp47)))
private theorem fact1307 : ¬(T1Space (sp31)) :=
  have _h2856 : Nonempty (sp47) := condition755
  propLogic44 _ («conditional_rule.closed-extension-not-t1» (X := (sp47)))
private theorem fact1308 : ¬(TopologyByExample.KCSpace (sp31)) :=
  have _h2859 : Nonempty (sp47) := condition755
  propLogic44 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp47)))
private theorem fact1309 : ¬(T2Space (sp31)) :=
  have _h2862 : Nonempty (sp47) := condition755
  propLogic44 _ («conditional_rule.closed-extension-not-t2» (X := (sp47)))
private theorem fact1310 : TopologyByExample.DSpace (sp31) :=
  propLogic42 _ _ fact708 («conditional_rule.closed-extension-d-space» (X := (sp47)))
private theorem fact1311 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic41 _ _ fact709 («conditional_rule.closed-extension-well-filtered» (X := (sp47)))
private theorem fact1312 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic41 _ _ fact710 («conditional_rule.closed-extension-sober» (X := (sp47)))
private theorem fact1313 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic93 _ _ fact711 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp47)))
private theorem fact1314 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic94 _ _ _ fact712 («conditional_rule.closed-extension-scott» (X := (sp47)))
private theorem fact1315 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic41 _ _ fact713 («conditional_rule.closed-extension-b-space» (X := (sp47)))
private theorem fact1316 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic41 _ _ fact714 («conditional_rule.closed-extension-c-space» (X := (sp47)))
private theorem fact1317 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic42 _ _ fact715 («conditional_rule.closed-extension-core-compact» (X := (sp47)))
private theorem fact1318 : ¬(CompactSpace (sp31)) :=
  propLogic41 _ _ fact716 («conditional_rule.closed-extension-compact» (X := (sp47)))
private theorem fact1319 : LocallyCompactSpace (sp31) :=
  propLogic42 _ _ fact717 («conditional_rule.closed-extension-locally-compact» (X := (sp47)))
private theorem fact1320 : PrespectralSpace (sp31) :=
  propLogic42 _ _ fact718 («conditional_rule.closed-extension-compact-open-basis» (X := (sp47)))
private theorem fact1321 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic42 _ _ fact719 («conditional_rule.closed-extension-coherent» (X := (sp47)))
private theorem fact1322 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic41 _ _ fact720 («conditional_rule.closed-extension-noetherian» (X := (sp47)))
private theorem fact1323 : ¬(ZeroDimensionalSpace (sp31)) :=
  have _h2891 : Nonempty (sp47) := condition755
  propLogic44 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp47)))
private theorem fact1324 : ¬(Finite (sp31)) :=
  propLogic41 _ _ fact722 («conditional_rule.closed-extension-finite» (X := (sp47)))
private theorem fact1325 : Countable (sp31) :=
  propLogic42 _ _ fact723 («conditional_rule.closed-extension-countable» (X := (sp47)))
private theorem fact1326 : ¬(FirstCountableTopology (sp31)) :=
  propLogic41 _ _ fact724 («conditional_rule.closed-extension-first-countable» (X := (sp47)))
private theorem fact1327 : ¬(SecondCountableTopology (sp31)) :=
  propLogic41 _ _ fact725 («conditional_rule.closed-extension-second-countable» (X := (sp47)))
private theorem fact1328 : BaireSpace (sp31) :=
  propLogic31 _ («conditional_rule.closed-extension-baire» (X := (sp47)))
private theorem fact1329 : T0Space (sp31) :=
  propLogic42 _ _ fact727 («conditional_rule.closed-extension-t0» (X := (sp47)))
private theorem fact1330 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic36 _ _ fact728 («conditional_rule.closed-extension-t-d» (X := (sp14)))
private theorem fact1331 : ¬(T1Space (sp6)) :=
  propLogic1 _ _ fact1330 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp6)))
private theorem fact1332 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic36 _ _ fact735 («conditional_rule.closed-extension-well-filtered» (X := (sp14)))
private theorem fact1333 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic0 _ _ fact1332 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp6)))
private theorem fact1334 : TopologyByExample.PathPreconnectedSpace (sp6) :=
  propLogic31 _ («conditional_rule.closed-extension-path-connected» (X := (sp14)))
private theorem fact1335 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp14)) :=
  have _h2918 : Nonempty (sp23) := condition730
  propLogic44 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp23)))
private theorem fact1336 : ¬(TopologyByExample.ArcConnectedSpace (sp6)) :=
  propLogic38 _ _ fact1335 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp14)))
private theorem fact1337 : ¬(T2Space (sp6)) :=
  propLogic17 _ _ _ fact1334 fact1336 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp6)))
private theorem fact1338 : TopologyByExample.DSpace (sp6) :=
  propLogic35 _ _ fact734 («conditional_rule.closed-extension-d-space» (X := (sp14)))
private theorem fact1339 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic36 _ _ fact736 («conditional_rule.closed-extension-sober» (X := (sp14)))
private theorem fact1340 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic38 _ _ fact737 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp14)))
private theorem fact1341 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic95 _ _ _ fact738 («conditional_rule.closed-extension-scott» (X := (sp14)))
private theorem fact1342 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic36 _ _ fact739 («conditional_rule.closed-extension-b-space» (X := (sp14)))
private theorem fact1343 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic36 _ _ fact740 («conditional_rule.closed-extension-c-space» (X := (sp14)))
private theorem fact1344 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic35 _ _ fact741 («conditional_rule.closed-extension-core-compact» (X := (sp14)))
private theorem fact1345 : CompactSpace (sp6) :=
  propLogic35 _ _ fact742 («conditional_rule.closed-extension-compact» (X := (sp14)))
private theorem fact1346 : LocallyCompactSpace (sp6) :=
  propLogic35 _ _ fact743 («conditional_rule.closed-extension-locally-compact» (X := (sp14)))
private theorem fact1347 : PrespectralSpace (sp6) :=
  propLogic35 _ _ fact744 («conditional_rule.closed-extension-compact-open-basis» (X := (sp14)))
private theorem fact1348 : TopologyByExample.CoherentSpace (sp6) :=
  propLogic35 _ _ fact745 («conditional_rule.closed-extension-coherent» (X := (sp14)))
private theorem fact1349 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic36 _ _ fact746 («conditional_rule.closed-extension-noetherian» (X := (sp14)))
private theorem fact1350 : LocallyPathConnectedSpace (sp6) :=
  propLogic31 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp14)))
private theorem fact1351 : LocallyConnectedSpace (sp6) :=
  propLogic3 _ _ fact1350 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp6)))
private theorem fact1352 : CountablyCompactSpace (sp14) :=
  propLogic31 _ («conditional_rule.open-extension-countably-compact» (X := (sp23)))
private theorem fact1353 : CountablyCompactSpace (sp6) :=
  propLogic35 _ _ fact1352 («conditional_rule.closed-extension-countably-compact» (X := (sp14)))
private theorem fact1354 : ¬(FirstCountableTopology (sp6)) :=
  propLogic36 _ _ fact750 («conditional_rule.closed-extension-first-countable» (X := (sp14)))
private theorem fact1355 : ¬(PerfectlyNormalSpace (sp6)) :=
  propLogic11 _ _ _ fact1353 fact1354 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp6)))
private theorem fact1356 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic11 _ _ _ fact1351 fact1355 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp6)))
private theorem fact1357 : ¬(Finite (sp6)) :=
  propLogic36 _ _ fact748 («conditional_rule.closed-extension-finite» (X := (sp14)))
private theorem fact1358 : Countable (sp6) :=
  propLogic35 _ _ fact749 («conditional_rule.closed-extension-countable» (X := (sp14)))
private theorem fact1359 : ¬(SecondCountableTopology (sp6)) :=
  propLogic36 _ _ fact751 («conditional_rule.closed-extension-second-countable» (X := (sp14)))
private theorem fact1360 : BaireSpace (sp6) :=
  propLogic31 _ («conditional_rule.closed-extension-baire» (X := (sp14)))
private theorem fact1361 : T0Space (sp6) :=
  propLogic35 _ _ fact753 («conditional_rule.closed-extension-t0» (X := (sp14)))
private theorem fact1362 : TopologyByExample.TDSpace (sp18) :=
  propLogic35 _ _ fact754 («conditional_rule.closed-extension-t-d» (X := (sp33)))
private theorem fact1363 : Countable (sp18) :=
  propLogic35 _ _ fact774 («conditional_rule.closed-extension-countable» (X := (sp33)))
private theorem fact1364 : TopologyByExample.UltraconnectedSpace (sp33) :=
  propLogic31 _ («conditional_rule.open-extension-ultraconnected» (X := (sp47)))
private theorem fact1365 : TopologyByExample.UltraconnectedSpace (sp18) :=
  propLogic35 _ _ fact1364 («conditional_rule.closed-extension-ultraconnected» (X := (sp33)))
private theorem fact1366 : NormalSpace (sp18) :=
  propLogic3 _ _ fact1365 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (sp18)))
private theorem fact1367 : CountablyCompactSpace (sp33) :=
  propLogic31 _ («conditional_rule.open-extension-countably-compact» (X := (sp47)))
private theorem fact1368 : CountablyCompactSpace (sp18) :=
  propLogic35 _ _ fact1367 («conditional_rule.closed-extension-countably-compact» (X := (sp33)))
private theorem fact1369 : ¬(FirstCountableTopology (sp18)) :=
  propLogic36 _ _ fact775 («conditional_rule.closed-extension-first-countable» (X := (sp33)))
private theorem fact1370 : ¬(PerfectlyNormalSpace (sp18)) :=
  propLogic11 _ _ _ fact1368 fact1369 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp18)))
private theorem fact1371 : ¬(T1Space (sp18)) :=
  propLogic60 _ _ _ _ fact1363 fact1366 fact1370 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (sp18)))
private theorem fact1372 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic36 _ _ fact760 («conditional_rule.closed-extension-well-filtered» (X := (sp33)))
private theorem fact1373 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic0 _ _ fact1372 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp18)))
private theorem fact1374 : TopologyByExample.PathPreconnectedSpace (sp18) :=
  propLogic31 _ («conditional_rule.closed-extension-path-connected» (X := (sp33)))
private theorem fact1375 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp33)) :=
  have _h2999 : Nonempty (sp47) := condition755
  propLogic44 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp47)))
private theorem fact1376 : ¬(TopologyByExample.ArcConnectedSpace (sp18)) :=
  propLogic38 _ _ fact1375 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp33)))
private theorem fact1377 : ¬(T2Space (sp18)) :=
  propLogic17 _ _ _ fact1374 fact1376 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp18)))
private theorem fact1378 : TopologyByExample.DSpace (sp18) :=
  propLogic35 _ _ fact759 («conditional_rule.closed-extension-d-space» (X := (sp33)))
private theorem fact1379 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic36 _ _ fact761 («conditional_rule.closed-extension-sober» (X := (sp33)))
private theorem fact1380 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic38 _ _ fact762 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp33)))
private theorem fact1381 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic95 _ _ _ fact763 («conditional_rule.closed-extension-scott» (X := (sp33)))
private theorem fact1382 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic36 _ _ fact764 («conditional_rule.closed-extension-b-space» (X := (sp33)))
private theorem fact1383 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic36 _ _ fact765 («conditional_rule.closed-extension-c-space» (X := (sp33)))
private theorem fact1384 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic35 _ _ fact766 («conditional_rule.closed-extension-core-compact» (X := (sp33)))
private theorem fact1385 : CompactSpace (sp18) :=
  propLogic35 _ _ fact767 («conditional_rule.closed-extension-compact» (X := (sp33)))
private theorem fact1386 : LocallyCompactSpace (sp18) :=
  propLogic35 _ _ fact768 («conditional_rule.closed-extension-locally-compact» (X := (sp33)))
private theorem fact1387 : PrespectralSpace (sp18) :=
  propLogic35 _ _ fact769 («conditional_rule.closed-extension-compact-open-basis» (X := (sp33)))
private theorem fact1388 : TopologyByExample.CoherentSpace (sp18) :=
  propLogic35 _ _ fact770 («conditional_rule.closed-extension-coherent» (X := (sp33)))
private theorem fact1389 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic36 _ _ fact771 («conditional_rule.closed-extension-noetherian» (X := (sp33)))
private theorem fact1390 : LocallyPathConnectedSpace (sp18) :=
  propLogic31 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp33)))
private theorem fact1391 : LocallyConnectedSpace (sp18) :=
  propLogic3 _ _ fact1390 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp18)))
private theorem fact1392 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic11 _ _ _ fact1391 fact1370 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp18)))
private theorem fact1393 : ¬(Finite (sp18)) :=
  propLogic36 _ _ fact773 («conditional_rule.closed-extension-finite» (X := (sp33)))
private theorem fact1394 : ¬(SecondCountableTopology (sp18)) :=
  propLogic36 _ _ fact776 («conditional_rule.closed-extension-second-countable» (X := (sp33)))
private theorem fact1395 : BaireSpace (sp18) :=
  propLogic31 _ («conditional_rule.closed-extension-baire» (X := (sp33)))
private theorem fact1396 : T0Space (sp18) :=
  propLogic35 _ _ fact778 («conditional_rule.closed-extension-t0» (X := (sp33)))
private theorem fact1397 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic41 _ _ fact779 («conditional_rule.closed-extension-t-d» (X := (sp24)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1398 : Nonempty (sp24) := by
  have h3045 : Nonempty TopologyByExample.NatTopScottSpace := condition353
  let : Nonempty TopologyByExample.NatTopScottSpace := h3045
  have h3044 : Nonempty (sp24) := inferInstance
  exact h3044
private theorem fact1399 : ¬(T1Space (sp12)) :=
  have _h3046 : Nonempty (sp24) := condition1398
  propLogic44 _ («conditional_rule.closed-extension-not-t1» (X := (sp24)))
private theorem fact1400 : ¬(TopologyByExample.KCSpace (sp12)) :=
  have _h3049 : Nonempty (sp24) := condition1398
  propLogic44 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp24)))
private theorem fact1401 : ¬(T2Space (sp12)) :=
  have _h3052 : Nonempty (sp24) := condition1398
  propLogic44 _ («conditional_rule.closed-extension-not-t2» (X := (sp24)))
private theorem fact1402 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic41 _ _ fact783 («conditional_rule.closed-extension-d-space» (X := (sp24)))
private theorem fact1403 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic41 _ _ fact784 («conditional_rule.closed-extension-well-filtered» (X := (sp24)))
private theorem fact1404 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic41 _ _ fact785 («conditional_rule.closed-extension-sober» (X := (sp24)))
private theorem fact1405 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic93 _ _ fact786 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp24)))
private theorem fact1406 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic94 _ _ _ fact787 («conditional_rule.closed-extension-scott» (X := (sp24)))
private theorem fact1407 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic41 _ _ fact788 («conditional_rule.closed-extension-b-space» (X := (sp24)))
private theorem fact1408 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic41 _ _ fact789 («conditional_rule.closed-extension-c-space» (X := (sp24)))
private theorem fact1409 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic42 _ _ fact790 («conditional_rule.closed-extension-core-compact» (X := (sp24)))
private theorem fact1410 : CompactSpace (sp12) :=
  propLogic42 _ _ fact791 («conditional_rule.closed-extension-compact» (X := (sp24)))
private theorem fact1411 : LocallyCompactSpace (sp12) :=
  propLogic42 _ _ fact792 («conditional_rule.closed-extension-locally-compact» (X := (sp24)))
private theorem fact1412 : PrespectralSpace (sp12) :=
  propLogic42 _ _ fact793 («conditional_rule.closed-extension-compact-open-basis» (X := (sp24)))
private theorem fact1413 : TopologyByExample.CoherentSpace (sp12) :=
  propLogic42 _ _ fact794 («conditional_rule.closed-extension-coherent» (X := (sp24)))
private theorem fact1414 : TopologicalSpace.NoetherianSpace (sp12) :=
  propLogic42 _ _ fact795 («conditional_rule.closed-extension-noetherian» (X := (sp24)))
private theorem fact1415 : ¬(ZeroDimensionalSpace (sp12)) :=
  have _h3081 : Nonempty (sp24) := condition1398
  propLogic44 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp24)))
private theorem fact1416 : ¬(Finite (sp12)) :=
  propLogic41 _ _ fact797 («conditional_rule.closed-extension-finite» (X := (sp24)))
private theorem fact1417 : Countable (sp12) :=
  propLogic42 _ _ fact798 («conditional_rule.closed-extension-countable» (X := (sp24)))
private theorem fact1418 : ¬(FirstCountableTopology (sp12)) :=
  propLogic41 _ _ fact799 («conditional_rule.closed-extension-first-countable» (X := (sp24)))
private theorem fact1419 : ¬(SecondCountableTopology (sp12)) :=
  propLogic41 _ _ fact800 («conditional_rule.closed-extension-second-countable» (X := (sp24)))
private theorem fact1420 : BaireSpace (sp12) :=
  propLogic31 _ («conditional_rule.closed-extension-baire» (X := (sp24)))
private theorem fact1421 : T0Space (sp12) :=
  propLogic42 _ _ fact802 («conditional_rule.closed-extension-t0» (X := (sp24)))
private theorem fact1422 : TopologyByExample.TDSpace (sp30) :=
  propLogic42 _ _ fact338 («conditional_rule.closed-extension-t-d» (X := (sp46)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1423 : Nonempty (sp46) := by
  have h3099 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h3099
  have h3100 : Nonempty TopologyByExample.NatUpperSpace := condition286
  let : Nonempty TopologyByExample.NatUpperSpace := h3100
  have h3098 : Nonempty (sp46) := inferInstance
  exact h3098
private theorem fact1424 : ¬(T1Space (sp30)) :=
  have _h3101 : Nonempty (sp46) := condition1423
  propLogic44 _ («conditional_rule.closed-extension-not-t1» (X := (sp46)))
private theorem fact1425 : ¬(TopologyByExample.KCSpace (sp30)) :=
  have _h3104 : Nonempty (sp46) := condition1423
  propLogic44 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp46)))
private theorem fact1426 : ¬(T2Space (sp30)) :=
  have _h3107 : Nonempty (sp46) := condition1423
  propLogic44 _ («conditional_rule.closed-extension-not-t2» (X := (sp46)))
private theorem fact1427 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic41 _ _ fact287 («conditional_rule.closed-extension-d-space» (X := (sp46)))
private theorem fact1428 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic41 _ _ fact290 («conditional_rule.closed-extension-well-filtered» (X := (sp46)))
private theorem fact1429 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic41 _ _ fact293 («conditional_rule.closed-extension-sober» (X := (sp46)))
private theorem fact1430 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic93 _ _ fact346 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp46)))
private theorem fact1431 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic94 _ _ _ fact297 («conditional_rule.closed-extension-scott» (X := (sp46)))
private theorem fact1432 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic41 _ _ fact300 («conditional_rule.closed-extension-b-space» (X := (sp46)))
private theorem fact1433 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic41 _ _ fact303 («conditional_rule.closed-extension-c-space» (X := (sp46)))
private theorem fact1434 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic42 _ _ fact306 («conditional_rule.closed-extension-core-compact» (X := (sp46)))
private theorem fact1435 : CompactSpace (sp30) :=
  propLogic42 _ _ fact422 («conditional_rule.closed-extension-compact» (X := (sp46)))
private theorem fact1436 : LocallyCompactSpace (sp30) :=
  propLogic42 _ _ fact311 («conditional_rule.closed-extension-locally-compact» (X := (sp46)))
private theorem fact1437 : PrespectralSpace (sp30) :=
  propLogic42 _ _ fact314 («conditional_rule.closed-extension-compact-open-basis» (X := (sp46)))
private theorem fact1438 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic42 _ _ fact500 («conditional_rule.closed-extension-coherent» (X := (sp46)))
private theorem fact1439 : TopologicalSpace.NoetherianSpace (sp30) :=
  propLogic42 _ _ fact499 («conditional_rule.closed-extension-noetherian» (X := (sp46)))
private theorem fact1440 : ¬(ZeroDimensionalSpace (sp30)) :=
  have _h3136 : Nonempty (sp46) := condition1423
  propLogic44 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp46)))
private theorem fact1441 : ¬(Finite (sp30)) :=
  propLogic41 _ _ fact350 («conditional_rule.closed-extension-finite» (X := (sp46)))
private theorem fact1442 : Countable (sp30) :=
  propLogic42 _ _ fact323 («conditional_rule.closed-extension-countable» (X := (sp46)))
private theorem fact1443 : ¬(FirstCountableTopology (sp30)) :=
  propLogic41 _ _ fact326 («conditional_rule.closed-extension-first-countable» (X := (sp46)))
private theorem fact1444 : ¬(SecondCountableTopology (sp30)) :=
  propLogic41 _ _ fact329 («conditional_rule.closed-extension-second-countable» (X := (sp46)))
private theorem fact1445 : BaireSpace (sp30) :=
  propLogic31 _ («conditional_rule.closed-extension-baire» (X := (sp46)))
private theorem fact1446 : T0Space (sp30) :=
  propLogic42 _ _ fact335 («conditional_rule.closed-extension-t0» (X := (sp46)))
private theorem fact1447 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic41 _ _ Shared03.fact370 («conditional_rule.closed-extension-t-d» (X := (sp45)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1448 : Nonempty (sp45) := by
  have h3154 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h3154
  have h3155 : Nonempty TopologyByExample.NatTopScottSpace := condition353
  let : Nonempty TopologyByExample.NatTopScottSpace := h3155
  have h3153 : Nonempty (sp45) := inferInstance
  exact h3153
private theorem fact1449 : ¬(T1Space (sp26)) :=
  have _h3156 : Nonempty (sp45) := condition1448
  propLogic44 _ («conditional_rule.closed-extension-not-t1» (X := (sp45)))
private theorem fact1450 : ¬(TopologyByExample.KCSpace (sp26)) :=
  have _h3159 : Nonempty (sp45) := condition1448
  propLogic44 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp45)))
private theorem fact1451 : ¬(T2Space (sp26)) :=
  have _h3162 : Nonempty (sp45) := condition1448
  propLogic44 _ («conditional_rule.closed-extension-not-t2» (X := (sp45)))
private theorem fact1452 : TopologyByExample.DSpace (sp26) :=
  propLogic42 _ _ fact360 («conditional_rule.closed-extension-d-space» (X := (sp45)))
private theorem fact1453 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic41 _ _ fact362 («conditional_rule.closed-extension-well-filtered» (X := (sp45)))
private theorem fact1454 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic41 _ _ fact364 («conditional_rule.closed-extension-sober» (X := (sp45)))
private theorem fact1455 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic93 _ _ Shared03.fact338 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp45)))
private theorem fact1456 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic94 _ _ _ fact367 («conditional_rule.closed-extension-scott» (X := (sp45)))
private theorem fact1457 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic41 _ _ Shared03.fact341 («conditional_rule.closed-extension-b-space» (X := (sp45)))
private theorem fact1458 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic41 _ _ Shared03.fact344 («conditional_rule.closed-extension-c-space» (X := (sp45)))
private theorem fact1459 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic42 _ _ Shared03.fact361 («conditional_rule.closed-extension-core-compact» (X := (sp45)))
private theorem fact1460 : CompactSpace (sp26) :=
  propLogic42 _ _ Shared03.fact351 («conditional_rule.closed-extension-compact» (X := (sp45)))
private theorem fact1461 : LocallyCompactSpace (sp26) :=
  propLogic42 _ _ Shared03.fact366 («conditional_rule.closed-extension-locally-compact» (X := (sp45)))
private theorem fact1462 : PrespectralSpace (sp26) :=
  propLogic42 _ _ Shared03.fact355 («conditional_rule.closed-extension-compact-open-basis» (X := (sp45)))
private theorem fact1463 : TopologyByExample.CoherentSpace (sp26) :=
  propLogic42 _ _ Shared03.fact348 («conditional_rule.closed-extension-coherent» (X := (sp45)))
private theorem fact1464 : TopologicalSpace.NoetherianSpace (sp26) :=
  propLogic42 _ _ Shared03.fact347 («conditional_rule.closed-extension-noetherian» (X := (sp45)))
private theorem fact1465 : ¬(ZeroDimensionalSpace (sp26)) :=
  have _h3191 : Nonempty (sp45) := condition1448
  propLogic44 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp45)))
private theorem fact1466 : ¬(Finite (sp26)) :=
  propLogic41 _ _ fact379 («conditional_rule.closed-extension-finite» (X := (sp45)))
private theorem fact1467 : Countable (sp26) :=
  propLogic42 _ _ Shared03.fact364 («conditional_rule.closed-extension-countable» (X := (sp45)))
private theorem fact1468 : ¬(FirstCountableTopology (sp26)) :=
  propLogic41 _ _ Shared03.fact365 («conditional_rule.closed-extension-first-countable» (X := (sp45)))
private theorem fact1469 : ¬(SecondCountableTopology (sp26)) :=
  propLogic41 _ _ Shared03.fact368 («conditional_rule.closed-extension-second-countable» (X := (sp45)))
private theorem fact1470 : BaireSpace (sp26) :=
  propLogic31 _ («conditional_rule.closed-extension-baire» (X := (sp45)))
private theorem fact1471 : T0Space (sp26) :=
  propLogic42 _ _ Shared03.fact374 («conditional_rule.closed-extension-t0» (X := (sp45)))
private theorem fact1472 : TopologyByExample.TDSpace (sp49) :=
  propLogic42 _ _ Shared02.fact443 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1473 : ¬(T1Space (sp49)) :=
  have _h3208 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  propLogic44 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1474 : ¬(TopologyByExample.KCSpace (sp49)) :=
  have _h3211 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  propLogic44 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1475 : ¬(T2Space (sp49)) :=
  have _h3214 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  propLogic44 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1476 : TopologyByExample.DSpace (sp49) :=
  propLogic42 _ _ Shared02.fact431 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1477 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic41 _ _ Shared02.fact437 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1478 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic41 _ _ Shared02.fact441 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1479 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic93 _ _ Shared03.fact335 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1480 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic94 _ _ _ Shared01.fact18 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1481 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic41 _ _ Shared03.fact340 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1482 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic41 _ _ Shared03.fact339 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1483 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic42 _ _ Shared03.fact357 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1484 : CompactSpace (sp49) :=
  propLogic42 _ _ Shared03.fact349 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1485 : LocallyCompactSpace (sp49) :=
  propLogic42 _ _ Shared03.fact356 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1486 : PrespectralSpace (sp49) :=
  propLogic42 _ _ Shared03.fact352 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1487 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic42 _ _ Shared01.fact6 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1488 : TopologicalSpace.NoetherianSpace (sp49) :=
  propLogic42 _ _ Shared03.fact345 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1489 : ¬(ZeroDimensionalSpace (sp49)) :=
  have _h3243 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition3
  propLogic44 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1490 : ¬(Finite (sp49)) :=
  propLogic41 _ _ Shared01.fact14 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1491 : Countable (sp49) :=
  propLogic42 _ _ Shared03.fact362 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1492 : ¬(FirstCountableTopology (sp49)) :=
  propLogic41 _ _ Shared03.fact334 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1493 : ¬(SecondCountableTopology (sp49)) :=
  propLogic41 _ _ Shared03.fact367 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1494 : BaireSpace (sp49) :=
  propLogic31 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1495 : T0Space (sp49) :=
  propLogic42 _ _ Shared03.fact372 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1496 : T1Space (ℕ → ℕ) :=
  propLogic42 _ _ Shared01.fact146 («conditional_rule.countable-power-t1» (X := (ℕ)))
private theorem fact1497 : TopologyByExample.TDSpace (ℕ → ℕ) :=
  propLogic3 _ _ fact1496 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (ℕ → ℕ)))
private theorem fact1498 : TopologyByExample.TDSpace (sp61) :=
  propLogic27 _ _ _ fact1497 Shared03.fact457 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1499 : Nonempty (ℕ → ℕ) := by
  have h3264 : Nonempty (ℕ → ℕ) := inferInstance
  exact h3264
private theorem fact1500 : ¬(T1Space (sp61)) :=
  have _h3265 : Nonempty (ℕ → ℕ) := condition1499
  have _h3266 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition212
  propLogic59 _ _ _ Shared03.fact602 («conditional_rule.product-t1» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1501 : ¬(TopologyByExample.KCSpace (sp61)) :=
  have _h3269 : Nonempty (ℕ → ℕ) := condition1499
  have _h3270 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition212
  propLogic58 _ _ _ Shared01.fact222 («conditional_rule.product-kc-space-factors» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1502 : ¬(T2Space (sp61)) :=
  have _h3273 : Nonempty (ℕ → ℕ) := condition1499
  have _h3274 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition212
  propLogic59 _ _ _ Shared01.fact229 («conditional_rule.product-t2» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1503 : TopologyByExample.DSpace (ℕ → ℕ) :=
  propLogic3 _ _ fact1496 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℕ → ℕ)))
private theorem fact1504 : TopologyByExample.DSpace (sp61) :=
  propLogic27 _ _ _ fact1503 Shared03.fact430 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1505 : T2Space (ℕ → ℕ) :=
  propLogic42 _ _ Shared01.fact145 («conditional_rule.countable-power-t2» (X := (ℕ)))
private theorem fact1506 : TopologyByExample.SoberSpace (ℕ → ℕ) :=
  propLogic3 _ _ fact1505 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (ℕ → ℕ)))
private theorem fact1507 : TopologyByExample.SoberSpace (sp61) :=
  propLogic27 _ _ _ fact1506 Shared03.fact431 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1508 : TopologyByExample.WellFilteredSpace (sp61) :=
  propLogic4 _ _ fact1507 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp61)))
private theorem fact1509 : ¬(Subsingleton ℕ) :=
  propLogic1 _ _ Shared01.fact138 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
private theorem fact1510 : ¬(PreconnectedSpace ℕ) :=
  propLogic2 _ _ _ Shared01.fact132 fact1509 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
private theorem fact1511 : ¬(TopologyByExample.PathPreconnectedSpace ℕ) :=
  propLogic1 _ _ fact1510 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℕ)))
private theorem fact1512 : ¬(LocallyPathConnectedSpace (ℕ → ℕ)) :=
  propLogic72 _ _ _ fact1511 («conditional_rule.countable-power-locally-path-connected» (X := (ℕ)))
private theorem fact1513 : ¬(AlexandrovDiscrete (ℕ → ℕ)) :=
  propLogic0 _ _ fact1512 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (ℕ → ℕ)))
private theorem fact1514 : ¬(AlexandrovDiscrete (sp61)) :=
  have _h3299 : Nonempty (ℕ → ℕ) := condition1499
  have _h3300 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition212
  propLogic61 _ _ _ fact1513 («conditional_rule.product-alexandrov» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1515 : ¬(TopologyByExample.ScottTopologySpace (ℕ → ℕ)) :=
  propLogic10 _ _ _ fact1497 fact1513 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (ℕ → ℕ)))
private theorem fact1516 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  have _h3305 : Nonempty (ℕ → ℕ) := condition1499
  have _h3306 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition212
  propLogic65 _ _ _ _ _ fact1515 («conditional_rule.product-scott-transfers» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1517 : ¬(WeaklyLocallyCompactSpace (ℕ → ℕ)) :=
  propLogic96 _ _ Shared01.fact139 («conditional_rule.countable-power-weakly-locally-compact» (X := (ℕ)))
private theorem fact1518 : ¬(LocallyCompactSpace (ℕ → ℕ)) :=
  propLogic0 _ _ fact1517 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℕ → ℕ)))
private theorem fact1519 : ¬(TopologyByExample.CSpace (ℕ → ℕ)) :=
  propLogic0 _ _ fact1518 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (ℕ → ℕ)))
private theorem fact1520 : ¬(TopologyByExample.BSpace (ℕ → ℕ)) :=
  propLogic0 _ _ fact1519 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (ℕ → ℕ)))
private theorem fact1521 : ¬(TopologyByExample.BSpace (sp61)) :=
  have _h3317 : Nonempty (ℕ → ℕ) := condition1499
  have _h3318 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition212
  propLogic61 _ _ _ fact1520 («conditional_rule.product-b-space» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1522 : ¬(TopologyByExample.CSpace (sp61)) :=
  have _h3321 : Nonempty (ℕ → ℕ) := condition1499
  have _h3322 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition212
  propLogic61 _ _ _ fact1519 («conditional_rule.product-c-space» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1523 : ¬(TopologyByExample.CoreCompactSpace (ℕ → ℕ)) :=
  propLogic9 _ _ _ fact1506 fact1518 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (ℕ → ℕ)))
private theorem fact1524 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  have _h3327 : Nonempty (ℕ → ℕ) := condition1499
  have _h3328 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition212
  propLogic61 _ _ _ fact1523 («conditional_rule.product-core-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1525 : ¬(CompactSpace (ℕ → ℕ)) :=
  propLogic41 _ _ Shared01.fact139 («conditional_rule.countable-power-compact» (X := (ℕ)))
private theorem fact1526 : ¬(CompactSpace (sp61)) :=
  have _h3333 : Nonempty (ℕ → ℕ) := condition1499
  have _h3334 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition212
  propLogic61 _ _ _ fact1525 («conditional_rule.product-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1527 : ¬(LocallyCompactSpace (sp61)) :=
  have _h3337 : Nonempty (ℕ → ℕ) := condition1499
  have _h3338 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition212
  propLogic97 _ _ _ fact1518 («conditional_rule.product-locally-compact-factors» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1528 : ¬(PrespectralSpace (ℕ → ℕ)) :=
  propLogic0 _ _ fact1518 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (ℕ → ℕ)))
private theorem fact1529 : ¬(PrespectralSpace (sp61)) :=
  have _h3343 : Nonempty (ℕ → ℕ) := condition1499
  have _h3344 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition212
  propLogic61 _ _ _ fact1528 («conditional_rule.product-compact-open-basis» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1530 : ¬(TopologyByExample.CoherentSpace (sp61)) :=
  have _h3347 : Nonempty (ℕ → ℕ) := condition1499
  have _h3348 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition212
  propLogic84 _ _ _ _ _ Shared03.fact436 («conditional_rule.product-coherent-transfers» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1531 : ¬(TopologicalSpace.NoetherianSpace (ℕ → ℕ)) :=
  propLogic1 _ _ fact1525 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (ℕ → ℕ)))
private theorem fact1532 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  have _h3353 : Nonempty (ℕ → ℕ) := condition1499
  have _h3354 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition212
  propLogic61 _ _ _ fact1531 («conditional_rule.product-noetherian» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1533 : ¬(ZeroDimensionalSpace (sp61)) :=
  have _h3357 : Nonempty (ℕ → ℕ) := condition1499
  have _h3358 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition212
  propLogic59 _ _ _ Shared01.fact232 («conditional_rule.product-zero-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1534 : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → ℕ)) := TopologyByExample.HomeoGroups.baire_not_compactOpenHomeoGroup
private theorem fact1535 : ¬(Finite (ℕ → ℕ)) :=
  propLogic1 _ _ fact1534 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (ℕ → ℕ)))
private theorem fact1536 : ¬(Finite (sp61)) :=
  have _h3363 : Nonempty (ℕ → ℕ) := condition1499
  have _h3364 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition212
  propLogic61 _ _ _ fact1535 («conditional_rule.product-finite» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1537 : ¬(SigmaCompactSpace (ℕ → ℕ)) :=
  propLogic96 _ _ Shared01.fact139 («conditional_rule.countable-power-sigma-compact» (X := (ℕ)))
private theorem fact1538 : ¬(Countable (ℕ → ℕ)) :=
  propLogic0 _ _ fact1537 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ → ℕ)))
private theorem fact1539 : ¬(Countable (sp61)) :=
  have _h3371 : Nonempty (ℕ → ℕ) := condition1499
  have _h3372 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition212
  propLogic61 _ _ _ fact1538 («conditional_rule.product-countable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1540 : FirstCountableTopology (ℕ → ℕ) :=
  propLogic42 _ _ Shared01.fact149 («conditional_rule.countable-power-first-countable» (X := (ℕ)))
private theorem fact1541 : FirstCountableTopology (sp61) :=
  propLogic27 _ _ _ fact1540 Shared03.fact447 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1542 : SecondCountableTopology (ℕ → ℕ) :=
  propLogic42 _ _ Shared01.fact148 («conditional_rule.countable-power-second-countable» (X := (ℕ)))
private theorem fact1543 : SecondCountableTopology (sp61) :=
  propLogic27 _ _ _ fact1542 Shared03.fact597 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1544 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℕ) :=
  propLogic42 _ _ Shared01.fact136 («conditional_rule.countable-power-completely-metrizable» (X := (ℕ)))
private theorem fact1545 : BaireSpace (ℕ → ℕ) :=
  propLogic3 _ _ fact1544 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → ℕ)))
private theorem fact1546 : BaireSpace (sp61) :=
  have _h3387 : Nonempty (ℕ → ℕ) := condition1499
  have _h3388 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition212
  propLogic64 _ _ _ _ _ _ _ fact1545 Shared03.fact428 Shared03.fact432 («conditional_rule.product-baire-transfers» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1547 : T0Space (ℕ → ℕ) :=
  propLogic42 _ _ Shared01.fact152 («conditional_rule.countable-power-t0» (X := (ℕ)))
private theorem fact1548 : T0Space (sp61) :=
  propLogic27 _ _ _ fact1547 Shared03.fact456 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1549 : TopologyByExample.TDSpace (sp64) :=
  propLogic35 _ _ fact1497 («conditional_rule.closed-extension-t-d» (X := (ℕ → ℕ)))
private theorem fact1550 : ¬(T1Space (sp64)) :=
  have _h3397 : Nonempty (ℕ → ℕ) := condition1499
  propLogic44 _ («conditional_rule.closed-extension-not-t1» (X := (ℕ → ℕ)))
private theorem fact1551 : ¬(TopologyByExample.KCSpace (sp64)) :=
  have _h3400 : Nonempty (ℕ → ℕ) := condition1499
  propLogic44 _ («conditional_rule.closed-extension-not-kc-space» (X := (ℕ → ℕ)))
private theorem fact1552 : ¬(T2Space (sp64)) :=
  have _h3403 : Nonempty (ℕ → ℕ) := condition1499
  propLogic44 _ («conditional_rule.closed-extension-not-t2» (X := (ℕ → ℕ)))
private theorem fact1553 : TopologyByExample.DSpace (sp64) :=
  propLogic35 _ _ fact1503 («conditional_rule.closed-extension-d-space» (X := (ℕ → ℕ)))
private theorem fact1554 : TopologyByExample.KCSpace (ℕ → ℕ) :=
  propLogic3 _ _ fact1505 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℕ → ℕ)))
private theorem fact1555 : TopologyByExample.WellFilteredSpace (ℕ → ℕ) :=
  propLogic4 _ _ fact1554 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (ℕ → ℕ)))
private theorem fact1556 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic35 _ _ fact1555 («conditional_rule.closed-extension-well-filtered» (X := (ℕ → ℕ)))
private theorem fact1557 : TopologyByExample.SoberSpace (sp64) :=
  propLogic35 _ _ fact1506 («conditional_rule.closed-extension-sober» (X := (ℕ → ℕ)))
private theorem fact1558 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic38 _ _ fact1513 («conditional_rule.closed-extension-alexandrov-reflection» (X := (ℕ → ℕ)))
private theorem fact1559 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic95 _ _ _ fact1515 («conditional_rule.closed-extension-scott» (X := (ℕ → ℕ)))
private theorem fact1560 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic36 _ _ fact1520 («conditional_rule.closed-extension-b-space» (X := (ℕ → ℕ)))
private theorem fact1561 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic36 _ _ fact1519 («conditional_rule.closed-extension-c-space» (X := (ℕ → ℕ)))
private theorem fact1562 : ¬(TopologyByExample.CoreCompactSpace (sp64)) :=
  propLogic36 _ _ fact1523 («conditional_rule.closed-extension-core-compact» (X := (ℕ → ℕ)))
private theorem fact1563 : ¬(CompactSpace (sp64)) :=
  propLogic36 _ _ fact1525 («conditional_rule.closed-extension-compact» (X := (ℕ → ℕ)))
private theorem fact1564 : ¬(LocallyCompactSpace (sp64)) :=
  propLogic36 _ _ fact1518 («conditional_rule.closed-extension-locally-compact» (X := (ℕ → ℕ)))
private theorem fact1565 : ¬(PrespectralSpace (sp64)) :=
  propLogic36 _ _ fact1528 («conditional_rule.closed-extension-compact-open-basis» (X := (ℕ → ℕ)))
private theorem fact1566 : TopologyByExample.CoherentSpace (ℕ → ℕ) :=
  propLogic3 _ _ fact1554 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℕ → ℕ)))
private theorem fact1567 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic35 _ _ fact1566 («conditional_rule.closed-extension-coherent» (X := (ℕ → ℕ)))
private theorem fact1568 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic36 _ _ fact1531 («conditional_rule.closed-extension-noetherian» (X := (ℕ → ℕ)))
private theorem fact1569 : ¬(ZeroDimensionalSpace (sp64)) :=
  have _h3438 : Nonempty (ℕ → ℕ) := condition1499
  propLogic44 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (ℕ → ℕ)))
private theorem fact1570 : ¬(Finite (sp64)) :=
  propLogic36 _ _ fact1535 («conditional_rule.closed-extension-finite» (X := (ℕ → ℕ)))
private theorem fact1571 : ¬(Countable (sp64)) :=
  propLogic36 _ _ fact1538 («conditional_rule.closed-extension-countable» (X := (ℕ → ℕ)))
private theorem fact1572 : FirstCountableTopology (sp64) :=
  propLogic35 _ _ fact1540 («conditional_rule.closed-extension-first-countable» (X := (ℕ → ℕ)))
private theorem fact1573 : SecondCountableTopology (sp64) :=
  propLogic35 _ _ fact1542 («conditional_rule.closed-extension-second-countable» (X := (ℕ → ℕ)))
private theorem fact1574 : BaireSpace (sp64) :=
  propLogic31 _ («conditional_rule.closed-extension-baire» (X := (ℕ → ℕ)))
private theorem fact1575 : T0Space (sp64) :=
  propLogic35 _ _ fact1547 («conditional_rule.closed-extension-t0» (X := (ℕ → ℕ)))
private theorem fact1576 : TopologyByExample.TDSpace (sp63) :=
  propLogic35 _ _ Shared02.fact10 («conditional_rule.open-extension-t-d» (X := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1577 : Nonempty (ℕ → Bool) := by
  have h3455 : Nonempty (ℕ → Bool) := inferInstance
  exact h3455
private theorem fact1578 : ¬(T1Space (sp63)) :=
  have _h3456 : Nonempty (ℕ → Bool) := condition1577
  propLogic44 _ («conditional_rule.open-extension-not-t1» (X := (ℕ → Bool)))
private theorem fact1579 : ¬(TopologyByExample.KCSpace (sp63)) :=
  have _h3459 : Nonempty (ℕ → Bool) := condition1577
  propLogic44 _ («conditional_rule.open-extension-not-kc-space» (X := (ℕ → Bool)))
private theorem fact1580 : ¬(T2Space (sp63)) :=
  have _h3462 : Nonempty (ℕ → Bool) := condition1577
  propLogic44 _ («conditional_rule.open-extension-not-t2» (X := (ℕ → Bool)))
private theorem fact1581 : TopologyByExample.DSpace (sp63) :=
  propLogic35 _ _ Shared02.fact31 («conditional_rule.open-extension-d-space» (X := (ℕ → Bool)))
private theorem fact1582 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic35 _ _ Shared02.fact44 («conditional_rule.open-extension-well-filtered» (X := (ℕ → Bool)))
private theorem fact1583 : TopologyByExample.SoberSpace (sp63) :=
  propLogic35 _ _ Shared02.fact43 («conditional_rule.open-extension-sober» (X := (ℕ → Bool)))
private theorem fact1584 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic36 _ _ Shared02.fact5 («conditional_rule.open-extension-alexandrov» (X := (ℕ → Bool)))
private theorem fact1585 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic36 _ _ Shared02.fact42 («conditional_rule.open-extension-scott» (X := (ℕ → Bool)))
private theorem fact1586 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic36 _ _ Shared02.fact12 («conditional_rule.open-extension-b-space» (X := (ℕ → Bool)))
private theorem fact1587 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic36 _ _ Shared02.fact11 («conditional_rule.open-extension-c-space» (X := (ℕ → Bool)))
private theorem fact1588 : TopologyByExample.CoreCompactSpace (sp63) :=
  propLogic35 _ _ Shared02.fact29 («conditional_rule.open-extension-core-compact» (X := (ℕ → Bool)))
private theorem fact1589 : CompactSpace (sp63) :=
  propLogic31 _ («conditional_rule.open-extension-compact» (X := (ℕ → Bool)))
private theorem fact1590 : LocallyCompactSpace (sp63) :=
  propLogic35 _ _ Shared02.fact27 («conditional_rule.open-extension-locally-compact» (X := (ℕ → Bool)))
private theorem fact1591 : PrespectralSpace (sp63) :=
  propLogic35 _ _ Shared02.fact28 («conditional_rule.open-extension-compact-open-basis» (X := (ℕ → Bool)))
private theorem fact1592 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic35 _ _ Shared02.fact18 («conditional_rule.open-extension-coherent» (X := (ℕ → Bool)))
private theorem fact1593 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic36 _ _ Shared02.fact41 («conditional_rule.open-extension-noetherian» (X := (ℕ → Bool)))
private theorem fact1594 : ¬(ZeroDimensionalSpace (sp63)) :=
  have _h3491 : Nonempty (ℕ → Bool) := condition1577
  propLogic44 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (ℕ → Bool)))
private theorem fact1595 : ¬(Finite (sp63)) :=
  propLogic36 _ _ Shared02.fact32 («conditional_rule.open-extension-finite» (X := (ℕ → Bool)))
private theorem fact1596 : ¬(Countable (sp63)) :=
  propLogic36 _ _ Shared02.fact30 («conditional_rule.open-extension-countable» (X := (ℕ → Bool)))
private theorem fact1597 : FirstCountableTopology (sp63) :=
  propLogic35 _ _ Shared02.fact36 («conditional_rule.open-extension-first-countable» (X := (ℕ → Bool)))
private theorem fact1598 : SecondCountableTopology (sp63) :=
  propLogic35 _ _ Shared02.fact40 («conditional_rule.open-extension-second-countable» (X := (ℕ → Bool)))
private theorem fact1599 : BaireSpace (sp63) :=
  propLogic35 _ _ Shared02.fact15 («conditional_rule.open-extension-baire» (X := (ℕ → Bool)))
private theorem fact1600 : T0Space (sp63) :=
  propLogic35 _ _ Shared02.fact39 («conditional_rule.open-extension-t0» (X := (ℕ → Bool)))
private theorem fact1601 : ZeroDimensionalSpace (ℕ → ℕ) :=
  propLogic42 _ _ Shared01.fact134 («conditional_rule.countable-power-zero-dimensional» (X := (ℕ)))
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
theorem witness55 : (TopologyByExample.TDSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨Shared02.fact445, Shared02.fact449, Shared02.fact439, Shared02.fact455, Shared02.fact434, Shared02.fact456, Shared02.fact442, fact60, fact62, fact64, fact66, Shared02.fact429, fact85, Shared02.fact440, Shared02.fact424, Shared02.fact421, fact73, Shared02.fact459, fact76, fact78, Shared02.fact436, fact81, Shared02.fact419⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises55 : Core.studyRow ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (30739 : Nat).testBit i.val) :=
  Core.mk_realises 30739 (dec_true Shared02.fact445) (dec_true Shared02.fact449) (dec_false Shared02.fact439) (dec_false Shared02.fact455) (dec_true Shared02.fact434) (dec_false Shared02.fact456) (dec_false Shared02.fact442) (dec_false fact60) (dec_false fact62) (dec_false fact64) (dec_false fact66) (dec_true Shared02.fact429) (dec_true fact85) (dec_true Shared02.fact440) (dec_true Shared02.fact424) (dec_false Shared02.fact421) (dec_false fact73) (dec_false Shared02.fact459) (dec_false fact76) (dec_false fact78) (dec_false Shared02.fact436) (dec_false fact81) (dec_false Shared02.fact419)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow55 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (30739 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, Shared02.fact448, realises55⟩
-- 11001000000111110000000: sum(cantor-set, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness118 : (TopologyByExample.TDSpace ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (T1Space ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.KCSpace ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (PrespectralSpace ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (TopologyByExample.CoherentSpace ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact86, fact87, fact88, fact89, fact90, fact91, fact92, fact93, fact94, fact95, fact96, fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact108⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises118 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (63507 : Nat).testBit i.val) :=
  Core.mk_realises 63507 (dec_true fact86) (dec_true fact87) (dec_false fact88) (dec_false fact89) (dec_true fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_false fact96) (dec_true fact97) (dec_true fact98) (dec_true fact99) (dec_true fact100) (dec_true fact101) (dec_false fact102) (dec_false fact103) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow118 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (63507 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact109, realises118⟩
-- 10000000000000000001000: sum(arens-space, product(two-limit-sequence, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness132 : (TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) := ⟨fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118, fact119, fact120, fact121, fact122, fact123, fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises132 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (524289 : Nat).testBit i.val) :=
  Core.mk_realises 524289 (dec_true fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_true fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow132 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524289 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))), inferInstance, fact133, realises132⟩
-- 10001000000000000001000: sum(rationals, product(poset-two-zeros, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness134 : (TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact143, fact145, fact147, fact149, fact150, fact151, fact152, fact153, fact154, fact156, fact157, fact159, fact161, fact162, fact163, fact164⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises134 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (524305 : Nat).testBit i.val) :=
  Core.mk_realises 524305 (dec_true fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_true fact138) (dec_false fact139) (dec_false fact140) (dec_false fact143) (dec_false fact145) (dec_false fact147) (dec_false fact149) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact156) (dec_false fact157) (dec_false fact159) (dec_true fact161) (dec_false fact162) (dec_false fact163) (dec_false fact164)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow134 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524305 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact165, realises134⟩
-- 00001110000000000001000: sum(product(arens-space, rationals), product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness139 : (¬(TopologyByExample.TDSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(FirstCountableTopology (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact166, fact167, fact168, fact169, fact171, fact174, fact175, fact179, fact181, fact183, fact185, fact187, fact189, fact191, fact193, fact194, fact196, fact197, fact199, fact201, fact203, fact205, fact207⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises139 : Core.studyRow (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (524400 : Nat).testBit i.val) :=
  Core.mk_realises 524400 (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_true fact171) (dec_true fact174) (dec_true fact175) (dec_false fact179) (dec_false fact181) (dec_false fact183) (dec_false fact185) (dec_false fact187) (dec_false fact189) (dec_false fact191) (dec_false fact193) (dec_false fact194) (dec_false fact196) (dec_false fact197) (dec_false fact199) (dec_true fact201) (dec_false fact203) (dec_false fact205) (dec_false fact207)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow139 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524400 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact209, realises139⟩
-- 10001110000000000001000: sum(rationals, product(arens-space, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness140 : (TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact211, fact214, fact216, fact218, fact220, fact223, fact224, fact226, fact228, fact230, fact232, fact234, fact236, fact238, fact240, fact242, fact244, fact246, fact248, fact250, fact252, fact254, fact255⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises140 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (524401 : Nat).testBit i.val) :=
  Core.mk_realises 524401 (dec_true fact211) (dec_false fact214) (dec_false fact216) (dec_false fact218) (dec_true fact220) (dec_true fact223) (dec_true fact224) (dec_false fact226) (dec_false fact228) (dec_false fact230) (dec_false fact232) (dec_false fact234) (dec_false fact236) (dec_false fact238) (dec_false fact240) (dec_false fact242) (dec_false fact244) (dec_false fact246) (dec_false fact248) (dec_true fact250) (dec_false fact252) (dec_false fact254) (dec_false fact255)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow140 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524401 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact257, realises140⟩
-- 11001110000000000001000: sum(arens-space, product(two-limit-sequence, rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness141 : (TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (T1Space ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(T2Space ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (Countable ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(BaireSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) := ⟨fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises141 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))) = (fun i ↦ (524403 : Nat).testBit i.val) :=
  Core.mk_realises 524403 (dec_true fact258) (dec_true fact259) (dec_false fact260) (dec_false fact261) (dec_true fact262) (dec_true fact263) (dec_true fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_true fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow141 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524403 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))), inferInstance, fact281, realises141⟩
-- 00000000000101100001000: sum(nat-top-scott, sum(product(khalimsky-line, non-coherent-alexandrov), product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness156 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact282, fact283, fact284, fact285, fact289, fact292, fact295, fact296, fact299, fact302, fact305, fact308, fact310, fact313, fact316, fact318, fact320, fact321, fact322, fact325, fact328, fact331, fact334⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises156 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (550912 : Nat).testBit i.val) :=
  Core.mk_realises 550912 (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_false fact289) (dec_false fact292) (dec_false fact295) (dec_false fact296) (dec_false fact299) (dec_false fact302) (dec_false fact305) (dec_true fact308) (dec_false fact310) (dec_true fact313) (dec_true fact316) (dec_false fact318) (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_true fact325) (dec_false fact328) (dec_false fact331) (dec_false fact334)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow156 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (550912 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact337, realises156⟩
-- 10000000000101100001000: sum(product(khalimsky-line, non-coherent-alexandrov), product(almost-disjoint-noetherian-nat, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness157 : (TopologyByExample.TDSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact339, fact341, fact343, fact345, fact288, fact291, fact294, fact347, fact298, fact301, fact304, fact307, fact309, fact312, fact315, fact317, fact319, fact349, fact351, fact324, fact327, fact330, fact333⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises157 : Core.studyRow (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (550913 : Nat).testBit i.val) :=
  Core.mk_realises 550913 (dec_true fact339) (dec_false fact341) (dec_false fact343) (dec_false fact345) (dec_false fact288) (dec_false fact291) (dec_false fact294) (dec_false fact347) (dec_false fact298) (dec_false fact301) (dec_false fact304) (dec_true fact307) (dec_false fact309) (dec_true fact312) (dec_true fact315) (dec_false fact317) (dec_false fact319) (dec_false fact349) (dec_false fact351) (dec_true fact324) (dec_false fact327) (dec_false fact330) (dec_false fact333)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow157 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (550913 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))), inferInstance, fact336, realises157⟩
-- 00001000000101100001000: sum(product(khalimsky-line, non-coherent-alexandrov), product(almost-disjoint-noetherian-nat, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness158 : (¬(TopologyByExample.TDSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(FirstCountableTopology (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact352, fact355, fact357, fact359, fact361, fact363, fact365, fact366, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact378, fact380, fact381, fact382, fact383, fact384⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises158 : Core.studyRow (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (550928 : Nat).testBit i.val) :=
  Core.mk_realises 550928 (dec_false fact352) (dec_false fact355) (dec_false fact357) (dec_false fact359) (dec_true fact361) (dec_false fact363) (dec_false fact365) (dec_false fact366) (dec_false fact368) (dec_false fact369) (dec_false fact370) (dec_true fact371) (dec_false fact372) (dec_true fact373) (dec_true fact374) (dec_false fact375) (dec_false fact376) (dec_false fact378) (dec_false fact380) (dec_true fact381) (dec_false fact382) (dec_false fact383) (dec_false fact384)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow158 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (550928 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact385, realises158⟩
-- 10001000000101100001000: sum(khalimsky-line, product(poset-two-zeros, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness159 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises159 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (550929 : Nat).testBit i.val) :=
  Core.mk_realises 550929 (dec_true fact386) (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_true fact390) (dec_false fact391) (dec_false fact392) (dec_false fact393) (dec_false fact394) (dec_false fact395) (dec_false fact396) (dec_true fact397) (dec_false fact398) (dec_true fact399) (dec_true fact400) (dec_false fact401) (dec_false fact402) (dec_false fact403) (dec_false fact404) (dec_true fact405) (dec_false fact406) (dec_false fact407) (dec_false fact408)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow159 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (550929 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact409, realises159⟩
-- 00000000000111100001000: sum(product(poset-two-zeros, nat-top-scott), product(almost-disjoint-noetherian-nat, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness161 : (¬(TopologyByExample.TDSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact410, fact411, fact412, fact413, fact414, fact415, fact416, fact417, fact418, fact419, fact420, fact421, fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises161 : Core.studyRow (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (555008 : Nat).testBit i.val) :=
  Core.mk_realises 555008 (dec_false fact410) (dec_false fact411) (dec_false fact412) (dec_false fact413) (dec_false fact414) (dec_false fact415) (dec_false fact416) (dec_false fact417) (dec_false fact418) (dec_false fact419) (dec_false fact420) (dec_true fact421) (dec_true fact423) (dec_true fact424) (dec_true fact425) (dec_false fact426) (dec_false fact427) (dec_false fact428) (dec_false fact429) (dec_true fact430) (dec_false fact431) (dec_false fact432) (dec_false fact433)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow161 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (555008 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))), inferInstance, fact434, realises161⟩
-- 10000000000111100001000: sum(poset-two-zeros, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness162 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact435, fact436, fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact451, fact452, fact453, fact454, fact455, fact456, fact457⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises162 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (555009 : Nat).testBit i.val) :=
  Core.mk_realises 555009 (dec_true fact435) (dec_false fact436) (dec_false fact437) (dec_false fact438) (dec_false fact439) (dec_false fact440) (dec_false fact441) (dec_false fact442) (dec_false fact443) (dec_false fact444) (dec_false fact445) (dec_true fact446) (dec_true fact447) (dec_true fact448) (dec_true fact449) (dec_false fact450) (dec_false fact451) (dec_false fact452) (dec_false fact453) (dec_true fact454) (dec_false fact455) (dec_false fact456) (dec_false fact457)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow162 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (555009 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))), inferInstance, fact458, realises162⟩
-- 00001000000111100001000: sum(nat-top-scott, product(poset-two-zeros, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness163 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact459, fact460, fact461, fact462, fact463, fact464, fact465, fact466, fact467, fact468, fact469, fact470, fact472, fact473, fact474, fact475, fact476, fact477, fact478, fact479, fact480, fact481, fact482⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises163 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (555024 : Nat).testBit i.val) :=
  Core.mk_realises 555024 (dec_false fact459) (dec_false fact460) (dec_false fact461) (dec_false fact462) (dec_true fact463) (dec_false fact464) (dec_false fact465) (dec_false fact466) (dec_false fact467) (dec_false fact468) (dec_false fact469) (dec_true fact470) (dec_true fact472) (dec_true fact473) (dec_true fact474) (dec_false fact475) (dec_false fact476) (dec_false fact477) (dec_false fact478) (dec_true fact479) (dec_false fact480) (dec_false fact481) (dec_false fact482)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow163 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (555024 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact483, realises163⟩
-- 10001000000111100001000: product(poset-two-zeros, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness164 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨Shared00.fact547, Shared00.fact555, Shared00.fact537, Shared00.fact561, Shared00.fact532, Shared00.fact562, Shared00.fact542, fact142, fact144, fact146, fact148, Shared00.fact528, fact471, Shared00.fact538, Shared00.fact523, Shared00.fact518, fact155, Shared00.fact565, fact158, fact160, Shared00.fact534, Shared00.fact540, Shared00.fact516⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises164 : Core.studyRow ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (555025 : Nat).testBit i.val) :=
  Core.mk_realises 555025 (dec_true Shared00.fact547) (dec_false Shared00.fact555) (dec_false Shared00.fact537) (dec_false Shared00.fact561) (dec_true Shared00.fact532) (dec_false Shared00.fact562) (dec_false Shared00.fact542) (dec_false fact142) (dec_false fact144) (dec_false fact146) (dec_false fact148) (dec_true Shared00.fact528) (dec_true fact471) (dec_true Shared00.fact538) (dec_true Shared00.fact523) (dec_false Shared00.fact518) (dec_false fact155) (dec_false Shared00.fact565) (dec_false fact158) (dec_true fact160) (dec_false Shared00.fact534) (dec_false Shared00.fact540) (dec_false Shared00.fact516)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow164 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (555025 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, Shared00.fact549, realises164⟩
-- 10000000000000010001000: sum(rationals, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness167 : (TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact484, fact485, fact486, fact487, fact488, fact489, fact490, fact491, fact492, fact493, fact494, fact495, fact496, fact497, fact498, fact501, fact502, fact503, fact504, fact505, fact506, fact507, fact508⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises167 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (557057 : Nat).testBit i.val) :=
  Core.mk_realises 557057 (dec_true fact484) (dec_false fact485) (dec_false fact486) (dec_false fact487) (dec_false fact488) (dec_false fact489) (dec_false fact490) (dec_false fact491) (dec_false fact492) (dec_false fact493) (dec_false fact494) (dec_false fact495) (dec_false fact496) (dec_false fact497) (dec_false fact498) (dec_true fact501) (dec_false fact502) (dec_false fact503) (dec_false fact504) (dec_true fact505) (dec_false fact506) (dec_false fact507) (dec_false fact508)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow167 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557057 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))), inferInstance, fact509, realises167⟩
-- 10001000000000010001000: sum(rationals, open-extension(almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness169 : (TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact510, fact511, fact512, fact513, fact514, fact515, fact516, fact517, fact518, fact519, fact520, fact521, fact522, fact523, fact524, fact525, fact526, fact527, fact528, fact530, fact531, fact532, fact533⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises169 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (557073 : Nat).testBit i.val) :=
  Core.mk_realises 557073 (dec_true fact510) (dec_false fact511) (dec_false fact512) (dec_false fact513) (dec_true fact514) (dec_false fact515) (dec_false fact516) (dec_false fact517) (dec_false fact518) (dec_false fact519) (dec_false fact520) (dec_false fact521) (dec_false fact522) (dec_false fact523) (dec_false fact524) (dec_true fact525) (dec_false fact526) (dec_false fact527) (dec_false fact528) (dec_true fact530) (dec_false fact531) (dec_false fact532) (dec_false fact533)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow169 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557073 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact534, realises169⟩
-- 11001000000000010001000: sum(rationals, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness170 : (TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (T1Space ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact535, fact536, fact537, fact538, fact539, fact540, fact541, fact542, fact543, fact544, fact545, fact546, fact547, fact548, fact549, fact550, fact551, fact552, fact553, fact554, fact555, fact556, fact557⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises170 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (557075 : Nat).testBit i.val) :=
  Core.mk_realises 557075 (dec_true fact535) (dec_true fact536) (dec_false fact537) (dec_false fact538) (dec_true fact539) (dec_false fact540) (dec_false fact541) (dec_false fact542) (dec_false fact543) (dec_false fact544) (dec_false fact545) (dec_false fact546) (dec_false fact547) (dec_false fact548) (dec_false fact549) (dec_true fact550) (dec_false fact551) (dec_false fact552) (dec_false fact553) (dec_true fact554) (dec_false fact555) (dec_false fact556) (dec_false fact557)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow170 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557075 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact558, realises170⟩
-- 00001110000000010001000: sum(nat-top-scott, product(arens-space, rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness175 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) := ⟨fact559, fact560, fact561, fact562, fact563, fact564, fact565, fact566, fact567, fact568, fact569, fact570, fact571, fact572, fact573, fact577, fact578, fact579, fact580, fact581, fact582, fact583, fact584⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises175 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))) = (fun i ↦ (557168 : Nat).testBit i.val) :=
  Core.mk_realises 557168 (dec_false fact559) (dec_false fact560) (dec_false fact561) (dec_false fact562) (dec_true fact563) (dec_true fact564) (dec_true fact565) (dec_false fact566) (dec_false fact567) (dec_false fact568) (dec_false fact569) (dec_false fact570) (dec_false fact571) (dec_false fact572) (dec_false fact573) (dec_true fact577) (dec_false fact578) (dec_false fact579) (dec_false fact580) (dec_true fact581) (dec_false fact582) (dec_false fact583) (dec_false fact584)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow175 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557168 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))), inferInstance, fact585, realises175⟩
-- 10001110000000010001000: sum(rationals, open-extension(arens-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness176 : (TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) := ⟨fact587, fact589, fact591, fact593, fact595, fact597, fact599, fact601, fact603, fact605, fact607, fact609, fact610, fact612, fact614, fact616, fact618, fact620, fact622, fact624, fact626, fact628, fact629⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises176 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))) = (fun i ↦ (557169 : Nat).testBit i.val) :=
  Core.mk_realises 557169 (dec_true fact587) (dec_false fact589) (dec_false fact591) (dec_false fact593) (dec_true fact595) (dec_true fact597) (dec_true fact599) (dec_false fact601) (dec_false fact603) (dec_false fact605) (dec_false fact607) (dec_false fact609) (dec_false fact610) (dec_false fact612) (dec_false fact614) (dec_true fact616) (dec_false fact618) (dec_false fact620) (dec_false fact622) (dec_true fact624) (dec_false fact626) (dec_false fact628) (dec_false fact629)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow176 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557169 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))), inferInstance, fact631, realises176⟩
-- 00000000000101110001000: sum(nat-top-scott, sum(khalimsky-line, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness195 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact632, fact633, fact634, fact635, fact637, fact639, fact641, fact642, fact644, fact646, fact648, fact650, fact652, fact654, fact656, fact658, fact660, fact661, fact662, fact664, fact666, fact668, fact670⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises195 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (583680 : Nat).testBit i.val) :=
  Core.mk_realises 583680 (dec_false fact632) (dec_false fact633) (dec_false fact634) (dec_false fact635) (dec_false fact637) (dec_false fact639) (dec_false fact641) (dec_false fact642) (dec_false fact644) (dec_false fact646) (dec_false fact648) (dec_true fact650) (dec_false fact652) (dec_true fact654) (dec_true fact656) (dec_true fact658) (dec_false fact660) (dec_false fact661) (dec_false fact662) (dec_true fact664) (dec_false fact666) (dec_false fact668) (dec_false fact670)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow195 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (583680 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact672, realises195⟩
-- 10000000000101110001000: sum(khalimsky-line, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness196 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact673, fact674, fact675, fact676, fact636, fact638, fact640, fact677, fact643, fact645, fact647, fact649, fact651, fact653, fact655, fact657, fact659, fact678, fact679, fact663, fact665, fact667, fact669⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises196 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (583681 : Nat).testBit i.val) :=
  Core.mk_realises 583681 (dec_true fact673) (dec_false fact674) (dec_false fact675) (dec_false fact676) (dec_false fact636) (dec_false fact638) (dec_false fact640) (dec_false fact677) (dec_false fact643) (dec_false fact645) (dec_false fact647) (dec_true fact649) (dec_false fact651) (dec_true fact653) (dec_true fact655) (dec_true fact657) (dec_false fact659) (dec_false fact678) (dec_false fact679) (dec_true fact663) (dec_false fact665) (dec_false fact667) (dec_false fact669)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow196 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (583681 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))), inferInstance, fact671, realises196⟩
-- 00001000000101110001000: sum(khalimsky-line, product(almost-disjoint-noetherian-nat, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness197 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact693, fact694, fact695, fact696, fact697, fact698, fact699, fact700, fact701, fact702⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises197 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (583696 : Nat).testBit i.val) :=
  Core.mk_realises 583696 (dec_false fact680) (dec_false fact681) (dec_false fact682) (dec_false fact683) (dec_true fact684) (dec_false fact685) (dec_false fact686) (dec_false fact687) (dec_false fact688) (dec_false fact689) (dec_false fact690) (dec_true fact691) (dec_false fact692) (dec_true fact693) (dec_true fact694) (dec_true fact695) (dec_false fact696) (dec_false fact697) (dec_false fact698) (dec_true fact699) (dec_false fact700) (dec_false fact701) (dec_false fact702)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow197 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (583696 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact703, realises197⟩
-- 10001000000101110001000: sum(khalimsky-line, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness198 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717, fact718, fact719, fact720, fact721, fact722, fact723, fact724, fact725, fact726⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises198 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (583697 : Nat).testBit i.val) :=
  Core.mk_realises 583697 (dec_true fact704) (dec_false fact705) (dec_false fact706) (dec_false fact707) (dec_true fact708) (dec_false fact709) (dec_false fact710) (dec_false fact711) (dec_false fact712) (dec_false fact713) (dec_false fact714) (dec_true fact715) (dec_false fact716) (dec_true fact717) (dec_true fact718) (dec_true fact719) (dec_false fact720) (dec_false fact721) (dec_false fact722) (dec_true fact723) (dec_false fact724) (dec_false fact725) (dec_false fact726)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow198 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (583697 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact727, realises198⟩
-- 00001000000111110001000: open-extension(sum(khalimsky-line, product(almost-disjoint-noetherian-nat, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness202 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact728, fact731, fact732, fact733, fact734, fact735, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact746, fact747, fact748, fact749, fact750, fact751, fact752⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises202 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (587792 : Nat).testBit i.val) :=
  Core.mk_realises 587792 (dec_false fact728) (dec_false fact731) (dec_false fact732) (dec_false fact733) (dec_true fact734) (dec_false fact735) (dec_false fact736) (dec_false fact737) (dec_false fact738) (dec_false fact739) (dec_false fact740) (dec_true fact741) (dec_true fact742) (dec_true fact743) (dec_true fact744) (dec_true fact745) (dec_false fact746) (dec_false fact747) (dec_false fact748) (dec_true fact749) (dec_false fact750) (dec_false fact751) (dec_false fact752)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow202 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (587792 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact753, realises202⟩
-- 10001000000111110001000: open-extension(sum(khalimsky-line, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness203 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact754, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises203 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (587793 : Nat).testBit i.val) :=
  Core.mk_realises 587793 (dec_true fact754) (dec_false fact756) (dec_false fact757) (dec_false fact758) (dec_true fact759) (dec_false fact760) (dec_false fact761) (dec_false fact762) (dec_false fact763) (dec_false fact764) (dec_false fact765) (dec_true fact766) (dec_true fact767) (dec_true fact768) (dec_true fact769) (dec_true fact770) (dec_false fact771) (dec_false fact772) (dec_false fact773) (dec_true fact774) (dec_false fact775) (dec_false fact776) (dec_false fact777)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow203 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (587793 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact778, realises203⟩
-- 00000000000111111001000: sum(nat-top-scott, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness205 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises205 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (653312 : Nat).testBit i.val) :=
  Core.mk_realises 653312 (dec_false fact779) (dec_false fact780) (dec_false fact781) (dec_false fact782) (dec_false fact783) (dec_false fact784) (dec_false fact785) (dec_false fact786) (dec_false fact787) (dec_false fact788) (dec_false fact789) (dec_true fact790) (dec_true fact791) (dec_true fact792) (dec_true fact793) (dec_true fact794) (dec_true fact795) (dec_false fact796) (dec_false fact797) (dec_true fact798) (dec_false fact799) (dec_false fact800) (dec_false fact801)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow205 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (653312 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))), inferInstance, fact802, realises205⟩
-- 10000000000111111001000: product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness206 : (TopologyByExample.TDSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := ⟨fact338, fact340, fact342, fact344, fact287, fact290, fact293, fact346, fact297, fact300, fact303, fact306, fact422, fact311, fact314, fact500, fact499, fact348, fact350, fact323, fact326, fact329, fact332⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises206 : Core.studyRow ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (653313 : Nat).testBit i.val) :=
  Core.mk_realises 653313 (dec_true fact338) (dec_false fact340) (dec_false fact342) (dec_false fact344) (dec_false fact287) (dec_false fact290) (dec_false fact293) (dec_false fact346) (dec_false fact297) (dec_false fact300) (dec_false fact303) (dec_true fact306) (dec_true fact422) (dec_true fact311) (dec_true fact314) (dec_true fact500) (dec_true fact499) (dec_false fact348) (dec_false fact350) (dec_true fact323) (dec_false fact326) (dec_false fact329) (dec_false fact332)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow206 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (653313 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)), inferInstance, fact335, realises206⟩
-- 00001000000111111001000: product(almost-disjoint-noetherian-nat, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness207 : (¬(TopologyByExample.TDSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) := ⟨Shared03.fact370, fact354, fact356, fact358, fact360, fact362, fact364, Shared03.fact338, fact367, Shared03.fact341, Shared03.fact344, Shared03.fact361, Shared03.fact351, Shared03.fact366, Shared03.fact355, Shared03.fact348, Shared03.fact347, fact377, fact379, Shared03.fact364, Shared03.fact365, Shared03.fact368, Shared03.fact343⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises207 : Core.studyRow ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (653328 : Nat).testBit i.val) :=
  Core.mk_realises 653328 (dec_false Shared03.fact370) (dec_false fact354) (dec_false fact356) (dec_false fact358) (dec_true fact360) (dec_false fact362) (dec_false fact364) (dec_false Shared03.fact338) (dec_false fact367) (dec_false Shared03.fact341) (dec_false Shared03.fact344) (dec_true Shared03.fact361) (dec_true Shared03.fact351) (dec_true Shared03.fact366) (dec_true Shared03.fact355) (dec_true Shared03.fact348) (dec_true Shared03.fact347) (dec_false fact377) (dec_false fact379) (dec_true Shared03.fact364) (dec_false Shared03.fact365) (dec_false Shared03.fact368) (dec_false Shared03.fact343)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow207 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (653328 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)), inferInstance, Shared03.fact374, realises207⟩
-- 10001000000111111001000: open-extension(almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness208 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨Shared01.fact265, Shared01.fact267, Shared01.fact260, Shared01.fact268, Shared01.fact256, Shared01.fact269, Shared01.fact264, Shared01.fact249, Shared01.fact262, Shared01.fact250, Shared01.fact252, Shared01.fact255, fact803, Shared01.fact261, Shared01.fact254, Shared01.fact253, fact804, Shared01.fact270, Shared01.fact257, fact529, Shared01.fact258, Shared01.fact263, Shared01.fact251⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises208 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (653329 : Nat).testBit i.val) :=
  Core.mk_realises 653329 (dec_true Shared01.fact265) (dec_false Shared01.fact267) (dec_false Shared01.fact260) (dec_false Shared01.fact268) (dec_true Shared01.fact256) (dec_false Shared01.fact269) (dec_false Shared01.fact264) (dec_false Shared01.fact249) (dec_false Shared01.fact262) (dec_false Shared01.fact250) (dec_false Shared01.fact252) (dec_true Shared01.fact255) (dec_true fact803) (dec_true Shared01.fact261) (dec_true Shared01.fact254) (dec_true Shared01.fact253) (dec_true fact804) (dec_false Shared01.fact270) (dec_false Shared01.fact257) (dec_true fact529) (dec_false Shared01.fact258) (dec_false Shared01.fact263) (dec_false Shared01.fact251)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow208 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (653329 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, Shared01.fact266, realises208⟩
-- 11001000000111111001000: almost-disjoint-noetherian-nat
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness209 : (TopologyByExample.TDSpace TopologyByExample.AlmostDisjointNoetherianNat) ∧ (T1Space TopologyByExample.AlmostDisjointNoetherianNat) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.AlmostDisjointNoetherianNat)) ∧ (¬(T2Space TopologyByExample.AlmostDisjointNoetherianNat)) ∧ (TopologyByExample.DSpace TopologyByExample.AlmostDisjointNoetherianNat) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.AlmostDisjointNoetherianNat)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.AlmostDisjointNoetherianNat)) ∧ (¬(AlexandrovDiscrete TopologyByExample.AlmostDisjointNoetherianNat)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.AlmostDisjointNoetherianNat)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.AlmostDisjointNoetherianNat)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.AlmostDisjointNoetherianNat)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.AlmostDisjointNoetherianNat) ∧ (CompactSpace TopologyByExample.AlmostDisjointNoetherianNat) ∧ (LocallyCompactSpace TopologyByExample.AlmostDisjointNoetherianNat) ∧ (PrespectralSpace TopologyByExample.AlmostDisjointNoetherianNat) ∧ (TopologyByExample.CoherentSpace TopologyByExample.AlmostDisjointNoetherianNat) ∧ (TopologicalSpace.NoetherianSpace TopologyByExample.AlmostDisjointNoetherianNat) ∧ (¬(ZeroDimensionalSpace TopologyByExample.AlmostDisjointNoetherianNat)) ∧ (¬(Finite TopologyByExample.AlmostDisjointNoetherianNat)) ∧ (Countable TopologyByExample.AlmostDisjointNoetherianNat) ∧ (¬(FirstCountableTopology TopologyByExample.AlmostDisjointNoetherianNat)) ∧ (¬(SecondCountableTopology TopologyByExample.AlmostDisjointNoetherianNat)) ∧ (¬(BaireSpace TopologyByExample.AlmostDisjointNoetherianNat)) := ⟨Shared02.fact443, Shared03.fact371, Shared02.fact438, Shared02.fact454, Shared02.fact431, Shared02.fact437, Shared02.fact441, Shared03.fact335, Shared01.fact18, Shared03.fact340, Shared03.fact339, Shared03.fact357, Shared03.fact349, Shared03.fact356, Shared03.fact352, Shared01.fact6, Shared03.fact345, Shared02.fact458, Shared01.fact14, Shared03.fact362, Shared03.fact334, Shared03.fact367, Shared03.fact342⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises209 : Core.studyRow (TopologyByExample.AlmostDisjointNoetherianNat) = (fun i ↦ (653331 : Nat).testBit i.val) :=
  Core.mk_realises 653331 (dec_true Shared02.fact443) (dec_true Shared03.fact371) (dec_false Shared02.fact438) (dec_false Shared02.fact454) (dec_true Shared02.fact431) (dec_false Shared02.fact437) (dec_false Shared02.fact441) (dec_false Shared03.fact335) (dec_false Shared01.fact18) (dec_false Shared03.fact340) (dec_false Shared03.fact339) (dec_true Shared03.fact357) (dec_true Shared03.fact349) (dec_true Shared03.fact356) (dec_true Shared03.fact352) (dec_true Shared01.fact6) (dec_true Shared03.fact345) (dec_false Shared02.fact458) (dec_false Shared01.fact14) (dec_true Shared03.fact362) (dec_false Shared03.fact334) (dec_false Shared03.fact367) (dec_false Shared03.fact342)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow209 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (653331 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.AlmostDisjointNoetherianNat), inferInstance, Shared03.fact372, realises209⟩
-- 11111110000000010101000: product(arens-space, rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness210 : (TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) × (ℚ))) ∧ (T1Space ((TopologyByExample.ArensSpace) × (ℚ))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) × (ℚ))) ∧ (T2Space ((TopologyByExample.ArensSpace) × (ℚ))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ArensSpace) × (ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) × (ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) × (ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) × (ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.ArensSpace) × (ℚ))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (Countable ((TopologyByExample.ArensSpace) × (ℚ))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(BaireSpace ((TopologyByExample.ArensSpace) × (ℚ)))) := ⟨fact805, fact806, fact575, fact574, fact170, fact173, fact172, fact178, fact180, fact182, fact184, fact186, fact188, fact190, fact192, fact576, fact195, fact807, fact198, fact200, fact202, fact204, fact206⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises210 : Core.studyRow ((TopologyByExample.ArensSpace) × (ℚ)) = (fun i ↦ (688255 : Nat).testBit i.val) :=
  Core.mk_realises 688255 (dec_true fact805) (dec_true fact806) (dec_true fact575) (dec_true fact574) (dec_true fact170) (dec_true fact173) (dec_true fact172) (dec_false fact178) (dec_false fact180) (dec_false fact182) (dec_false fact184) (dec_false fact186) (dec_false fact188) (dec_false fact190) (dec_false fact192) (dec_true fact576) (dec_false fact195) (dec_true fact807) (dec_false fact198) (dec_true fact200) (dec_false fact202) (dec_false fact204) (dec_false fact206)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow210 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (688255 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) × (ℚ)), inferInstance, fact208, realises210⟩
-- 10001000000111000000001: closed-extension(product(telophase, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness542 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises542 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (4208657 : Nat).testBit i.val) :=
  Core.mk_realises 4208657 (dec_true fact808) (dec_false fact809) (dec_false fact810) (dec_false fact811) (dec_true fact812) (dec_false fact813) (dec_false fact814) (dec_false fact815) (dec_false fact816) (dec_false fact817) (dec_false fact818) (dec_true fact819) (dec_true fact820) (dec_true fact821) (dec_false fact822) (dec_false fact823) (dec_false fact824) (dec_false fact825) (dec_false fact826) (dec_false fact827) (dec_false fact828) (dec_false fact829) (dec_true fact830)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow542 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208657 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact831, realises542⟩
-- 10000000000000000001001: sum(arens-space, product(closed-ray-bounded-rationals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness674 : (TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises674 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (4718593 : Nat).testBit i.val) :=
  Core.mk_realises 4718593 (dec_true fact832) (dec_false fact833) (dec_false fact834) (dec_false fact835) (dec_false fact836) (dec_false fact837) (dec_false fact838) (dec_false fact839) (dec_false fact840) (dec_false fact841) (dec_false fact842) (dec_false fact843) (dec_false fact844) (dec_false fact845) (dec_false fact846) (dec_false fact847) (dec_false fact848) (dec_false fact849) (dec_false fact850) (dec_true fact851) (dec_false fact852) (dec_false fact853) (dec_true fact854)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow674 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718593 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact855, realises674⟩
-- 10001000000000000001001: closed-extension(sum(rationals, product(poset-two-zeros, almost-disjoint-noetherian-nat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness676 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact856, fact858, fact859, fact860, fact861, fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises676 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) = (fun i ↦ (4718609 : Nat).testBit i.val) :=
  Core.mk_realises 4718609 (dec_true fact856) (dec_false fact858) (dec_false fact859) (dec_false fact860) (dec_true fact861) (dec_false fact862) (dec_false fact863) (dec_false fact864) (dec_false fact865) (dec_false fact866) (dec_false fact867) (dec_false fact868) (dec_false fact869) (dec_false fact870) (dec_false fact871) (dec_false fact872) (dec_false fact873) (dec_false fact874) (dec_false fact875) (dec_true fact876) (dec_false fact877) (dec_false fact878) (dec_true fact879)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow676 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718609 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))), inferInstance, fact880, realises676⟩
-- 00001110000000000001001: sum(arens-space, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness679 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact901, fact902, fact903⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises679 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (4718704 : Nat).testBit i.val) :=
  Core.mk_realises 4718704 (dec_false fact881) (dec_false fact882) (dec_false fact883) (dec_false fact884) (dec_true fact885) (dec_true fact886) (dec_true fact887) (dec_false fact888) (dec_false fact889) (dec_false fact890) (dec_false fact891) (dec_false fact892) (dec_false fact893) (dec_false fact894) (dec_false fact895) (dec_false fact896) (dec_false fact897) (dec_false fact898) (dec_false fact899) (dec_true fact900) (dec_false fact901) (dec_false fact902) (dec_true fact903)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow679 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718704 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact904, realises679⟩
-- 10001110000000000001001: product(arens-space, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness680 : (TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact210, fact213, fact215, fact217, fact219, fact222, fact221, fact225, fact227, fact229, fact231, fact233, fact235, fact237, fact239, fact241, fact243, fact245, fact247, fact249, fact251, fact253, fact905⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises680 : Core.studyRow ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4718705 : Nat).testBit i.val) :=
  Core.mk_realises 4718705 (dec_true fact210) (dec_false fact213) (dec_false fact215) (dec_false fact217) (dec_true fact219) (dec_true fact222) (dec_true fact221) (dec_false fact225) (dec_false fact227) (dec_false fact229) (dec_false fact231) (dec_false fact233) (dec_false fact235) (dec_false fact237) (dec_false fact239) (dec_false fact241) (dec_false fact243) (dec_false fact245) (dec_false fact247) (dec_true fact249) (dec_false fact251) (dec_false fact253) (dec_true fact905)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow680 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718705 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact256, realises680⟩
-- 11001110000000000001001: sum(arens-space, two-limit-sequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness681 : (TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (T1Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T2Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (Countable ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (BaireSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence))) := ⟨fact906, fact907, fact908, fact909, fact910, fact911, fact912, fact913, fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises681 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)) = (fun i ↦ (4718707 : Nat).testBit i.val) :=
  Core.mk_realises 4718707 (dec_true fact906) (dec_true fact907) (dec_false fact908) (dec_false fact909) (dec_true fact910) (dec_true fact911) (dec_true fact912) (dec_false fact913) (dec_false fact914) (dec_false fact915) (dec_false fact916) (dec_false fact917) (dec_false fact918) (dec_false fact919) (dec_false fact920) (dec_false fact921) (dec_false fact922) (dec_false fact923) (dec_false fact924) (dec_true fact925) (dec_false fact926) (dec_false fact927) (dec_true fact928)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow681 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718707 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)), inferInstance, fact929, realises681⟩
-- 00000000000101100001001: closed-extension(sum(nat-top-scott, sum(product(khalimsky-line, non-coherent-alexandrov), product(almost-disjoint-noetherian-nat, nat-upper-alexandrov))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness695 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact930, fact932, fact933, fact934, fact935, fact936, fact937, fact938, fact939, fact940, fact941, fact942, fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises695 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) = (fun i ↦ (4745216 : Nat).testBit i.val) :=
  Core.mk_realises 4745216 (dec_false fact930) (dec_false fact932) (dec_false fact933) (dec_false fact934) (dec_false fact935) (dec_false fact936) (dec_false fact937) (dec_false fact938) (dec_false fact939) (dec_false fact940) (dec_false fact941) (dec_true fact942) (dec_false fact943) (dec_true fact944) (dec_true fact945) (dec_false fact946) (dec_false fact947) (dec_false fact948) (dec_false fact949) (dec_true fact950) (dec_false fact951) (dec_false fact952) (dec_true fact953)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow695 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4745216 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))), inferInstance, fact954, realises695⟩
-- 10000000000101100001001: closed-extension(sum(product(khalimsky-line, non-coherent-alexandrov), product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness696 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact955, fact958, fact959, fact960, fact961, fact962, fact963, fact964, fact965, fact966, fact967, fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises696 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4745217 : Nat).testBit i.val) :=
  Core.mk_realises 4745217 (dec_true fact955) (dec_false fact958) (dec_false fact959) (dec_false fact960) (dec_false fact961) (dec_false fact962) (dec_false fact963) (dec_false fact964) (dec_false fact965) (dec_false fact966) (dec_false fact967) (dec_true fact968) (dec_false fact969) (dec_true fact970) (dec_true fact971) (dec_false fact972) (dec_false fact973) (dec_false fact974) (dec_false fact975) (dec_true fact976) (dec_false fact977) (dec_false fact978) (dec_true fact979)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow696 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4745217 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact980, realises696⟩
-- 00001000000101100001001: closed-extension(sum(product(khalimsky-line, non-coherent-alexandrov), product(almost-disjoint-noetherian-nat, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness697 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact981, fact983, fact984, fact985, fact986, fact987, fact988, fact989, fact990, fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises697 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (4745232 : Nat).testBit i.val) :=
  Core.mk_realises 4745232 (dec_false fact981) (dec_false fact983) (dec_false fact984) (dec_false fact985) (dec_true fact986) (dec_false fact987) (dec_false fact988) (dec_false fact989) (dec_false fact990) (dec_false fact991) (dec_false fact992) (dec_true fact993) (dec_false fact994) (dec_true fact995) (dec_true fact996) (dec_false fact997) (dec_false fact998) (dec_false fact999) (dec_false fact1000) (dec_true fact1001) (dec_false fact1002) (dec_false fact1003) (dec_true fact1004)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow697 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4745232 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1005, realises697⟩
-- 10001000000101100001001: closed-extension(sum(khalimsky-line, product(poset-two-zeros, almost-disjoint-noetherian-nat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness698 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact1006, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013, fact1014, fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises698 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) = (fun i ↦ (4745233 : Nat).testBit i.val) :=
  Core.mk_realises 4745233 (dec_true fact1006) (dec_false fact1008) (dec_false fact1009) (dec_false fact1010) (dec_true fact1011) (dec_false fact1012) (dec_false fact1013) (dec_false fact1014) (dec_false fact1015) (dec_false fact1016) (dec_false fact1017) (dec_true fact1018) (dec_false fact1019) (dec_true fact1020) (dec_true fact1021) (dec_false fact1022) (dec_false fact1023) (dec_false fact1024) (dec_false fact1025) (dec_true fact1026) (dec_false fact1027) (dec_false fact1028) (dec_true fact1029)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow698 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4745233 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))), inferInstance, fact1030, realises698⟩
-- 00000000000111100001001: closed-extension(sum(product(poset-two-zeros, nat-top-scott), product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness699 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1031, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises699 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4749312 : Nat).testBit i.val) :=
  Core.mk_realises 4749312 (dec_false fact1031) (dec_false fact1034) (dec_false fact1035) (dec_false fact1036) (dec_false fact1037) (dec_false fact1038) (dec_false fact1039) (dec_false fact1040) (dec_false fact1041) (dec_false fact1042) (dec_false fact1043) (dec_true fact1044) (dec_true fact1045) (dec_true fact1046) (dec_true fact1047) (dec_false fact1048) (dec_false fact1049) (dec_false fact1050) (dec_false fact1051) (dec_true fact1052) (dec_false fact1053) (dec_false fact1054) (dec_true fact1055)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow699 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4749312 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1056, realises699⟩
-- 10000000000111100001001: closed-extension(sum(poset-two-zeros, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness700 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1057, fact1059, fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises700 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4749313 : Nat).testBit i.val) :=
  Core.mk_realises 4749313 (dec_true fact1057) (dec_false fact1059) (dec_false fact1060) (dec_false fact1061) (dec_false fact1062) (dec_false fact1063) (dec_false fact1064) (dec_false fact1065) (dec_false fact1066) (dec_false fact1067) (dec_false fact1068) (dec_true fact1069) (dec_true fact1070) (dec_true fact1071) (dec_true fact1072) (dec_false fact1073) (dec_false fact1074) (dec_false fact1075) (dec_false fact1076) (dec_true fact1077) (dec_false fact1078) (dec_false fact1079) (dec_true fact1080)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow700 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4749313 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1081, realises700⟩
-- 00001000000111100001001: closed-extension(sum(nat-top-scott, product(poset-two-zeros, almost-disjoint-noetherian-nat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness701 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact1082, fact1084, fact1085, fact1086, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises701 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) = (fun i ↦ (4749328 : Nat).testBit i.val) :=
  Core.mk_realises 4749328 (dec_false fact1082) (dec_false fact1084) (dec_false fact1085) (dec_false fact1086) (dec_true fact1087) (dec_false fact1088) (dec_false fact1089) (dec_false fact1090) (dec_false fact1091) (dec_false fact1092) (dec_false fact1093) (dec_true fact1094) (dec_true fact1095) (dec_true fact1096) (dec_true fact1097) (dec_false fact1098) (dec_false fact1099) (dec_false fact1100) (dec_false fact1101) (dec_true fact1102) (dec_false fact1103) (dec_false fact1104) (dec_true fact1105)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow701 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4749328 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))), inferInstance, fact1106, realises701⟩
-- 10001000000111100001001: closed-extension(product(poset-two-zeros, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness702 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact1107, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises702 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (4749329 : Nat).testBit i.val) :=
  Core.mk_realises 4749329 (dec_true fact1107) (dec_false fact1109) (dec_false fact1110) (dec_false fact1111) (dec_true fact1112) (dec_false fact1113) (dec_false fact1114) (dec_false fact1115) (dec_false fact1116) (dec_false fact1117) (dec_false fact1118) (dec_true fact1119) (dec_true fact1120) (dec_true fact1121) (dec_true fact1122) (dec_false fact1123) (dec_false fact1124) (dec_false fact1125) (dec_false fact1126) (dec_true fact1127) (dec_false fact1128) (dec_false fact1129) (dec_true fact1130)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow702 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4749329 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact1131, realises702⟩
-- 10000000000000010001001: closed-extension(sum(rationals, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness704 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1132, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises704 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4751361 : Nat).testBit i.val) :=
  Core.mk_realises 4751361 (dec_true fact1132) (dec_false fact1134) (dec_false fact1135) (dec_false fact1136) (dec_false fact1137) (dec_false fact1138) (dec_false fact1139) (dec_false fact1140) (dec_false fact1141) (dec_false fact1142) (dec_false fact1143) (dec_false fact1144) (dec_false fact1145) (dec_false fact1146) (dec_false fact1147) (dec_true fact1148) (dec_false fact1149) (dec_false fact1150) (dec_false fact1151) (dec_true fact1152) (dec_false fact1153) (dec_false fact1154) (dec_true fact1155)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow704 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751361 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1156, realises704⟩
-- 10001000000000010001001: closed-extension(sum(rationals, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness706 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact1157, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises706 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (4751377 : Nat).testBit i.val) :=
  Core.mk_realises 4751377 (dec_true fact1157) (dec_false fact1159) (dec_false fact1160) (dec_false fact1161) (dec_true fact1162) (dec_false fact1163) (dec_false fact1164) (dec_false fact1165) (dec_false fact1166) (dec_false fact1167) (dec_false fact1168) (dec_false fact1169) (dec_false fact1170) (dec_false fact1171) (dec_false fact1172) (dec_true fact1173) (dec_false fact1174) (dec_false fact1175) (dec_false fact1176) (dec_true fact1177) (dec_false fact1178) (dec_false fact1179) (dec_true fact1180)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow706 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751377 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact1181, realises706⟩
-- 00001110000000010001001: sum(arens-space, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness709 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises709 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (4751472 : Nat).testBit i.val) :=
  Core.mk_realises 4751472 (dec_false fact1182) (dec_false fact1183) (dec_false fact1184) (dec_false fact1185) (dec_true fact1186) (dec_true fact1187) (dec_true fact1188) (dec_false fact1189) (dec_false fact1190) (dec_false fact1191) (dec_false fact1192) (dec_false fact1193) (dec_false fact1194) (dec_false fact1195) (dec_false fact1196) (dec_true fact1197) (dec_false fact1198) (dec_false fact1199) (dec_false fact1200) (dec_true fact1201) (dec_false fact1202) (dec_false fact1203) (dec_true fact1204)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow709 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751472 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1205, realises709⟩
-- 10001110000000010001001: closed-extension(arens-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness710 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace))) := ⟨fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises710 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)) = (fun i ↦ (4751473 : Nat).testBit i.val) :=
  Core.mk_realises 4751473 (dec_true fact1206) (dec_false fact1207) (dec_false fact1208) (dec_false fact1209) (dec_true fact1210) (dec_true fact1211) (dec_true fact1212) (dec_false fact1213) (dec_false fact1214) (dec_false fact1215) (dec_false fact1216) (dec_false fact1217) (dec_false fact1218) (dec_false fact1219) (dec_false fact1220) (dec_true fact1221) (dec_false fact1222) (dec_false fact1223) (dec_false fact1224) (dec_true fact1225) (dec_false fact1226) (dec_false fact1227) (dec_true fact1228)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow710 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751473 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)), inferInstance, fact1229, realises710⟩
-- 10001110000010010001001: open-extension(arens-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness723 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))) := ⟨fact586, fact588, fact590, fact592, fact594, fact596, fact598, fact600, fact602, fact604, fact606, fact608, fact1230, fact611, fact613, fact615, fact617, fact619, fact621, fact623, fact625, fact627, fact1231⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises723 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)) = (fun i ↦ (4755569 : Nat).testBit i.val) :=
  Core.mk_realises 4755569 (dec_true fact586) (dec_false fact588) (dec_false fact590) (dec_false fact592) (dec_true fact594) (dec_true fact596) (dec_true fact598) (dec_false fact600) (dec_false fact602) (dec_false fact604) (dec_false fact606) (dec_false fact608) (dec_true fact1230) (dec_false fact611) (dec_false fact613) (dec_true fact615) (dec_false fact617) (dec_false fact619) (dec_false fact621) (dec_true fact623) (dec_false fact625) (dec_false fact627) (dec_true fact1231)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow723 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755569 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)), inferInstance, fact630, realises723⟩
-- 00000000000101110001001: closed-extension(sum(nat-top-scott, sum(khalimsky-line, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness728 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact1232, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises728 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) = (fun i ↦ (4777984 : Nat).testBit i.val) :=
  Core.mk_realises 4777984 (dec_false fact1232) (dec_false fact1234) (dec_false fact1235) (dec_false fact1236) (dec_false fact1237) (dec_false fact1238) (dec_false fact1239) (dec_false fact1240) (dec_false fact1241) (dec_false fact1242) (dec_false fact1243) (dec_true fact1244) (dec_false fact1245) (dec_true fact1246) (dec_true fact1247) (dec_true fact1248) (dec_false fact1249) (dec_false fact1250) (dec_false fact1251) (dec_true fact1252) (dec_false fact1253) (dec_false fact1254) (dec_true fact1255)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow728 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4777984 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))), inferInstance, fact1256, realises728⟩
-- 10000000000101110001001: closed-extension(sum(khalimsky-line, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness729 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1257, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises729 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4777985 : Nat).testBit i.val) :=
  Core.mk_realises 4777985 (dec_true fact1257) (dec_false fact1259) (dec_false fact1260) (dec_false fact1261) (dec_false fact1262) (dec_false fact1263) (dec_false fact1264) (dec_false fact1265) (dec_false fact1266) (dec_false fact1267) (dec_false fact1268) (dec_true fact1269) (dec_false fact1270) (dec_true fact1271) (dec_true fact1272) (dec_true fact1273) (dec_false fact1274) (dec_false fact1275) (dec_false fact1276) (dec_true fact1277) (dec_false fact1278) (dec_false fact1279) (dec_true fact1280)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow729 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4777985 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1281, realises729⟩
-- 00001000000101110001001: closed-extension(sum(khalimsky-line, product(almost-disjoint-noetherian-nat, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness730 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1282, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises730 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (4778000 : Nat).testBit i.val) :=
  Core.mk_realises 4778000 (dec_false fact1282) (dec_false fact1283) (dec_false fact1284) (dec_false fact1285) (dec_true fact1286) (dec_false fact1287) (dec_false fact1288) (dec_false fact1289) (dec_false fact1290) (dec_false fact1291) (dec_false fact1292) (dec_true fact1293) (dec_false fact1294) (dec_true fact1295) (dec_true fact1296) (dec_true fact1297) (dec_false fact1298) (dec_false fact1299) (dec_false fact1300) (dec_true fact1301) (dec_false fact1302) (dec_false fact1303) (dec_true fact1304)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow730 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4778000 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1305, realises730⟩
-- 10001000000101110001001: closed-extension(sum(khalimsky-line, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness731 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact1306, fact1307, fact1308, fact1309, fact1310, fact1311, fact1312, fact1313, fact1314, fact1315, fact1316, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises731 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (4778001 : Nat).testBit i.val) :=
  Core.mk_realises 4778001 (dec_true fact1306) (dec_false fact1307) (dec_false fact1308) (dec_false fact1309) (dec_true fact1310) (dec_false fact1311) (dec_false fact1312) (dec_false fact1313) (dec_false fact1314) (dec_false fact1315) (dec_false fact1316) (dec_true fact1317) (dec_false fact1318) (dec_true fact1319) (dec_true fact1320) (dec_true fact1321) (dec_false fact1322) (dec_false fact1323) (dec_false fact1324) (dec_true fact1325) (dec_false fact1326) (dec_false fact1327) (dec_true fact1328)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow731 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4778001 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact1329, realises731⟩
-- 00001000000111110001001: closed-extension(open-extension(sum(khalimsky-line, product(almost-disjoint-noetherian-nat, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness734 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1330, fact1331, fact1333, fact1337, fact1338, fact1332, fact1339, fact1340, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1356, fact1357, fact1358, fact1354, fact1359, fact1360⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises734 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (4782096 : Nat).testBit i.val) :=
  Core.mk_realises 4782096 (dec_false fact1330) (dec_false fact1331) (dec_false fact1333) (dec_false fact1337) (dec_true fact1338) (dec_false fact1332) (dec_false fact1339) (dec_false fact1340) (dec_false fact1341) (dec_false fact1342) (dec_false fact1343) (dec_true fact1344) (dec_true fact1345) (dec_true fact1346) (dec_true fact1347) (dec_true fact1348) (dec_false fact1349) (dec_false fact1356) (dec_false fact1357) (dec_true fact1358) (dec_false fact1354) (dec_false fact1359) (dec_true fact1360)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow734 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4782096 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1361, realises734⟩
-- 10001000000111110001001: closed-extension(open-extension(sum(khalimsky-line, almost-disjoint-noetherian-nat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness735 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact1362, fact1371, fact1373, fact1377, fact1378, fact1372, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386, fact1387, fact1388, fact1389, fact1392, fact1393, fact1363, fact1369, fact1394, fact1395⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises735 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) = (fun i ↦ (4782097 : Nat).testBit i.val) :=
  Core.mk_realises 4782097 (dec_true fact1362) (dec_false fact1371) (dec_false fact1373) (dec_false fact1377) (dec_true fact1378) (dec_false fact1372) (dec_false fact1379) (dec_false fact1380) (dec_false fact1381) (dec_false fact1382) (dec_false fact1383) (dec_true fact1384) (dec_true fact1385) (dec_true fact1386) (dec_true fact1387) (dec_true fact1388) (dec_false fact1389) (dec_false fact1392) (dec_false fact1393) (dec_true fact1363) (dec_false fact1369) (dec_false fact1394) (dec_true fact1395)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow735 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4782097 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))), inferInstance, fact1396, realises735⟩
-- 00000000000111111001001: closed-extension(sum(nat-top-scott, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness736 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1397, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413, fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1420⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises736 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4847616 : Nat).testBit i.val) :=
  Core.mk_realises 4847616 (dec_false fact1397) (dec_false fact1399) (dec_false fact1400) (dec_false fact1401) (dec_false fact1402) (dec_false fact1403) (dec_false fact1404) (dec_false fact1405) (dec_false fact1406) (dec_false fact1407) (dec_false fact1408) (dec_true fact1409) (dec_true fact1410) (dec_true fact1411) (dec_true fact1412) (dec_true fact1413) (dec_true fact1414) (dec_false fact1415) (dec_false fact1416) (dec_true fact1417) (dec_false fact1418) (dec_false fact1419) (dec_true fact1420)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow736 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4847616 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1421, realises736⟩
-- 10000000000111111001001: closed-extension(product(almost-disjoint-noetherian-nat, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness737 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := ⟨fact1422, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises737 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (4847617 : Nat).testBit i.val) :=
  Core.mk_realises 4847617 (dec_true fact1422) (dec_false fact1424) (dec_false fact1425) (dec_false fact1426) (dec_false fact1427) (dec_false fact1428) (dec_false fact1429) (dec_false fact1430) (dec_false fact1431) (dec_false fact1432) (dec_false fact1433) (dec_true fact1434) (dec_true fact1435) (dec_true fact1436) (dec_true fact1437) (dec_true fact1438) (dec_true fact1439) (dec_false fact1440) (dec_false fact1441) (dec_true fact1442) (dec_false fact1443) (dec_false fact1444) (dec_true fact1445)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow737 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4847617 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))), inferInstance, fact1446, realises737⟩
-- 00001000000111111001001: closed-extension(product(almost-disjoint-noetherian-nat, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness738 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1447, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467, fact1468, fact1469, fact1470⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises738 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (4847632 : Nat).testBit i.val) :=
  Core.mk_realises 4847632 (dec_false fact1447) (dec_false fact1449) (dec_false fact1450) (dec_false fact1451) (dec_true fact1452) (dec_false fact1453) (dec_false fact1454) (dec_false fact1455) (dec_false fact1456) (dec_false fact1457) (dec_false fact1458) (dec_true fact1459) (dec_true fact1460) (dec_true fact1461) (dec_true fact1462) (dec_true fact1463) (dec_true fact1464) (dec_false fact1465) (dec_false fact1466) (dec_true fact1467) (dec_false fact1468) (dec_false fact1469) (dec_true fact1470)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow738 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4847632 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1471, realises738⟩
-- 10001000000111111001001: closed-extension(almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness739 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat))) := ⟨fact1472, fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493, fact1494⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises739 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (4847633 : Nat).testBit i.val) :=
  Core.mk_realises 4847633 (dec_true fact1472) (dec_false fact1473) (dec_false fact1474) (dec_false fact1475) (dec_true fact1476) (dec_false fact1477) (dec_false fact1478) (dec_false fact1479) (dec_false fact1480) (dec_false fact1481) (dec_false fact1482) (dec_true fact1483) (dec_true fact1484) (dec_true fact1485) (dec_true fact1486) (dec_true fact1487) (dec_true fact1488) (dec_false fact1489) (dec_false fact1490) (dec_true fact1491) (dec_false fact1492) (dec_false fact1493) (dec_true fact1494)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow739 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4847633 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact1495, realises739⟩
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
theorem witness893 : (TopologyByExample.TDSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (SecondCountableTopology ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (BaireSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact1498, fact1500, fact1501, fact1502, fact1504, fact1508, fact1507, fact1514, fact1516, fact1521, fact1522, fact1524, fact1526, fact1527, fact1529, fact1530, fact1532, fact1533, fact1536, fact1539, fact1541, fact1543, fact1546⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises893 : Core.studyRow ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (7340145 : Nat).testBit i.val) :=
  Core.mk_realises 7340145 (dec_true fact1498) (dec_false fact1500) (dec_false fact1501) (dec_false fact1502) (dec_true fact1504) (dec_true fact1508) (dec_true fact1507) (dec_false fact1514) (dec_false fact1516) (dec_false fact1521) (dec_false fact1522) (dec_false fact1524) (dec_false fact1526) (dec_false fact1527) (dec_false fact1529) (dec_false fact1530) (dec_false fact1532) (dec_false fact1533) (dec_false fact1536) (dec_false fact1539) (dec_true fact1541) (dec_true fact1543) (dec_true fact1546)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow893 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340145 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1548, realises893⟩
-- 10001110000000010000111: closed-extension(baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness956 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (ℕ → ℕ))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (ℕ → ℕ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (ℕ → ℕ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (ℕ → ℕ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (ℕ → ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (ℕ → ℕ))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (ℕ → ℕ))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (ℕ → ℕ))) := ⟨fact1549, fact1550, fact1551, fact1552, fact1553, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1567, fact1568, fact1569, fact1570, fact1571, fact1572, fact1573, fact1574⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises956 : Core.studyRow (TopologyByExample.ClosedExtension (ℕ → ℕ)) = (fun i ↦ (7372913 : Nat).testBit i.val) :=
  Core.mk_realises 7372913 (dec_true fact1549) (dec_false fact1550) (dec_false fact1551) (dec_false fact1552) (dec_true fact1553) (dec_true fact1556) (dec_true fact1557) (dec_false fact1558) (dec_false fact1559) (dec_false fact1560) (dec_false fact1561) (dec_false fact1562) (dec_false fact1563) (dec_false fact1564) (dec_false fact1565) (dec_true fact1567) (dec_false fact1568) (dec_false fact1569) (dec_false fact1570) (dec_false fact1571) (dec_true fact1572) (dec_true fact1573) (dec_true fact1574)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow956 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372913 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (ℕ → ℕ)), inferInstance, fact1575, realises956⟩
-- 10001110000111110000111: open-extension(cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1006 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (CompactSpace (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (BaireSpace (TopologyByExample.OpenExtension (ℕ → Bool))) := ⟨fact1576, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591, fact1592, fact1593, fact1594, fact1595, fact1596, fact1597, fact1598, fact1599⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1006 : Core.studyRow (TopologyByExample.OpenExtension (ℕ → Bool)) = (fun i ↦ (7403633 : Nat).testBit i.val) :=
  Core.mk_realises 7403633 (dec_true fact1576) (dec_false fact1578) (dec_false fact1579) (dec_false fact1580) (dec_true fact1581) (dec_true fact1582) (dec_true fact1583) (dec_false fact1584) (dec_false fact1585) (dec_false fact1586) (dec_false fact1587) (dec_true fact1588) (dec_true fact1589) (dec_true fact1590) (dec_true fact1591) (dec_true fact1592) (dec_false fact1593) (dec_false fact1594) (dec_false fact1595) (dec_false fact1596) (dec_true fact1597) (dec_true fact1598) (dec_true fact1599)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1006 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7403633 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (ℕ → Bool)), inferInstance, fact1600, realises1006⟩
-- 11111110000000010100111: baire-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1012 : (TopologyByExample.TDSpace (ℕ → ℕ)) ∧ (T1Space (ℕ → ℕ)) ∧ (TopologyByExample.KCSpace (ℕ → ℕ)) ∧ (T2Space (ℕ → ℕ)) ∧ (TopologyByExample.DSpace (ℕ → ℕ)) ∧ (TopologyByExample.WellFilteredSpace (ℕ → ℕ)) ∧ (TopologyByExample.SoberSpace (ℕ → ℕ)) ∧ (¬(AlexandrovDiscrete (ℕ → ℕ))) ∧ (¬(TopologyByExample.ScottTopologySpace (ℕ → ℕ))) ∧ (¬(TopologyByExample.BSpace (ℕ → ℕ))) ∧ (¬(TopologyByExample.CSpace (ℕ → ℕ))) ∧ (¬(TopologyByExample.CoreCompactSpace (ℕ → ℕ))) ∧ (¬(CompactSpace (ℕ → ℕ))) ∧ (¬(LocallyCompactSpace (ℕ → ℕ))) ∧ (¬(PrespectralSpace (ℕ → ℕ))) ∧ (TopologyByExample.CoherentSpace (ℕ → ℕ)) ∧ (¬(TopologicalSpace.NoetherianSpace (ℕ → ℕ))) ∧ (ZeroDimensionalSpace (ℕ → ℕ)) ∧ (¬(Finite (ℕ → ℕ))) ∧ (¬(Countable (ℕ → ℕ))) ∧ (FirstCountableTopology (ℕ → ℕ)) ∧ (SecondCountableTopology (ℕ → ℕ)) ∧ (BaireSpace (ℕ → ℕ)) := ⟨fact1497, fact1496, fact1554, fact1505, fact1503, fact1555, fact1506, fact1513, fact1515, fact1520, fact1519, fact1523, fact1525, fact1518, fact1528, fact1566, fact1531, fact1601, fact1535, fact1538, fact1540, fact1542, fact1545⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1012 : Core.studyRow (ℕ → ℕ) = (fun i ↦ (7503999 : Nat).testBit i.val) :=
  Core.mk_realises 7503999 (dec_true fact1497) (dec_true fact1496) (dec_true fact1554) (dec_true fact1505) (dec_true fact1503) (dec_true fact1555) (dec_true fact1506) (dec_false fact1513) (dec_false fact1515) (dec_false fact1520) (dec_false fact1519) (dec_false fact1523) (dec_false fact1525) (dec_false fact1518) (dec_false fact1528) (dec_true fact1566) (dec_false fact1531) (dec_true fact1601) (dec_false fact1535) (dec_false fact1538) (dec_true fact1540) (dec_true fact1542) (dec_true fact1545)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1012 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7503999 : Nat).testBit i.val) :=
  ⟨(ℕ → ℕ), inferInstance, fact1547, realises1012⟩
-- 11111110000111110100111: cantor-set
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1014 : (TopologyByExample.TDSpace (ℕ → Bool)) ∧ (T1Space (ℕ → Bool)) ∧ (TopologyByExample.KCSpace (ℕ → Bool)) ∧ (T2Space (ℕ → Bool)) ∧ (TopologyByExample.DSpace (ℕ → Bool)) ∧ (TopologyByExample.WellFilteredSpace (ℕ → Bool)) ∧ (TopologyByExample.SoberSpace (ℕ → Bool)) ∧ (¬(AlexandrovDiscrete (ℕ → Bool))) ∧ (¬(TopologyByExample.ScottTopologySpace (ℕ → Bool))) ∧ (¬(TopologyByExample.BSpace (ℕ → Bool))) ∧ (¬(TopologyByExample.CSpace (ℕ → Bool))) ∧ (TopologyByExample.CoreCompactSpace (ℕ → Bool)) ∧ (CompactSpace (ℕ → Bool)) ∧ (LocallyCompactSpace (ℕ → Bool)) ∧ (PrespectralSpace (ℕ → Bool)) ∧ (TopologyByExample.CoherentSpace (ℕ → Bool)) ∧ (¬(TopologicalSpace.NoetherianSpace (ℕ → Bool))) ∧ (ZeroDimensionalSpace (ℕ → Bool)) ∧ (¬(Finite (ℕ → Bool))) ∧ (¬(Countable (ℕ → Bool))) ∧ (FirstCountableTopology (ℕ → Bool)) ∧ (SecondCountableTopology (ℕ → Bool)) ∧ (BaireSpace (ℕ → Bool)) := ⟨Shared02.fact10, Shared02.fact9, Shared02.fact17, Shared02.fact16, Shared02.fact31, Shared02.fact44, Shared02.fact43, Shared02.fact5, Shared02.fact42, Shared02.fact12, Shared02.fact11, Shared02.fact29, Shared02.fact21, Shared02.fact27, Shared02.fact28, Shared02.fact18, Shared02.fact41, Shared02.fact23, Shared02.fact32, Shared02.fact30, Shared02.fact36, Shared02.fact40, Shared02.fact15⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1014 : Core.studyRow (ℕ → Bool) = (fun i ↦ (7534719 : Nat).testBit i.val) :=
  Core.mk_realises 7534719 (dec_true Shared02.fact10) (dec_true Shared02.fact9) (dec_true Shared02.fact17) (dec_true Shared02.fact16) (dec_true Shared02.fact31) (dec_true Shared02.fact44) (dec_true Shared02.fact43) (dec_false Shared02.fact5) (dec_false Shared02.fact42) (dec_false Shared02.fact12) (dec_false Shared02.fact11) (dec_true Shared02.fact29) (dec_true Shared02.fact21) (dec_true Shared02.fact27) (dec_true Shared02.fact28) (dec_true Shared02.fact18) (dec_false Shared02.fact41) (dec_true Shared02.fact23) (dec_false Shared02.fact32) (dec_false Shared02.fact30) (dec_true Shared02.fact36) (dec_true Shared02.fact40) (dec_true Shared02.fact15)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1014 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7534719 : Nat).testBit i.val) :=
  ⟨(ℕ → Bool), inferInstance, Shared02.fact39, realises1014⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
