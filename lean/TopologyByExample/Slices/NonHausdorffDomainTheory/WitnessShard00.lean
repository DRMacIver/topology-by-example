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
public import TopologyByExample.Operators.CofinitePoint
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
import TopologyByExample.Spaces.ArensPlane
public import TopologyByExample.Spaces.ArensSpace
public import TopologyByExample.Spaces.ArensSquare
public import TopologyByExample.Spaces.BaireSpace
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CofiniteReal
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.KhalimskyLine
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
import TopologyByExample.Spaces.ScottArensBernsteinSpace
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.SwingleProfiles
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
public import TopologyByExample.Theorems.OpenProblemSpaceProperties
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
private noncomputable abbrev sp3 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private noncomputable abbrev sp4 := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp5 := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp6 := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp7 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp8 := TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp9 := TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp10 := TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))
private noncomputable abbrev sp11 := TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp12 := TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp13 := TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))
private noncomputable abbrev sp14 := TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp15 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))
private noncomputable abbrev sp16 := ((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.Helly.Space)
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
private noncomputable abbrev sp29 := TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp30 := TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp31 := ((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp32 := TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp33 := (TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp34 := (TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp35 := (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)
private noncomputable abbrev sp36 := (TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp37 := (ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp38 := (TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp39 := (TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp40 := (TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp41 := (TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp42 := ((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp43 := TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp44 := (TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp45 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))
private noncomputable abbrev sp46 := (TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))
private noncomputable abbrev sp47 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))
private noncomputable abbrev sp48 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))
private noncomputable abbrev sp49 := (ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp50 := (ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))
private noncomputable abbrev sp51 := (TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp52 := (TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)
private noncomputable abbrev sp53 := TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp54 := TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp55 := TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)
private noncomputable abbrev sp56 := TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)
private noncomputable abbrev sp57 := (TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))
private noncomputable abbrev sp58 := (ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp59 := (TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool))
private noncomputable abbrev sp60 := (ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp61 := TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))
private noncomputable abbrev sp62 := TopologyByExample.OpenExtension (ℕ → Bool)
private noncomputable abbrev sp63 := (CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))
private noncomputable abbrev sp64 := TopologyByExample.ClosedExtension (ℕ → ℕ)
private noncomputable abbrev sp65 := (TopologyByExample.ArensSpace) × (ℚ)
private noncomputable abbrev sp66 := (ℕ → Bool) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp67 := (ℕ → Bool) ⊕ (CofiniteTopology ℝ)
private theorem fact0 : TopologyByExample.TDSpace (sp18) :=
  propLogic20 _ _ Shared03.fact665 («conditional_rule.open-extension-t-d» (X := (sp36)))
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
private theorem condition3 : Nonempty (sp36) := by
  have h6 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h6
  have h8 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition2
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h8
  have h4 : Nonempty (sp36) := inferInstance
  exact h4
private theorem fact4 : ¬(T1Space (sp18)) :=
  have _h9 : Nonempty (sp36) := condition3
  propLogic25 _ («conditional_rule.open-extension-not-t1» (X := (sp36)))
private theorem fact5 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have _h12 : Nonempty (sp36) := condition3
  propLogic25 _ («conditional_rule.open-extension-not-kc-space» (X := (sp36)))
private theorem fact6 : ¬(T2Space (sp18)) :=
  have _h15 : Nonempty (sp36) := condition3
  propLogic25 _ («conditional_rule.open-extension-not-t2» (X := (sp36)))
private theorem fact7 : TopologyByExample.DSpace (sp18) :=
  propLogic20 _ _ Shared03.fact660 («conditional_rule.open-extension-d-space» (X := (sp36)))
private theorem fact8 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic17 _ _ Shared03.fact669 («conditional_rule.open-extension-well-filtered» (X := (sp36)))
private theorem fact9 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic17 _ _ Shared03.fact664 («conditional_rule.open-extension-sober» (X := (sp36)))
private theorem fact10 : ¬(AlexandrovDiscrete (sp36)) :=
  have _h25 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1
  have _h26 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition2
  propLogic14 _ _ _ Shared03.fact1 («conditional_rule.product-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact11 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic17 _ _ fact10 («conditional_rule.open-extension-alexandrov» (X := (sp36)))
private theorem fact12 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  have _h31 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1
  have _h32 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition2
  propLogic31 _ _ _ _ _ Shared03.fact18 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact13 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic17 _ _ fact12 («conditional_rule.open-extension-scott» (X := (sp36)))
private theorem fact14 : ¬(TopologyByExample.BSpace (sp36)) :=
  have _h37 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1
  have _h38 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition2
  propLogic14 _ _ _ Shared03.fact3 («conditional_rule.product-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact15 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic17 _ _ fact14 («conditional_rule.open-extension-b-space» (X := (sp36)))
private theorem fact16 : ¬(TopologyByExample.CSpace (sp36)) :=
  have _h43 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1
  have _h44 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition2
  propLogic14 _ _ _ Shared03.fact2 («conditional_rule.product-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact17 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic17 _ _ fact16 («conditional_rule.open-extension-c-space» (X := (sp36)))
private theorem fact18 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic20 _ _ Shared03.fact659 («conditional_rule.open-extension-core-compact» (X := (sp36)))
private theorem fact19 : CompactSpace (sp18) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp36)))
private theorem fact20 : LocallyCompactSpace (sp18) :=
  propLogic20 _ _ Shared03.fact663 («conditional_rule.open-extension-locally-compact» (X := (sp36)))
private theorem fact21 : PrespectralSpace (sp18) :=
  propLogic20 _ _ Shared03.fact658 («conditional_rule.open-extension-compact-open-basis» (X := (sp36)))
private theorem fact22 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic17 _ _ Shared03.fact657 («conditional_rule.open-extension-coherent» (X := (sp36)))
private theorem fact23 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  have _h59 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1
  have _h60 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition2
  propLogic28 _ _ _ Shared03.fact780 («conditional_rule.product-noetherian» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact24 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic17 _ _ fact23 («conditional_rule.open-extension-noetherian» (X := (sp36)))
private theorem fact25 : ¬(ZeroDimensionalSpace (sp18)) :=
  have _h64 : Nonempty (sp36) := condition3
  propLogic25 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp36)))
private theorem fact26 : ¬(Finite (sp36)) :=
  have _h68 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1
  have _h69 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition2
  propLogic14 _ _ _ Shared03.fact14 («conditional_rule.product-finite» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact27 : ¬(Finite (sp18)) :=
  propLogic17 _ _ fact26 («conditional_rule.open-extension-finite» (X := (sp36)))
private theorem fact28 : ¬(Countable (sp36)) :=
  have _h74 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1
  have _h75 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition2
  propLogic28 _ _ _ Shared03.fact766 («conditional_rule.product-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact29 : ¬(Countable (sp18)) :=
  propLogic17 _ _ fact28 («conditional_rule.open-extension-countable» (X := (sp36)))
private theorem fact30 : ¬(FirstCountableTopology (sp18)) :=
  propLogic17 _ _ Shared03.fact661 («conditional_rule.open-extension-first-countable» (X := (sp36)))
private theorem fact31 : ¬(SecondCountableTopology (sp36)) :=
  have _h82 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition2
  propLogic24 _ _ Shared03.fact19 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact32 : ¬(SecondCountableTopology (sp18)) :=
  propLogic17 _ _ fact31 («conditional_rule.open-extension-second-countable» (X := (sp36)))
private theorem fact33 : ¬(BaireSpace (sp18)) :=
  propLogic17 _ _ Shared03.fact656 («conditional_rule.open-extension-baire» (X := (sp36)))
private theorem fact34 : T0Space (sp18) :=
  propLogic20 _ _ Shared03.fact666 («conditional_rule.open-extension-t0» (X := (sp36)))
private theorem fact35 : CompactSpace (sp36) :=
  propLogic18 _ _ _ Shared03.fact7 Shared03.fact758 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact36 : TopologyByExample.TDSpace (sp58) :=
  propLogic19 _ _ _ Shared03.fact889 Shared03.fact21 («conditional_rule.sum-t-d» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact37 : T1Space (sp58) :=
  propLogic19 _ _ _ Shared03.fact888 Shared03.fact12 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact38 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic15 _ _ _ Shared03.fact16 («conditional_rule.sum-kc-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact39 : ¬(T2Space (sp58)) :=
  propLogic15 _ _ _ Shared03.fact23 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact40 : TopologyByExample.DSpace (sp58) :=
  propLogic19 _ _ _ Shared01.fact60 Shared03.fact13 («conditional_rule.sum-d-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact41 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic15 _ _ _ Shared03.fact15 («conditional_rule.sum-well-filtered» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact42 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic15 _ _ _ Shared03.fact20 («conditional_rule.sum-sober» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact43 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic15 _ _ _ Shared03.fact1 («conditional_rule.sum-alexandrov» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact44 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic15 _ _ _ Shared03.fact18 («conditional_rule.sum-scott» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact45 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic15 _ _ _ Shared03.fact3 («conditional_rule.sum-b-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact46 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic15 _ _ _ Shared03.fact2 («conditional_rule.sum-c-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact47 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic19 _ _ _ Shared03.fact926 Shared03.fact10 («conditional_rule.sum-core-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact48 : CompactSpace (sp58) :=
  propLogic19 _ _ _ Shared01.fact51 Shared03.fact7 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact49 : LocallyCompactSpace (sp58) :=
  propLogic19 _ _ _ Shared03.fact900 Shared03.fact9 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact50 : PrespectralSpace (sp58) :=
  propLogic19 _ _ _ Shared03.fact922 Shared03.fact8 («conditional_rule.sum-compact-open-basis» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact51 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic19 _ _ _ Shared01.fact48 Shared03.fact6 («conditional_rule.sum-coherent» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact52 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic22 _ _ _ Shared03.fact942 («conditional_rule.sum-noetherian» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact53 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic15 _ _ _ Shared03.fact25 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact54 : ¬(Finite (sp58)) :=
  propLogic15 _ _ _ Shared03.fact14 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact55 : ¬(Countable (sp58)) :=
  propLogic22 _ _ _ Shared03.fact928 («conditional_rule.sum-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact56 : ¬(FirstCountableTopology (sp58)) :=
  propLogic15 _ _ _ Shared03.fact0 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact57 : ¬(SecondCountableTopology (sp58)) :=
  propLogic15 _ _ _ Shared03.fact19 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact58 : ¬(BaireSpace (sp58)) :=
  propLogic15 _ _ _ Shared03.fact4 («conditional_rule.sum-baire» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact59 : T0Space (sp58) :=
  propLogic19 _ _ _ Shared03.fact940 Shared03.fact22 («conditional_rule.sum-t0» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact60 : TopologyByExample.TDSpace (sp34) :=
  propLogic19 _ _ _ Shared01.fact28 Shared03.fact1086 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact61 : ¬(T1Space (sp34)) :=
  propLogic15 _ _ _ Shared03.fact1089 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact62 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic15 _ _ _ Shared03.fact1075 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact63 : ¬(T2Space (sp34)) :=
  propLogic15 _ _ _ Shared03.fact1091 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact64 : ¬(TopologyByExample.DSpace (sp34)) :=
  propLogic15 _ _ _ Shared03.fact1068 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact65 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic15 _ _ _ Shared03.fact1092 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact66 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic15 _ _ _ Shared03.fact1085 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact67 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic22 _ _ _ Shared01.fact2 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact68 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic22 _ _ _ Shared01.fact29 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact69 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic22 _ _ _ Shared01.fact6 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact70 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic22 _ _ _ Shared01.fact5 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact71 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic22 _ _ _ Shared01.fact22 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact72 : ¬(CompactSpace (sp34)) :=
  propLogic22 _ _ _ Shared01.fact18 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact73 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic22 _ _ _ Shared01.fact19 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact74 : ¬(PrespectralSpace (sp34)) :=
  propLogic22 _ _ _ Shared01.fact20 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact75 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic15 _ _ _ Shared03.fact1055 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact76 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic22 _ _ _ Shared01.fact26 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact77 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic15 _ _ _ Shared03.fact1095 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact78 : ¬(Finite (sp34)) :=
  propLogic22 _ _ _ Shared01.fact25 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact79 : Countable (sp34) :=
  propLogic19 _ _ _ Shared01.fact3 Shared03.fact1067 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact80 : ¬(FirstCountableTopology (sp34)) :=
  propLogic22 _ _ _ Shared01.fact1 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact81 : ¬(SecondCountableTopology (sp34)) :=
  propLogic22 _ _ _ Shared01.fact4 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact82 : ¬(BaireSpace (sp34)) :=
  propLogic15 _ _ _ Shared03.fact1052 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact83 : T0Space (sp34) :=
  propLogic19 _ _ _ Shared01.fact10 Shared03.fact1088 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact84 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic28 _ _ _ Shared03.fact1000 («conditional_rule.sum-t-d» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact85 : ¬(T1Space (sp31)) :=
  propLogic28 _ _ _ Shared03.fact1003 («conditional_rule.sum-t1» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact86 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic28 _ _ _ Shared03.fact994 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact87 : ¬(T2Space (sp31)) :=
  propLogic28 _ _ _ Shared03.fact1005 («conditional_rule.sum-t2» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact88 : TopologyByExample.DSpace (sp65) :=
  propLogic18 _ _ _ Shared01.fact24 Shared01.fact1127 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact89 : TopologyByExample.DSpace (sp31) :=
  propLogic80 _ _ _ fact88 Shared03.fact989 («conditional_rule.sum-d-space» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact90 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic18 _ _ _ Shared01.fact23 Shared01.fact1133 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact91 : TopologyByExample.WellFilteredSpace (sp31) :=
  propLogic80 _ _ _ fact90 Shared03.fact1006 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact92 : TopologyByExample.SoberSpace (sp65) :=
  propLogic18 _ _ _ Shared01.fact21 Shared03.fact479 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact93 : TopologyByExample.SoberSpace (sp31) :=
  propLogic80 _ _ _ fact92 Shared03.fact999 («conditional_rule.sum-sober» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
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
private theorem fact96 : ¬(AlexandrovDiscrete (sp65)) :=
  have _h210 : Nonempty TopologyByExample.ArensSpace := condition94
  have _h212 : Nonempty ℚ := condition95
  propLogic14 _ _ _ Shared01.fact2 («conditional_rule.product-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact97 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic14 _ _ _ fact96 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact98 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  have _h217 : Nonempty TopologyByExample.ArensSpace := condition94
  have _h218 : Nonempty ℚ := condition95
  propLogic31 _ _ _ _ _ Shared01.fact29 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact99 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic14 _ _ _ fact98 («conditional_rule.sum-scott» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact100 : ¬(TopologyByExample.BSpace (sp65)) :=
  have _h223 : Nonempty TopologyByExample.ArensSpace := condition94
  have _h224 : Nonempty ℚ := condition95
  propLogic14 _ _ _ Shared01.fact6 («conditional_rule.product-b-space» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact101 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic14 _ _ _ fact100 («conditional_rule.sum-b-space» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact102 : ¬(TopologyByExample.CSpace (sp65)) :=
  have _h229 : Nonempty TopologyByExample.ArensSpace := condition94
  have _h230 : Nonempty ℚ := condition95
  propLogic14 _ _ _ Shared01.fact5 («conditional_rule.product-c-space» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact103 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic14 _ _ _ fact102 («conditional_rule.sum-c-space» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact104 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  have _h235 : Nonempty TopologyByExample.ArensSpace := condition94
  have _h236 : Nonempty ℚ := condition95
  propLogic14 _ _ _ Shared01.fact22 («conditional_rule.product-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact105 : ¬(TopologyByExample.CoreCompactSpace (sp31)) :=
  propLogic14 _ _ _ fact104 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact106 : ¬(CompactSpace (sp65)) :=
  have _h241 : Nonempty TopologyByExample.ArensSpace := condition94
  have _h242 : Nonempty ℚ := condition95
  propLogic14 _ _ _ Shared01.fact18 («conditional_rule.product-compact» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact107 : ¬(CompactSpace (sp31)) :=
  propLogic14 _ _ _ fact106 («conditional_rule.sum-compact» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact108 : ¬(LocallyCompactSpace (sp65)) :=
  have _h247 : Nonempty TopologyByExample.ArensSpace := condition94
  have _h248 : Nonempty ℚ := condition95
  propLogic62 _ _ _ Shared01.fact19 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact109 : ¬(LocallyCompactSpace (sp31)) :=
  propLogic14 _ _ _ fact108 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact110 : ¬(PrespectralSpace (sp65)) :=
  have _h253 : Nonempty TopologyByExample.ArensSpace := condition94
  have _h254 : Nonempty ℚ := condition95
  propLogic14 _ _ _ Shared01.fact20 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact111 : ¬(PrespectralSpace (sp31)) :=
  propLogic14 _ _ _ fact110 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact112 : ¬(TopologyByExample.CoherentSpace (sp31)) :=
  propLogic28 _ _ _ Shared03.fact984 («conditional_rule.sum-coherent» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact113 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  have _h261 : Nonempty TopologyByExample.ArensSpace := condition94
  have _h262 : Nonempty ℚ := condition95
  propLogic14 _ _ _ Shared01.fact26 («conditional_rule.product-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact114 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic14 _ _ _ fact113 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact115 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic28 _ _ _ Shared03.fact1009 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact116 : ¬(Finite (sp65)) :=
  have _h269 : Nonempty TopologyByExample.ArensSpace := condition94
  have _h270 : Nonempty ℚ := condition95
  propLogic14 _ _ _ Shared01.fact25 («conditional_rule.product-finite» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact117 : ¬(Finite (sp31)) :=
  propLogic14 _ _ _ fact116 («conditional_rule.sum-finite» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact118 : Countable (sp65) :=
  propLogic18 _ _ _ Shared01.fact3 Shared03.fact57 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact119 : Countable (sp31) :=
  propLogic80 _ _ _ fact118 Shared03.fact988 («conditional_rule.sum-countable» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact120 : ¬(FirstCountableTopology (sp65)) :=
  have _h279 : Nonempty ℚ := condition95
  propLogic24 _ _ Shared01.fact1 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact121 : ¬(FirstCountableTopology (sp31)) :=
  propLogic14 _ _ _ fact120 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact122 : ¬(SecondCountableTopology (sp65)) :=
  have _h284 : Nonempty ℚ := condition95
  propLogic24 _ _ Shared01.fact4 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact123 : ¬(SecondCountableTopology (sp31)) :=
  propLogic14 _ _ _ fact122 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact124 : ¬(BaireSpace (sp65)) :=
  have _h289 : Nonempty TopologyByExample.ArensSpace := condition94
  have _h290 : Nonempty ℚ := condition95
  propLogic60 _ _ _ _ _ _ _ Shared03.fact472 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact125 : ¬(BaireSpace (sp31)) :=
  propLogic14 _ _ _ fact124 («conditional_rule.sum-baire» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact126 : T0Space (sp65) :=
  propLogic18 _ _ _ Shared01.fact10 Shared03.fact492 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact127 : T0Space (sp31) :=
  propLogic80 _ _ _ fact126 Shared03.fact1001 («conditional_rule.sum-t0» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact128 : TopologyByExample.TDSpace (sp44) :=
  propLogic18 _ _ _ Shared01.fact28 Shared03.fact404 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact129 : TopologyByExample.TDSpace (sp37) :=
  propLogic82 _ _ _ Shared01.fact1131 fact128 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp44)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition130 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h304 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h304
private theorem fact131 : ¬(T1Space (sp44)) :=
  have _h303 : Nonempty TopologyByExample.ArensSpace := condition94
  have _h305 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition130
  propLogic28 _ _ _ Shared03.fact405 («conditional_rule.product-t1» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact132 : ¬(T1Space (sp37)) :=
  propLogic81 _ _ _ fact131 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp44)))
private theorem fact133 : ¬(TopologyByExample.KCSpace (sp44)) :=
  have _h310 : Nonempty TopologyByExample.ArensSpace := condition94
  have _h311 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition130
  propLogic72 _ _ _ Shared03.fact399 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact134 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic81 _ _ _ fact133 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp44)))
private theorem fact135 : ¬(T2Space (sp44)) :=
  have _h316 : Nonempty TopologyByExample.ArensSpace := condition94
  have _h317 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition130
  propLogic28 _ _ _ Shared03.fact406 («conditional_rule.product-t2» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact136 : ¬(T2Space (sp37)) :=
  propLogic81 _ _ _ fact135 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp44)))
private theorem fact137 : TopologyByExample.DSpace (sp44) :=
  propLogic18 _ _ _ Shared01.fact24 Shared03.fact396 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact138 : TopologyByExample.DSpace (sp37) :=
  propLogic82 _ _ _ Shared01.fact1127 fact137 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp44)))
private theorem fact139 : TopologyByExample.WellFilteredSpace (sp44) :=
  propLogic18 _ _ _ Shared01.fact23 Shared03.fact408 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact140 : TopologyByExample.WellFilteredSpace (sp37) :=
  propLogic82 _ _ _ Shared01.fact1133 fact139 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp44)))
private theorem fact141 : TopologyByExample.SoberSpace (sp44) :=
  propLogic18 _ _ _ Shared01.fact21 Shared03.fact402 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact142 : TopologyByExample.SoberSpace (sp37) :=
  propLogic82 _ _ _ Shared03.fact479 fact141 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp44)))
private theorem fact143 : ¬(AlexandrovDiscrete (sp44)) :=
  have _h334 : Nonempty TopologyByExample.ArensSpace := condition94
  have _h335 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition130
  propLogic14 _ _ _ Shared01.fact2 («conditional_rule.product-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact144 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic81 _ _ _ fact143 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp44)))
private theorem fact145 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  have _h340 : Nonempty TopologyByExample.ArensSpace := condition94
  have _h341 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition130
  propLogic31 _ _ _ _ _ Shared01.fact29 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact146 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic81 _ _ _ fact145 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp44)))
private theorem fact147 : ¬(TopologyByExample.BSpace (sp44)) :=
  have _h346 : Nonempty TopologyByExample.ArensSpace := condition94
  have _h347 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition130
  propLogic14 _ _ _ Shared01.fact6 («conditional_rule.product-b-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact148 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic81 _ _ _ fact147 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp44)))
private theorem fact149 : ¬(TopologyByExample.CSpace (sp44)) :=
  have _h352 : Nonempty TopologyByExample.ArensSpace := condition94
  have _h353 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition130
  propLogic14 _ _ _ Shared01.fact5 («conditional_rule.product-c-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact150 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic81 _ _ _ fact149 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp44)))
private theorem fact151 : ¬(TopologyByExample.CoreCompactSpace (sp44)) :=
  have _h358 : Nonempty TopologyByExample.ArensSpace := condition94
  have _h359 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition130
  propLogic14 _ _ _ Shared01.fact22 («conditional_rule.product-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact152 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic81 _ _ _ fact151 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp44)))
private theorem fact153 : ¬(CompactSpace (sp44)) :=
  have _h364 : Nonempty TopologyByExample.ArensSpace := condition94
  have _h365 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition130
  propLogic14 _ _ _ Shared01.fact18 («conditional_rule.product-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact154 : ¬(CompactSpace (sp37)) :=
  propLogic81 _ _ _ fact153 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp44)))
private theorem fact155 : ¬(LocallyCompactSpace (sp44)) :=
  have _h370 : Nonempty TopologyByExample.ArensSpace := condition94
  have _h371 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition130
  propLogic62 _ _ _ Shared01.fact19 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact156 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic81 _ _ _ fact155 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp44)))
private theorem fact157 : ¬(PrespectralSpace (sp44)) :=
  have _h376 : Nonempty TopologyByExample.ArensSpace := condition94
  have _h377 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition130
  propLogic14 _ _ _ Shared01.fact20 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact158 : ¬(PrespectralSpace (sp37)) :=
  propLogic81 _ _ _ fact157 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp44)))
private theorem fact159 : ¬(TopologyByExample.CoherentSpace (sp44)) :=
  have _h382 : Nonempty TopologyByExample.ArensSpace := condition94
  have _h383 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition130
  propLogic58 _ _ _ _ _ Shared03.fact390 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact160 : ¬(TopologyByExample.CoherentSpace (sp37)) :=
  propLogic81 _ _ _ fact159 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp44)))
private theorem fact161 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  have _h388 : Nonempty TopologyByExample.ArensSpace := condition94
  have _h389 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition130
  propLogic14 _ _ _ Shared01.fact26 («conditional_rule.product-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact162 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic81 _ _ _ fact161 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp44)))
private theorem fact163 : ¬(ZeroDimensionalSpace (sp44)) :=
  have _h394 : Nonempty TopologyByExample.ArensSpace := condition94
  have _h395 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition130
  propLogic28 _ _ _ Shared03.fact409 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact164 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic81 _ _ _ fact163 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp44)))
private theorem fact165 : ¬(Finite (sp44)) :=
  have _h400 : Nonempty TopologyByExample.ArensSpace := condition94
  have _h401 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition130
  propLogic14 _ _ _ Shared01.fact25 («conditional_rule.product-finite» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact166 : ¬(Finite (sp37)) :=
  propLogic81 _ _ _ fact165 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp44)))
private theorem fact167 : Countable (sp44) :=
  propLogic18 _ _ _ Shared01.fact3 Shared03.fact395 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact168 : Countable (sp37) :=
  propLogic82 _ _ _ Shared03.fact57 fact167 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp44)))
private theorem fact169 : ¬(FirstCountableTopology (sp44)) :=
  have _h410 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition130
  propLogic24 _ _ Shared01.fact1 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact170 : ¬(FirstCountableTopology (sp37)) :=
  propLogic81 _ _ _ fact169 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp44)))
private theorem fact171 : ¬(SecondCountableTopology (sp44)) :=
  have _h415 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition130
  propLogic24 _ _ Shared01.fact4 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact172 : ¬(SecondCountableTopology (sp37)) :=
  propLogic81 _ _ _ fact171 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp44)))
private theorem fact173 : ¬(BaireSpace (sp37)) :=
  propLogic90 _ _ _ Shared03.fact472 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp44)))
private theorem fact174 : T0Space (sp44) :=
  propLogic18 _ _ _ Shared01.fact10 Shared03.fact403 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact175 : T0Space (sp37) :=
  propLogic82 _ _ _ Shared03.fact492 fact174 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp44)))
private theorem fact176 : TopologyByExample.TDSpace (sp46) :=
  propLogic19 _ _ _ Shared01.fact28 Shared00.fact1053 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact177 : T1Space (sp46) :=
  propLogic19 _ _ _ Shared01.fact27 Shared00.fact1056 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact178 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic15 _ _ _ Shared00.fact1048 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact179 : ¬(T2Space (sp46)) :=
  propLogic15 _ _ _ Shared00.fact1058 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact180 : TopologyByExample.DSpace (sp46) :=
  propLogic19 _ _ _ Shared01.fact24 Shared00.fact1046 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact181 : TopologyByExample.WellFilteredSpace (sp46) :=
  propLogic19 _ _ _ Shared01.fact23 Shared00.fact1062 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact182 : TopologyByExample.SoberSpace (sp46) :=
  propLogic19 _ _ _ Shared01.fact21 Shared00.fact1050 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact183 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic22 _ _ _ Shared01.fact2 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact184 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic22 _ _ _ Shared01.fact29 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact185 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic22 _ _ _ Shared01.fact6 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact186 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic22 _ _ _ Shared01.fact5 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact187 : ¬(TopologyByExample.CoreCompactSpace (sp46)) :=
  propLogic22 _ _ _ Shared01.fact22 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact188 : ¬(CompactSpace (sp46)) :=
  propLogic22 _ _ _ Shared01.fact18 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact189 : ¬(LocallyCompactSpace (sp46)) :=
  propLogic22 _ _ _ Shared01.fact19 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact190 : ¬(PrespectralSpace (sp46)) :=
  propLogic22 _ _ _ Shared01.fact20 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact191 : ¬(TopologyByExample.CoherentSpace (sp46)) :=
  propLogic15 _ _ _ Shared00.fact1038 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact192 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic22 _ _ _ Shared01.fact26 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact193 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic15 _ _ _ Shared00.fact1065 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact194 : ¬(Finite (sp46)) :=
  propLogic22 _ _ _ Shared01.fact25 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact195 : Countable (sp46) :=
  propLogic19 _ _ _ Shared01.fact3 Shared00.fact1042 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact196 : ¬(FirstCountableTopology (sp46)) :=
  propLogic22 _ _ _ Shared01.fact1 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact197 : ¬(SecondCountableTopology (sp46)) :=
  propLogic22 _ _ _ Shared01.fact4 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact198 : ¬(BaireSpace (sp46)) :=
  propLogic15 _ _ _ Shared00.fact1036 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact199 : T0Space (sp46) :=
  propLogic19 _ _ _ Shared01.fact10 Shared00.fact1055 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact200 : ¬(T1Space (sp0)) :=
  propLogic90 _ _ _ Shared03.fact1002 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact201 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic90 _ _ _ Shared03.fact993 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact202 : ¬(T2Space (sp0)) :=
  propLogic90 _ _ _ Shared03.fact1004 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact203 : PrespectralSpace (sp39) :=
  propLogic18 _ _ _ Shared03.fact8 Shared03.fact847 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact204 : PrespectralSpace (sp5) :=
  propLogic19 _ _ _ Shared02.fact1266 fact203 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp39)))
private theorem fact205 : PrespectralSpace (sp0) :=
  propLogic82 _ _ _ Shared03.fact698 fact204 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact206 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic90 _ _ _ Shared03.fact1008 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact207 : ¬(BaireSpace (sp5)) :=
  propLogic15 _ _ _ Shared02.fact786 («conditional_rule.sum-baire» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp39)))
private theorem fact208 : ¬(BaireSpace (sp0)) :=
  propLogic81 _ _ _ fact207 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact209 : TopologyByExample.TDSpace (sp5) :=
  propLogic19 _ _ _ Shared01.fact926 Shared02.fact797 («conditional_rule.sum-t-d» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp39)))
private theorem fact210 : ¬(T1Space (sp5)) :=
  propLogic15 _ _ _ Shared02.fact798 («conditional_rule.sum-t1» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp39)))
private theorem fact211 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic15 _ _ _ Shared02.fact795 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp39)))
private theorem fact212 : ¬(T2Space (sp5)) :=
  propLogic15 _ _ _ Shared02.fact801 («conditional_rule.sum-t2» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp39)))
private theorem fact213 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic15 _ _ _ Shared02.fact784 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp39)))
private theorem fact214 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic15 _ _ _ Shared02.fact804 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp39)))
private theorem fact215 : ¬(Finite (sp5)) :=
  propLogic15 _ _ _ Shared02.fact793 («conditional_rule.sum-finite» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp39)))
private theorem fact216 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic15 _ _ _ Shared03.fact1182 («conditional_rule.sum-t-d» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp38)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition217 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h509 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h509
private theorem fact218 : ¬(T1Space (sp38)) :=
  have _h508 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1
  have _h510 : Nonempty TopologyByExample.NatTopScottSpace := condition217
  propLogic28 _ _ _ Shared03.fact1002 («conditional_rule.product-t1» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact219 : ¬(T1Space (sp4)) :=
  propLogic15 _ _ _ fact218 («conditional_rule.sum-t1» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp38)))
private theorem fact220 : ¬(TopologyByExample.KCSpace (sp38)) :=
  have _h515 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1
  have _h516 : Nonempty TopologyByExample.NatTopScottSpace := condition217
  propLogic62 _ _ _ Shared03.fact16 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact221 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic15 _ _ _ fact220 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp38)))
private theorem fact222 : ¬(T2Space (sp38)) :=
  have _h521 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1
  have _h522 : Nonempty TopologyByExample.NatTopScottSpace := condition217
  propLogic14 _ _ _ Shared03.fact23 («conditional_rule.product-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact223 : ¬(T2Space (sp4)) :=
  propLogic15 _ _ _ fact222 («conditional_rule.sum-t2» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp38)))
private theorem fact224 : TopologyByExample.DSpace (sp38) :=
  propLogic18 _ _ _ Shared03.fact13 Shared03.fact684 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact225 : TopologyByExample.DSpace (sp4) :=
  propLogic19 _ _ _ Shared02.fact1280 fact224 («conditional_rule.sum-d-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp38)))
private theorem fact226 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  have _h531 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1
  have _h532 : Nonempty TopologyByExample.NatTopScottSpace := condition217
  propLogic31 _ _ _ _ _ Shared03.fact15 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact227 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic15 _ _ _ fact226 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp38)))
private theorem fact228 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  have _h537 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1
  have _h538 : Nonempty TopologyByExample.NatTopScottSpace := condition217
  propLogic14 _ _ _ Shared03.fact20 («conditional_rule.product-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact229 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic15 _ _ _ fact228 («conditional_rule.sum-sober» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp38)))
private theorem fact230 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic15 _ _ _ Shared03.fact1141 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp38)))
private theorem fact231 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  have _h545 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1
  have _h546 : Nonempty TopologyByExample.NatTopScottSpace := condition217
  propLogic31 _ _ _ _ _ Shared03.fact18 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact232 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic15 _ _ _ fact231 («conditional_rule.sum-scott» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp38)))
private theorem fact233 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic15 _ _ _ Shared03.fact1143 («conditional_rule.sum-b-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp38)))
private theorem fact234 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic15 _ _ _ Shared03.fact1145 («conditional_rule.sum-c-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp38)))
private theorem fact235 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic19 _ _ _ Shared03.fact1101 Shared03.fact1157 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp38)))
private theorem fact236 : ¬(CompactSpace (sp4)) :=
  propLogic22 _ _ _ Shared02.fact116 («conditional_rule.sum-compact» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp38)))
private theorem fact237 : LocallyCompactSpace (sp4) :=
  propLogic19 _ _ _ Shared02.fact167 Shared03.fact1171 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp38)))
private theorem fact238 : PrespectralSpace (sp4) :=
  propLogic19 _ _ _ Shared02.fact1266 Shared00.fact550 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp38)))
private theorem fact239 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic22 _ _ _ Shared02.fact109 («conditional_rule.sum-coherent» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp38)))
private theorem fact240 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic22 _ _ _ Shared02.fact173 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp38)))
private theorem fact241 : ¬(ZeroDimensionalSpace (sp38)) :=
  have _h567 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1
  have _h568 : Nonempty TopologyByExample.NatTopScottSpace := condition217
  propLogic14 _ _ _ Shared03.fact25 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact242 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic15 _ _ _ fact241 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp38)))
private theorem fact243 : ¬(Finite (sp38)) :=
  have _h573 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1
  have _h574 : Nonempty TopologyByExample.NatTopScottSpace := condition217
  propLogic14 _ _ _ Shared03.fact14 («conditional_rule.product-finite» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact244 : ¬(Finite (sp4)) :=
  propLogic15 _ _ _ fact243 («conditional_rule.sum-finite» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp38)))
private theorem fact245 : Countable (sp4) :=
  propLogic19 _ _ _ Shared03.fact1112 Shared03.fact1162 («conditional_rule.sum-countable» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp38)))
private theorem fact246 : ¬(FirstCountableTopology (sp4)) :=
  propLogic15 _ _ _ Shared03.fact1169 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp38)))
private theorem fact247 : ¬(SecondCountableTopology (sp4)) :=
  propLogic15 _ _ _ Shared03.fact1177 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp38)))
private theorem fact248 : ¬(BaireSpace (sp4)) :=
  propLogic15 _ _ _ Shared00.fact549 («conditional_rule.sum-baire» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp38)))
private theorem fact249 : T0Space (sp4) :=
  propLogic19 _ _ _ Shared03.fact1129 Shared03.fact1184 («conditional_rule.sum-t0» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp38)))
private theorem fact250 : TopologyByExample.TDSpace (sp24) :=
  propLogic19 _ _ _ Shared03.fact345 Shared03.fact1396 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact251 : ¬(T1Space (sp24)) :=
  propLogic22 _ _ _ Shared03.fact347 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact252 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic22 _ _ _ Shared03.fact335 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact253 : ¬(T2Space (sp24)) :=
  propLogic22 _ _ _ Shared03.fact348 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact254 : TopologyByExample.DSpace (sp24) :=
  propLogic19 _ _ _ Shared03.fact329 Shared03.fact1394 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact255 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic15 _ _ _ Shared01.fact1007 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact256 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic15 _ _ _ Shared01.fact993 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact257 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic15 _ _ _ Shared01.fact967 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact258 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic15 _ _ _ Shared01.fact991 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact259 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic15 _ _ _ Shared01.fact968 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact260 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic15 _ _ _ Shared01.fact970 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact261 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic19 _ _ _ Shared03.fact327 Shared03.fact1392 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact262 : ¬(CompactSpace (sp24)) :=
  propLogic22 _ _ _ Shared03.fact323 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact263 : LocallyCompactSpace (sp24) :=
  propLogic19 _ _ _ Shared03.fact326 Shared01.fact988 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact264 : PrespectralSpace (sp24) :=
  propLogic19 _ _ _ Shared03.fact324 Shared01.fact976 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact265 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic15 _ _ _ Shared01.fact972 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact266 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic22 _ _ _ Shared03.fact336 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact267 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic22 _ _ _ Shared03.fact334 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact268 : ¬(Finite (sp24)) :=
  propLogic22 _ _ _ Shared03.fact330 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact269 : Countable (sp24) :=
  propLogic19 _ _ _ Shared03.fact328 Shared01.fact981 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact270 : ¬(FirstCountableTopology (sp24)) :=
  propLogic15 _ _ _ Shared01.fact985 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact271 : ¬(SecondCountableTopology (sp24)) :=
  propLogic15 _ _ _ Shared01.fact992 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact272 : ¬(BaireSpace (sp24)) :=
  propLogic15 _ _ _ Shared01.fact969 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact273 : T0Space (sp24) :=
  propLogic19 _ _ _ Shared03.fact342 Shared03.fact1398 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact274 : ¬(T1Space (sp6)) :=
  propLogic15 _ _ _ Shared02.fact798 («conditional_rule.sum-t1» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp39)))
private theorem fact275 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic15 _ _ _ Shared02.fact795 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp39)))
private theorem fact276 : ¬(T2Space (sp6)) :=
  propLogic15 _ _ _ Shared02.fact801 («conditional_rule.sum-t2» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp39)))
private theorem fact277 : PrespectralSpace (sp6) :=
  propLogic19 _ _ _ Shared03.fact986 fact203 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp39)))
private theorem fact278 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic15 _ _ _ Shared02.fact804 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp39)))
private theorem fact279 : ¬(BaireSpace (sp6)) :=
  propLogic15 _ _ _ Shared02.fact786 («conditional_rule.sum-baire» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp39)))
private theorem fact280 : TopologyByExample.TDSpace (sp25) :=
  propLogic82 _ _ _ Shared03.fact624 Shared02.fact797 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp39)))
private theorem fact281 : ¬(T1Space (sp25)) :=
  propLogic90 _ _ _ Shared03.fact625 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp39)))
private theorem fact282 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic90 _ _ _ Shared03.fact618 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp39)))
private theorem fact283 : ¬(T2Space (sp25)) :=
  propLogic90 _ _ _ Shared03.fact626 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp39)))
private theorem fact284 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic81 _ _ _ Shared03.fact1121 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp39)))
private theorem fact285 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic81 _ _ _ Shared02.fact208 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp39)))
private theorem fact286 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic81 _ _ _ Shared02.fact189 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp39)))
private theorem fact287 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic81 _ _ _ Shared02.fact784 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp39)))
private theorem fact288 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic81 _ _ _ Shared02.fact178 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp39)))
private theorem fact289 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic81 _ _ _ Shared02.fact97 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp39)))
private theorem fact290 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic81 _ _ _ Shared02.fact102 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp39)))
private theorem fact291 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic82 _ _ _ Shared03.fact615 Shared03.fact1102 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp39)))
private theorem fact292 : CompactSpace (sp25) :=
  propLogic82 _ _ _ Shared03.fact611 Shared02.fact791 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp39)))
private theorem fact293 : LocallyCompactSpace (sp25) :=
  propLogic82 _ _ _ Shared03.fact614 Shared02.fact168 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp39)))
private theorem fact294 : PrespectralSpace (sp25) :=
  propLogic82 _ _ _ Shared03.fact612 fact203 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp39)))
private theorem fact295 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic90 _ _ _ Shared03.fact529 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp39)))
private theorem fact296 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic90 _ _ _ Shared03.fact620 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp39)))
private theorem fact297 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic90 _ _ _ Shared03.fact628 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp39)))
private theorem fact298 : ¬(Finite (sp25)) :=
  propLogic90 _ _ _ Shared03.fact616 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp39)))
private theorem fact299 : Countable (sp25) :=
  propLogic82 _ _ _ Shared03.fact555 Shared03.fact1113 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp39)))
private theorem fact300 : ¬(FirstCountableTopology (sp25)) :=
  propLogic81 _ _ _ Shared02.fact160 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp39)))
private theorem fact301 : ¬(SecondCountableTopology (sp25)) :=
  propLogic81 _ _ _ Shared02.fact183 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp39)))
private theorem fact302 : ¬(BaireSpace (sp25)) :=
  propLogic81 _ _ _ Shared02.fact786 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp39)))
private theorem fact303 : T0Space (sp25) :=
  propLogic82 _ _ _ Shared03.fact566 Shared03.fact1130 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp39)))
private theorem fact304 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic22 _ _ _ Shared03.fact672 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact305 : ¬(T1Space (sp21)) :=
  propLogic22 _ _ _ Shared03.fact1002 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact306 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic22 _ _ _ Shared03.fact993 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact307 : ¬(T2Space (sp21)) :=
  propLogic22 _ _ _ Shared03.fact1004 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact308 : TopologyByExample.DSpace (sp21) :=
  propLogic19 _ _ _ Shared03.fact684 Shared03.fact1394 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact309 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic15 _ _ _ Shared01.fact1007 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact310 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic15 _ _ _ Shared01.fact993 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact311 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic22 _ _ _ Shared03.fact673 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact312 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic15 _ _ _ Shared01.fact991 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact313 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic15 _ _ _ Shared01.fact968 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact314 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic15 _ _ _ Shared01.fact970 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact315 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic19 _ _ _ Shared03.fact702 Shared03.fact1392 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact316 : CompactSpace (sp41) :=
  propLogic30 _ _ _ Shared03.fact611 Shared03.fact7 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact317 : CompactSpace (sp21) :=
  propLogic19 _ _ _ Shared03.fact695 fact316 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact318 : LocallyCompactSpace (sp21) :=
  propLogic19 _ _ _ Shared03.fact683 Shared01.fact988 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact319 : PrespectralSpace (sp21) :=
  propLogic19 _ _ _ Shared03.fact698 Shared01.fact976 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact320 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic15 _ _ _ Shared01.fact972 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact321 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic15 _ _ _ Shared01.fact990 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact322 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic22 _ _ _ Shared03.fact1008 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact323 : ¬(Finite (sp21)) :=
  propLogic22 _ _ _ Shared03.fact990 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact324 : Countable (sp21) :=
  propLogic19 _ _ _ Shared03.fact713 Shared01.fact981 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact325 : ¬(FirstCountableTopology (sp21)) :=
  propLogic15 _ _ _ Shared01.fact985 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact326 : ¬(SecondCountableTopology (sp21)) :=
  propLogic15 _ _ _ Shared01.fact992 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact327 : ¬(BaireSpace (sp21)) :=
  propLogic15 _ _ _ Shared01.fact969 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact328 : T0Space (sp21) :=
  propLogic19 _ _ _ Shared03.fact671 Shared03.fact1398 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact329 : ¬(TopologyByExample.TDSpace (sp47)) :=
  propLogic90 _ _ _ Shared03.fact672 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact330 : ¬(T1Space (sp47)) :=
  propLogic90 _ _ _ Shared03.fact1002 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact331 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic90 _ _ _ Shared03.fact993 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact332 : ¬(T2Space (sp47)) :=
  propLogic90 _ _ _ Shared03.fact1004 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact333 : TopologyByExample.DSpace (sp47) :=
  propLogic82 _ _ _ Shared03.fact684 fact88 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact334 : TopologyByExample.WellFilteredSpace (sp47) :=
  propLogic82 _ _ _ Shared03.fact686 fact90 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact335 : TopologyByExample.SoberSpace (sp47) :=
  propLogic82 _ _ _ Shared03.fact685 fact92 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact336 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic90 _ _ _ Shared03.fact673 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact337 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic81 _ _ _ fact98 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact338 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic81 _ _ _ fact100 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact339 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic81 _ _ _ fact102 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact340 : ¬(TopologyByExample.CoreCompactSpace (sp47)) :=
  propLogic81 _ _ _ fact104 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact341 : ¬(CompactSpace (sp47)) :=
  propLogic81 _ _ _ fact106 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact342 : ¬(LocallyCompactSpace (sp47)) :=
  propLogic81 _ _ _ fact108 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact343 : ¬(PrespectralSpace (sp47)) :=
  propLogic81 _ _ _ fact110 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact344 : T2Space (sp65) :=
  propLogic18 _ _ _ Shared01.fact12 Shared03.fact78 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact345 : TopologyByExample.KCSpace (sp65) :=
  propLogic7 _ _ fact344 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (sp65)))
private theorem fact346 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic7 _ _ fact345 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp65)))
private theorem fact347 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic82 _ _ _ Shared01.fact285 fact346 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact348 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic81 _ _ _ fact113 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact349 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic90 _ _ _ Shared03.fact1008 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact350 : ¬(Finite (sp47)) :=
  propLogic90 _ _ _ Shared03.fact990 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact351 : Countable (sp47) :=
  propLogic82 _ _ _ Shared03.fact713 fact118 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact352 : ¬(FirstCountableTopology (sp47)) :=
  propLogic81 _ _ _ fact120 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact353 : ¬(SecondCountableTopology (sp47)) :=
  propLogic81 _ _ _ fact122 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact354 : ¬(BaireSpace (sp47)) :=
  propLogic81 _ _ _ fact124 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact355 : T0Space (sp47) :=
  propLogic82 _ _ _ Shared03.fact671 fact126 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact356 : TopologyByExample.TDSpace (sp56) :=
  propLogic20 _ _ Shared01.fact28 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.ArensSpace)))
private theorem fact357 : TopologyByExample.TDSpace (sp50) :=
  propLogic19 _ _ _ Shared01.fact1131 fact356 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp56)))
private theorem fact358 : ¬(T1Space (sp56)) :=
  have _h805 : Nonempty TopologyByExample.ArensSpace := condition94
  propLogic25 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.ArensSpace)))
private theorem fact359 : ¬(T1Space (sp50)) :=
  propLogic15 _ _ _ fact358 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp56)))
private theorem fact360 : ¬(TopologyByExample.KCSpace (sp56)) :=
  have _h810 : Nonempty TopologyByExample.ArensSpace := condition94
  propLogic25 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.ArensSpace)))
private theorem fact361 : ¬(TopologyByExample.KCSpace (sp50)) :=
  propLogic15 _ _ _ fact360 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp56)))
private theorem fact362 : ¬(T2Space (sp56)) :=
  have _h815 : Nonempty TopologyByExample.ArensSpace := condition94
  propLogic25 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.ArensSpace)))
private theorem fact363 : ¬(T2Space (sp50)) :=
  propLogic15 _ _ _ fact362 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp56)))
private theorem fact364 : TopologyByExample.DSpace (sp56) :=
  propLogic20 _ _ Shared01.fact24 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.ArensSpace)))
private theorem fact365 : TopologyByExample.DSpace (sp50) :=
  propLogic19 _ _ _ Shared01.fact1127 fact364 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp56)))
private theorem fact366 : TopologyByExample.WellFilteredSpace (sp56) :=
  propLogic20 _ _ Shared01.fact23 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.ArensSpace)))
private theorem fact367 : TopologyByExample.WellFilteredSpace (sp50) :=
  propLogic19 _ _ _ Shared01.fact1133 fact366 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp56)))
private theorem fact368 : TopologyByExample.SoberSpace (sp56) :=
  propLogic20 _ _ Shared01.fact21 («conditional_rule.open-extension-sober» (X := (TopologyByExample.ArensSpace)))
private theorem fact369 : TopologyByExample.SoberSpace (sp50) :=
  propLogic19 _ _ _ Shared03.fact479 fact368 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp56)))
private theorem fact370 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic17 _ _ Shared01.fact2 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.ArensSpace)))
private theorem fact371 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic15 _ _ _ fact370 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp56)))
private theorem fact372 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic17 _ _ Shared01.fact29 («conditional_rule.open-extension-scott» (X := (TopologyByExample.ArensSpace)))
private theorem fact373 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic15 _ _ _ fact372 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp56)))
private theorem fact374 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic17 _ _ Shared01.fact6 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.ArensSpace)))
private theorem fact375 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic15 _ _ _ fact374 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp56)))
private theorem fact376 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic17 _ _ Shared01.fact5 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.ArensSpace)))
private theorem fact377 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic15 _ _ _ fact376 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp56)))
private theorem fact378 : ¬(TopologyByExample.CoreCompactSpace (sp56)) :=
  propLogic17 _ _ Shared01.fact22 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.ArensSpace)))
private theorem fact379 : ¬(TopologyByExample.CoreCompactSpace (sp50)) :=
  propLogic15 _ _ _ fact378 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp56)))
private theorem fact380 : ¬(CompactSpace (sp50)) :=
  propLogic22 _ _ _ Shared03.fact487 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp56)))
private theorem fact381 : ¬(LocallyCompactSpace (sp56)) :=
  propLogic17 _ _ Shared01.fact19 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.ArensSpace)))
private theorem fact382 : ¬(LocallyCompactSpace (sp50)) :=
  propLogic15 _ _ _ fact381 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp56)))
private theorem fact383 : ¬(PrespectralSpace (sp56)) :=
  propLogic17 _ _ Shared01.fact20 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.ArensSpace)))
private theorem fact384 : ¬(PrespectralSpace (sp50)) :=
  propLogic15 _ _ _ fact383 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp56)))
private theorem fact385 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic20 _ _ Shared01.fact14 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.ArensSpace)))
private theorem fact386 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic19 _ _ _ Shared01.fact1116 fact385 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp56)))
private theorem fact387 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic17 _ _ Shared01.fact26 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.ArensSpace)))
private theorem fact388 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic15 _ _ _ fact387 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp56)))
private theorem fact389 : ¬(ZeroDimensionalSpace (sp56)) :=
  have _h870 : Nonempty TopologyByExample.ArensSpace := condition94
  propLogic25 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.ArensSpace)))
private theorem fact390 : ¬(ZeroDimensionalSpace (sp50)) :=
  propLogic15 _ _ _ fact389 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp56)))
private theorem fact391 : ¬(Finite (sp56)) :=
  propLogic17 _ _ Shared01.fact25 («conditional_rule.open-extension-finite» (X := (TopologyByExample.ArensSpace)))
private theorem fact392 : ¬(Finite (sp50)) :=
  propLogic15 _ _ _ fact391 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp56)))
private theorem fact393 : Countable (sp56) :=
  propLogic20 _ _ Shared01.fact3 («conditional_rule.open-extension-countable» (X := (TopologyByExample.ArensSpace)))
private theorem fact394 : Countable (sp50) :=
  propLogic19 _ _ _ Shared03.fact57 fact393 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp56)))
private theorem fact395 : ¬(FirstCountableTopology (sp56)) :=
  propLogic17 _ _ Shared01.fact1 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.ArensSpace)))
private theorem fact396 : ¬(FirstCountableTopology (sp50)) :=
  propLogic15 _ _ _ fact395 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp56)))
private theorem fact397 : ¬(SecondCountableTopology (sp56)) :=
  propLogic17 _ _ Shared01.fact4 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.ArensSpace)))
private theorem fact398 : ¬(SecondCountableTopology (sp50)) :=
  propLogic15 _ _ _ fact397 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp56)))
private theorem fact399 : ¬(BaireSpace (sp50)) :=
  propLogic22 _ _ _ Shared03.fact472 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp56)))
private theorem fact400 : T0Space (sp56) :=
  propLogic20 _ _ Shared01.fact10 («conditional_rule.open-extension-t0» (X := (TopologyByExample.ArensSpace)))
private theorem fact401 : T0Space (sp50) :=
  propLogic19 _ _ _ Shared03.fact492 fact400 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp56)))
private theorem fact402 : ¬(T1Space (sp7)) :=
  propLogic90 _ _ _ Shared03.fact1002 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp23)))
private theorem fact403 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic90 _ _ _ Shared03.fact993 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp23)))
private theorem fact404 : ¬(T2Space (sp7)) :=
  propLogic90 _ _ _ Shared03.fact1004 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp23)))
private theorem fact405 : PrespectralSpace (sp23) :=
  propLogic82 _ _ _ Shared03.fact324 fact203 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact406 : PrespectralSpace (sp7) :=
  propLogic82 _ _ _ Shared03.fact698 fact405 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp23)))
private theorem fact407 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic90 _ _ _ Shared03.fact1008 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp23)))
private theorem fact408 : ¬(BaireSpace (sp23)) :=
  propLogic81 _ _ _ Shared02.fact786 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact409 : ¬(BaireSpace (sp7)) :=
  propLogic81 _ _ _ fact408 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp23)))
private theorem fact410 : TopologyByExample.TDSpace (sp23) :=
  propLogic82 _ _ _ Shared03.fact345 Shared02.fact797 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact411 : ¬(T1Space (sp23)) :=
  propLogic90 _ _ _ Shared03.fact347 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact412 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic90 _ _ _ Shared03.fact335 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact413 : ¬(T2Space (sp23)) :=
  propLogic90 _ _ _ Shared03.fact348 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact414 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic81 _ _ _ Shared02.fact784 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact415 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic90 _ _ _ Shared03.fact334 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact416 : ¬(Finite (sp23)) :=
  propLogic90 _ _ _ Shared03.fact330 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact417 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic81 _ _ _ Shared03.fact1182 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact418 : ¬(T1Space (sp19)) :=
  propLogic90 _ _ _ Shared03.fact347 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact419 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic90 _ _ _ Shared03.fact335 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact420 : ¬(T2Space (sp19)) :=
  propLogic90 _ _ _ Shared03.fact348 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact421 : TopologyByExample.DSpace (sp19) :=
  propLogic82 _ _ _ Shared03.fact329 fact224 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact422 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic81 _ _ _ fact226 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact423 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic81 _ _ _ fact228 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact424 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic81 _ _ _ Shared03.fact1141 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact425 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic81 _ _ _ fact231 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact426 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic81 _ _ _ Shared03.fact1143 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact427 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic81 _ _ _ Shared03.fact1145 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact428 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic82 _ _ _ Shared03.fact327 Shared03.fact1157 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact429 : ¬(CompactSpace (sp19)) :=
  propLogic90 _ _ _ Shared03.fact323 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact430 : LocallyCompactSpace (sp19) :=
  propLogic82 _ _ _ Shared03.fact326 Shared03.fact1171 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact431 : PrespectralSpace (sp19) :=
  propLogic82 _ _ _ Shared03.fact324 Shared00.fact550 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact432 : TopologyByExample.CoherentSpace (sp19) :=
  propLogic82 _ _ _ Shared03.fact320 Shared03.fact1149 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact433 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic90 _ _ _ Shared03.fact336 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact434 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic90 _ _ _ Shared03.fact334 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact435 : ¬(Finite (sp19)) :=
  propLogic90 _ _ _ Shared03.fact330 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact436 : Countable (sp19) :=
  propLogic82 _ _ _ Shared03.fact328 Shared03.fact1162 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact437 : ¬(FirstCountableTopology (sp19)) :=
  propLogic81 _ _ _ Shared03.fact1169 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact438 : ¬(SecondCountableTopology (sp19)) :=
  propLogic81 _ _ _ Shared03.fact1177 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact439 : ¬(BaireSpace (sp19)) :=
  propLogic81 _ _ _ Shared00.fact549 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact440 : T0Space (sp19) :=
  propLogic82 _ _ _ Shared03.fact342 Shared03.fact1184 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact441 : TopologyByExample.TDSpace (sp40) :=
  propLogic19 _ _ _ Shared03.fact345 Shared03.fact21 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact442 : ¬(T1Space (sp40)) :=
  propLogic22 _ _ _ Shared03.fact347 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact443 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic15 _ _ _ Shared03.fact16 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact444 : ¬(T2Space (sp40)) :=
  propLogic15 _ _ _ Shared03.fact23 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact445 : TopologyByExample.DSpace (sp40) :=
  propLogic19 _ _ _ Shared03.fact329 Shared03.fact13 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact446 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic15 _ _ _ Shared03.fact15 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact447 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic15 _ _ _ Shared03.fact20 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact448 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic15 _ _ _ Shared03.fact1 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact449 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic15 _ _ _ Shared03.fact18 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact450 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic15 _ _ _ Shared03.fact3 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact451 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic15 _ _ _ Shared03.fact2 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact452 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic19 _ _ _ Shared03.fact327 Shared03.fact10 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact453 : ¬(CompactSpace (sp40)) :=
  propLogic22 _ _ _ Shared03.fact323 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact454 : LocallyCompactSpace (sp40) :=
  propLogic19 _ _ _ Shared03.fact326 Shared03.fact9 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact455 : PrespectralSpace (sp40) :=
  propLogic19 _ _ _ Shared03.fact324 Shared03.fact8 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact456 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic19 _ _ _ Shared03.fact320 Shared03.fact6 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact457 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic22 _ _ _ Shared03.fact336 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact458 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic15 _ _ _ Shared03.fact25 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact459 : ¬(Finite (sp40)) :=
  propLogic15 _ _ _ Shared03.fact14 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact460 : Countable (sp40) :=
  propLogic19 _ _ _ Shared03.fact328 Shared03.fact11 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact461 : ¬(FirstCountableTopology (sp40)) :=
  propLogic15 _ _ _ Shared03.fact0 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact462 : ¬(SecondCountableTopology (sp40)) :=
  propLogic15 _ _ _ Shared03.fact19 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact463 : ¬(BaireSpace (sp40)) :=
  propLogic15 _ _ _ Shared03.fact4 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact464 : T0Space (sp40) :=
  propLogic19 _ _ _ Shared03.fact342 Shared03.fact22 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact465 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic17 _ _ fact417 («conditional_rule.open-extension-t-d» (X := (sp19)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition466 : Nonempty TopologyByExample.KhalimskyLine := by
  have h1025 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  exact h1025
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition467 : Nonempty (sp19) := by
  have h1026 : Nonempty TopologyByExample.KhalimskyLine := condition466
  let : Nonempty TopologyByExample.KhalimskyLine := h1026
  have h1024 : Nonempty (sp19) := inferInstance
  exact h1024
private theorem fact468 : ¬(T1Space (sp11)) :=
  have _h1027 : Nonempty (sp19) := condition467
  propLogic25 _ («conditional_rule.open-extension-not-t1» (X := (sp19)))
private theorem fact469 : ¬(TopologyByExample.KCSpace (sp11)) :=
  have _h1030 : Nonempty (sp19) := condition467
  propLogic25 _ («conditional_rule.open-extension-not-kc-space» (X := (sp19)))
private theorem fact470 : ¬(T2Space (sp11)) :=
  have _h1033 : Nonempty (sp19) := condition467
  propLogic25 _ («conditional_rule.open-extension-not-t2» (X := (sp19)))
private theorem fact471 : TopologyByExample.DSpace (sp11) :=
  propLogic20 _ _ fact421 («conditional_rule.open-extension-d-space» (X := (sp19)))
private theorem fact472 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic17 _ _ fact422 («conditional_rule.open-extension-well-filtered» (X := (sp19)))
private theorem fact473 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic17 _ _ fact423 («conditional_rule.open-extension-sober» (X := (sp19)))
private theorem fact474 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic17 _ _ fact424 («conditional_rule.open-extension-alexandrov» (X := (sp19)))
private theorem fact475 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic17 _ _ fact425 («conditional_rule.open-extension-scott» (X := (sp19)))
private theorem fact476 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic17 _ _ fact426 («conditional_rule.open-extension-b-space» (X := (sp19)))
private theorem fact477 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic17 _ _ fact427 («conditional_rule.open-extension-c-space» (X := (sp19)))
private theorem fact478 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic20 _ _ fact428 («conditional_rule.open-extension-core-compact» (X := (sp19)))
private theorem fact479 : CompactSpace (sp11) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp19)))
private theorem fact480 : LocallyCompactSpace (sp11) :=
  propLogic20 _ _ fact430 («conditional_rule.open-extension-locally-compact» (X := (sp19)))
private theorem fact481 : PrespectralSpace (sp11) :=
  propLogic20 _ _ fact431 («conditional_rule.open-extension-compact-open-basis» (X := (sp19)))
private theorem fact482 : TopologyByExample.CoherentSpace (sp11) :=
  propLogic20 _ _ fact432 («conditional_rule.open-extension-coherent» (X := (sp19)))
private theorem fact483 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic17 _ _ fact433 («conditional_rule.open-extension-noetherian» (X := (sp19)))
private theorem fact484 : ¬(ZeroDimensionalSpace (sp11)) :=
  have _h1062 : Nonempty (sp19) := condition467
  propLogic25 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp19)))
private theorem fact485 : ¬(Finite (sp11)) :=
  propLogic17 _ _ fact435 («conditional_rule.open-extension-finite» (X := (sp19)))
private theorem fact486 : Countable (sp11) :=
  propLogic20 _ _ fact436 («conditional_rule.open-extension-countable» (X := (sp19)))
private theorem fact487 : ¬(FirstCountableTopology (sp11)) :=
  propLogic17 _ _ fact437 («conditional_rule.open-extension-first-countable» (X := (sp19)))
private theorem fact488 : ¬(SecondCountableTopology (sp11)) :=
  propLogic17 _ _ fact438 («conditional_rule.open-extension-second-countable» (X := (sp19)))
private theorem fact489 : ¬(BaireSpace (sp11)) :=
  propLogic17 _ _ fact439 («conditional_rule.open-extension-baire» (X := (sp19)))
private theorem fact490 : T0Space (sp11) :=
  propLogic20 _ _ fact440 («conditional_rule.open-extension-t0» (X := (sp19)))
private theorem fact491 : TopologyByExample.TDSpace (sp30) :=
  propLogic20 _ _ fact441 («conditional_rule.open-extension-t-d» (X := (sp40)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition492 : Nonempty (sp40) := by
  have h1080 : Nonempty TopologyByExample.KhalimskyLine := condition466
  let : Nonempty TopologyByExample.KhalimskyLine := h1080
  have h1079 : Nonempty (sp40) := inferInstance
  exact h1079
private theorem fact493 : ¬(T1Space (sp30)) :=
  have _h1081 : Nonempty (sp40) := condition492
  propLogic25 _ («conditional_rule.open-extension-not-t1» (X := (sp40)))
private theorem fact494 : ¬(TopologyByExample.KCSpace (sp30)) :=
  have _h1084 : Nonempty (sp40) := condition492
  propLogic25 _ («conditional_rule.open-extension-not-kc-space» (X := (sp40)))
private theorem fact495 : ¬(T2Space (sp30)) :=
  have _h1087 : Nonempty (sp40) := condition492
  propLogic25 _ («conditional_rule.open-extension-not-t2» (X := (sp40)))
private theorem fact496 : TopologyByExample.DSpace (sp30) :=
  propLogic20 _ _ fact445 («conditional_rule.open-extension-d-space» (X := (sp40)))
private theorem fact497 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic17 _ _ fact446 («conditional_rule.open-extension-well-filtered» (X := (sp40)))
private theorem fact498 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic17 _ _ fact447 («conditional_rule.open-extension-sober» (X := (sp40)))
private theorem fact499 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic17 _ _ fact448 («conditional_rule.open-extension-alexandrov» (X := (sp40)))
private theorem fact500 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic17 _ _ fact449 («conditional_rule.open-extension-scott» (X := (sp40)))
private theorem fact501 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic17 _ _ fact450 («conditional_rule.open-extension-b-space» (X := (sp40)))
private theorem fact502 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic17 _ _ fact451 («conditional_rule.open-extension-c-space» (X := (sp40)))
private theorem fact503 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic20 _ _ fact452 («conditional_rule.open-extension-core-compact» (X := (sp40)))
private theorem fact504 : CompactSpace (sp30) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp40)))
private theorem fact505 : LocallyCompactSpace (sp30) :=
  propLogic20 _ _ fact454 («conditional_rule.open-extension-locally-compact» (X := (sp40)))
private theorem fact506 : PrespectralSpace (sp30) :=
  propLogic20 _ _ fact455 («conditional_rule.open-extension-compact-open-basis» (X := (sp40)))
private theorem fact507 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic20 _ _ fact456 («conditional_rule.open-extension-coherent» (X := (sp40)))
private theorem fact508 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic17 _ _ fact457 («conditional_rule.open-extension-noetherian» (X := (sp40)))
private theorem fact509 : ¬(ZeroDimensionalSpace (sp30)) :=
  have _h1116 : Nonempty (sp40) := condition492
  propLogic25 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp40)))
private theorem fact510 : ¬(Finite (sp30)) :=
  propLogic17 _ _ fact459 («conditional_rule.open-extension-finite» (X := (sp40)))
private theorem fact511 : Countable (sp30) :=
  propLogic20 _ _ fact460 («conditional_rule.open-extension-countable» (X := (sp40)))
private theorem fact512 : ¬(FirstCountableTopology (sp30)) :=
  propLogic17 _ _ fact461 («conditional_rule.open-extension-first-countable» (X := (sp40)))
private theorem fact513 : ¬(SecondCountableTopology (sp30)) :=
  propLogic17 _ _ fact462 («conditional_rule.open-extension-second-countable» (X := (sp40)))
private theorem fact514 : ¬(BaireSpace (sp30)) :=
  propLogic17 _ _ fact463 («conditional_rule.open-extension-baire» (X := (sp40)))
private theorem fact515 : T0Space (sp30) :=
  propLogic20 _ _ fact464 («conditional_rule.open-extension-t0» (X := (sp40)))
private theorem fact516 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic90 _ _ _ Shared03.fact672 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact517 : ¬(T1Space (sp20)) :=
  propLogic90 _ _ _ Shared03.fact1002 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact518 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic90 _ _ _ Shared03.fact993 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact519 : ¬(T2Space (sp20)) :=
  propLogic90 _ _ _ Shared03.fact1004 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact520 : ¬(TopologyByExample.DSpace (sp20)) :=
  propLogic81 _ _ _ Shared03.fact1121 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact521 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic81 _ _ _ Shared02.fact208 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact522 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic81 _ _ _ Shared02.fact189 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact523 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic90 _ _ _ Shared03.fact673 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact524 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic81 _ _ _ Shared02.fact178 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact525 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic81 _ _ _ Shared02.fact97 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact526 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic81 _ _ _ Shared02.fact102 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact527 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic82 _ _ _ Shared03.fact702 Shared03.fact1102 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact528 : CompactSpace (sp20) :=
  propLogic82 _ _ _ Shared03.fact695 Shared02.fact791 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact529 : LocallyCompactSpace (sp20) :=
  propLogic82 _ _ _ Shared03.fact683 Shared02.fact168 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact530 : PrespectralSpace (sp20) :=
  propLogic82 _ _ _ Shared03.fact698 fact203 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact531 : TopologyByExample.CoherentSpace (sp20) :=
  propLogic82 _ _ _ Shared01.fact285 Shared02.fact789 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact532 : TopologicalSpace.NoetherianSpace (sp20) :=
  propLogic82 _ _ _ Shared03.fact691 Shared02.fact788 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact533 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic90 _ _ _ Shared03.fact1008 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact534 : ¬(Finite (sp20)) :=
  propLogic90 _ _ _ Shared03.fact990 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact535 : Countable (sp20) :=
  propLogic82 _ _ _ Shared03.fact713 Shared03.fact1113 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact536 : ¬(FirstCountableTopology (sp20)) :=
  propLogic81 _ _ _ Shared02.fact160 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact537 : ¬(SecondCountableTopology (sp20)) :=
  propLogic81 _ _ _ Shared02.fact183 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact538 : ¬(BaireSpace (sp20)) :=
  propLogic81 _ _ _ Shared02.fact786 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact539 : T0Space (sp20) :=
  propLogic82 _ _ _ Shared03.fact671 Shared03.fact1130 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact540 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact541 : TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic20 _ _ Shared03.fact5 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact542 : TopologyByExample.TDSpace (sp65) :=
  propLogic18 _ _ _ Shared01.fact28 Shared01.fact1131 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact543 : T1Space (sp65) :=
  propLogic18 _ _ _ Shared01.fact27 Shared03.fact477 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact544 : ZeroDimensionalSpace (sp65) :=
  propLogic18 _ _ _ Shared01.fact9 Shared01.fact1134 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact545 : ¬(TopologyByExample.TDSpace (sp42)) :=
  propLogic15 _ _ _ Shared01.fact1476 («conditional_rule.sum-t-d» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact546 : ¬(T1Space (sp42)) :=
  propLogic15 _ _ _ Shared00.fact718 («conditional_rule.sum-t1» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact547 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic15 _ _ _ Shared00.fact710 («conditional_rule.sum-kc-space» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact548 : ¬(T2Space (sp42)) :=
  propLogic15 _ _ _ Shared00.fact720 («conditional_rule.sum-t2» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact549 : TopologyByExample.DSpace ((ℕ) × (ℕ → Bool)) :=
  propLogic18 _ _ _ Shared00.fact245 Shared01.fact60 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (ℕ)) (Y := (ℕ → Bool)))
private theorem fact550 : TopologyByExample.DSpace (sp42) :=
  propLogic19 _ _ _ fact549 Shared01.fact1452 («conditional_rule.sum-d-space» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact551 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic15 _ _ _ Shared01.fact1482 («conditional_rule.sum-well-filtered» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact552 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic15 _ _ _ Shared01.fact1474 («conditional_rule.sum-sober» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact553 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic15 _ _ _ Shared00.fact686 («conditional_rule.sum-alexandrov» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact554 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic15 _ _ _ Shared00.fact713 («conditional_rule.sum-scott» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact555 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic15 _ _ _ Shared00.fact689 («conditional_rule.sum-b-space» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact556 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic15 _ _ _ Shared00.fact691 («conditional_rule.sum-c-space» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact557 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic19 _ _ _ Shared03.fact927 Shared01.fact1444 («conditional_rule.sum-core-compact» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact558 : ¬(CompactSpace (sp42)) :=
  propLogic22 _ _ _ Shared03.fact914 («conditional_rule.sum-compact» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact559 : LocallyCompactSpace (sp42) :=
  propLogic19 _ _ _ Shared03.fact937 Shared01.fact1463 («conditional_rule.sum-locally-compact» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact560 : PrespectralSpace (sp42) :=
  propLogic19 _ _ _ Shared03.fact923 Shared00.fact698 («conditional_rule.sum-compact-open-basis» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact561 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic19 _ _ _ Shared03.fact911 Shared01.fact1434 («conditional_rule.sum-coherent» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact562 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic22 _ _ _ Shared03.fact943 («conditional_rule.sum-noetherian» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact563 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic15 _ _ _ Shared00.fact724 («conditional_rule.sum-zero-dimensional» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact564 : ¬(Finite (sp42)) :=
  propLogic15 _ _ _ Shared00.fact707 («conditional_rule.sum-finite» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact565 : ¬(Countable (sp42)) :=
  propLogic22 _ _ _ Shared03.fact929 («conditional_rule.sum-countable» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact566 : FirstCountableTopology (sp42) :=
  propLogic19 _ _ _ Shared03.fact936 Shared01.fact1460 («conditional_rule.sum-first-countable» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact567 : SecondCountableTopology (sp42) :=
  propLogic19 _ _ _ Shared03.fact946 Shared01.fact1472 («conditional_rule.sum-second-countable» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact568 : ¬(BaireSpace (sp42)) :=
  propLogic15 _ _ _ Shared00.fact690 («conditional_rule.sum-baire» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact569 : T0Space (sp42) :=
  propLogic19 _ _ _ Shared03.fact952 Shared01.fact1480 («conditional_rule.sum-t0» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact570 : TopologyByExample.TDSpace (sp61) :=
  propLogic20 _ _ Shared03.fact951 («conditional_rule.closed-extension-t-d» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact571 : TopologyByExample.TDSpace (sp45) :=
  propLogic80 _ _ _ Shared03.fact788 fact570 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition572 : Nonempty ℕ := by
  have h1246 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1246
  have h1245 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1246
    exact (inferInstance))
  exact h1245
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition573 : Nonempty (ℕ → Bool) := by
  have h1248 : Nonempty (ℕ → Bool) := inferInstance
  exact h1248
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition574 : Nonempty ((ℕ) × (ℕ → Bool)) := by
  have h1247 : Nonempty ℕ := condition572
  let : Nonempty ℕ := h1247
  have h1249 : Nonempty (ℕ → Bool) := condition573
  let : Nonempty (ℕ → Bool) := h1249
  have h1244 : Nonempty ((ℕ) × (ℕ → Bool)) := inferInstance
  exact h1244
private theorem fact575 : ¬(T1Space (sp61)) :=
  have _h1250 : Nonempty ((ℕ) × (ℕ → Bool)) := condition574
  propLogic25 _ («conditional_rule.closed-extension-not-t1» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact576 : ¬(T1Space (sp45)) :=
  propLogic28 _ _ _ fact575 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact577 : ¬(TopologyByExample.KCSpace (sp61)) :=
  have _h1255 : Nonempty ((ℕ) × (ℕ → Bool)) := condition574
  propLogic25 _ («conditional_rule.closed-extension-not-kc-space» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact578 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic28 _ _ _ fact577 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact579 : ¬(T2Space (sp61)) :=
  have _h1260 : Nonempty ((ℕ) × (ℕ → Bool)) := condition574
  propLogic25 _ («conditional_rule.closed-extension-not-t2» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact580 : ¬(T2Space (sp45)) :=
  propLogic28 _ _ _ fact579 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact581 : TopologyByExample.DSpace (sp61) :=
  propLogic20 _ _ fact549 («conditional_rule.closed-extension-d-space» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact582 : TopologyByExample.DSpace (sp45) :=
  propLogic80 _ _ _ Shared03.fact768 fact581 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact583 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic14 _ _ _ Shared03.fact785 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact584 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic14 _ _ _ Shared03.fact786 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact585 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic16 _ _ Shared03.fact884 («conditional_rule.closed-extension-alexandrov-reflection» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact586 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic28 _ _ _ fact585 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact587 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic26 _ _ _ Shared03.fact945 («conditional_rule.closed-extension-scott» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact588 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic28 _ _ _ fact587 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact589 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic17 _ _ Shared03.fact892 («conditional_rule.closed-extension-b-space» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact590 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic28 _ _ _ fact589 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact591 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic17 _ _ Shared03.fact905 («conditional_rule.closed-extension-c-space» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact592 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic28 _ _ _ fact591 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact593 : TopologyByExample.CoreCompactSpace (sp61) :=
  propLogic20 _ _ Shared03.fact927 («conditional_rule.closed-extension-core-compact» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact594 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic80 _ _ _ Shared03.fact764 fact593 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact595 : ¬(CompactSpace (sp61)) :=
  propLogic17 _ _ Shared03.fact914 («conditional_rule.closed-extension-compact» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact596 : ¬(CompactSpace (sp45)) :=
  propLogic28 _ _ _ fact595 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact597 : LocallyCompactSpace (sp61) :=
  propLogic20 _ _ Shared03.fact937 («conditional_rule.closed-extension-locally-compact» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact598 : LocallyCompactSpace (sp45) :=
  propLogic80 _ _ _ Shared03.fact763 fact597 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact599 : PrespectralSpace (sp61) :=
  propLogic20 _ _ Shared03.fact923 («conditional_rule.closed-extension-compact-open-basis» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact600 : PrespectralSpace (sp45) :=
  propLogic80 _ _ _ Shared03.fact761 fact599 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact601 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic20 _ _ Shared03.fact911 («conditional_rule.closed-extension-coherent» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact602 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic80 _ _ _ Shared02.fact565 fact601 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact603 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic17 _ _ Shared03.fact943 («conditional_rule.closed-extension-noetherian» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact604 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic28 _ _ _ fact603 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact605 : ¬(ZeroDimensionalSpace (sp61)) :=
  have _h1313 : Nonempty ((ℕ) × (ℕ → Bool)) := condition574
  propLogic25 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact606 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic28 _ _ _ fact605 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact607 : ¬(Finite ((ℕ) × (ℕ → Bool))) :=
  have _h1319 : Nonempty ℕ := condition572
  have _h1320 : Nonempty (ℕ → Bool) := condition573
  propLogic28 _ _ _ Shared01.fact61 («conditional_rule.product-finite» (X := (ℕ)) (Y := (ℕ → Bool)))
private theorem fact608 : ¬(Finite (sp61)) :=
  propLogic17 _ _ fact607 («conditional_rule.closed-extension-finite» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact609 : ¬(Finite (sp45)) :=
  propLogic28 _ _ _ fact608 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact610 : ¬(Countable (sp61)) :=
  propLogic17 _ _ Shared03.fact929 («conditional_rule.closed-extension-countable» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact611 : ¬(Countable (sp45)) :=
  propLogic28 _ _ _ fact610 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact612 : FirstCountableTopology (sp61) :=
  propLogic20 _ _ Shared03.fact936 («conditional_rule.closed-extension-first-countable» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact613 : FirstCountableTopology (sp45) :=
  propLogic80 _ _ _ Shared03.fact773 fact612 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact614 : SecondCountableTopology (sp61) :=
  propLogic20 _ _ Shared03.fact946 («conditional_rule.closed-extension-second-countable» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact615 : SecondCountableTopology (sp45) :=
  propLogic80 _ _ _ Shared03.fact772 fact614 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact616 : ¬(BaireSpace (sp45)) :=
  propLogic14 _ _ _ Shared03.fact753 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact617 : T0Space (sp61) :=
  propLogic20 _ _ Shared03.fact952 («conditional_rule.closed-extension-t0» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact618 : T0Space (sp45) :=
  propLogic80 _ _ _ Shared03.fact790 fact617 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact619 : TopologyByExample.TDSpace (sp63) :=
  propLogic19 _ _ _ Shared03.fact788 Shared03.fact951 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact620 : T1Space ((ℕ) × (ℕ → Bool)) :=
  propLogic18 _ _ _ Shared00.fact244 Shared03.fact888 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ)) (Y := (ℕ → Bool)))
private theorem fact621 : T1Space (sp63) :=
  propLogic19 _ _ _ Shared03.fact750 fact620 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact622 : ¬(TopologyByExample.KCSpace (sp63)) :=
  propLogic22 _ _ _ Shared03.fact818 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact623 : ¬(T2Space (sp63)) :=
  propLogic22 _ _ _ Shared03.fact829 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact624 : TopologyByExample.DSpace (sp63) :=
  propLogic19 _ _ _ Shared03.fact768 fact549 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact625 : ¬(TopologyByExample.WellFilteredSpace (sp63)) :=
  propLogic22 _ _ _ Shared03.fact785 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact626 : ¬(TopologyByExample.SoberSpace (sp63)) :=
  propLogic22 _ _ _ Shared03.fact786 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact627 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic22 _ _ _ Shared03.fact800 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact628 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic22 _ _ _ Shared03.fact822 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact629 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic22 _ _ _ Shared03.fact804 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact630 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic22 _ _ _ Shared03.fact803 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact631 : TopologyByExample.CoreCompactSpace (sp63) :=
  propLogic19 _ _ _ Shared03.fact764 Shared03.fact927 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact632 : ¬(CompactSpace (sp63)) :=
  propLogic15 _ _ _ Shared03.fact914 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact633 : LocallyCompactSpace (sp63) :=
  propLogic19 _ _ _ Shared03.fact763 Shared03.fact937 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact634 : PrespectralSpace (sp63) :=
  propLogic19 _ _ _ Shared03.fact761 Shared03.fact923 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact635 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic19 _ _ _ Shared02.fact565 Shared03.fact911 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact636 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic15 _ _ _ Shared03.fact943 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact637 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic22 _ _ _ Shared03.fact833 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact638 : ¬(Finite (sp63)) :=
  propLogic22 _ _ _ Shared03.fact815 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact639 : ¬(Countable (sp63)) :=
  propLogic15 _ _ _ Shared03.fact929 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact640 : FirstCountableTopology (sp63) :=
  propLogic19 _ _ _ Shared03.fact773 Shared03.fact936 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact641 : SecondCountableTopology (sp63) :=
  propLogic19 _ _ _ Shared03.fact772 Shared03.fact946 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact642 : ¬(BaireSpace (sp63)) :=
  propLogic22 _ _ _ Shared03.fact753 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact643 : T0Space (sp63) :=
  propLogic19 _ _ _ Shared03.fact790 Shared03.fact952 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact644 : ¬(TopologyByExample.TDSpace (sp49)) :=
  propLogic81 _ _ _ Shared01.fact1476 («conditional_rule.sum-t-d» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact645 : ¬(T1Space (sp49)) :=
  propLogic81 _ _ _ Shared00.fact718 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact646 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic81 _ _ _ Shared00.fact710 («conditional_rule.sum-kc-space» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact647 : ¬(T2Space (sp49)) :=
  propLogic81 _ _ _ Shared00.fact720 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact648 : TopologyByExample.DSpace (sp49) :=
  propLogic82 _ _ _ Shared01.fact60 Shared01.fact1452 («conditional_rule.sum-d-space» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact649 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic81 _ _ _ Shared01.fact1482 («conditional_rule.sum-well-filtered» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact650 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic81 _ _ _ Shared01.fact1474 («conditional_rule.sum-sober» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact651 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic90 _ _ _ Shared03.fact881 («conditional_rule.sum-alexandrov» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact652 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic90 _ _ _ Shared03.fact944 («conditional_rule.sum-scott» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact653 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic90 _ _ _ Shared03.fact891 («conditional_rule.sum-b-space» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact654 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic90 _ _ _ Shared03.fact890 («conditional_rule.sum-c-space» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact655 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic82 _ _ _ Shared03.fact926 Shared01.fact1444 («conditional_rule.sum-core-compact» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact656 : CompactSpace (sp49) :=
  propLogic82 _ _ _ Shared01.fact51 Shared00.fact696 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact657 : LocallyCompactSpace (sp49) :=
  propLogic82 _ _ _ Shared03.fact900 Shared01.fact1463 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact658 : PrespectralSpace (sp49) :=
  propLogic82 _ _ _ Shared03.fact922 Shared00.fact698 («conditional_rule.sum-compact-open-basis» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact659 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic82 _ _ _ Shared01.fact48 Shared01.fact1434 («conditional_rule.sum-coherent» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact660 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic90 _ _ _ Shared03.fact942 («conditional_rule.sum-noetherian» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact661 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic81 _ _ _ Shared00.fact724 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact662 : ¬(Finite (sp49)) :=
  propLogic90 _ _ _ Shared01.fact61 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact663 : ¬(Countable (sp49)) :=
  propLogic90 _ _ _ Shared03.fact928 («conditional_rule.sum-countable» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact664 : FirstCountableTopology (sp49) :=
  propLogic82 _ _ _ Shared03.fact935 Shared01.fact1460 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact665 : SecondCountableTopology (sp49) :=
  propLogic82 _ _ _ Shared03.fact941 Shared01.fact1472 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact666 : ¬(BaireSpace (sp49)) :=
  propLogic81 _ _ _ Shared00.fact690 («conditional_rule.sum-baire» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact667 : T0Space (sp49) :=
  propLogic82 _ _ _ Shared03.fact940 Shared01.fact1480 («conditional_rule.sum-t0» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact668 : TopologyByExample.TDSpace (sp66) :=
  propLogic19 _ _ _ Shared03.fact889 Shared03.fact788 («conditional_rule.sum-t-d» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact669 : TopologyByExample.TDSpace (sp54) :=
  propLogic20 _ _ fact668 («conditional_rule.open-extension-t-d» (X := (sp66)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition670 : Nonempty (sp66) := by
  have h1446 : Nonempty (ℕ → Bool) := condition573
  let : Nonempty (ℕ → Bool) := h1446
  have h1445 : Nonempty (sp66) := inferInstance
  exact h1445
private theorem fact671 : ¬(T1Space (sp54)) :=
  have _h1447 : Nonempty (sp66) := condition670
  propLogic25 _ («conditional_rule.open-extension-not-t1» (X := (sp66)))
private theorem fact672 : ¬(TopologyByExample.KCSpace (sp54)) :=
  have _h1450 : Nonempty (sp66) := condition670
  propLogic25 _ («conditional_rule.open-extension-not-kc-space» (X := (sp66)))
private theorem fact673 : ¬(T2Space (sp54)) :=
  have _h1453 : Nonempty (sp66) := condition670
  propLogic25 _ («conditional_rule.open-extension-not-t2» (X := (sp66)))
private theorem fact674 : TopologyByExample.DSpace (sp66) :=
  propLogic19 _ _ _ Shared01.fact60 Shared03.fact768 («conditional_rule.sum-d-space» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact675 : TopologyByExample.DSpace (sp54) :=
  propLogic20 _ _ fact674 («conditional_rule.open-extension-d-space» (X := (sp66)))
private theorem fact676 : ¬(TopologyByExample.WellFilteredSpace (sp66)) :=
  propLogic15 _ _ _ Shared03.fact785 («conditional_rule.sum-well-filtered» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact677 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic17 _ _ fact676 («conditional_rule.open-extension-well-filtered» (X := (sp66)))
private theorem fact678 : ¬(TopologyByExample.SoberSpace (sp66)) :=
  propLogic15 _ _ _ Shared03.fact786 («conditional_rule.sum-sober» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact679 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic17 _ _ fact678 («conditional_rule.open-extension-sober» (X := (sp66)))
private theorem fact680 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic22 _ _ _ Shared03.fact881 («conditional_rule.sum-alexandrov» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact681 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic17 _ _ fact680 («conditional_rule.open-extension-alexandrov» (X := (sp66)))
private theorem fact682 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic22 _ _ _ Shared03.fact944 («conditional_rule.sum-scott» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact683 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic17 _ _ fact682 («conditional_rule.open-extension-scott» (X := (sp66)))
private theorem fact684 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic22 _ _ _ Shared03.fact891 («conditional_rule.sum-b-space» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact685 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic17 _ _ fact684 («conditional_rule.open-extension-b-space» (X := (sp66)))
private theorem fact686 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic22 _ _ _ Shared03.fact890 («conditional_rule.sum-c-space» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact687 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic17 _ _ fact686 («conditional_rule.open-extension-c-space» (X := (sp66)))
private theorem fact688 : TopologyByExample.CoreCompactSpace (sp66) :=
  propLogic19 _ _ _ Shared03.fact926 Shared03.fact764 («conditional_rule.sum-core-compact» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact689 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic20 _ _ fact688 («conditional_rule.open-extension-core-compact» (X := (sp66)))
private theorem fact690 : CompactSpace (sp54) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp66)))
private theorem fact691 : LocallyCompactSpace (sp66) :=
  propLogic19 _ _ _ Shared03.fact900 Shared03.fact763 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact692 : LocallyCompactSpace (sp54) :=
  propLogic20 _ _ fact691 («conditional_rule.open-extension-locally-compact» (X := (sp66)))
private theorem fact693 : PrespectralSpace (sp66) :=
  propLogic19 _ _ _ Shared03.fact922 Shared03.fact761 («conditional_rule.sum-compact-open-basis» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact694 : PrespectralSpace (sp54) :=
  propLogic20 _ _ fact693 («conditional_rule.open-extension-compact-open-basis» (X := (sp66)))
private theorem fact695 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic19 _ _ _ Shared01.fact48 Shared02.fact565 («conditional_rule.sum-coherent» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact696 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic20 _ _ fact695 («conditional_rule.open-extension-coherent» (X := (sp66)))
private theorem fact697 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic22 _ _ _ Shared03.fact942 («conditional_rule.sum-noetherian» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact698 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic17 _ _ fact697 («conditional_rule.open-extension-noetherian» (X := (sp66)))
private theorem fact699 : ¬(ZeroDimensionalSpace (sp54)) :=
  have _h1506 : Nonempty (sp66) := condition670
  propLogic25 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact700 : ¬(Finite (sp66)) :=
  propLogic22 _ _ _ Shared01.fact61 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact701 : ¬(Finite (sp54)) :=
  propLogic17 _ _ fact700 («conditional_rule.open-extension-finite» (X := (sp66)))
private theorem fact702 : ¬(Countable (sp66)) :=
  propLogic22 _ _ _ Shared03.fact928 («conditional_rule.sum-countable» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact703 : ¬(Countable (sp54)) :=
  propLogic17 _ _ fact702 («conditional_rule.open-extension-countable» (X := (sp66)))
private theorem fact704 : FirstCountableTopology (sp66) :=
  propLogic19 _ _ _ Shared03.fact935 Shared03.fact773 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact705 : FirstCountableTopology (sp54) :=
  propLogic20 _ _ fact704 («conditional_rule.open-extension-first-countable» (X := (sp66)))
private theorem fact706 : SecondCountableTopology (sp66) :=
  propLogic19 _ _ _ Shared03.fact941 Shared03.fact772 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact707 : SecondCountableTopology (sp54) :=
  propLogic20 _ _ fact706 («conditional_rule.open-extension-second-countable» (X := (sp66)))
private theorem fact708 : ¬(BaireSpace (sp66)) :=
  propLogic15 _ _ _ Shared03.fact753 («conditional_rule.sum-baire» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact709 : ¬(BaireSpace (sp54)) :=
  propLogic17 _ _ fact708 («conditional_rule.open-extension-baire» (X := (sp66)))
private theorem fact710 : T0Space (sp66) :=
  propLogic19 _ _ _ Shared03.fact940 Shared03.fact790 («conditional_rule.sum-t0» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact711 : T0Space (sp54) :=
  propLogic20 _ _ fact710 («conditional_rule.open-extension-t0» (X := (sp66)))
private theorem fact712 : T1Space (sp66) :=
  propLogic19 _ _ _ Shared03.fact888 Shared03.fact750 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact713 : ¬(TopologyByExample.KCSpace (sp66)) :=
  propLogic15 _ _ _ Shared03.fact818 («conditional_rule.sum-kc-space» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact714 : ¬(T2Space (sp66)) :=
  propLogic15 _ _ _ Shared03.fact829 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact715 : CompactSpace (sp66) :=
  propLogic19 _ _ _ Shared01.fact51 Shared03.fact757 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact716 : ¬(ZeroDimensionalSpace (sp66)) :=
  propLogic15 _ _ _ Shared03.fact833 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact717 : TopologyByExample.TDSpace (sp67) :=
  propLogic19 _ _ _ Shared03.fact889 Shared03.fact198 («conditional_rule.sum-t-d» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact718 : T1Space (sp67) :=
  propLogic19 _ _ _ Shared03.fact888 Shared03.fact162 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact719 : ¬(TopologyByExample.KCSpace (sp67)) :=
  propLogic15 _ _ _ Shared03.fact858 («conditional_rule.sum-kc-space» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact720 : ¬(T2Space (sp67)) :=
  propLogic15 _ _ _ Shared03.fact870 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact721 : TopologyByExample.DSpace (sp67) :=
  propLogic19 _ _ _ Shared01.fact60 Shared03.fact163 («conditional_rule.sum-d-space» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact722 : ¬(TopologyByExample.WellFilteredSpace (sp67)) :=
  propLogic15 _ _ _ Shared03.fact192 («conditional_rule.sum-well-filtered» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact723 : ¬(TopologyByExample.SoberSpace (sp67)) :=
  propLogic15 _ _ _ Shared03.fact193 («conditional_rule.sum-sober» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact724 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic22 _ _ _ Shared03.fact881 («conditional_rule.sum-alexandrov» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact725 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic22 _ _ _ Shared03.fact944 («conditional_rule.sum-scott» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact726 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic22 _ _ _ Shared03.fact891 («conditional_rule.sum-b-space» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact727 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic22 _ _ _ Shared03.fact890 («conditional_rule.sum-c-space» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact728 : TopologyByExample.CoreCompactSpace (sp67) :=
  propLogic19 _ _ _ Shared03.fact926 Shared03.fact148 («conditional_rule.sum-core-compact» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact729 : CompactSpace (sp67) :=
  propLogic19 _ _ _ Shared01.fact51 Shared03.fact844 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact730 : LocallyCompactSpace (sp67) :=
  propLogic19 _ _ _ Shared03.fact900 Shared03.fact147 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact731 : PrespectralSpace (sp67) :=
  propLogic19 _ _ _ Shared03.fact922 Shared03.fact146 («conditional_rule.sum-compact-open-basis» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact732 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic19 _ _ _ Shared01.fact48 Shared03.fact505 («conditional_rule.sum-coherent» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact733 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic22 _ _ _ Shared03.fact942 («conditional_rule.sum-noetherian» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact734 : ¬(ZeroDimensionalSpace (sp67)) :=
  propLogic15 _ _ _ Shared03.fact874 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact735 : ¬(Finite (sp67)) :=
  propLogic22 _ _ _ Shared01.fact61 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact736 : ¬(Countable (sp67)) :=
  propLogic22 _ _ _ Shared03.fact928 («conditional_rule.sum-countable» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact737 : ¬(FirstCountableTopology (sp67)) :=
  propLogic15 _ _ _ Shared03.fact173 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact738 : ¬(SecondCountableTopology (sp67)) :=
  propLogic15 _ _ _ Shared03.fact188 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact739 : BaireSpace (sp67) :=
  propLogic19 _ _ _ Shared01.fact45 Shared03.fact502 («conditional_rule.sum-baire» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact740 : T0Space (sp67) :=
  propLogic19 _ _ _ Shared03.fact940 Shared03.fact205 («conditional_rule.sum-t0» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact741 : TopologyByExample.TDSpace (sp17) :=
  propLogic82 _ _ _ Shared01.fact28 Shared00.fact621 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact742 : ¬(T1Space (sp17)) :=
  propLogic81 _ _ _ Shared00.fact623 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact743 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic81 _ _ _ Shared00.fact613 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact744 : ¬(T2Space (sp17)) :=
  propLogic81 _ _ _ Shared00.fact624 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact745 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic81 _ _ _ Shared00.fact610 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact746 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic81 _ _ _ Shared00.fact625 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact747 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic81 _ _ _ Shared00.fact618 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact748 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic90 _ _ _ Shared01.fact2 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact749 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic90 _ _ _ Shared01.fact29 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact750 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic90 _ _ _ Shared01.fact6 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact751 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic90 _ _ _ Shared01.fact5 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact752 : ¬(TopologyByExample.CoreCompactSpace (sp17)) :=
  propLogic90 _ _ _ Shared01.fact22 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact753 : ¬(CompactSpace (sp17)) :=
  propLogic90 _ _ _ Shared01.fact18 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact754 : ¬(LocallyCompactSpace (sp17)) :=
  propLogic90 _ _ _ Shared01.fact19 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact755 : ¬(PrespectralSpace (sp17)) :=
  propLogic90 _ _ _ Shared01.fact20 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact756 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic81 _ _ _ Shared03.fact1296 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact757 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic90 _ _ _ Shared01.fact26 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact758 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic81 _ _ _ Shared00.fact626 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact759 : ¬(Finite (sp17)) :=
  propLogic90 _ _ _ Shared01.fact25 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact760 : Countable (sp17) :=
  propLogic82 _ _ _ Shared01.fact3 Shared00.fact609 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact761 : ¬(FirstCountableTopology (sp17)) :=
  propLogic90 _ _ _ Shared01.fact1 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact762 : ¬(SecondCountableTopology (sp17)) :=
  propLogic90 _ _ _ Shared01.fact4 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact763 : BaireSpace (sp17) :=
  propLogic82 _ _ _ Shared01.fact8 Shared00.fact598 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact764 : T0Space (sp17) :=
  propLogic82 _ _ _ Shared01.fact10 Shared03.fact1316 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact765 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic15 _ _ _ Shared03.fact1000 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact766 : ¬(T1Space (sp33)) :=
  propLogic15 _ _ _ Shared03.fact1003 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact767 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic15 _ _ _ Shared03.fact994 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact768 : ¬(T2Space (sp33)) :=
  propLogic15 _ _ _ Shared03.fact1005 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact769 : TopologyByExample.DSpace (sp33) :=
  propLogic19 _ _ _ Shared01.fact24 Shared03.fact989 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact770 : TopologyByExample.WellFilteredSpace (sp33) :=
  propLogic19 _ _ _ Shared01.fact23 Shared03.fact1006 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact771 : TopologyByExample.SoberSpace (sp33) :=
  propLogic19 _ _ _ Shared01.fact21 Shared03.fact999 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact772 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic22 _ _ _ Shared01.fact2 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact773 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic22 _ _ _ Shared01.fact29 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact774 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic22 _ _ _ Shared01.fact6 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact775 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic22 _ _ _ Shared01.fact5 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact776 : ¬(TopologyByExample.CoreCompactSpace (sp33)) :=
  propLogic22 _ _ _ Shared01.fact22 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact777 : ¬(CompactSpace (sp33)) :=
  propLogic22 _ _ _ Shared01.fact18 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact778 : ¬(LocallyCompactSpace (sp33)) :=
  propLogic22 _ _ _ Shared01.fact19 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact779 : ¬(PrespectralSpace (sp33)) :=
  propLogic22 _ _ _ Shared01.fact20 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact780 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic15 _ _ _ Shared03.fact984 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact781 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic22 _ _ _ Shared01.fact26 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact782 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic15 _ _ _ Shared03.fact1009 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact783 : ¬(Finite (sp33)) :=
  propLogic22 _ _ _ Shared01.fact25 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact784 : Countable (sp33) :=
  propLogic19 _ _ _ Shared01.fact3 Shared03.fact988 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact785 : ¬(FirstCountableTopology (sp33)) :=
  propLogic22 _ _ _ Shared01.fact1 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact786 : ¬(SecondCountableTopology (sp33)) :=
  propLogic22 _ _ _ Shared01.fact4 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact787 : BaireSpace (sp33) :=
  propLogic19 _ _ _ Shared01.fact8 Shared03.fact982 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact788 : T0Space (sp33) :=
  propLogic19 _ _ _ Shared01.fact10 Shared03.fact1001 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact789 : BaireSpace (sp44) :=
  have _h1687 : Nonempty TopologyByExample.ArensSpace := condition94
  have _h1688 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition130
  propLogic63 _ _ _ _ _ _ _ Shared01.fact8 Shared03.fact393 Shared03.fact408 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact790 : TopologyByExample.TDSpace (sp52) :=
  propLogic80 _ _ _ Shared01.fact28 Shared03.fact1048 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact791 : T1Space (sp52) :=
  propLogic80 _ _ _ Shared01.fact27 Shared03.fact1042 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact792 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic28 _ _ _ Shared03.fact1378 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact793 : ¬(T2Space (sp52)) :=
  propLogic28 _ _ _ Shared02.fact1518 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact794 : TopologyByExample.DSpace (sp52) :=
  propLogic80 _ _ _ Shared01.fact24 Shared03.fact1374 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact795 : TopologyByExample.WellFilteredSpace (sp52) :=
  propLogic80 _ _ _ Shared01.fact23 Shared03.fact1389 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact796 : TopologyByExample.SoberSpace (sp52) :=
  propLogic80 _ _ _ Shared01.fact21 Shared03.fact1388 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact797 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic14 _ _ _ Shared01.fact2 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact798 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic14 _ _ _ Shared01.fact29 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact799 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic14 _ _ _ Shared01.fact6 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact800 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic14 _ _ _ Shared01.fact5 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact801 : ¬(TopologyByExample.CoreCompactSpace (sp52)) :=
  propLogic14 _ _ _ Shared01.fact22 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact802 : ¬(CompactSpace (sp52)) :=
  propLogic14 _ _ _ Shared01.fact18 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact803 : ¬(LocallyCompactSpace (sp52)) :=
  propLogic14 _ _ _ Shared01.fact19 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact804 : ¬(PrespectralSpace (sp52)) :=
  propLogic14 _ _ _ Shared01.fact20 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact805 : ¬(TopologyByExample.CoherentSpace (sp52)) :=
  propLogic28 _ _ _ Shared03.fact1054 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact806 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic14 _ _ _ Shared01.fact26 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact807 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic28 _ _ _ Shared02.fact1521 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact808 : ¬(Finite (sp52)) :=
  propLogic14 _ _ _ Shared01.fact25 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact809 : Countable (sp52) :=
  propLogic80 _ _ _ Shared01.fact3 Shared03.fact1065 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact810 : ¬(FirstCountableTopology (sp52)) :=
  propLogic14 _ _ _ Shared01.fact1 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact811 : ¬(SecondCountableTopology (sp52)) :=
  propLogic14 _ _ _ Shared01.fact4 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact812 : BaireSpace (sp52) :=
  propLogic80 _ _ _ Shared01.fact8 Shared03.fact1098 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact813 : T0Space (sp52) :=
  propLogic80 _ _ _ Shared01.fact10 Shared03.fact1087 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact814 : PrespectralSpace (TopologyByExample.ClosedExtension (sp0)) :=
  propLogic20 _ _ fact205 («conditional_rule.closed-extension-compact-open-basis» (X := (sp0)))
private theorem fact815 : TopologyByExample.TDSpace (sp2) :=
  propLogic20 _ _ fact209 («conditional_rule.closed-extension-t-d» (X := (sp5)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition816 : Nonempty ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) := by
  have h1745 : Nonempty TopologyByExample.KhalimskyLine := condition466
  let : Nonempty TopologyByExample.KhalimskyLine := h1745
  have h1746 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition130
  let : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := h1746
  have h1744 : Nonempty ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) := inferInstance
  exact h1744
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition817 : Nonempty (sp5) := by
  have h1747 : Nonempty ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) := condition816
  let : Nonempty ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) := h1747
  have h1743 : Nonempty (sp5) := inferInstance
  exact h1743
private theorem fact818 : ¬(T1Space (sp2)) :=
  have _h1748 : Nonempty (sp5) := condition817
  propLogic25 _ («conditional_rule.closed-extension-not-t1» (X := (sp5)))
private theorem fact819 : ¬(TopologyByExample.KCSpace (sp2)) :=
  have _h1751 : Nonempty (sp5) := condition817
  propLogic25 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp5)))
private theorem fact820 : ¬(T2Space (sp2)) :=
  have _h1754 : Nonempty (sp5) := condition817
  propLogic25 _ («conditional_rule.closed-extension-not-t2» (X := (sp5)))
private theorem fact821 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic17 _ _ Shared03.fact1122 («conditional_rule.closed-extension-d-space» (X := (sp5)))
private theorem fact822 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic17 _ _ Shared02.fact209 («conditional_rule.closed-extension-well-filtered» (X := (sp5)))
private theorem fact823 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic17 _ _ Shared02.fact190 («conditional_rule.closed-extension-sober» (X := (sp5)))
private theorem fact824 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic16 _ _ fact213 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp5)))
private theorem fact825 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic26 _ _ _ Shared02.fact179 («conditional_rule.closed-extension-scott» (X := (sp5)))
private theorem fact826 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic17 _ _ Shared02.fact98 («conditional_rule.closed-extension-b-space» (X := (sp5)))
private theorem fact827 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic17 _ _ Shared02.fact103 («conditional_rule.closed-extension-c-space» (X := (sp5)))
private theorem fact828 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic20 _ _ Shared03.fact1103 («conditional_rule.closed-extension-core-compact» (X := (sp5)))
private theorem fact829 : ¬(CompactSpace (sp2)) :=
  propLogic17 _ _ Shared02.fact117 («conditional_rule.closed-extension-compact» (X := (sp5)))
private theorem fact830 : LocallyCompactSpace (sp2) :=
  propLogic20 _ _ Shared02.fact169 («conditional_rule.closed-extension-locally-compact» (X := (sp5)))
private theorem fact831 : PrespectralSpace (sp2) :=
  propLogic20 _ _ fact204 («conditional_rule.closed-extension-compact-open-basis» (X := (sp5)))
private theorem fact832 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic17 _ _ Shared02.fact110 («conditional_rule.closed-extension-coherent» (X := (sp5)))
private theorem fact833 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic17 _ _ Shared02.fact174 («conditional_rule.closed-extension-noetherian» (X := (sp5)))
private theorem fact834 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h1783 : Nonempty (sp5) := condition817
  propLogic25 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp5)))
private theorem fact835 : ¬(Finite (sp2)) :=
  propLogic17 _ _ fact215 («conditional_rule.closed-extension-finite» (X := (sp5)))
private theorem fact836 : Countable (sp2) :=
  propLogic20 _ _ Shared03.fact1114 («conditional_rule.closed-extension-countable» (X := (sp5)))
private theorem fact837 : ¬(FirstCountableTopology (sp2)) :=
  propLogic17 _ _ Shared02.fact161 («conditional_rule.closed-extension-first-countable» (X := (sp5)))
private theorem fact838 : ¬(SecondCountableTopology (sp2)) :=
  propLogic17 _ _ Shared02.fact184 («conditional_rule.closed-extension-second-countable» (X := (sp5)))
private theorem fact839 : BaireSpace (sp2) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp5)))
private theorem fact840 : T0Space (sp2) :=
  propLogic20 _ _ Shared03.fact1131 («conditional_rule.closed-extension-t0» (X := (sp5)))
private theorem fact841 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic17 _ _ fact216 («conditional_rule.closed-extension-t-d» (X := (sp4)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition842 : Nonempty (sp4) := by
  have h1801 : Nonempty ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) := condition816
  let : Nonempty ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) := h1801
  have h1800 : Nonempty (sp4) := inferInstance
  exact h1800
private theorem fact843 : ¬(T1Space (sp1)) :=
  have _h1802 : Nonempty (sp4) := condition842
  propLogic25 _ («conditional_rule.closed-extension-not-t1» (X := (sp4)))
private theorem fact844 : ¬(TopologyByExample.KCSpace (sp1)) :=
  have _h1805 : Nonempty (sp4) := condition842
  propLogic25 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp4)))
private theorem fact845 : ¬(T2Space (sp1)) :=
  have _h1808 : Nonempty (sp4) := condition842
  propLogic25 _ («conditional_rule.closed-extension-not-t2» (X := (sp4)))
private theorem fact846 : TopologyByExample.DSpace (sp1) :=
  propLogic20 _ _ fact225 («conditional_rule.closed-extension-d-space» (X := (sp4)))
private theorem fact847 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic17 _ _ fact227 («conditional_rule.closed-extension-well-filtered» (X := (sp4)))
private theorem fact848 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic17 _ _ fact229 («conditional_rule.closed-extension-sober» (X := (sp4)))
private theorem fact849 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic16 _ _ fact230 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp4)))
private theorem fact850 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic26 _ _ _ fact232 («conditional_rule.closed-extension-scott» (X := (sp4)))
private theorem fact851 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic17 _ _ fact233 («conditional_rule.closed-extension-b-space» (X := (sp4)))
private theorem fact852 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic17 _ _ fact234 («conditional_rule.closed-extension-c-space» (X := (sp4)))
private theorem fact853 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic20 _ _ fact235 («conditional_rule.closed-extension-core-compact» (X := (sp4)))
private theorem fact854 : ¬(CompactSpace (sp1)) :=
  propLogic17 _ _ fact236 («conditional_rule.closed-extension-compact» (X := (sp4)))
private theorem fact855 : LocallyCompactSpace (sp1) :=
  propLogic20 _ _ fact237 («conditional_rule.closed-extension-locally-compact» (X := (sp4)))
private theorem fact856 : PrespectralSpace (sp1) :=
  propLogic20 _ _ fact238 («conditional_rule.closed-extension-compact-open-basis» (X := (sp4)))
private theorem fact857 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic17 _ _ fact239 («conditional_rule.closed-extension-coherent» (X := (sp4)))
private theorem fact858 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic17 _ _ fact240 («conditional_rule.closed-extension-noetherian» (X := (sp4)))
private theorem fact859 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h1837 : Nonempty (sp4) := condition842
  propLogic25 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp4)))
private theorem fact860 : ¬(Finite (sp1)) :=
  propLogic17 _ _ fact244 («conditional_rule.closed-extension-finite» (X := (sp4)))
private theorem fact861 : Countable (sp1) :=
  propLogic20 _ _ fact245 («conditional_rule.closed-extension-countable» (X := (sp4)))
private theorem fact862 : ¬(FirstCountableTopology (sp1)) :=
  propLogic17 _ _ fact246 («conditional_rule.closed-extension-first-countable» (X := (sp4)))
private theorem fact863 : ¬(SecondCountableTopology (sp1)) :=
  propLogic17 _ _ fact247 («conditional_rule.closed-extension-second-countable» (X := (sp4)))
private theorem fact864 : BaireSpace (sp1) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp4)))
private theorem fact865 : T0Space (sp1) :=
  propLogic20 _ _ fact249 («conditional_rule.closed-extension-t0» (X := (sp4)))
private theorem fact866 : TopologyByExample.TDSpace (sp13) :=
  propLogic20 _ _ fact250 («conditional_rule.closed-extension-t-d» (X := (sp24)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition867 : Nonempty (sp24) := by
  have h1855 : Nonempty TopologyByExample.KhalimskyLine := condition466
  let : Nonempty TopologyByExample.KhalimskyLine := h1855
  have h1854 : Nonempty (sp24) := inferInstance
  exact h1854
private theorem fact868 : ¬(T1Space (sp13)) :=
  have _h1856 : Nonempty (sp24) := condition867
  propLogic25 _ («conditional_rule.closed-extension-not-t1» (X := (sp24)))
private theorem fact869 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have _h1859 : Nonempty (sp24) := condition867
  propLogic25 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp24)))
private theorem fact870 : ¬(T2Space (sp13)) :=
  have _h1862 : Nonempty (sp24) := condition867
  propLogic25 _ («conditional_rule.closed-extension-not-t2» (X := (sp24)))
private theorem fact871 : TopologyByExample.DSpace (sp13) :=
  propLogic20 _ _ fact254 («conditional_rule.closed-extension-d-space» (X := (sp24)))
private theorem fact872 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic17 _ _ fact255 («conditional_rule.closed-extension-well-filtered» (X := (sp24)))
private theorem fact873 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic17 _ _ fact256 («conditional_rule.closed-extension-sober» (X := (sp24)))
private theorem fact874 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic16 _ _ fact257 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp24)))
private theorem fact875 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic26 _ _ _ fact258 («conditional_rule.closed-extension-scott» (X := (sp24)))
private theorem fact876 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic17 _ _ fact259 («conditional_rule.closed-extension-b-space» (X := (sp24)))
private theorem fact877 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic17 _ _ fact260 («conditional_rule.closed-extension-c-space» (X := (sp24)))
private theorem fact878 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic20 _ _ fact261 («conditional_rule.closed-extension-core-compact» (X := (sp24)))
private theorem fact879 : ¬(CompactSpace (sp13)) :=
  propLogic17 _ _ fact262 («conditional_rule.closed-extension-compact» (X := (sp24)))
private theorem fact880 : LocallyCompactSpace (sp13) :=
  propLogic20 _ _ fact263 («conditional_rule.closed-extension-locally-compact» (X := (sp24)))
private theorem fact881 : PrespectralSpace (sp13) :=
  propLogic20 _ _ fact264 («conditional_rule.closed-extension-compact-open-basis» (X := (sp24)))
private theorem fact882 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic17 _ _ fact265 («conditional_rule.closed-extension-coherent» (X := (sp24)))
private theorem fact883 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic17 _ _ fact266 («conditional_rule.closed-extension-noetherian» (X := (sp24)))
private theorem fact884 : ¬(ZeroDimensionalSpace (sp13)) :=
  have _h1891 : Nonempty (sp24) := condition867
  propLogic25 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp24)))
private theorem fact885 : ¬(Finite (sp13)) :=
  propLogic17 _ _ fact268 («conditional_rule.closed-extension-finite» (X := (sp24)))
private theorem fact886 : Countable (sp13) :=
  propLogic20 _ _ fact269 («conditional_rule.closed-extension-countable» (X := (sp24)))
private theorem fact887 : ¬(FirstCountableTopology (sp13)) :=
  propLogic17 _ _ fact270 («conditional_rule.closed-extension-first-countable» (X := (sp24)))
private theorem fact888 : ¬(SecondCountableTopology (sp13)) :=
  propLogic17 _ _ fact271 («conditional_rule.closed-extension-second-countable» (X := (sp24)))
private theorem fact889 : BaireSpace (sp13) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp24)))
private theorem fact890 : T0Space (sp13) :=
  propLogic20 _ _ fact273 («conditional_rule.closed-extension-t0» (X := (sp24)))
private theorem fact891 : PrespectralSpace (TopologyByExample.ClosedExtension (sp6)) :=
  propLogic20 _ _ fact277 («conditional_rule.closed-extension-compact-open-basis» (X := (sp6)))
private theorem fact892 : TopologyByExample.TDSpace (sp14) :=
  propLogic20 _ _ fact280 («conditional_rule.closed-extension-t-d» (X := (sp25)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition893 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h1911 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h1911
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition894 : Nonempty (sp25) := by
  have h1912 : Nonempty TopologyByExample.PosetTwoZeros := condition893
  let : Nonempty TopologyByExample.PosetTwoZeros := h1912
  have h1910 : Nonempty (sp25) := inferInstance
  exact h1910
private theorem fact895 : ¬(T1Space (sp14)) :=
  have _h1913 : Nonempty (sp25) := condition894
  propLogic25 _ («conditional_rule.closed-extension-not-t1» (X := (sp25)))
private theorem fact896 : ¬(TopologyByExample.KCSpace (sp14)) :=
  have _h1916 : Nonempty (sp25) := condition894
  propLogic25 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp25)))
private theorem fact897 : ¬(T2Space (sp14)) :=
  have _h1919 : Nonempty (sp25) := condition894
  propLogic25 _ («conditional_rule.closed-extension-not-t2» (X := (sp25)))
private theorem fact898 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic17 _ _ fact284 («conditional_rule.closed-extension-d-space» (X := (sp25)))
private theorem fact899 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic17 _ _ fact285 («conditional_rule.closed-extension-well-filtered» (X := (sp25)))
private theorem fact900 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic17 _ _ fact286 («conditional_rule.closed-extension-sober» (X := (sp25)))
private theorem fact901 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic16 _ _ fact287 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp25)))
private theorem fact902 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic26 _ _ _ fact288 («conditional_rule.closed-extension-scott» (X := (sp25)))
private theorem fact903 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic17 _ _ fact289 («conditional_rule.closed-extension-b-space» (X := (sp25)))
private theorem fact904 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic17 _ _ fact290 («conditional_rule.closed-extension-c-space» (X := (sp25)))
private theorem fact905 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic20 _ _ fact291 («conditional_rule.closed-extension-core-compact» (X := (sp25)))
private theorem fact906 : CompactSpace (sp14) :=
  propLogic20 _ _ fact292 («conditional_rule.closed-extension-compact» (X := (sp25)))
private theorem fact907 : LocallyCompactSpace (sp14) :=
  propLogic20 _ _ fact293 («conditional_rule.closed-extension-locally-compact» (X := (sp25)))
private theorem fact908 : PrespectralSpace (sp14) :=
  propLogic20 _ _ fact294 («conditional_rule.closed-extension-compact-open-basis» (X := (sp25)))
private theorem fact909 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic17 _ _ fact295 («conditional_rule.closed-extension-coherent» (X := (sp25)))
private theorem fact910 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic17 _ _ fact296 («conditional_rule.closed-extension-noetherian» (X := (sp25)))
private theorem fact911 : ¬(ZeroDimensionalSpace (sp14)) :=
  have _h1948 : Nonempty (sp25) := condition894
  propLogic25 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp25)))
private theorem fact912 : ¬(Finite (sp14)) :=
  propLogic17 _ _ fact298 («conditional_rule.closed-extension-finite» (X := (sp25)))
private theorem fact913 : Countable (sp14) :=
  propLogic20 _ _ fact299 («conditional_rule.closed-extension-countable» (X := (sp25)))
private theorem fact914 : ¬(FirstCountableTopology (sp14)) :=
  propLogic17 _ _ fact300 («conditional_rule.closed-extension-first-countable» (X := (sp25)))
private theorem fact915 : ¬(SecondCountableTopology (sp14)) :=
  propLogic17 _ _ fact301 («conditional_rule.closed-extension-second-countable» (X := (sp25)))
private theorem fact916 : BaireSpace (sp14) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp25)))
private theorem fact917 : T0Space (sp14) :=
  propLogic20 _ _ fact303 («conditional_rule.closed-extension-t0» (X := (sp25)))
private theorem fact918 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic17 _ _ fact304 («conditional_rule.closed-extension-t-d» (X := (sp21)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition919 : Nonempty (sp21) := by
  have h1966 : Nonempty TopologyByExample.NatTopScottSpace := condition217
  let : Nonempty TopologyByExample.NatTopScottSpace := h1966
  have h1965 : Nonempty (sp21) := inferInstance
  exact h1965
private theorem fact920 : ¬(T1Space (sp10)) :=
  have _h1967 : Nonempty (sp21) := condition919
  propLogic25 _ («conditional_rule.closed-extension-not-t1» (X := (sp21)))
private theorem fact921 : ¬(TopologyByExample.KCSpace (sp10)) :=
  have _h1970 : Nonempty (sp21) := condition919
  propLogic25 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp21)))
private theorem fact922 : ¬(T2Space (sp10)) :=
  have _h1973 : Nonempty (sp21) := condition919
  propLogic25 _ («conditional_rule.closed-extension-not-t2» (X := (sp21)))
private theorem fact923 : TopologyByExample.DSpace (sp10) :=
  propLogic20 _ _ fact308 («conditional_rule.closed-extension-d-space» (X := (sp21)))
private theorem fact924 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic17 _ _ fact309 («conditional_rule.closed-extension-well-filtered» (X := (sp21)))
private theorem fact925 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic17 _ _ fact310 («conditional_rule.closed-extension-sober» (X := (sp21)))
private theorem fact926 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic16 _ _ fact311 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp21)))
private theorem fact927 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic26 _ _ _ fact312 («conditional_rule.closed-extension-scott» (X := (sp21)))
private theorem fact928 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic17 _ _ fact313 («conditional_rule.closed-extension-b-space» (X := (sp21)))
private theorem fact929 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic17 _ _ fact314 («conditional_rule.closed-extension-c-space» (X := (sp21)))
private theorem fact930 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic20 _ _ fact315 («conditional_rule.closed-extension-core-compact» (X := (sp21)))
private theorem fact931 : CompactSpace (sp10) :=
  propLogic20 _ _ fact317 («conditional_rule.closed-extension-compact» (X := (sp21)))
private theorem fact932 : LocallyCompactSpace (sp10) :=
  propLogic20 _ _ fact318 («conditional_rule.closed-extension-locally-compact» (X := (sp21)))
private theorem fact933 : PrespectralSpace (sp10) :=
  propLogic20 _ _ fact319 («conditional_rule.closed-extension-compact-open-basis» (X := (sp21)))
private theorem fact934 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic17 _ _ fact320 («conditional_rule.closed-extension-coherent» (X := (sp21)))
private theorem fact935 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic17 _ _ fact321 («conditional_rule.closed-extension-noetherian» (X := (sp21)))
private theorem fact936 : ¬(ZeroDimensionalSpace (sp10)) :=
  have _h2002 : Nonempty (sp21) := condition919
  propLogic25 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp21)))
private theorem fact937 : ¬(Finite (sp10)) :=
  propLogic17 _ _ fact323 («conditional_rule.closed-extension-finite» (X := (sp21)))
private theorem fact938 : Countable (sp10) :=
  propLogic20 _ _ fact324 («conditional_rule.closed-extension-countable» (X := (sp21)))
private theorem fact939 : ¬(FirstCountableTopology (sp10)) :=
  propLogic17 _ _ fact325 («conditional_rule.closed-extension-first-countable» (X := (sp21)))
private theorem fact940 : ¬(SecondCountableTopology (sp10)) :=
  propLogic17 _ _ fact326 («conditional_rule.closed-extension-second-countable» (X := (sp21)))
private theorem fact941 : BaireSpace (sp10) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp21)))
private theorem fact942 : T0Space (sp10) :=
  propLogic20 _ _ fact328 («conditional_rule.closed-extension-t0» (X := (sp21)))
private theorem fact943 : TopologyByExample.TDSpace (sp28) :=
  propLogic20 _ _ Shared03.fact1396 («conditional_rule.closed-extension-t-d» (X := (sp41)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition944 : Nonempty (sp41) := by
  have h2020 : Nonempty TopologyByExample.PosetTwoZeros := condition893
  let : Nonempty TopologyByExample.PosetTwoZeros := h2020
  have h2021 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h2021
  have h2019 : Nonempty (sp41) := inferInstance
  exact h2019
private theorem fact945 : ¬(T1Space (sp28)) :=
  have _h2022 : Nonempty (sp41) := condition944
  propLogic25 _ («conditional_rule.closed-extension-not-t1» (X := (sp41)))
private theorem fact946 : ¬(TopologyByExample.KCSpace (sp28)) :=
  have _h2025 : Nonempty (sp41) := condition944
  propLogic25 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp41)))
private theorem fact947 : ¬(T2Space (sp28)) :=
  have _h2028 : Nonempty (sp41) := condition944
  propLogic25 _ («conditional_rule.closed-extension-not-t2» (X := (sp41)))
private theorem fact948 : TopologyByExample.DSpace (sp28) :=
  propLogic20 _ _ Shared03.fact1394 («conditional_rule.closed-extension-d-space» (X := (sp41)))
private theorem fact949 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic17 _ _ Shared01.fact1007 («conditional_rule.closed-extension-well-filtered» (X := (sp41)))
private theorem fact950 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic17 _ _ Shared01.fact993 («conditional_rule.closed-extension-sober» (X := (sp41)))
private theorem fact951 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic16 _ _ Shared01.fact967 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp41)))
private theorem fact952 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic26 _ _ _ Shared01.fact991 («conditional_rule.closed-extension-scott» (X := (sp41)))
private theorem fact953 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic17 _ _ Shared01.fact968 («conditional_rule.closed-extension-b-space» (X := (sp41)))
private theorem fact954 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic17 _ _ Shared01.fact970 («conditional_rule.closed-extension-c-space» (X := (sp41)))
private theorem fact955 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic20 _ _ Shared03.fact1392 («conditional_rule.closed-extension-core-compact» (X := (sp41)))
private theorem fact956 : CompactSpace (sp28) :=
  propLogic20 _ _ fact316 («conditional_rule.closed-extension-compact» (X := (sp41)))
private theorem fact957 : LocallyCompactSpace (sp28) :=
  propLogic20 _ _ Shared01.fact988 («conditional_rule.closed-extension-locally-compact» (X := (sp41)))
private theorem fact958 : PrespectralSpace (sp28) :=
  propLogic20 _ _ Shared01.fact976 («conditional_rule.closed-extension-compact-open-basis» (X := (sp41)))
private theorem fact959 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic17 _ _ Shared01.fact972 («conditional_rule.closed-extension-coherent» (X := (sp41)))
private theorem fact960 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic17 _ _ Shared01.fact990 («conditional_rule.closed-extension-noetherian» (X := (sp41)))
private theorem fact961 : ¬(ZeroDimensionalSpace (sp28)) :=
  have _h2057 : Nonempty (sp41) := condition944
  propLogic25 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp41)))
private theorem fact962 : ¬(Finite (sp28)) :=
  propLogic17 _ _ Shared01.fact984 («conditional_rule.closed-extension-finite» (X := (sp41)))
private theorem fact963 : Countable (sp28) :=
  propLogic20 _ _ Shared01.fact981 («conditional_rule.closed-extension-countable» (X := (sp41)))
private theorem fact964 : ¬(FirstCountableTopology (sp28)) :=
  propLogic17 _ _ Shared01.fact985 («conditional_rule.closed-extension-first-countable» (X := (sp41)))
private theorem fact965 : ¬(SecondCountableTopology (sp28)) :=
  propLogic17 _ _ Shared01.fact992 («conditional_rule.closed-extension-second-countable» (X := (sp41)))
private theorem fact966 : BaireSpace (sp28) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp41)))
private theorem fact967 : T0Space (sp28) :=
  propLogic20 _ _ Shared03.fact1398 («conditional_rule.closed-extension-t0» (X := (sp41)))
private theorem fact968 : ¬(TopologyByExample.TDSpace (sp51)) :=
  propLogic28 _ _ _ Shared03.fact672 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact969 : ¬(T1Space (sp51)) :=
  propLogic28 _ _ _ Shared03.fact1002 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact970 : ¬(TopologyByExample.KCSpace (sp51)) :=
  propLogic28 _ _ _ Shared03.fact993 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact971 : ¬(T2Space (sp51)) :=
  propLogic28 _ _ _ Shared03.fact1004 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact972 : TopologyByExample.DSpace (sp51) :=
  propLogic80 _ _ _ Shared01.fact24 Shared03.fact684 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact973 : TopologyByExample.WellFilteredSpace (sp51) :=
  propLogic80 _ _ _ Shared01.fact23 Shared03.fact686 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact974 : TopologyByExample.SoberSpace (sp51) :=
  propLogic80 _ _ _ Shared01.fact21 Shared03.fact685 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact975 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic14 _ _ _ Shared01.fact2 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact976 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic14 _ _ _ Shared01.fact29 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact977 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic14 _ _ _ Shared01.fact6 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact978 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic14 _ _ _ Shared01.fact5 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact979 : ¬(TopologyByExample.CoreCompactSpace (sp51)) :=
  propLogic14 _ _ _ Shared01.fact22 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact980 : ¬(CompactSpace (sp51)) :=
  propLogic14 _ _ _ Shared01.fact18 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact981 : ¬(LocallyCompactSpace (sp51)) :=
  propLogic14 _ _ _ Shared01.fact19 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact982 : ¬(PrespectralSpace (sp51)) :=
  propLogic14 _ _ _ Shared01.fact20 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact983 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic80 _ _ _ Shared01.fact14 Shared01.fact285 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact984 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic14 _ _ _ Shared01.fact26 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact985 : ¬(ZeroDimensionalSpace (sp51)) :=
  propLogic28 _ _ _ Shared03.fact1008 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact986 : ¬(Finite (sp51)) :=
  propLogic14 _ _ _ Shared01.fact25 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact987 : Countable (sp51) :=
  propLogic80 _ _ _ Shared01.fact3 Shared03.fact713 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact988 : ¬(FirstCountableTopology (sp51)) :=
  propLogic14 _ _ _ Shared01.fact1 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact989 : ¬(SecondCountableTopology (sp51)) :=
  propLogic14 _ _ _ Shared01.fact4 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact990 : BaireSpace (sp51) :=
  propLogic80 _ _ _ Shared01.fact8 Shared00.fact401 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact991 : T0Space (sp51) :=
  propLogic80 _ _ _ Shared01.fact10 Shared03.fact671 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact992 : TopologyByExample.TDSpace (sp55) :=
  propLogic20 _ _ Shared01.fact28 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.ArensSpace)))
private theorem fact993 : ¬(T1Space (sp55)) :=
  have _h2122 : Nonempty TopologyByExample.ArensSpace := condition94
  propLogic25 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.ArensSpace)))
private theorem fact994 : ¬(TopologyByExample.KCSpace (sp55)) :=
  have _h2125 : Nonempty TopologyByExample.ArensSpace := condition94
  propLogic25 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.ArensSpace)))
private theorem fact995 : ¬(T2Space (sp55)) :=
  have _h2128 : Nonempty TopologyByExample.ArensSpace := condition94
  propLogic25 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.ArensSpace)))
private theorem fact996 : TopologyByExample.DSpace (sp55) :=
  propLogic20 _ _ Shared01.fact24 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.ArensSpace)))
private theorem fact997 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic20 _ _ Shared01.fact23 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.ArensSpace)))
private theorem fact998 : TopologyByExample.SoberSpace (sp55) :=
  propLogic20 _ _ Shared01.fact21 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.ArensSpace)))
private theorem fact999 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic16 _ _ Shared01.fact2 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.ArensSpace)))
private theorem fact1000 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic26 _ _ _ Shared01.fact29 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.ArensSpace)))
private theorem fact1001 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic17 _ _ Shared01.fact6 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.ArensSpace)))
private theorem fact1002 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic17 _ _ Shared01.fact5 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.ArensSpace)))
private theorem fact1003 : ¬(TopologyByExample.CoreCompactSpace (sp55)) :=
  propLogic17 _ _ Shared01.fact22 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.ArensSpace)))
private theorem fact1004 : ¬(CompactSpace (sp55)) :=
  propLogic17 _ _ Shared01.fact18 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.ArensSpace)))
private theorem fact1005 : ¬(LocallyCompactSpace (sp55)) :=
  propLogic17 _ _ Shared01.fact19 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.ArensSpace)))
private theorem fact1006 : ¬(PrespectralSpace (sp55)) :=
  propLogic17 _ _ Shared01.fact20 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.ArensSpace)))
private theorem fact1007 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic20 _ _ Shared01.fact14 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.ArensSpace)))
private theorem fact1008 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic17 _ _ Shared01.fact26 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.ArensSpace)))
private theorem fact1009 : ¬(ZeroDimensionalSpace (sp55)) :=
  have _h2157 : Nonempty TopologyByExample.ArensSpace := condition94
  propLogic25 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.ArensSpace)))
private theorem fact1010 : ¬(Finite (sp55)) :=
  propLogic17 _ _ Shared01.fact25 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.ArensSpace)))
private theorem fact1011 : Countable (sp55) :=
  propLogic20 _ _ Shared01.fact3 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.ArensSpace)))
private theorem fact1012 : ¬(FirstCountableTopology (sp55)) :=
  propLogic17 _ _ Shared01.fact1 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.ArensSpace)))
private theorem fact1013 : ¬(SecondCountableTopology (sp55)) :=
  propLogic17 _ _ Shared01.fact4 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.ArensSpace)))
private theorem fact1014 : BaireSpace (sp55) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.ArensSpace)))
private theorem fact1015 : T0Space (sp55) :=
  propLogic20 _ _ Shared01.fact10 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.ArensSpace)))
private theorem fact1016 : CompactSpace (sp56) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.ArensSpace)))
private theorem fact1017 : BaireSpace (sp56) :=
  propLogic20 _ _ Shared01.fact8 («conditional_rule.open-extension-baire» (X := (TopologyByExample.ArensSpace)))
private theorem fact1018 : PrespectralSpace (TopologyByExample.ClosedExtension (sp7)) :=
  propLogic20 _ _ fact406 («conditional_rule.closed-extension-compact-open-basis» (X := (sp7)))
private theorem fact1019 : TopologyByExample.TDSpace (sp12) :=
  propLogic20 _ _ fact410 («conditional_rule.closed-extension-t-d» (X := (sp23)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1020 : Nonempty (sp23) := by
  have h2181 : Nonempty TopologyByExample.KhalimskyLine := condition466
  let : Nonempty TopologyByExample.KhalimskyLine := h2181
  have h2180 : Nonempty (sp23) := inferInstance
  exact h2180
private theorem fact1021 : ¬(T1Space (sp12)) :=
  have _h2182 : Nonempty (sp23) := condition1020
  propLogic25 _ («conditional_rule.closed-extension-not-t1» (X := (sp23)))
private theorem fact1022 : ¬(TopologyByExample.KCSpace (sp12)) :=
  have _h2185 : Nonempty (sp23) := condition1020
  propLogic25 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp23)))
private theorem fact1023 : ¬(T2Space (sp12)) :=
  have _h2188 : Nonempty (sp23) := condition1020
  propLogic25 _ («conditional_rule.closed-extension-not-t2» (X := (sp23)))
private theorem fact1024 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic17 _ _ Shared02.fact1237 («conditional_rule.closed-extension-d-space» (X := (sp23)))
private theorem fact1025 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic17 _ _ Shared02.fact1245 («conditional_rule.closed-extension-well-filtered» (X := (sp23)))
private theorem fact1026 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic17 _ _ Shared02.fact1243 («conditional_rule.closed-extension-sober» (X := (sp23)))
private theorem fact1027 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic16 _ _ fact414 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp23)))
private theorem fact1028 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic26 _ _ _ Shared02.fact1241 («conditional_rule.closed-extension-scott» (X := (sp23)))
private theorem fact1029 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic17 _ _ Shared02.fact1231 («conditional_rule.closed-extension-b-space» (X := (sp23)))
private theorem fact1030 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic17 _ _ Shared02.fact1232 («conditional_rule.closed-extension-c-space» (X := (sp23)))
private theorem fact1031 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic20 _ _ Shared02.fact1235 («conditional_rule.closed-extension-core-compact» (X := (sp23)))
private theorem fact1032 : ¬(CompactSpace (sp12)) :=
  propLogic17 _ _ Shared02.fact1234 («conditional_rule.closed-extension-compact» (X := (sp23)))
private theorem fact1033 : LocallyCompactSpace (sp12) :=
  propLogic20 _ _ Shared02.fact1239 («conditional_rule.closed-extension-locally-compact» (X := (sp23)))
private theorem fact1034 : PrespectralSpace (sp12) :=
  propLogic20 _ _ fact405 («conditional_rule.closed-extension-compact-open-basis» (X := (sp23)))
private theorem fact1035 : TopologyByExample.CoherentSpace (sp12) :=
  propLogic20 _ _ Shared02.fact1233 («conditional_rule.closed-extension-coherent» (X := (sp23)))
private theorem fact1036 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic17 _ _ Shared02.fact1240 («conditional_rule.closed-extension-noetherian» (X := (sp23)))
private theorem fact1037 : ¬(ZeroDimensionalSpace (sp12)) :=
  have _h2217 : Nonempty (sp23) := condition1020
  propLogic25 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp23)))
private theorem fact1038 : ¬(Finite (sp12)) :=
  propLogic17 _ _ fact416 («conditional_rule.closed-extension-finite» (X := (sp23)))
private theorem fact1039 : Countable (sp12) :=
  propLogic20 _ _ Shared02.fact1236 («conditional_rule.closed-extension-countable» (X := (sp23)))
private theorem fact1040 : ¬(FirstCountableTopology (sp12)) :=
  propLogic17 _ _ Shared02.fact1238 («conditional_rule.closed-extension-first-countable» (X := (sp23)))
private theorem fact1041 : ¬(SecondCountableTopology (sp12)) :=
  propLogic17 _ _ Shared02.fact1242 («conditional_rule.closed-extension-second-countable» (X := (sp23)))
private theorem fact1042 : BaireSpace (sp12) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp23)))
private theorem fact1043 : T0Space (sp12) :=
  propLogic20 _ _ Shared02.fact1244 («conditional_rule.closed-extension-t0» (X := (sp23)))
private theorem fact1044 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic17 _ _ fact417 («conditional_rule.closed-extension-t-d» (X := (sp19)))
private theorem fact1045 : ¬(T1Space (sp8)) :=
  have _h2234 : Nonempty (sp19) := condition467
  propLogic25 _ («conditional_rule.closed-extension-not-t1» (X := (sp19)))
private theorem fact1046 : ¬(TopologyByExample.KCSpace (sp8)) :=
  have _h2237 : Nonempty (sp19) := condition467
  propLogic25 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp19)))
private theorem fact1047 : ¬(T2Space (sp8)) :=
  have _h2240 : Nonempty (sp19) := condition467
  propLogic25 _ («conditional_rule.closed-extension-not-t2» (X := (sp19)))
private theorem fact1048 : TopologyByExample.DSpace (sp8) :=
  propLogic20 _ _ fact421 («conditional_rule.closed-extension-d-space» (X := (sp19)))
private theorem fact1049 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic17 _ _ fact422 («conditional_rule.closed-extension-well-filtered» (X := (sp19)))
private theorem fact1050 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic17 _ _ fact423 («conditional_rule.closed-extension-sober» (X := (sp19)))
private theorem fact1051 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic16 _ _ fact424 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp19)))
private theorem fact1052 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic26 _ _ _ fact425 («conditional_rule.closed-extension-scott» (X := (sp19)))
private theorem fact1053 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic17 _ _ fact426 («conditional_rule.closed-extension-b-space» (X := (sp19)))
private theorem fact1054 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic17 _ _ fact427 («conditional_rule.closed-extension-c-space» (X := (sp19)))
private theorem fact1055 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic20 _ _ fact428 («conditional_rule.closed-extension-core-compact» (X := (sp19)))
private theorem fact1056 : ¬(CompactSpace (sp8)) :=
  propLogic17 _ _ fact429 («conditional_rule.closed-extension-compact» (X := (sp19)))
private theorem fact1057 : LocallyCompactSpace (sp8) :=
  propLogic20 _ _ fact430 («conditional_rule.closed-extension-locally-compact» (X := (sp19)))
private theorem fact1058 : PrespectralSpace (sp8) :=
  propLogic20 _ _ fact431 («conditional_rule.closed-extension-compact-open-basis» (X := (sp19)))
private theorem fact1059 : TopologyByExample.CoherentSpace (sp8) :=
  propLogic20 _ _ fact432 («conditional_rule.closed-extension-coherent» (X := (sp19)))
private theorem fact1060 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic17 _ _ fact433 («conditional_rule.closed-extension-noetherian» (X := (sp19)))
private theorem fact1061 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h2269 : Nonempty (sp19) := condition467
  propLogic25 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp19)))
private theorem fact1062 : ¬(Finite (sp8)) :=
  propLogic17 _ _ fact435 («conditional_rule.closed-extension-finite» (X := (sp19)))
private theorem fact1063 : Countable (sp8) :=
  propLogic20 _ _ fact436 («conditional_rule.closed-extension-countable» (X := (sp19)))
private theorem fact1064 : ¬(FirstCountableTopology (sp8)) :=
  propLogic17 _ _ fact437 («conditional_rule.closed-extension-first-countable» (X := (sp19)))
private theorem fact1065 : ¬(SecondCountableTopology (sp8)) :=
  propLogic17 _ _ fact438 («conditional_rule.closed-extension-second-countable» (X := (sp19)))
private theorem fact1066 : BaireSpace (sp8) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp19)))
private theorem fact1067 : T0Space (sp8) :=
  propLogic20 _ _ fact440 («conditional_rule.closed-extension-t0» (X := (sp19)))
private theorem fact1068 : TopologyByExample.TDSpace (sp27) :=
  propLogic20 _ _ fact441 («conditional_rule.closed-extension-t-d» (X := (sp40)))
private theorem fact1069 : ¬(T1Space (sp27)) :=
  have _h2286 : Nonempty (sp40) := condition492
  propLogic25 _ («conditional_rule.closed-extension-not-t1» (X := (sp40)))
private theorem fact1070 : ¬(TopologyByExample.KCSpace (sp27)) :=
  have _h2289 : Nonempty (sp40) := condition492
  propLogic25 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp40)))
private theorem fact1071 : ¬(T2Space (sp27)) :=
  have _h2292 : Nonempty (sp40) := condition492
  propLogic25 _ («conditional_rule.closed-extension-not-t2» (X := (sp40)))
private theorem fact1072 : TopologyByExample.DSpace (sp27) :=
  propLogic20 _ _ fact445 («conditional_rule.closed-extension-d-space» (X := (sp40)))
private theorem fact1073 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic17 _ _ fact446 («conditional_rule.closed-extension-well-filtered» (X := (sp40)))
private theorem fact1074 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic17 _ _ fact447 («conditional_rule.closed-extension-sober» (X := (sp40)))
private theorem fact1075 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic16 _ _ fact448 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp40)))
private theorem fact1076 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic26 _ _ _ fact449 («conditional_rule.closed-extension-scott» (X := (sp40)))
private theorem fact1077 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic17 _ _ fact450 («conditional_rule.closed-extension-b-space» (X := (sp40)))
private theorem fact1078 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic17 _ _ fact451 («conditional_rule.closed-extension-c-space» (X := (sp40)))
private theorem fact1079 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic20 _ _ fact452 («conditional_rule.closed-extension-core-compact» (X := (sp40)))
private theorem fact1080 : ¬(CompactSpace (sp27)) :=
  propLogic17 _ _ fact453 («conditional_rule.closed-extension-compact» (X := (sp40)))
private theorem fact1081 : LocallyCompactSpace (sp27) :=
  propLogic20 _ _ fact454 («conditional_rule.closed-extension-locally-compact» (X := (sp40)))
private theorem fact1082 : PrespectralSpace (sp27) :=
  propLogic20 _ _ fact455 («conditional_rule.closed-extension-compact-open-basis» (X := (sp40)))
private theorem fact1083 : TopologyByExample.CoherentSpace (sp27) :=
  propLogic20 _ _ fact456 («conditional_rule.closed-extension-coherent» (X := (sp40)))
private theorem fact1084 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic17 _ _ fact457 («conditional_rule.closed-extension-noetherian» (X := (sp40)))
private theorem fact1085 : ¬(ZeroDimensionalSpace (sp27)) :=
  have _h2321 : Nonempty (sp40) := condition492
  propLogic25 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp40)))
private theorem fact1086 : ¬(Finite (sp27)) :=
  propLogic17 _ _ fact459 («conditional_rule.closed-extension-finite» (X := (sp40)))
private theorem fact1087 : Countable (sp27) :=
  propLogic20 _ _ fact460 («conditional_rule.closed-extension-countable» (X := (sp40)))
private theorem fact1088 : ¬(FirstCountableTopology (sp27)) :=
  propLogic17 _ _ fact461 («conditional_rule.closed-extension-first-countable» (X := (sp40)))
private theorem fact1089 : ¬(SecondCountableTopology (sp27)) :=
  propLogic17 _ _ fact462 («conditional_rule.closed-extension-second-countable» (X := (sp40)))
private theorem fact1090 : BaireSpace (sp27) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp40)))
private theorem fact1091 : T0Space (sp27) :=
  propLogic20 _ _ fact464 («conditional_rule.closed-extension-t0» (X := (sp40)))
private theorem fact1092 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic12 _ _ fact465 («conditional_rule.closed-extension-t-d» (X := (sp11)))
private theorem fact1093 : ¬(T1Space (sp3)) :=
  propLogic3 _ _ fact1092 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp3)))
private theorem fact1094 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic12 _ _ fact472 («conditional_rule.closed-extension-well-filtered» (X := (sp11)))
private theorem fact1095 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic1 _ _ fact1094 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp3)))
private theorem fact1096 : TopologyByExample.PathPreconnectedSpace (sp3) :=
  propLogic5 _ («conditional_rule.closed-extension-path-connected» (X := (sp11)))
private theorem fact1097 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp11)) :=
  have _h2348 : Nonempty (sp19) := condition467
  propLogic25 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp19)))
private theorem fact1098 : ¬(TopologyByExample.ArcConnectedSpace (sp3)) :=
  propLogic24 _ _ fact1097 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp11)))
private theorem fact1099 : ¬(T2Space (sp3)) :=
  propLogic40 _ _ _ fact1096 fact1098 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp3)))
private theorem fact1100 : TopologyByExample.DSpace (sp3) :=
  propLogic2 _ _ fact471 («conditional_rule.closed-extension-d-space» (X := (sp11)))
private theorem fact1101 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic12 _ _ fact473 («conditional_rule.closed-extension-sober» (X := (sp11)))
private theorem fact1102 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic24 _ _ fact474 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp11)))
private theorem fact1103 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic114 _ _ _ fact475 («conditional_rule.closed-extension-scott» (X := (sp11)))
private theorem fact1104 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic12 _ _ fact476 («conditional_rule.closed-extension-b-space» (X := (sp11)))
private theorem fact1105 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic12 _ _ fact477 («conditional_rule.closed-extension-c-space» (X := (sp11)))
private theorem fact1106 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic2 _ _ fact478 («conditional_rule.closed-extension-core-compact» (X := (sp11)))
private theorem fact1107 : CompactSpace (sp3) :=
  propLogic2 _ _ fact479 («conditional_rule.closed-extension-compact» (X := (sp11)))
private theorem fact1108 : LocallyCompactSpace (sp3) :=
  propLogic2 _ _ fact480 («conditional_rule.closed-extension-locally-compact» (X := (sp11)))
private theorem fact1109 : PrespectralSpace (sp3) :=
  propLogic2 _ _ fact481 («conditional_rule.closed-extension-compact-open-basis» (X := (sp11)))
private theorem fact1110 : TopologyByExample.CoherentSpace (sp3) :=
  propLogic2 _ _ fact482 («conditional_rule.closed-extension-coherent» (X := (sp11)))
private theorem fact1111 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic12 _ _ fact483 («conditional_rule.closed-extension-noetherian» (X := (sp11)))
private theorem fact1112 : LocallyPathConnectedSpace (sp3) :=
  propLogic5 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp11)))
private theorem fact1113 : LocallyConnectedSpace (sp3) :=
  propLogic7 _ _ fact1112 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp3)))
private theorem fact1114 : CountablyCompactSpace (sp11) :=
  propLogic5 _ («conditional_rule.open-extension-countably-compact» (X := (sp19)))
private theorem fact1115 : CountablyCompactSpace (sp3) :=
  propLogic2 _ _ fact1114 («conditional_rule.closed-extension-countably-compact» (X := (sp11)))
private theorem fact1116 : ¬(FirstCountableTopology (sp3)) :=
  propLogic12 _ _ fact487 («conditional_rule.closed-extension-first-countable» (X := (sp11)))
private theorem fact1117 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic32 _ _ _ fact1115 fact1116 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp3)))
private theorem fact1118 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic32 _ _ _ fact1113 fact1117 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp3)))
private theorem fact1119 : ¬(Finite (sp3)) :=
  propLogic12 _ _ fact485 («conditional_rule.closed-extension-finite» (X := (sp11)))
private theorem fact1120 : Countable (sp3) :=
  propLogic2 _ _ fact486 («conditional_rule.closed-extension-countable» (X := (sp11)))
private theorem fact1121 : ¬(SecondCountableTopology (sp3)) :=
  propLogic12 _ _ fact488 («conditional_rule.closed-extension-second-countable» (X := (sp11)))
private theorem fact1122 : BaireSpace (sp3) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp11)))
private theorem fact1123 : T0Space (sp3) :=
  propLogic2 _ _ fact490 («conditional_rule.closed-extension-t0» (X := (sp11)))
private theorem fact1124 : TopologyByExample.TDSpace (sp15) :=
  propLogic2 _ _ fact491 («conditional_rule.closed-extension-t-d» (X := (sp30)))
private theorem fact1125 : Countable (sp15) :=
  propLogic2 _ _ fact511 («conditional_rule.closed-extension-countable» (X := (sp30)))
private theorem fact1126 : TopologyByExample.UltraconnectedSpace (sp30) :=
  propLogic5 _ («conditional_rule.open-extension-ultraconnected» (X := (sp40)))
private theorem fact1127 : TopologyByExample.UltraconnectedSpace (sp15) :=
  propLogic2 _ _ fact1126 («conditional_rule.closed-extension-ultraconnected» (X := (sp30)))
private theorem fact1128 : NormalSpace (sp15) :=
  propLogic7 _ _ fact1127 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (sp15)))
private theorem fact1129 : CountablyCompactSpace (sp30) :=
  propLogic5 _ («conditional_rule.open-extension-countably-compact» (X := (sp40)))
private theorem fact1130 : CountablyCompactSpace (sp15) :=
  propLogic2 _ _ fact1129 («conditional_rule.closed-extension-countably-compact» (X := (sp30)))
private theorem fact1131 : ¬(FirstCountableTopology (sp15)) :=
  propLogic12 _ _ fact512 («conditional_rule.closed-extension-first-countable» (X := (sp30)))
private theorem fact1132 : ¬(PerfectlyNormalSpace (sp15)) :=
  propLogic32 _ _ _ fact1130 fact1131 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp15)))
private theorem fact1133 : ¬(T1Space (sp15)) :=
  propLogic11 _ _ _ _ fact1125 fact1128 fact1132 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (sp15)))
private theorem fact1134 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic12 _ _ fact497 («conditional_rule.closed-extension-well-filtered» (X := (sp30)))
private theorem fact1135 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic1 _ _ fact1134 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp15)))
private theorem fact1136 : TopologyByExample.PathPreconnectedSpace (sp15) :=
  propLogic5 _ («conditional_rule.closed-extension-path-connected» (X := (sp30)))
private theorem fact1137 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp30)) :=
  have _h2429 : Nonempty (sp40) := condition492
  propLogic25 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp40)))
private theorem fact1138 : ¬(TopologyByExample.ArcConnectedSpace (sp15)) :=
  propLogic24 _ _ fact1137 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp30)))
private theorem fact1139 : ¬(T2Space (sp15)) :=
  propLogic40 _ _ _ fact1136 fact1138 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp15)))
private theorem fact1140 : TopologyByExample.DSpace (sp15) :=
  propLogic2 _ _ fact496 («conditional_rule.closed-extension-d-space» (X := (sp30)))
private theorem fact1141 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic12 _ _ fact498 («conditional_rule.closed-extension-sober» (X := (sp30)))
private theorem fact1142 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic24 _ _ fact499 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp30)))
private theorem fact1143 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic114 _ _ _ fact500 («conditional_rule.closed-extension-scott» (X := (sp30)))
private theorem fact1144 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic12 _ _ fact501 («conditional_rule.closed-extension-b-space» (X := (sp30)))
private theorem fact1145 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic12 _ _ fact502 («conditional_rule.closed-extension-c-space» (X := (sp30)))
private theorem fact1146 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic2 _ _ fact503 («conditional_rule.closed-extension-core-compact» (X := (sp30)))
private theorem fact1147 : CompactSpace (sp15) :=
  propLogic2 _ _ fact504 («conditional_rule.closed-extension-compact» (X := (sp30)))
private theorem fact1148 : LocallyCompactSpace (sp15) :=
  propLogic2 _ _ fact505 («conditional_rule.closed-extension-locally-compact» (X := (sp30)))
private theorem fact1149 : PrespectralSpace (sp15) :=
  propLogic2 _ _ fact506 («conditional_rule.closed-extension-compact-open-basis» (X := (sp30)))
private theorem fact1150 : TopologyByExample.CoherentSpace (sp15) :=
  propLogic2 _ _ fact507 («conditional_rule.closed-extension-coherent» (X := (sp30)))
private theorem fact1151 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic12 _ _ fact508 («conditional_rule.closed-extension-noetherian» (X := (sp30)))
private theorem fact1152 : LocallyPathConnectedSpace (sp15) :=
  propLogic5 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp30)))
private theorem fact1153 : LocallyConnectedSpace (sp15) :=
  propLogic7 _ _ fact1152 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp15)))
private theorem fact1154 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic32 _ _ _ fact1153 fact1132 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp15)))
private theorem fact1155 : ¬(Finite (sp15)) :=
  propLogic12 _ _ fact510 («conditional_rule.closed-extension-finite» (X := (sp30)))
private theorem fact1156 : ¬(SecondCountableTopology (sp15)) :=
  propLogic12 _ _ fact513 («conditional_rule.closed-extension-second-countable» (X := (sp30)))
private theorem fact1157 : BaireSpace (sp15) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp30)))
private theorem fact1158 : T0Space (sp15) :=
  propLogic2 _ _ fact515 («conditional_rule.closed-extension-t0» (X := (sp30)))
private theorem fact1159 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic17 _ _ fact516 («conditional_rule.closed-extension-t-d» (X := (sp20)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1160 : Nonempty (sp20) := by
  have h2475 : Nonempty TopologyByExample.NatTopScottSpace := condition217
  let : Nonempty TopologyByExample.NatTopScottSpace := h2475
  have h2474 : Nonempty (sp20) := inferInstance
  exact h2474
private theorem fact1161 : ¬(T1Space (sp9)) :=
  have _h2476 : Nonempty (sp20) := condition1160
  propLogic25 _ («conditional_rule.closed-extension-not-t1» (X := (sp20)))
private theorem fact1162 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have _h2479 : Nonempty (sp20) := condition1160
  propLogic25 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp20)))
private theorem fact1163 : ¬(T2Space (sp9)) :=
  have _h2482 : Nonempty (sp20) := condition1160
  propLogic25 _ («conditional_rule.closed-extension-not-t2» (X := (sp20)))
private theorem fact1164 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic17 _ _ fact520 («conditional_rule.closed-extension-d-space» (X := (sp20)))
private theorem fact1165 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic17 _ _ fact521 («conditional_rule.closed-extension-well-filtered» (X := (sp20)))
private theorem fact1166 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic17 _ _ fact522 («conditional_rule.closed-extension-sober» (X := (sp20)))
private theorem fact1167 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic16 _ _ fact523 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp20)))
private theorem fact1168 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic26 _ _ _ fact524 («conditional_rule.closed-extension-scott» (X := (sp20)))
private theorem fact1169 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic17 _ _ fact525 («conditional_rule.closed-extension-b-space» (X := (sp20)))
private theorem fact1170 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic17 _ _ fact526 («conditional_rule.closed-extension-c-space» (X := (sp20)))
private theorem fact1171 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic20 _ _ fact527 («conditional_rule.closed-extension-core-compact» (X := (sp20)))
private theorem fact1172 : CompactSpace (sp9) :=
  propLogic20 _ _ fact528 («conditional_rule.closed-extension-compact» (X := (sp20)))
private theorem fact1173 : LocallyCompactSpace (sp9) :=
  propLogic20 _ _ fact529 («conditional_rule.closed-extension-locally-compact» (X := (sp20)))
private theorem fact1174 : PrespectralSpace (sp9) :=
  propLogic20 _ _ fact530 («conditional_rule.closed-extension-compact-open-basis» (X := (sp20)))
private theorem fact1175 : TopologyByExample.CoherentSpace (sp9) :=
  propLogic20 _ _ fact531 («conditional_rule.closed-extension-coherent» (X := (sp20)))
private theorem fact1176 : TopologicalSpace.NoetherianSpace (sp9) :=
  propLogic20 _ _ fact532 («conditional_rule.closed-extension-noetherian» (X := (sp20)))
private theorem fact1177 : ¬(ZeroDimensionalSpace (sp9)) :=
  have _h2511 : Nonempty (sp20) := condition1160
  propLogic25 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp20)))
private theorem fact1178 : ¬(Finite (sp9)) :=
  propLogic17 _ _ fact534 («conditional_rule.closed-extension-finite» (X := (sp20)))
private theorem fact1179 : Countable (sp9) :=
  propLogic20 _ _ fact535 («conditional_rule.closed-extension-countable» (X := (sp20)))
private theorem fact1180 : ¬(FirstCountableTopology (sp9)) :=
  propLogic17 _ _ fact536 («conditional_rule.closed-extension-first-countable» (X := (sp20)))
private theorem fact1181 : ¬(SecondCountableTopology (sp9)) :=
  propLogic17 _ _ fact537 («conditional_rule.closed-extension-second-countable» (X := (sp20)))
private theorem fact1182 : BaireSpace (sp9) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp20)))
private theorem fact1183 : T0Space (sp9) :=
  propLogic20 _ _ fact539 («conditional_rule.closed-extension-t0» (X := (sp20)))
private theorem fact1184 : TopologyByExample.TDSpace (sp26) :=
  propLogic20 _ _ Shared02.fact797 («conditional_rule.closed-extension-t-d» (X := (sp39)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1185 : Nonempty TopologyByExample.NatUpperSpace := by
  have h2530 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  exact h2530
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1186 : Nonempty (sp39) := by
  have h2529 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h2529
  have h2531 : Nonempty TopologyByExample.NatUpperSpace := condition1185
  let : Nonempty TopologyByExample.NatUpperSpace := h2531
  have h2528 : Nonempty (sp39) := inferInstance
  exact h2528
private theorem fact1187 : ¬(T1Space (sp26)) :=
  have _h2532 : Nonempty (sp39) := condition1186
  propLogic25 _ («conditional_rule.closed-extension-not-t1» (X := (sp39)))
private theorem fact1188 : ¬(TopologyByExample.KCSpace (sp26)) :=
  have _h2535 : Nonempty (sp39) := condition1186
  propLogic25 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp39)))
private theorem fact1189 : ¬(T2Space (sp26)) :=
  have _h2538 : Nonempty (sp39) := condition1186
  propLogic25 _ («conditional_rule.closed-extension-not-t2» (X := (sp39)))
private theorem fact1190 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic17 _ _ Shared03.fact1121 («conditional_rule.closed-extension-d-space» (X := (sp39)))
private theorem fact1191 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic17 _ _ Shared02.fact208 («conditional_rule.closed-extension-well-filtered» (X := (sp39)))
private theorem fact1192 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic17 _ _ Shared02.fact189 («conditional_rule.closed-extension-sober» (X := (sp39)))
private theorem fact1193 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic16 _ _ Shared02.fact784 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp39)))
private theorem fact1194 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic26 _ _ _ Shared02.fact178 («conditional_rule.closed-extension-scott» (X := (sp39)))
private theorem fact1195 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic17 _ _ Shared02.fact97 («conditional_rule.closed-extension-b-space» (X := (sp39)))
private theorem fact1196 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic17 _ _ Shared02.fact102 («conditional_rule.closed-extension-c-space» (X := (sp39)))
private theorem fact1197 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic20 _ _ Shared03.fact1102 («conditional_rule.closed-extension-core-compact» (X := (sp39)))
private theorem fact1198 : CompactSpace (sp26) :=
  propLogic20 _ _ Shared02.fact791 («conditional_rule.closed-extension-compact» (X := (sp39)))
private theorem fact1199 : LocallyCompactSpace (sp26) :=
  propLogic20 _ _ Shared02.fact168 («conditional_rule.closed-extension-locally-compact» (X := (sp39)))
private theorem fact1200 : PrespectralSpace (sp26) :=
  propLogic20 _ _ fact203 («conditional_rule.closed-extension-compact-open-basis» (X := (sp39)))
private theorem fact1201 : TopologyByExample.CoherentSpace (sp26) :=
  propLogic20 _ _ Shared02.fact789 («conditional_rule.closed-extension-coherent» (X := (sp39)))
private theorem fact1202 : TopologicalSpace.NoetherianSpace (sp26) :=
  propLogic20 _ _ Shared02.fact788 («conditional_rule.closed-extension-noetherian» (X := (sp39)))
private theorem fact1203 : ¬(ZeroDimensionalSpace (sp26)) :=
  have _h2567 : Nonempty (sp39) := condition1186
  propLogic25 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp39)))
private theorem fact1204 : ¬(Finite (sp26)) :=
  propLogic17 _ _ Shared02.fact793 («conditional_rule.closed-extension-finite» (X := (sp39)))
private theorem fact1205 : Countable (sp26) :=
  propLogic20 _ _ Shared03.fact1113 («conditional_rule.closed-extension-countable» (X := (sp39)))
private theorem fact1206 : ¬(FirstCountableTopology (sp26)) :=
  propLogic17 _ _ Shared02.fact160 («conditional_rule.closed-extension-first-countable» (X := (sp39)))
private theorem fact1207 : ¬(SecondCountableTopology (sp26)) :=
  propLogic17 _ _ Shared02.fact183 («conditional_rule.closed-extension-second-countable» (X := (sp39)))
private theorem fact1208 : BaireSpace (sp26) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp39)))
private theorem fact1209 : T0Space (sp26) :=
  propLogic20 _ _ Shared03.fact1130 («conditional_rule.closed-extension-t0» (X := (sp39)))
private theorem fact1210 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic17 _ _ Shared03.fact1182 («conditional_rule.closed-extension-t-d» (X := (sp38)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1211 : Nonempty (sp38) := by
  have h2585 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h2585
  have h2586 : Nonempty TopologyByExample.NatTopScottSpace := condition217
  let : Nonempty TopologyByExample.NatTopScottSpace := h2586
  have h2584 : Nonempty (sp38) := inferInstance
  exact h2584
private theorem fact1212 : ¬(T1Space (sp22)) :=
  have _h2587 : Nonempty (sp38) := condition1211
  propLogic25 _ («conditional_rule.closed-extension-not-t1» (X := (sp38)))
private theorem fact1213 : ¬(TopologyByExample.KCSpace (sp22)) :=
  have _h2590 : Nonempty (sp38) := condition1211
  propLogic25 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp38)))
private theorem fact1214 : ¬(T2Space (sp22)) :=
  have _h2593 : Nonempty (sp38) := condition1211
  propLogic25 _ («conditional_rule.closed-extension-not-t2» (X := (sp38)))
private theorem fact1215 : TopologyByExample.DSpace (sp22) :=
  propLogic20 _ _ fact224 («conditional_rule.closed-extension-d-space» (X := (sp38)))
private theorem fact1216 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic17 _ _ fact226 («conditional_rule.closed-extension-well-filtered» (X := (sp38)))
private theorem fact1217 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic17 _ _ fact228 («conditional_rule.closed-extension-sober» (X := (sp38)))
private theorem fact1218 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic16 _ _ Shared03.fact1141 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp38)))
private theorem fact1219 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic26 _ _ _ fact231 («conditional_rule.closed-extension-scott» (X := (sp38)))
private theorem fact1220 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic17 _ _ Shared03.fact1143 («conditional_rule.closed-extension-b-space» (X := (sp38)))
private theorem fact1221 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic17 _ _ Shared03.fact1145 («conditional_rule.closed-extension-c-space» (X := (sp38)))
private theorem fact1222 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic20 _ _ Shared03.fact1157 («conditional_rule.closed-extension-core-compact» (X := (sp38)))
private theorem fact1223 : CompactSpace (sp22) :=
  propLogic20 _ _ Shared03.fact1152 («conditional_rule.closed-extension-compact» (X := (sp38)))
private theorem fact1224 : LocallyCompactSpace (sp22) :=
  propLogic20 _ _ Shared03.fact1171 («conditional_rule.closed-extension-locally-compact» (X := (sp38)))
private theorem fact1225 : PrespectralSpace (sp22) :=
  propLogic20 _ _ Shared00.fact550 («conditional_rule.closed-extension-compact-open-basis» (X := (sp38)))
private theorem fact1226 : TopologyByExample.CoherentSpace (sp22) :=
  propLogic20 _ _ Shared03.fact1149 («conditional_rule.closed-extension-coherent» (X := (sp38)))
private theorem fact1227 : TopologicalSpace.NoetherianSpace (sp22) :=
  propLogic20 _ _ Shared03.fact1148 («conditional_rule.closed-extension-noetherian» (X := (sp38)))
private theorem fact1228 : ¬(ZeroDimensionalSpace (sp22)) :=
  have _h2622 : Nonempty (sp38) := condition1211
  propLogic25 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp38)))
private theorem fact1229 : ¬(Finite (sp22)) :=
  propLogic17 _ _ fact243 («conditional_rule.closed-extension-finite» (X := (sp38)))
private theorem fact1230 : Countable (sp22) :=
  propLogic20 _ _ Shared03.fact1162 («conditional_rule.closed-extension-countable» (X := (sp38)))
private theorem fact1231 : ¬(FirstCountableTopology (sp22)) :=
  propLogic17 _ _ Shared03.fact1169 («conditional_rule.closed-extension-first-countable» (X := (sp38)))
private theorem fact1232 : ¬(SecondCountableTopology (sp22)) :=
  propLogic17 _ _ Shared03.fact1177 («conditional_rule.closed-extension-second-countable» (X := (sp38)))
private theorem fact1233 : BaireSpace (sp22) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp38)))
private theorem fact1234 : T0Space (sp22) :=
  propLogic20 _ _ Shared03.fact1184 («conditional_rule.closed-extension-t0» (X := (sp38)))
private theorem fact1235 : TopologyByExample.TDSpace (sp43) :=
  propLogic20 _ _ Shared03.fact21 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1236 : ¬(T1Space (sp43)) :=
  have _h2639 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1
  propLogic25 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1237 : ¬(TopologyByExample.KCSpace (sp43)) :=
  have _h2642 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1
  propLogic25 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1238 : ¬(T2Space (sp43)) :=
  have _h2645 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1
  propLogic25 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1239 : TopologyByExample.DSpace (sp43) :=
  propLogic20 _ _ Shared03.fact13 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1240 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic17 _ _ Shared03.fact15 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1241 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic17 _ _ Shared03.fact20 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1242 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic16 _ _ Shared03.fact1 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1243 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic26 _ _ _ Shared03.fact18 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1244 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic17 _ _ Shared03.fact3 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1245 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic17 _ _ Shared03.fact2 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1246 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic20 _ _ Shared03.fact10 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1247 : CompactSpace (sp43) :=
  propLogic20 _ _ Shared03.fact7 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1248 : LocallyCompactSpace (sp43) :=
  propLogic20 _ _ Shared03.fact9 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1249 : PrespectralSpace (sp43) :=
  propLogic20 _ _ Shared03.fact8 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1250 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic20 _ _ Shared03.fact6 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1251 : TopologicalSpace.NoetherianSpace (sp43) :=
  propLogic20 _ _ Shared03.fact5 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1252 : ¬(ZeroDimensionalSpace (sp43)) :=
  have _h2674 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1
  propLogic25 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1253 : ¬(Finite (sp43)) :=
  propLogic17 _ _ Shared03.fact14 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1254 : Countable (sp43) :=
  propLogic20 _ _ Shared03.fact11 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1255 : ¬(FirstCountableTopology (sp43)) :=
  propLogic17 _ _ Shared03.fact0 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1256 : ¬(SecondCountableTopology (sp43)) :=
  propLogic17 _ _ Shared03.fact19 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1257 : BaireSpace (sp43) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1258 : T0Space (sp43) :=
  propLogic20 _ _ Shared03.fact22 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1259 : T1Space (ℕ → ℕ) :=
  propLogic20 _ _ Shared00.fact244 («conditional_rule.countable-power-t1» (X := (ℕ)))
private theorem fact1260 : TopologyByExample.TDSpace (ℕ → ℕ) :=
  propLogic7 _ _ fact1259 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (ℕ → ℕ)))
private theorem fact1261 : TopologyByExample.TDSpace (sp60) :=
  propLogic30 _ _ _ fact1260 Shared03.fact404 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1262 : Nonempty (ℕ → ℕ) := by
  have h2695 : Nonempty (ℕ → ℕ) := inferInstance
  exact h2695
private theorem fact1263 : ¬(T1Space (sp60)) :=
  have _h2696 : Nonempty (ℕ → ℕ) := condition1262
  have _h2697 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition130
  propLogic15 _ _ _ Shared03.fact405 («conditional_rule.product-t1» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1264 : ¬(TopologyByExample.KCSpace (sp60)) :=
  have _h2700 : Nonempty (ℕ → ℕ) := condition1262
  have _h2701 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition130
  propLogic74 _ _ _ Shared03.fact399 («conditional_rule.product-kc-space-factors» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1265 : ¬(T2Space (sp60)) :=
  have _h2704 : Nonempty (ℕ → ℕ) := condition1262
  have _h2705 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition130
  propLogic15 _ _ _ Shared03.fact406 («conditional_rule.product-t2» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1266 : TopologyByExample.DSpace (ℕ → ℕ) :=
  propLogic7 _ _ fact1259 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℕ → ℕ)))
private theorem fact1267 : TopologyByExample.DSpace (sp60) :=
  propLogic30 _ _ _ fact1266 Shared03.fact396 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1268 : TopologyByExample.WellFilteredSpace (ℕ → ℕ) :=
  propLogic20 _ _ Shared00.fact253 («conditional_rule.countable-power-well-filtered» (X := (ℕ)))
private theorem fact1269 : TopologyByExample.WellFilteredSpace (sp60) :=
  propLogic30 _ _ _ fact1268 Shared03.fact408 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1270 : TopologyByExample.SoberSpace (ℕ → ℕ) :=
  propLogic20 _ _ Shared00.fact250 («conditional_rule.countable-power-sober» (X := (ℕ)))
private theorem fact1271 : TopologyByExample.SoberSpace (sp60) :=
  propLogic30 _ _ _ fact1270 Shared03.fact402 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1272 : ¬(Subsingleton ℕ) :=
  propLogic3 _ _ Shared03.fact912 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
private theorem fact1273 : ¬(PreconnectedSpace ℕ) :=
  propLogic4 _ _ _ Shared03.fact893 fact1272 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
private theorem fact1274 : ¬(TopologyByExample.PathPreconnectedSpace ℕ) :=
  propLogic3 _ _ fact1273 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℕ)))
private theorem fact1275 : ¬(LocallyPathConnectedSpace (ℕ → ℕ)) :=
  propLogic86 _ _ _ fact1274 («conditional_rule.countable-power-locally-path-connected» (X := (ℕ)))
private theorem fact1276 : ¬(AlexandrovDiscrete (ℕ → ℕ)) :=
  propLogic1 _ _ fact1275 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (ℕ → ℕ)))
private theorem fact1277 : ¬(AlexandrovDiscrete (sp60)) :=
  have _h2730 : Nonempty (ℕ → ℕ) := condition1262
  have _h2731 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition130
  propLogic22 _ _ _ fact1276 («conditional_rule.product-alexandrov» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1278 : ¬(TopologyByExample.ScottTopologySpace (ℕ → ℕ)) :=
  propLogic36 _ _ _ fact1260 fact1276 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (ℕ → ℕ)))
private theorem fact1279 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  have _h2736 : Nonempty (ℕ → ℕ) := condition1262
  have _h2737 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition130
  propLogic75 _ _ _ _ _ fact1278 («conditional_rule.product-scott-transfers» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1280 : ¬(PrespectralSpace (ℕ → ℕ)) :=
  propLogic115 _ _ _ Shared03.fact913 («conditional_rule.countable-power-compact-open-basis» (X := (ℕ)))
private theorem fact1281 : ¬(TopologyByExample.BSpace (ℕ → ℕ)) :=
  propLogic1 _ _ fact1280 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (ℕ → ℕ)))
private theorem fact1282 : ¬(TopologyByExample.BSpace (sp60)) :=
  have _h2744 : Nonempty (ℕ → ℕ) := condition1262
  have _h2745 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition130
  propLogic22 _ _ _ fact1281 («conditional_rule.product-b-space» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1283 : ¬(LocallyCompactSpace (ℕ → ℕ)) :=
  propLogic115 _ _ _ Shared03.fact913 («conditional_rule.countable-power-locally-compact» (X := (ℕ)))
private theorem fact1284 : ¬(TopologyByExample.CSpace (ℕ → ℕ)) :=
  propLogic1 _ _ fact1283 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (ℕ → ℕ)))
private theorem fact1285 : ¬(TopologyByExample.CSpace (sp60)) :=
  have _h2752 : Nonempty (ℕ → ℕ) := condition1262
  have _h2753 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition130
  propLogic22 _ _ _ fact1284 («conditional_rule.product-c-space» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1286 : ¬(TopologyByExample.CoreCompactSpace (ℕ → ℕ)) :=
  propLogic115 _ _ _ Shared03.fact913 («conditional_rule.countable-power-core-compact» (X := (ℕ)))
private theorem fact1287 : ¬(TopologyByExample.CoreCompactSpace (sp60)) :=
  have _h2758 : Nonempty (ℕ → ℕ) := condition1262
  have _h2759 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition130
  propLogic22 _ _ _ fact1286 («conditional_rule.product-core-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1288 : ¬(CompactSpace (ℕ → ℕ)) :=
  propLogic17 _ _ Shared03.fact913 («conditional_rule.countable-power-compact» (X := (ℕ)))
private theorem fact1289 : ¬(CompactSpace (sp60)) :=
  have _h2764 : Nonempty (ℕ → ℕ) := condition1262
  have _h2765 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition130
  propLogic22 _ _ _ fact1288 («conditional_rule.product-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1290 : ¬(LocallyCompactSpace (sp60)) :=
  have _h2768 : Nonempty (ℕ → ℕ) := condition1262
  have _h2769 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition130
  propLogic116 _ _ _ fact1283 («conditional_rule.product-locally-compact-factors» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1291 : ¬(PrespectralSpace (sp60)) :=
  have _h2772 : Nonempty (ℕ → ℕ) := condition1262
  have _h2773 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition130
  propLogic22 _ _ _ fact1280 («conditional_rule.product-compact-open-basis» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1292 : ¬(TopologyByExample.CoherentSpace (sp60)) :=
  have _h2776 : Nonempty (ℕ → ℕ) := condition1262
  have _h2777 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition130
  propLogic68 _ _ _ _ _ Shared03.fact390 («conditional_rule.product-coherent-transfers» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1293 : ¬(TopologicalSpace.NoetherianSpace (ℕ → ℕ)) :=
  propLogic3 _ _ fact1288 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (ℕ → ℕ)))
private theorem fact1294 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  have _h2782 : Nonempty (ℕ → ℕ) := condition1262
  have _h2783 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition130
  propLogic22 _ _ _ fact1293 («conditional_rule.product-noetherian» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1295 : ¬(ZeroDimensionalSpace (sp60)) :=
  have _h2786 : Nonempty (ℕ → ℕ) := condition1262
  have _h2787 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition130
  propLogic15 _ _ _ Shared03.fact409 («conditional_rule.product-zero-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1296 : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → ℕ)) := TopologyByExample.HomeoGroups.baire_not_compactOpenHomeoGroup
private theorem fact1297 : ¬(Finite (ℕ → ℕ)) :=
  propLogic3 _ _ fact1296 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (ℕ → ℕ)))
private theorem fact1298 : ¬(Finite (sp60)) :=
  have _h2792 : Nonempty (ℕ → ℕ) := condition1262
  have _h2793 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition130
  propLogic22 _ _ _ fact1297 («conditional_rule.product-finite» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1299 : ¬(SigmaCompactSpace (ℕ → ℕ)) :=
  propLogic94 _ _ Shared03.fact913 («conditional_rule.countable-power-sigma-compact» (X := (ℕ)))
private theorem fact1300 : ¬(Countable (ℕ → ℕ)) :=
  propLogic1 _ _ fact1299 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ → ℕ)))
private theorem fact1301 : ¬(Countable (sp60)) :=
  have _h2800 : Nonempty (ℕ → ℕ) := condition1262
  have _h2801 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition130
  propLogic22 _ _ _ fact1300 («conditional_rule.product-countable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1302 : FirstCountableTopology (ℕ → ℕ) :=
  propLogic20 _ _ Shared03.fact931 («conditional_rule.countable-power-first-countable» (X := (ℕ)))
private theorem fact1303 : FirstCountableTopology (sp60) :=
  propLogic30 _ _ _ fact1302 Shared03.fact398 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1304 : SecondCountableTopology (ℕ → ℕ) :=
  propLogic20 _ _ Shared03.fact930 («conditional_rule.countable-power-second-countable» (X := (ℕ)))
private theorem fact1305 : SecondCountableTopology (sp60) :=
  propLogic30 _ _ _ fact1304 Shared03.fact401 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1306 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℕ) :=
  propLogic20 _ _ Shared03.fact894 («conditional_rule.countable-power-completely-metrizable» (X := (ℕ)))
private theorem fact1307 : BaireSpace (ℕ → ℕ) :=
  propLogic7 _ _ fact1306 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → ℕ)))
private theorem fact1308 : BaireSpace (sp60) :=
  have _h2816 : Nonempty (ℕ → ℕ) := condition1262
  have _h2817 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition130
  propLogic67 _ _ _ _ _ _ _ fact1307 Shared03.fact393 Shared03.fact408 («conditional_rule.product-baire-transfers» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1309 : T0Space (ℕ → ℕ) :=
  propLogic20 _ _ Shared03.fact948 («conditional_rule.countable-power-t0» (X := (ℕ)))
private theorem fact1310 : T0Space (sp60) :=
  propLogic30 _ _ _ fact1309 Shared03.fact403 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1311 : TopologyByExample.TDSpace (sp64) :=
  propLogic2 _ _ fact1260 («conditional_rule.closed-extension-t-d» (X := (ℕ → ℕ)))
private theorem fact1312 : ¬(T1Space (sp64)) :=
  have _h2826 : Nonempty (ℕ → ℕ) := condition1262
  propLogic25 _ («conditional_rule.closed-extension-not-t1» (X := (ℕ → ℕ)))
private theorem fact1313 : ¬(TopologyByExample.KCSpace (sp64)) :=
  have _h2829 : Nonempty (ℕ → ℕ) := condition1262
  propLogic25 _ («conditional_rule.closed-extension-not-kc-space» (X := (ℕ → ℕ)))
private theorem fact1314 : ¬(T2Space (sp64)) :=
  have _h2832 : Nonempty (ℕ → ℕ) := condition1262
  propLogic25 _ («conditional_rule.closed-extension-not-t2» (X := (ℕ → ℕ)))
private theorem fact1315 : TopologyByExample.DSpace (sp64) :=
  propLogic2 _ _ fact1266 («conditional_rule.closed-extension-d-space» (X := (ℕ → ℕ)))
private theorem fact1316 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic2 _ _ fact1268 («conditional_rule.closed-extension-well-filtered» (X := (ℕ → ℕ)))
private theorem fact1317 : TopologyByExample.SoberSpace (sp64) :=
  propLogic2 _ _ fact1270 («conditional_rule.closed-extension-sober» (X := (ℕ → ℕ)))
private theorem fact1318 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic24 _ _ fact1276 («conditional_rule.closed-extension-alexandrov-reflection» (X := (ℕ → ℕ)))
private theorem fact1319 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic114 _ _ _ fact1278 («conditional_rule.closed-extension-scott» (X := (ℕ → ℕ)))
private theorem fact1320 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic12 _ _ fact1281 («conditional_rule.closed-extension-b-space» (X := (ℕ → ℕ)))
private theorem fact1321 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic12 _ _ fact1284 («conditional_rule.closed-extension-c-space» (X := (ℕ → ℕ)))
private theorem fact1322 : ¬(TopologyByExample.CoreCompactSpace (sp64)) :=
  propLogic12 _ _ fact1286 («conditional_rule.closed-extension-core-compact» (X := (ℕ → ℕ)))
private theorem fact1323 : ¬(CompactSpace (sp64)) :=
  propLogic12 _ _ fact1288 («conditional_rule.closed-extension-compact» (X := (ℕ → ℕ)))
private theorem fact1324 : ¬(LocallyCompactSpace (sp64)) :=
  propLogic12 _ _ fact1283 («conditional_rule.closed-extension-locally-compact» (X := (ℕ → ℕ)))
private theorem fact1325 : ¬(PrespectralSpace (sp64)) :=
  propLogic12 _ _ fact1280 («conditional_rule.closed-extension-compact-open-basis» (X := (ℕ → ℕ)))
private theorem fact1326 : T2Space (ℕ → ℕ) :=
  propLogic20 _ _ Shared03.fact907 («conditional_rule.countable-power-t2» (X := (ℕ)))
private theorem fact1327 : TopologyByExample.KCSpace (ℕ → ℕ) :=
  propLogic7 _ _ fact1326 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℕ → ℕ)))
private theorem fact1328 : TopologyByExample.CoherentSpace (ℕ → ℕ) :=
  propLogic7 _ _ fact1327 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℕ → ℕ)))
private theorem fact1329 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic2 _ _ fact1328 («conditional_rule.closed-extension-coherent» (X := (ℕ → ℕ)))
private theorem fact1330 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic12 _ _ fact1293 («conditional_rule.closed-extension-noetherian» (X := (ℕ → ℕ)))
private theorem fact1331 : ¬(ZeroDimensionalSpace (sp64)) :=
  have _h2867 : Nonempty (ℕ → ℕ) := condition1262
  propLogic25 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (ℕ → ℕ)))
private theorem fact1332 : ¬(Finite (sp64)) :=
  propLogic12 _ _ fact1297 («conditional_rule.closed-extension-finite» (X := (ℕ → ℕ)))
private theorem fact1333 : ¬(Countable (sp64)) :=
  propLogic12 _ _ fact1300 («conditional_rule.closed-extension-countable» (X := (ℕ → ℕ)))
private theorem fact1334 : FirstCountableTopology (sp64) :=
  propLogic2 _ _ fact1302 («conditional_rule.closed-extension-first-countable» (X := (ℕ → ℕ)))
private theorem fact1335 : SecondCountableTopology (sp64) :=
  propLogic2 _ _ fact1304 («conditional_rule.closed-extension-second-countable» (X := (ℕ → ℕ)))
private theorem fact1336 : BaireSpace (sp64) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (ℕ → ℕ)))
private theorem fact1337 : T0Space (sp64) :=
  propLogic2 _ _ fact1309 («conditional_rule.closed-extension-t0» (X := (ℕ → ℕ)))
private theorem fact1338 : TopologyByExample.TDSpace (sp57) :=
  propLogic19 _ _ _ Shared03.fact972 Shared03.fact951 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1339 : ¬(T1Space (sp57)) :=
  propLogic22 _ _ _ Shared03.fact975 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1340 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic22 _ _ _ Shared02.fact1113 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1341 : ¬(T2Space (sp57)) :=
  propLogic22 _ _ _ Shared02.fact1129 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1342 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic15 _ _ _ Shared03.fact884 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1343 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic22 _ _ _ Shared02.fact1133 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1344 : ¬(Finite (sp57)) :=
  propLogic22 _ _ _ Shared02.fact1112 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1345 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic17 _ _ fact545 («conditional_rule.closed-extension-t-d» (X := (sp42)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1346 : Nonempty (sp42) := by
  have h2899 : Nonempty ((ℕ) × (ℕ → Bool)) := condition574
  let : Nonempty ((ℕ) × (ℕ → Bool)) := h2899
  have h2898 : Nonempty (sp42) := inferInstance
  exact h2898
private theorem fact1347 : ¬(T1Space (sp29)) :=
  have _h2900 : Nonempty (sp42) := condition1346
  propLogic25 _ («conditional_rule.closed-extension-not-t1» (X := (sp42)))
private theorem fact1348 : ¬(TopologyByExample.KCSpace (sp29)) :=
  have _h2903 : Nonempty (sp42) := condition1346
  propLogic25 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp42)))
private theorem fact1349 : ¬(T2Space (sp29)) :=
  have _h2906 : Nonempty (sp42) := condition1346
  propLogic25 _ («conditional_rule.closed-extension-not-t2» (X := (sp42)))
private theorem fact1350 : TopologyByExample.DSpace (sp29) :=
  propLogic20 _ _ fact550 («conditional_rule.closed-extension-d-space» (X := (sp42)))
private theorem fact1351 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic17 _ _ fact551 («conditional_rule.closed-extension-well-filtered» (X := (sp42)))
private theorem fact1352 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic17 _ _ fact552 («conditional_rule.closed-extension-sober» (X := (sp42)))
private theorem fact1353 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic16 _ _ fact553 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp42)))
private theorem fact1354 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic26 _ _ _ fact554 («conditional_rule.closed-extension-scott» (X := (sp42)))
private theorem fact1355 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic17 _ _ fact555 («conditional_rule.closed-extension-b-space» (X := (sp42)))
private theorem fact1356 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic17 _ _ fact556 («conditional_rule.closed-extension-c-space» (X := (sp42)))
private theorem fact1357 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic20 _ _ fact557 («conditional_rule.closed-extension-core-compact» (X := (sp42)))
private theorem fact1358 : ¬(CompactSpace (sp29)) :=
  propLogic17 _ _ fact558 («conditional_rule.closed-extension-compact» (X := (sp42)))
private theorem fact1359 : LocallyCompactSpace (sp29) :=
  propLogic20 _ _ fact559 («conditional_rule.closed-extension-locally-compact» (X := (sp42)))
private theorem fact1360 : PrespectralSpace (sp29) :=
  propLogic20 _ _ fact560 («conditional_rule.closed-extension-compact-open-basis» (X := (sp42)))
private theorem fact1361 : TopologyByExample.CoherentSpace (sp29) :=
  propLogic20 _ _ fact561 («conditional_rule.closed-extension-coherent» (X := (sp42)))
private theorem fact1362 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic17 _ _ fact562 («conditional_rule.closed-extension-noetherian» (X := (sp42)))
private theorem fact1363 : ¬(ZeroDimensionalSpace (sp29)) :=
  have _h2935 : Nonempty (sp42) := condition1346
  propLogic25 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp42)))
private theorem fact1364 : ¬(Finite (sp29)) :=
  propLogic17 _ _ fact564 («conditional_rule.closed-extension-finite» (X := (sp42)))
private theorem fact1365 : ¬(Countable (sp29)) :=
  propLogic17 _ _ fact565 («conditional_rule.closed-extension-countable» (X := (sp42)))
private theorem fact1366 : FirstCountableTopology (sp29) :=
  propLogic20 _ _ fact566 («conditional_rule.closed-extension-first-countable» (X := (sp42)))
private theorem fact1367 : SecondCountableTopology (sp29) :=
  propLogic20 _ _ fact567 («conditional_rule.closed-extension-second-countable» (X := (sp42)))
private theorem fact1368 : BaireSpace (sp29) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp42)))
private theorem fact1369 : T0Space (sp29) :=
  propLogic20 _ _ fact569 («conditional_rule.closed-extension-t0» (X := (sp42)))
private theorem fact1370 : TopologyByExample.TDSpace (sp48) :=
  propLogic20 _ _ fact619 («conditional_rule.closed-extension-t-d» (X := (sp63)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1371 : Nonempty (CofiniteTopology ℕ) := by
  have h2954 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2954
  have h2953 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2954
    exact (inferInstance))
  exact h2953
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1372 : Nonempty (sp63) := by
  have h2955 : Nonempty (CofiniteTopology ℕ) := condition1371
  let : Nonempty (CofiniteTopology ℕ) := h2955
  have h2952 : Nonempty (sp63) := inferInstance
  exact h2952
private theorem fact1373 : ¬(T1Space (sp48)) :=
  have _h2956 : Nonempty (sp63) := condition1372
  propLogic25 _ («conditional_rule.closed-extension-not-t1» (X := (sp63)))
private theorem fact1374 : ¬(TopologyByExample.KCSpace (sp48)) :=
  have _h2959 : Nonempty (sp63) := condition1372
  propLogic25 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp63)))
private theorem fact1375 : ¬(T2Space (sp48)) :=
  have _h2962 : Nonempty (sp63) := condition1372
  propLogic25 _ («conditional_rule.closed-extension-not-t2» (X := (sp63)))
private theorem fact1376 : TopologyByExample.DSpace (sp48) :=
  propLogic20 _ _ fact624 («conditional_rule.closed-extension-d-space» (X := (sp63)))
private theorem fact1377 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic17 _ _ fact625 («conditional_rule.closed-extension-well-filtered» (X := (sp63)))
private theorem fact1378 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic17 _ _ fact626 («conditional_rule.closed-extension-sober» (X := (sp63)))
private theorem fact1379 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic16 _ _ fact627 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp63)))
private theorem fact1380 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic26 _ _ _ fact628 («conditional_rule.closed-extension-scott» (X := (sp63)))
private theorem fact1381 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic17 _ _ fact629 («conditional_rule.closed-extension-b-space» (X := (sp63)))
private theorem fact1382 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic17 _ _ fact630 («conditional_rule.closed-extension-c-space» (X := (sp63)))
private theorem fact1383 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic20 _ _ fact631 («conditional_rule.closed-extension-core-compact» (X := (sp63)))
private theorem fact1384 : ¬(CompactSpace (sp48)) :=
  propLogic17 _ _ fact632 («conditional_rule.closed-extension-compact» (X := (sp63)))
private theorem fact1385 : LocallyCompactSpace (sp48) :=
  propLogic20 _ _ fact633 («conditional_rule.closed-extension-locally-compact» (X := (sp63)))
private theorem fact1386 : PrespectralSpace (sp48) :=
  propLogic20 _ _ fact634 («conditional_rule.closed-extension-compact-open-basis» (X := (sp63)))
private theorem fact1387 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic20 _ _ fact635 («conditional_rule.closed-extension-coherent» (X := (sp63)))
private theorem fact1388 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic17 _ _ fact636 («conditional_rule.closed-extension-noetherian» (X := (sp63)))
private theorem fact1389 : ¬(ZeroDimensionalSpace (sp48)) :=
  have _h2991 : Nonempty (sp63) := condition1372
  propLogic25 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp63)))
private theorem fact1390 : ¬(Finite (sp48)) :=
  propLogic17 _ _ fact638 («conditional_rule.closed-extension-finite» (X := (sp63)))
private theorem fact1391 : ¬(Countable (sp48)) :=
  propLogic17 _ _ fact639 («conditional_rule.closed-extension-countable» (X := (sp63)))
private theorem fact1392 : FirstCountableTopology (sp48) :=
  propLogic20 _ _ fact640 («conditional_rule.closed-extension-first-countable» (X := (sp63)))
private theorem fact1393 : SecondCountableTopology (sp48) :=
  propLogic20 _ _ fact641 («conditional_rule.closed-extension-second-countable» (X := (sp63)))
private theorem fact1394 : BaireSpace (sp48) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp63)))
private theorem fact1395 : T0Space (sp48) :=
  propLogic20 _ _ fact643 («conditional_rule.closed-extension-t0» (X := (sp63)))
private theorem fact1396 : ¬(TopologyByExample.TDSpace (sp59)) :=
  propLogic22 _ _ _ Shared03.fact672 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1397 : ¬(T1Space (sp59)) :=
  propLogic22 _ _ _ Shared03.fact1002 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1398 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic22 _ _ _ Shared03.fact993 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1399 : ¬(T2Space (sp59)) :=
  propLogic22 _ _ _ Shared03.fact1004 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1400 : TopologyByExample.DSpace (sp59) :=
  propLogic19 _ _ _ Shared03.fact684 fact549 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1401 : TopologyByExample.WellFilteredSpace ((ℕ) × (ℕ → Bool)) :=
  propLogic18 _ _ _ Shared00.fact253 Shared03.fact903 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (ℕ)) (Y := (ℕ → Bool)))
private theorem fact1402 : TopologyByExample.WellFilteredSpace (sp59) :=
  propLogic19 _ _ _ Shared03.fact686 fact1401 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1403 : TopologyByExample.SoberSpace ((ℕ) × (ℕ → Bool)) :=
  propLogic18 _ _ _ Shared00.fact250 Shared01.fact74 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (ℕ)) (Y := (ℕ → Bool)))
private theorem fact1404 : TopologyByExample.SoberSpace (sp59) :=
  propLogic19 _ _ _ Shared03.fact685 fact1403 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1405 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic22 _ _ _ Shared03.fact673 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1406 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic15 _ _ _ Shared03.fact945 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1407 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic15 _ _ _ Shared03.fact892 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1408 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic15 _ _ _ Shared03.fact905 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1409 : TopologyByExample.CoreCompactSpace (sp59) :=
  propLogic19 _ _ _ Shared03.fact702 Shared03.fact927 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1410 : ¬(CompactSpace (sp59)) :=
  propLogic15 _ _ _ Shared03.fact914 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1411 : LocallyCompactSpace (sp59) :=
  propLogic19 _ _ _ Shared03.fact683 Shared03.fact937 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1412 : PrespectralSpace (sp59) :=
  propLogic19 _ _ _ Shared03.fact698 Shared03.fact923 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1413 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic19 _ _ _ Shared01.fact285 Shared03.fact911 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1414 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic15 _ _ _ Shared03.fact943 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1415 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic22 _ _ _ Shared03.fact1008 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1416 : ¬(Finite (sp59)) :=
  propLogic22 _ _ _ Shared03.fact990 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1417 : ¬(Countable (sp59)) :=
  propLogic15 _ _ _ Shared03.fact929 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1418 : FirstCountableTopology (sp59) :=
  propLogic19 _ _ _ Shared03.fact715 Shared03.fact936 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1419 : SecondCountableTopology (sp59) :=
  propLogic19 _ _ _ Shared03.fact714 Shared03.fact946 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1420 : BaireSpace (sp59) :=
  propLogic19 _ _ _ Shared00.fact401 Shared03.fact904 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1421 : T0Space (sp59) :=
  propLogic19 _ _ _ Shared03.fact671 Shared03.fact952 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1422 : TopologyByExample.WellFilteredSpace (sp61) :=
  propLogic20 _ _ fact1401 («conditional_rule.closed-extension-well-filtered» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact1423 : TopologyByExample.SoberSpace (sp61) :=
  propLogic20 _ _ fact1403 («conditional_rule.closed-extension-sober» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact1424 : BaireSpace (sp61) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact1425 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic17 _ _ fact644 («conditional_rule.closed-extension-t-d» (X := (sp49)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1426 : Nonempty (sp49) := by
  have h3067 : Nonempty (ℕ → Bool) := condition573
  let : Nonempty (ℕ → Bool) := h3067
  have h3066 : Nonempty (sp49) := inferInstance
  exact h3066
private theorem fact1427 : ¬(T1Space (sp32)) :=
  have _h3068 : Nonempty (sp49) := condition1426
  propLogic25 _ («conditional_rule.closed-extension-not-t1» (X := (sp49)))
private theorem fact1428 : ¬(TopologyByExample.KCSpace (sp32)) :=
  have _h3071 : Nonempty (sp49) := condition1426
  propLogic25 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp49)))
private theorem fact1429 : ¬(T2Space (sp32)) :=
  have _h3074 : Nonempty (sp49) := condition1426
  propLogic25 _ («conditional_rule.closed-extension-not-t2» (X := (sp49)))
private theorem fact1430 : TopologyByExample.DSpace (sp32) :=
  propLogic20 _ _ fact648 («conditional_rule.closed-extension-d-space» (X := (sp49)))
private theorem fact1431 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic17 _ _ fact649 («conditional_rule.closed-extension-well-filtered» (X := (sp49)))
private theorem fact1432 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic17 _ _ fact650 («conditional_rule.closed-extension-sober» (X := (sp49)))
private theorem fact1433 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic16 _ _ fact651 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp49)))
private theorem fact1434 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic26 _ _ _ fact652 («conditional_rule.closed-extension-scott» (X := (sp49)))
private theorem fact1435 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic17 _ _ fact653 («conditional_rule.closed-extension-b-space» (X := (sp49)))
private theorem fact1436 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic17 _ _ fact654 («conditional_rule.closed-extension-c-space» (X := (sp49)))
private theorem fact1437 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic20 _ _ fact655 («conditional_rule.closed-extension-core-compact» (X := (sp49)))
private theorem fact1438 : CompactSpace (sp32) :=
  propLogic20 _ _ fact656 («conditional_rule.closed-extension-compact» (X := (sp49)))
private theorem fact1439 : LocallyCompactSpace (sp32) :=
  propLogic20 _ _ fact657 («conditional_rule.closed-extension-locally-compact» (X := (sp49)))
private theorem fact1440 : PrespectralSpace (sp32) :=
  propLogic20 _ _ fact658 («conditional_rule.closed-extension-compact-open-basis» (X := (sp49)))
private theorem fact1441 : TopologyByExample.CoherentSpace (sp32) :=
  propLogic20 _ _ fact659 («conditional_rule.closed-extension-coherent» (X := (sp49)))
private theorem fact1442 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic17 _ _ fact660 («conditional_rule.closed-extension-noetherian» (X := (sp49)))
private theorem fact1443 : ¬(ZeroDimensionalSpace (sp32)) :=
  have _h3103 : Nonempty (sp49) := condition1426
  propLogic25 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp49)))
private theorem fact1444 : ¬(Finite (sp32)) :=
  propLogic17 _ _ fact662 («conditional_rule.closed-extension-finite» (X := (sp49)))
private theorem fact1445 : ¬(Countable (sp32)) :=
  propLogic17 _ _ fact663 («conditional_rule.closed-extension-countable» (X := (sp49)))
private theorem fact1446 : FirstCountableTopology (sp32) :=
  propLogic20 _ _ fact664 («conditional_rule.closed-extension-first-countable» (X := (sp49)))
private theorem fact1447 : SecondCountableTopology (sp32) :=
  propLogic20 _ _ fact665 («conditional_rule.closed-extension-second-countable» (X := (sp49)))
private theorem fact1448 : BaireSpace (sp32) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp49)))
private theorem fact1449 : T0Space (sp32) :=
  propLogic20 _ _ fact667 («conditional_rule.closed-extension-t0» (X := (sp49)))
private theorem fact1450 : TopologyByExample.TDSpace (sp53) :=
  propLogic20 _ _ fact668 («conditional_rule.closed-extension-t-d» (X := (sp66)))
private theorem fact1451 : ¬(T1Space (sp53)) :=
  have _h3120 : Nonempty (sp66) := condition670
  propLogic25 _ («conditional_rule.closed-extension-not-t1» (X := (sp66)))
private theorem fact1452 : ¬(TopologyByExample.KCSpace (sp53)) :=
  have _h3123 : Nonempty (sp66) := condition670
  propLogic25 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp66)))
private theorem fact1453 : ¬(T2Space (sp53)) :=
  have _h3126 : Nonempty (sp66) := condition670
  propLogic25 _ («conditional_rule.closed-extension-not-t2» (X := (sp66)))
private theorem fact1454 : TopologyByExample.DSpace (sp53) :=
  propLogic20 _ _ fact674 («conditional_rule.closed-extension-d-space» (X := (sp66)))
private theorem fact1455 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic17 _ _ fact676 («conditional_rule.closed-extension-well-filtered» (X := (sp66)))
private theorem fact1456 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic17 _ _ fact678 («conditional_rule.closed-extension-sober» (X := (sp66)))
private theorem fact1457 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic16 _ _ fact680 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp66)))
private theorem fact1458 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic26 _ _ _ fact682 («conditional_rule.closed-extension-scott» (X := (sp66)))
private theorem fact1459 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic17 _ _ fact684 («conditional_rule.closed-extension-b-space» (X := (sp66)))
private theorem fact1460 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic17 _ _ fact686 («conditional_rule.closed-extension-c-space» (X := (sp66)))
private theorem fact1461 : TopologyByExample.CoreCompactSpace (sp53) :=
  propLogic20 _ _ fact688 («conditional_rule.closed-extension-core-compact» (X := (sp66)))
private theorem fact1462 : CompactSpace (sp53) :=
  propLogic20 _ _ fact715 («conditional_rule.closed-extension-compact» (X := (sp66)))
private theorem fact1463 : LocallyCompactSpace (sp53) :=
  propLogic20 _ _ fact691 («conditional_rule.closed-extension-locally-compact» (X := (sp66)))
private theorem fact1464 : PrespectralSpace (sp53) :=
  propLogic20 _ _ fact693 («conditional_rule.closed-extension-compact-open-basis» (X := (sp66)))
private theorem fact1465 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic20 _ _ fact695 («conditional_rule.closed-extension-coherent» (X := (sp66)))
private theorem fact1466 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic17 _ _ fact697 («conditional_rule.closed-extension-noetherian» (X := (sp66)))
private theorem fact1467 : ¬(ZeroDimensionalSpace (sp53)) :=
  have _h3155 : Nonempty (sp66) := condition670
  propLogic25 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact1468 : ¬(Finite (sp53)) :=
  propLogic17 _ _ fact700 («conditional_rule.closed-extension-finite» (X := (sp66)))
private theorem fact1469 : ¬(Countable (sp53)) :=
  propLogic17 _ _ fact702 («conditional_rule.closed-extension-countable» (X := (sp66)))
private theorem fact1470 : FirstCountableTopology (sp53) :=
  propLogic20 _ _ fact704 («conditional_rule.closed-extension-first-countable» (X := (sp66)))
private theorem fact1471 : SecondCountableTopology (sp53) :=
  propLogic20 _ _ fact706 («conditional_rule.closed-extension-second-countable» (X := (sp66)))
private theorem fact1472 : BaireSpace (sp53) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp66)))
private theorem fact1473 : T0Space (sp53) :=
  propLogic20 _ _ fact710 («conditional_rule.closed-extension-t0» (X := (sp66)))
private theorem fact1474 : TopologyByExample.TDSpace (sp62) :=
  propLogic2 _ _ Shared03.fact889 («conditional_rule.open-extension-t-d» (X := (ℕ → Bool)))
private theorem fact1475 : ¬(T1Space (sp62)) :=
  have _h3172 : Nonempty (ℕ → Bool) := condition573
  propLogic25 _ («conditional_rule.open-extension-not-t1» (X := (ℕ → Bool)))
private theorem fact1476 : ¬(TopologyByExample.KCSpace (sp62)) :=
  have _h3175 : Nonempty (ℕ → Bool) := condition573
  propLogic25 _ («conditional_rule.open-extension-not-kc-space» (X := (ℕ → Bool)))
private theorem fact1477 : ¬(T2Space (sp62)) :=
  have _h3178 : Nonempty (ℕ → Bool) := condition573
  propLogic25 _ («conditional_rule.open-extension-not-t2» (X := (ℕ → Bool)))
private theorem fact1478 : TopologyByExample.DSpace (sp62) :=
  propLogic2 _ _ Shared01.fact60 («conditional_rule.open-extension-d-space» (X := (ℕ → Bool)))
private theorem fact1479 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic2 _ _ Shared03.fact903 («conditional_rule.open-extension-well-filtered» (X := (ℕ → Bool)))
private theorem fact1480 : TopologyByExample.SoberSpace (sp62) :=
  propLogic2 _ _ Shared01.fact74 («conditional_rule.open-extension-sober» (X := (ℕ → Bool)))
private theorem fact1481 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic12 _ _ Shared03.fact881 («conditional_rule.open-extension-alexandrov» (X := (ℕ → Bool)))
private theorem fact1482 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic12 _ _ Shared03.fact944 («conditional_rule.open-extension-scott» (X := (ℕ → Bool)))
private theorem fact1483 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic12 _ _ Shared03.fact891 («conditional_rule.open-extension-b-space» (X := (ℕ → Bool)))
private theorem fact1484 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic12 _ _ Shared03.fact890 («conditional_rule.open-extension-c-space» (X := (ℕ → Bool)))
private theorem fact1485 : TopologyByExample.CoreCompactSpace (sp62) :=
  propLogic2 _ _ Shared03.fact926 («conditional_rule.open-extension-core-compact» (X := (ℕ → Bool)))
private theorem fact1486 : CompactSpace (sp62) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (ℕ → Bool)))
private theorem fact1487 : LocallyCompactSpace (sp62) :=
  propLogic2 _ _ Shared03.fact900 («conditional_rule.open-extension-locally-compact» (X := (ℕ → Bool)))
private theorem fact1488 : PrespectralSpace (sp62) :=
  propLogic2 _ _ Shared03.fact922 («conditional_rule.open-extension-compact-open-basis» (X := (ℕ → Bool)))
private theorem fact1489 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic2 _ _ Shared01.fact48 («conditional_rule.open-extension-coherent» (X := (ℕ → Bool)))
private theorem fact1490 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic12 _ _ Shared03.fact942 («conditional_rule.open-extension-noetherian» (X := (ℕ → Bool)))
private theorem fact1491 : ¬(ZeroDimensionalSpace (sp62)) :=
  have _h3207 : Nonempty (ℕ → Bool) := condition573
  propLogic25 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (ℕ → Bool)))
private theorem fact1492 : ¬(Finite (sp62)) :=
  propLogic12 _ _ Shared01.fact61 («conditional_rule.open-extension-finite» (X := (ℕ → Bool)))
private theorem fact1493 : ¬(Countable (sp62)) :=
  propLogic12 _ _ Shared03.fact928 («conditional_rule.open-extension-countable» (X := (ℕ → Bool)))
private theorem fact1494 : FirstCountableTopology (sp62) :=
  propLogic2 _ _ Shared03.fact935 («conditional_rule.open-extension-first-countable» (X := (ℕ → Bool)))
private theorem fact1495 : SecondCountableTopology (sp62) :=
  propLogic2 _ _ Shared03.fact941 («conditional_rule.open-extension-second-countable» (X := (ℕ → Bool)))
private theorem fact1496 : BaireSpace (sp62) :=
  propLogic2 _ _ Shared01.fact45 («conditional_rule.open-extension-baire» (X := (ℕ → Bool)))
private theorem fact1497 : T0Space (sp62) :=
  propLogic2 _ _ Shared03.fact940 («conditional_rule.open-extension-t0» (X := (ℕ → Bool)))
private theorem fact1498 : ZeroDimensionalSpace (ℕ → ℕ) :=
  propLogic20 _ _ Shared03.fact915 («conditional_rule.countable-power-zero-dimensional» (X := (ℕ)))
private theorem fact1499 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic20 _ _ Shared02.fact399 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
private theorem fact1500 : ZeroDimensionalSpace ((ℕ) × (ℕ → Bool)) :=
  propLogic18 _ _ _ Shared03.fact915 fact1499 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ)) (Y := (ℕ → Bool)))
private theorem fact1501 : T2Space TopologyByExample.ArensSquare := inferInstance
private theorem fact1502 : T1Space TopologyByExample.ArensSquare :=
  propLogic7 _ _ fact1501 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ArensSquare)))
private theorem fact1503 : T1Space (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) :=
  propLogic20 _ _ fact1502 («conditional_rule.cofinite-point-t1» (X := (TopologyByExample.ArensSquare)))
private theorem fact1504 : TopologyByExample.TDSpace (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) :=
  propLogic7 _ _ fact1503 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))))
private theorem fact1505 : T1Space (ℕ → CofiniteTopology ℕ) :=
  propLogic20 _ _ Shared03.fact750 («conditional_rule.countable-power-t1» (X := (CofiniteTopology ℕ)))
private theorem fact1506 : TopologyByExample.TDSpace (ℕ → CofiniteTopology ℕ) :=
  propLogic7 _ _ fact1505 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (ℕ → CofiniteTopology ℕ)))
private theorem fact1507 : TopologyByExample.TDSpace (sp35) :=
  propLogic80 _ _ _ fact1504 fact1506 («conditional_rule.sum-t-d» (X := (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) (Y := (ℕ → CofiniteTopology ℕ)))
private theorem fact1508 : T1Space (sp35) :=
  propLogic80 _ _ _ fact1503 fact1505 («conditional_rule.sum-t1» (X := (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) (Y := (ℕ → CofiniteTopology ℕ)))
private theorem fact1509 : Countable TopologyByExample.ArensSquare := inferInstance
private theorem fact1510 : SecondCountableTopology TopologyByExample.ArensSquare := inferInstance
private theorem fact1511 : FirstCountableTopology TopologyByExample.ArensSquare :=
  propLogic7 _ _ fact1510 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ArensSquare)))
private theorem fact1512 : FirstCountableTopology (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) :=
  propLogic117 _ _ _ _ fact1509 fact1511 («conditional_rule.cofinite-point-first-countable» (X := (TopologyByExample.ArensSquare)))
private theorem fact1513 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ArensSquare) := TopologyByExample.ArensSquare.not_hasIsolatedPoint
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1514 : Nonempty TopologyByExample.ArensSquare := by
  have h3252 : Nonempty TopologyByExample.ArensSquare := ⟨⟨TopologyByExample.ArensPlane.mk 0 0, TopologyByExample.ArensSquare.isArensSet.left_mem⟩⟩
  exact h3252
private theorem fact1515 : ¬(Subsingleton TopologyByExample.ArensSquare) :=
  have _h3253 : Nonempty TopologyByExample.ArensSquare := condition1514
  propLogic3 _ _ fact1513 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.ArensSquare)))
private theorem fact1516 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ArensSquare) :=
  propLogic118 _ _ _ fact1513 fact1515 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X := (TopologyByExample.ArensSquare)) (h2 := h2))
private theorem fact1517 : ¬(DiscreteTopology TopologyByExample.ArensSquare) :=
  propLogic1 _ _ fact1516 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.ArensSquare)))
private theorem fact1518 : ¬(T2Space (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) :=
  propLogic94 _ _ fact1517 («conditional_rule.cofinite-point-t2» (X := (TopologyByExample.ArensSquare)))
private theorem fact1519 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) :=
  propLogic32 _ _ _ fact1512 fact1518 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))))
private theorem fact1520 : ¬(TopologyByExample.KCSpace (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) :=
  propLogic1 _ _ fact1519 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))))
private theorem fact1521 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic14 _ _ _ fact1520 («conditional_rule.sum-kc-space» (X := (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) (Y := (ℕ → CofiniteTopology ℕ)))
private theorem fact1522 : ¬(T2Space (sp35)) :=
  propLogic14 _ _ _ fact1518 («conditional_rule.sum-t2» (X := (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) (Y := (ℕ → CofiniteTopology ℕ)))
private theorem fact1523 : TopologyByExample.DSpace (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) :=
  propLogic7 _ _ fact1503 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))))
private theorem fact1524 : TopologyByExample.DSpace (ℕ → CofiniteTopology ℕ) :=
  propLogic7 _ _ fact1505 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℕ → CofiniteTopology ℕ)))
private theorem fact1525 : TopologyByExample.DSpace (sp35) :=
  propLogic80 _ _ _ fact1523 fact1524 («conditional_rule.sum-d-space» (X := (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) (Y := (ℕ → CofiniteTopology ℕ)))
private theorem fact1526 : ¬(TopologyByExample.WellFilteredSpace (ℕ → CofiniteTopology ℕ)) :=
  propLogic17 _ _ Shared03.fact785 («conditional_rule.countable-power-well-filtered» (X := (CofiniteTopology ℕ)))
private theorem fact1527 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic28 _ _ _ fact1526 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) (Y := (ℕ → CofiniteTopology ℕ)))
private theorem fact1528 : ¬(TopologyByExample.SoberSpace (ℕ → CofiniteTopology ℕ)) :=
  propLogic17 _ _ Shared03.fact786 («conditional_rule.countable-power-sober» (X := (CofiniteTopology ℕ)))
private theorem fact1529 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic28 _ _ _ fact1528 («conditional_rule.sum-sober» (X := (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) (Y := (ℕ → CofiniteTopology ℕ)))
private theorem fact1530 : T0Space TopologyByExample.ArensSquare :=
  propLogic7 _ _ fact1502 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ArensSquare)))
private theorem fact1531 : ¬(T25Space TopologyByExample.ArensSquare) := TopologyByExample.ArensSquare.not_t25Space
private theorem fact1532 : ¬(TotallySeparatedSpace TopologyByExample.ArensSquare) :=
  propLogic1 _ _ fact1531 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.ArensSquare)))
private theorem fact1533 : ¬(ZeroDimensionalSpace TopologyByExample.ArensSquare) :=
  propLogic13 _ _ _ fact1530 fact1532 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.ArensSquare)))
private theorem fact1534 : ¬(LocallyCompactSpace TopologyByExample.ArensSquare) :=
  propLogic119 _ _ _ _ fact1509 fact1501 fact1533 (fun _ _ _ ↦ «conditional_rule.countable-locally-compact-t2-implies-zero-dimensional» (X := (TopologyByExample.ArensSquare)))
private theorem fact1535 : ¬(LocallyCompactSpace (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) :=
  propLogic17 _ _ fact1534 («conditional_rule.cofinite-point-locally-compact» (X := (TopologyByExample.ArensSquare)))
private theorem fact1536 : ¬(AlexandrovDiscrete (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) :=
  propLogic1 _ _ fact1535 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))))
private theorem fact1537 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic14 _ _ _ fact1536 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) (Y := (ℕ → CofiniteTopology ℕ)))
private theorem fact1538 : Countable (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) :=
  propLogic20 _ _ fact1509 («conditional_rule.cofinite-point-countable» (X := (TopologyByExample.ArensSquare)))
private theorem fact1539 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) :=
  propLogic44 _ _ _ _ fact1538 fact1512 fact1535 (fun _ _ _ ↦ «conditional_rule.countable-first-countable-scott-implies-locally-compact» (X := (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))))
private theorem fact1540 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic14 _ _ _ fact1539 («conditional_rule.sum-scott» (X := (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) (Y := (ℕ → CofiniteTopology ℕ)))
private theorem fact1541 : TopologyByExample.KCSpace TopologyByExample.ArensSquare :=
  propLogic7 _ _ fact1501 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.ArensSquare)))
private theorem fact1542 : ¬(PrespectralSpace TopologyByExample.ArensSquare) :=
  propLogic4 _ _ _ fact1541 fact1533 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.ArensSquare)))
private theorem fact1543 : ¬(PrespectralSpace (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) :=
  propLogic17 _ _ fact1542 («conditional_rule.cofinite-point-compact-open-basis» (X := (TopologyByExample.ArensSquare)))
private theorem fact1544 : ¬(TopologyByExample.BSpace (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) :=
  propLogic1 _ _ fact1543 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))))
private theorem fact1545 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic14 _ _ _ fact1544 («conditional_rule.sum-b-space» (X := (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) (Y := (ℕ → CofiniteTopology ℕ)))
private theorem fact1546 : ¬(TopologyByExample.CSpace (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) :=
  propLogic1 _ _ fact1535 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))))
private theorem fact1547 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic14 _ _ _ fact1546 («conditional_rule.sum-c-space» (X := (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) (Y := (ℕ → CofiniteTopology ℕ)))
private theorem fact1548 : TopologyByExample.SoberSpace TopologyByExample.ArensSquare :=
  propLogic7 _ _ fact1501 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.ArensSquare)))
private theorem fact1549 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.ArensSquare) :=
  propLogic34 _ _ _ fact1548 fact1534 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.ArensSquare)))
private theorem fact1550 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) :=
  propLogic17 _ _ fact1549 («conditional_rule.cofinite-point-core-compact» (X := (TopologyByExample.ArensSquare)))
private theorem fact1551 : ¬(TopologyByExample.CoreCompactSpace (sp35)) :=
  propLogic14 _ _ _ fact1550 («conditional_rule.sum-core-compact» (X := (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) (Y := (ℕ → CofiniteTopology ℕ)))
private theorem fact1552 : CompactSpace (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) :=
  propLogic5 _ («conditional_rule.cofinite-point-compact» (X := (TopologyByExample.ArensSquare)))
private theorem fact1553 : CompactSpace (ℕ → CofiniteTopology ℕ) :=
  propLogic20 _ _ Shared03.fact757 («conditional_rule.countable-power-compact» (X := (CofiniteTopology ℕ)))
private theorem fact1554 : CompactSpace (sp35) :=
  propLogic80 _ _ _ fact1552 fact1553 («conditional_rule.sum-compact» (X := (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) (Y := (ℕ → CofiniteTopology ℕ)))
private theorem fact1555 : ¬(LocallyCompactSpace (sp35)) :=
  propLogic14 _ _ _ fact1535 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) (Y := (ℕ → CofiniteTopology ℕ)))
private theorem fact1556 : ¬(PrespectralSpace (sp35)) :=
  propLogic14 _ _ _ fact1543 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) (Y := (ℕ → CofiniteTopology ℕ)))
private theorem fact1557 : ¬(TopologyByExample.CoherentSpace (ℕ → CofiniteTopology ℕ)) := TopologyByExample.OpenProblemSpaceProperties.countablePower_cofiniteNat_not_coherent
private theorem fact1558 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic28 _ _ _ fact1557 («conditional_rule.sum-coherent» (X := (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) (Y := (ℕ → CofiniteTopology ℕ)))
private theorem fact1559 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) :=
  propLogic3 _ _ fact1543 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))))
private theorem fact1560 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic14 _ _ _ fact1559 («conditional_rule.sum-noetherian» (X := (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) (Y := (ℕ → CofiniteTopology ℕ)))
private theorem fact1561 : T0Space (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) :=
  propLogic20 _ _ fact1530 («conditional_rule.cofinite-point-t0» (X := (TopologyByExample.ArensSquare)))
private theorem fact1562 : ¬(TotallySeparatedSpace (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) :=
  propLogic3 _ _ fact1518 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))))
private theorem fact1563 : ¬(ZeroDimensionalSpace (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) :=
  propLogic13 _ _ _ fact1561 fact1562 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))))
private theorem fact1564 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic14 _ _ _ fact1563 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) (Y := (ℕ → CofiniteTopology ℕ)))
private theorem fact1565 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.ArensSquare) := TopologyByExample.ArensSquare.not_pseudocompactSpace
private theorem fact1566 : ¬(CountablyCompactSpace TopologyByExample.ArensSquare) :=
  propLogic1 _ _ fact1565 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.ArensSquare)))
private theorem fact1567 : ¬(CompactSpace TopologyByExample.ArensSquare) :=
  propLogic1 _ _ fact1566 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ArensSquare)))
private theorem fact1568 : ¬(Finite TopologyByExample.ArensSquare) :=
  propLogic3 _ _ fact1567 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.ArensSquare)))
private theorem fact1569 : ¬(Finite (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) :=
  propLogic17 _ _ fact1568 («conditional_rule.cofinite-point-finite» (X := (TopologyByExample.ArensSquare)))
private theorem fact1570 : ¬(Finite (sp35)) :=
  propLogic14 _ _ _ fact1569 («conditional_rule.sum-finite» (X := (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) (Y := (ℕ → CofiniteTopology ℕ)))
private theorem fact1571 : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → CofiniteTopology ℕ)) :=
  propLogic120 _ _ _ Shared01.fact495 («conditional_rule.countable-power-not-cds-of-not-td» (X := (CofiniteTopology ℕ)))
private theorem fact1572 : ¬(Countable (ℕ → CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact1571 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (ℕ → CofiniteTopology ℕ)))
private theorem fact1573 : ¬(Countable (sp35)) :=
  propLogic28 _ _ _ fact1572 («conditional_rule.sum-countable» (X := (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) (Y := (ℕ → CofiniteTopology ℕ)))
private theorem fact1574 : FirstCountableTopology (ℕ → CofiniteTopology ℕ) :=
  propLogic20 _ _ Shared03.fact773 («conditional_rule.countable-power-first-countable» (X := (CofiniteTopology ℕ)))
private theorem fact1575 : FirstCountableTopology (sp35) :=
  propLogic80 _ _ _ fact1512 fact1574 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) (Y := (ℕ → CofiniteTopology ℕ)))
private theorem fact1576 : SecondCountableTopology (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) :=
  propLogic45 _ _ _ fact1538 fact1512 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))))
private theorem fact1577 : SecondCountableTopology (ℕ → CofiniteTopology ℕ) :=
  propLogic20 _ _ Shared03.fact772 («conditional_rule.countable-power-second-countable» (X := (CofiniteTopology ℕ)))
private theorem fact1578 : SecondCountableTopology (sp35) :=
  propLogic80 _ _ _ fact1576 fact1577 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) (Y := (ℕ → CofiniteTopology ℕ)))
private theorem fact1579 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.ArensSquare)) :=
  propLogic56 _ _ _ _ fact1509 fact1502 fact1513 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (TopologyByExample.ArensSquare)) (h3 := h3))
private theorem fact1580 : ¬(BaireSpace TopologyByExample.ArensSquare) :=
  have _h3374 : Nonempty TopologyByExample.ArensSquare := condition1514
  propLogic1 _ _ fact1579 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.ArensSquare)))
private theorem fact1581 : ¬(BaireSpace (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) :=
  propLogic17 _ _ fact1580 («conditional_rule.cofinite-point-baire» (X := (TopologyByExample.ArensSquare)))
private theorem fact1582 : ¬(BaireSpace (sp35)) :=
  propLogic14 _ _ _ fact1581 («conditional_rule.sum-baire» (X := (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) (Y := (ℕ → CofiniteTopology ℕ)))
private theorem fact1583 : T0Space (ℕ → CofiniteTopology ℕ) :=
  propLogic20 _ _ Shared03.fact790 («conditional_rule.countable-power-t0» (X := (CofiniteTopology ℕ)))
private theorem fact1584 : T0Space (sp35) :=
  propLogic80 _ _ _ fact1561 fact1583 («conditional_rule.sum-t0» (X := (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) (Y := (ℕ → CofiniteTopology ℕ)))
private theorem fact1585 : TopologyByExample.TDSpace (sp16) :=
  propLogic80 _ _ _ fact1507 Shared02.fact408 («conditional_rule.sum-t-d» (X := (sp35)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact1586 : T1Space (sp16) :=
  propLogic80 _ _ _ fact1508 Shared02.fact401 («conditional_rule.sum-t1» (X := (sp35)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact1587 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic14 _ _ _ fact1521 («conditional_rule.sum-kc-space» (X := (sp35)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact1588 : ¬(T2Space (sp16)) :=
  propLogic14 _ _ _ fact1522 («conditional_rule.sum-t2» (X := (sp35)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact1589 : TopologyByExample.DSpace (sp16) :=
  propLogic80 _ _ _ fact1525 Shared02.fact427 («conditional_rule.sum-d-space» (X := (sp35)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact1590 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic14 _ _ _ fact1527 («conditional_rule.sum-well-filtered» (X := (sp35)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact1591 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic14 _ _ _ fact1529 («conditional_rule.sum-sober» (X := (sp35)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact1592 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic28 _ _ _ Shared02.fact407 («conditional_rule.sum-alexandrov» (X := (sp35)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact1593 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic28 _ _ _ Shared02.fact433 («conditional_rule.sum-scott» (X := (sp35)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact1594 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic28 _ _ _ Shared02.fact410 («conditional_rule.sum-b-space» (X := (sp35)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact1595 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic28 _ _ _ Shared02.fact409 («conditional_rule.sum-c-space» (X := (sp35)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact1596 : ¬(TopologyByExample.CoreCompactSpace (sp16)) :=
  propLogic14 _ _ _ fact1551 («conditional_rule.sum-core-compact» (X := (sp35)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact1597 : CompactSpace (sp16) :=
  propLogic80 _ _ _ fact1554 Shared02.fact411 («conditional_rule.sum-compact» (X := (sp35)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact1598 : ¬(LocallyCompactSpace (sp16)) :=
  propLogic14 _ _ _ fact1555 («conditional_rule.sum-locally-compact» (X := (sp35)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact1599 : ¬(PrespectralSpace (sp16)) :=
  propLogic28 _ _ _ Shared02.fact424 («conditional_rule.sum-compact-open-basis» (X := (sp35)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact1600 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic14 _ _ _ fact1558 («conditional_rule.sum-coherent» (X := (sp35)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact1601 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic28 _ _ _ Shared02.fact432 («conditional_rule.sum-noetherian» (X := (sp35)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact1602 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic28 _ _ _ Shared02.fact423 («conditional_rule.sum-zero-dimensional» (X := (sp35)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact1603 : ¬(Finite (sp16)) :=
  propLogic28 _ _ _ Shared02.fact429 («conditional_rule.sum-finite» (X := (sp35)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact1604 : ¬(Countable (sp16)) :=
  propLogic28 _ _ _ Shared02.fact405 («conditional_rule.sum-countable» (X := (sp35)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact1605 : FirstCountableTopology (sp16) :=
  propLogic80 _ _ _ fact1575 Shared02.fact430 («conditional_rule.sum-first-countable» (X := (sp35)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact1606 : ¬(SecondCountableTopology (sp16)) :=
  propLogic28 _ _ _ Shared02.fact428 («conditional_rule.sum-second-countable» (X := (sp35)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact1607 : ¬(BaireSpace (sp16)) :=
  propLogic14 _ _ _ fact1582 («conditional_rule.sum-baire» (X := (sp35)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact1608 : T0Space (sp16) :=
  propLogic80 _ _ _ fact1584 Shared02.fact435 («conditional_rule.sum-t0» (X := (sp35)) (Y := (TopologyByExample.Helly.Space)))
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
theorem witness55 : (TopologyByExample.TDSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨Shared03.fact665, Shared03.fact667, Shared03.fact662, Shared03.fact668, Shared03.fact660, Shared03.fact669, Shared03.fact664, fact10, fact12, fact14, fact16, Shared03.fact659, fact35, Shared03.fact663, Shared03.fact658, Shared03.fact657, fact23, Shared03.fact670, fact26, fact28, Shared03.fact661, fact31, Shared03.fact656⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises55 : Core.studyRow ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (30739 : Nat).testBit i.val) :=
  Core.mk_realises 30739 (dec_true Shared03.fact665) (dec_true Shared03.fact667) (dec_false Shared03.fact662) (dec_false Shared03.fact668) (dec_true Shared03.fact660) (dec_false Shared03.fact669) (dec_false Shared03.fact664) (dec_false fact10) (dec_false fact12) (dec_false fact14) (dec_false fact16) (dec_true Shared03.fact659) (dec_true fact35) (dec_true Shared03.fact663) (dec_true Shared03.fact658) (dec_false Shared03.fact657) (dec_false fact23) (dec_false Shared03.fact670) (dec_false fact26) (dec_false fact28) (dec_false Shared03.fact661) (dec_false fact31) (dec_false Shared03.fact656)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow55 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (30739 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, Shared03.fact666, realises55⟩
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
theorem witness139 : (¬(TopologyByExample.TDSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(FirstCountableTopology (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact84, fact85, fact86, fact87, fact89, fact91, fact93, fact97, fact99, fact101, fact103, fact105, fact107, fact109, fact111, fact112, fact114, fact115, fact117, fact119, fact121, fact123, fact125⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises139 : Core.studyRow (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (524400 : Nat).testBit i.val) :=
  Core.mk_realises 524400 (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_true fact89) (dec_true fact91) (dec_true fact93) (dec_false fact97) (dec_false fact99) (dec_false fact101) (dec_false fact103) (dec_false fact105) (dec_false fact107) (dec_false fact109) (dec_false fact111) (dec_false fact112) (dec_false fact114) (dec_false fact115) (dec_false fact117) (dec_true fact119) (dec_false fact121) (dec_false fact123) (dec_false fact125)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow139 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524400 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact127, realises139⟩
-- 10001110000000000001000: sum(rationals, product(arens-space, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness140 : (TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact129, fact132, fact134, fact136, fact138, fact140, fact142, fact144, fact146, fact148, fact150, fact152, fact154, fact156, fact158, fact160, fact162, fact164, fact166, fact168, fact170, fact172, fact173⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises140 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (524401 : Nat).testBit i.val) :=
  Core.mk_realises 524401 (dec_true fact129) (dec_false fact132) (dec_false fact134) (dec_false fact136) (dec_true fact138) (dec_true fact140) (dec_true fact142) (dec_false fact144) (dec_false fact146) (dec_false fact148) (dec_false fact150) (dec_false fact152) (dec_false fact154) (dec_false fact156) (dec_false fact158) (dec_false fact160) (dec_false fact162) (dec_false fact164) (dec_false fact166) (dec_true fact168) (dec_false fact170) (dec_false fact172) (dec_false fact173)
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
theorem witness156 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) := ⟨Shared03.fact1126, fact200, fact201, fact202, Shared03.fact1123, Shared02.fact210, Shared02.fact191, Shared02.fact91, Shared02.fact180, Shared02.fact99, Shared02.fact104, Shared03.fact1104, Shared02.fact118, Shared02.fact170, fact205, Shared02.fact111, Shared02.fact175, fact206, Shared02.fact157, Shared03.fact1115, Shared02.fact162, Shared02.fact185, fact208⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises156 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (550912 : Nat).testBit i.val) :=
  Core.mk_realises 550912 (dec_false Shared03.fact1126) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_false Shared03.fact1123) (dec_false Shared02.fact210) (dec_false Shared02.fact191) (dec_false Shared02.fact91) (dec_false Shared02.fact180) (dec_false Shared02.fact99) (dec_false Shared02.fact104) (dec_true Shared03.fact1104) (dec_false Shared02.fact118) (dec_true Shared02.fact170) (dec_true fact205) (dec_false Shared02.fact111) (dec_false Shared02.fact175) (dec_false fact206) (dec_false Shared02.fact157) (dec_true Shared03.fact1115) (dec_false Shared02.fact162) (dec_false Shared02.fact185) (dec_false fact208)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow156 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (550912 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))), inferInstance, Shared03.fact1132, realises156⟩
-- 10000000000101100001000: sum(product(khalimsky-line, non-coherent-alexandrov), product(almost-disjoint-noetherian-nat, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness157 : (TopologyByExample.TDSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact209, fact210, fact211, fact212, Shared03.fact1122, Shared02.fact209, Shared02.fact190, fact213, Shared02.fact179, Shared02.fact98, Shared02.fact103, Shared03.fact1103, Shared02.fact117, Shared02.fact169, fact204, Shared02.fact110, Shared02.fact174, fact214, fact215, Shared03.fact1114, Shared02.fact161, Shared02.fact184, fact207⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises157 : Core.studyRow (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (550913 : Nat).testBit i.val) :=
  Core.mk_realises 550913 (dec_true fact209) (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_false Shared03.fact1122) (dec_false Shared02.fact209) (dec_false Shared02.fact190) (dec_false fact213) (dec_false Shared02.fact179) (dec_false Shared02.fact98) (dec_false Shared02.fact103) (dec_true Shared03.fact1103) (dec_false Shared02.fact117) (dec_true Shared02.fact169) (dec_true fact204) (dec_false Shared02.fact110) (dec_false Shared02.fact174) (dec_false fact214) (dec_false fact215) (dec_true Shared03.fact1114) (dec_false Shared02.fact161) (dec_false Shared02.fact184) (dec_false fact207)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow157 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (550913 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))), inferInstance, Shared03.fact1131, realises157⟩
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
theorem witness161 : (¬(TopologyByExample.TDSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨Shared01.fact1196, fact274, fact275, fact276, Shared01.fact1192, Shared00.fact207, Shared00.fact192, Shared00.fact123, Shared00.fact184, Shared00.fact126, Shared00.fact130, Shared01.fact1176, Shared01.fact1169, Shared00.fact176, fact277, Shared00.fact135, Shared00.fact180, fact278, Shared00.fact166, Shared01.fact1185, Shared00.fact169, Shared00.fact187, fact279⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises161 : Core.studyRow (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (555008 : Nat).testBit i.val) :=
  Core.mk_realises 555008 (dec_false Shared01.fact1196) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false Shared01.fact1192) (dec_false Shared00.fact207) (dec_false Shared00.fact192) (dec_false Shared00.fact123) (dec_false Shared00.fact184) (dec_false Shared00.fact126) (dec_false Shared00.fact130) (dec_true Shared01.fact1176) (dec_true Shared01.fact1169) (dec_true Shared00.fact176) (dec_true fact277) (dec_false Shared00.fact135) (dec_false Shared00.fact180) (dec_false fact278) (dec_false Shared00.fact166) (dec_true Shared01.fact1185) (dec_false Shared00.fact169) (dec_false Shared00.fact187) (dec_false fact279)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow161 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (555008 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))), inferInstance, Shared01.fact1200, realises161⟩
-- 10000000000111100001000: sum(poset-two-zeros, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness162 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises162 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (555009 : Nat).testBit i.val) :=
  Core.mk_realises 555009 (dec_true fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_true fact291) (dec_true fact292) (dec_true fact293) (dec_true fact294) (dec_false fact295) (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_true fact299) (dec_false fact300) (dec_false fact301) (dec_false fact302)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow162 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (555009 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))), inferInstance, fact303, realises162⟩
-- 00001000000111100001000: sum(nat-top-scott, product(poset-two-zeros, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness163 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises163 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (555024 : Nat).testBit i.val) :=
  Core.mk_realises 555024 (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_true fact308) (dec_false fact309) (dec_false fact310) (dec_false fact311) (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_true fact315) (dec_true fact317) (dec_true fact318) (dec_true fact319) (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_true fact324) (dec_false fact325) (dec_false fact326) (dec_false fact327)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow163 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (555024 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact328, realises163⟩
-- 10001000000111100001000: product(poset-two-zeros, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness164 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨Shared03.fact1396, Shared03.fact1400, Shared01.fact987, Shared01.fact1006, Shared03.fact1394, Shared01.fact1007, Shared01.fact993, Shared01.fact967, Shared01.fact991, Shared01.fact968, Shared01.fact970, Shared03.fact1392, fact316, Shared01.fact988, Shared01.fact976, Shared01.fact972, Shared01.fact990, Shared01.fact1010, Shared01.fact984, Shared01.fact981, Shared01.fact985, Shared01.fact992, Shared01.fact969⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises164 : Core.studyRow ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (555025 : Nat).testBit i.val) :=
  Core.mk_realises 555025 (dec_true Shared03.fact1396) (dec_false Shared03.fact1400) (dec_false Shared01.fact987) (dec_false Shared01.fact1006) (dec_true Shared03.fact1394) (dec_false Shared01.fact1007) (dec_false Shared01.fact993) (dec_false Shared01.fact967) (dec_false Shared01.fact991) (dec_false Shared01.fact968) (dec_false Shared01.fact970) (dec_true Shared03.fact1392) (dec_true fact316) (dec_true Shared01.fact988) (dec_true Shared01.fact976) (dec_false Shared01.fact972) (dec_false Shared01.fact990) (dec_false Shared01.fact1010) (dec_false Shared01.fact984) (dec_true Shared01.fact981) (dec_false Shared01.fact985) (dec_false Shared01.fact992) (dec_false Shared01.fact969)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow164 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (555025 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, Shared03.fact1398, realises164⟩
-- 00001110000000010001000: sum(nat-top-scott, product(arens-space, rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness175 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) := ⟨fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact354⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises175 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))) = (fun i ↦ (557168 : Nat).testBit i.val) :=
  Core.mk_realises 557168 (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_true fact333) (dec_true fact334) (dec_true fact335) (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_false fact340) (dec_false fact341) (dec_false fact342) (dec_false fact343) (dec_true fact347) (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_true fact351) (dec_false fact352) (dec_false fact353) (dec_false fact354)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow175 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557168 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))), inferInstance, fact355, realises175⟩
-- 10001110000000010001000: sum(rationals, open-extension(arens-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness176 : (TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) := ⟨fact357, fact359, fact361, fact363, fact365, fact367, fact369, fact371, fact373, fact375, fact377, fact379, fact380, fact382, fact384, fact386, fact388, fact390, fact392, fact394, fact396, fact398, fact399⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises176 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))) = (fun i ↦ (557169 : Nat).testBit i.val) :=
  Core.mk_realises 557169 (dec_true fact357) (dec_false fact359) (dec_false fact361) (dec_false fact363) (dec_true fact365) (dec_true fact367) (dec_true fact369) (dec_false fact371) (dec_false fact373) (dec_false fact375) (dec_false fact377) (dec_false fact379) (dec_false fact380) (dec_false fact382) (dec_false fact384) (dec_true fact386) (dec_false fact388) (dec_false fact390) (dec_false fact392) (dec_true fact394) (dec_false fact396) (dec_false fact398) (dec_false fact399)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow176 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557169 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))), inferInstance, fact401, realises176⟩
-- 00000000000101110001000: sum(nat-top-scott, sum(khalimsky-line, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness195 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) := ⟨Shared01.fact356, fact402, fact403, fact404, Shared01.fact324, Shared01.fact369, Shared01.fact354, Shared01.fact272, Shared01.fact346, Shared01.fact277, Shared01.fact282, Shared01.fact311, Shared01.fact297, Shared01.fact338, fact406, Shared01.fact291, Shared01.fact342, fact407, Shared01.fact327, Shared01.fact319, Shared01.fact331, Shared01.fact350, fact409⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises195 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (583680 : Nat).testBit i.val) :=
  Core.mk_realises 583680 (dec_false Shared01.fact356) (dec_false fact402) (dec_false fact403) (dec_false fact404) (dec_false Shared01.fact324) (dec_false Shared01.fact369) (dec_false Shared01.fact354) (dec_false Shared01.fact272) (dec_false Shared01.fact346) (dec_false Shared01.fact277) (dec_false Shared01.fact282) (dec_true Shared01.fact311) (dec_false Shared01.fact297) (dec_true Shared01.fact338) (dec_true fact406) (dec_true Shared01.fact291) (dec_false Shared01.fact342) (dec_false fact407) (dec_false Shared01.fact327) (dec_true Shared01.fact319) (dec_false Shared01.fact331) (dec_false Shared01.fact350) (dec_false fact409)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow195 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (583680 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))), inferInstance, Shared01.fact363, realises195⟩
-- 10000000000101110001000: sum(khalimsky-line, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness196 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact410, fact411, fact412, fact413, Shared02.fact1237, Shared02.fact1245, Shared02.fact1243, fact414, Shared02.fact1241, Shared02.fact1231, Shared02.fact1232, Shared02.fact1235, Shared02.fact1234, Shared02.fact1239, fact405, Shared02.fact1233, Shared02.fact1240, fact415, fact416, Shared02.fact1236, Shared02.fact1238, Shared02.fact1242, fact408⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises196 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (583681 : Nat).testBit i.val) :=
  Core.mk_realises 583681 (dec_true fact410) (dec_false fact411) (dec_false fact412) (dec_false fact413) (dec_false Shared02.fact1237) (dec_false Shared02.fact1245) (dec_false Shared02.fact1243) (dec_false fact414) (dec_false Shared02.fact1241) (dec_false Shared02.fact1231) (dec_false Shared02.fact1232) (dec_true Shared02.fact1235) (dec_false Shared02.fact1234) (dec_true Shared02.fact1239) (dec_true fact405) (dec_true Shared02.fact1233) (dec_false Shared02.fact1240) (dec_false fact415) (dec_false fact416) (dec_true Shared02.fact1236) (dec_false Shared02.fact1238) (dec_false Shared02.fact1242) (dec_false fact408)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow196 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (583681 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))), inferInstance, Shared02.fact1244, realises196⟩
-- 00001000000101110001000: sum(khalimsky-line, product(almost-disjoint-noetherian-nat, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness197 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact438, fact439⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises197 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (583696 : Nat).testBit i.val) :=
  Core.mk_realises 583696 (dec_false fact417) (dec_false fact418) (dec_false fact419) (dec_false fact420) (dec_true fact421) (dec_false fact422) (dec_false fact423) (dec_false fact424) (dec_false fact425) (dec_false fact426) (dec_false fact427) (dec_true fact428) (dec_false fact429) (dec_true fact430) (dec_true fact431) (dec_true fact432) (dec_false fact433) (dec_false fact434) (dec_false fact435) (dec_true fact436) (dec_false fact437) (dec_false fact438) (dec_false fact439)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow197 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (583696 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact440, realises197⟩
-- 10001000000101110001000: sum(khalimsky-line, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness198 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact451, fact452, fact453, fact454, fact455, fact456, fact457, fact458, fact459, fact460, fact461, fact462, fact463⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises198 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (583697 : Nat).testBit i.val) :=
  Core.mk_realises 583697 (dec_true fact441) (dec_false fact442) (dec_false fact443) (dec_false fact444) (dec_true fact445) (dec_false fact446) (dec_false fact447) (dec_false fact448) (dec_false fact449) (dec_false fact450) (dec_false fact451) (dec_true fact452) (dec_false fact453) (dec_true fact454) (dec_true fact455) (dec_true fact456) (dec_false fact457) (dec_false fact458) (dec_false fact459) (dec_true fact460) (dec_false fact461) (dec_false fact462) (dec_false fact463)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow198 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (583697 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact464, realises198⟩
-- 00001000000111110001000: open-extension(sum(khalimsky-line, product(almost-disjoint-noetherian-nat, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness202 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact465, fact468, fact469, fact470, fact471, fact472, fact473, fact474, fact475, fact476, fact477, fact478, fact479, fact480, fact481, fact482, fact483, fact484, fact485, fact486, fact487, fact488, fact489⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises202 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (587792 : Nat).testBit i.val) :=
  Core.mk_realises 587792 (dec_false fact465) (dec_false fact468) (dec_false fact469) (dec_false fact470) (dec_true fact471) (dec_false fact472) (dec_false fact473) (dec_false fact474) (dec_false fact475) (dec_false fact476) (dec_false fact477) (dec_true fact478) (dec_true fact479) (dec_true fact480) (dec_true fact481) (dec_true fact482) (dec_false fact483) (dec_false fact484) (dec_false fact485) (dec_true fact486) (dec_false fact487) (dec_false fact488) (dec_false fact489)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow202 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (587792 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact490, realises202⟩
-- 10001000000111110001000: open-extension(sum(khalimsky-line, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness203 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact491, fact493, fact494, fact495, fact496, fact497, fact498, fact499, fact500, fact501, fact502, fact503, fact504, fact505, fact506, fact507, fact508, fact509, fact510, fact511, fact512, fact513, fact514⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises203 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (587793 : Nat).testBit i.val) :=
  Core.mk_realises 587793 (dec_true fact491) (dec_false fact493) (dec_false fact494) (dec_false fact495) (dec_true fact496) (dec_false fact497) (dec_false fact498) (dec_false fact499) (dec_false fact500) (dec_false fact501) (dec_false fact502) (dec_true fact503) (dec_true fact504) (dec_true fact505) (dec_true fact506) (dec_true fact507) (dec_false fact508) (dec_false fact509) (dec_false fact510) (dec_true fact511) (dec_false fact512) (dec_false fact513) (dec_false fact514)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow203 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (587793 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact515, realises203⟩
-- 00000000000111111001000: sum(nat-top-scott, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness205 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact516, fact517, fact518, fact519, fact520, fact521, fact522, fact523, fact524, fact525, fact526, fact527, fact528, fact529, fact530, fact531, fact532, fact533, fact534, fact535, fact536, fact537, fact538⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises205 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (653312 : Nat).testBit i.val) :=
  Core.mk_realises 653312 (dec_false fact516) (dec_false fact517) (dec_false fact518) (dec_false fact519) (dec_false fact520) (dec_false fact521) (dec_false fact522) (dec_false fact523) (dec_false fact524) (dec_false fact525) (dec_false fact526) (dec_true fact527) (dec_true fact528) (dec_true fact529) (dec_true fact530) (dec_true fact531) (dec_true fact532) (dec_false fact533) (dec_false fact534) (dec_true fact535) (dec_false fact536) (dec_false fact537) (dec_false fact538)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow205 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (653312 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))), inferInstance, fact539, realises205⟩
-- 10000000000111111001000: product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness206 : (TopologyByExample.TDSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := ⟨Shared02.fact797, Shared02.fact798, Shared02.fact795, Shared02.fact801, Shared03.fact1121, Shared02.fact208, Shared02.fact189, Shared02.fact784, Shared02.fact178, Shared02.fact97, Shared02.fact102, Shared03.fact1102, Shared02.fact791, Shared02.fact168, fact203, Shared02.fact789, Shared02.fact788, Shared02.fact804, Shared02.fact793, Shared03.fact1113, Shared02.fact160, Shared02.fact183, Shared02.fact786⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises206 : Core.studyRow ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (653313 : Nat).testBit i.val) :=
  Core.mk_realises 653313 (dec_true Shared02.fact797) (dec_false Shared02.fact798) (dec_false Shared02.fact795) (dec_false Shared02.fact801) (dec_false Shared03.fact1121) (dec_false Shared02.fact208) (dec_false Shared02.fact189) (dec_false Shared02.fact784) (dec_false Shared02.fact178) (dec_false Shared02.fact97) (dec_false Shared02.fact102) (dec_true Shared03.fact1102) (dec_true Shared02.fact791) (dec_true Shared02.fact168) (dec_true fact203) (dec_true Shared02.fact789) (dec_true Shared02.fact788) (dec_false Shared02.fact804) (dec_false Shared02.fact793) (dec_true Shared03.fact1113) (dec_false Shared02.fact160) (dec_false Shared02.fact183) (dec_false Shared02.fact786)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow206 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (653313 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)), inferInstance, Shared03.fact1130, realises206⟩
-- 00001000000111111001000: product(almost-disjoint-noetherian-nat, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness207 : (¬(TopologyByExample.TDSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) := ⟨Shared03.fact1182, fact218, fact220, fact222, fact224, fact226, fact228, Shared03.fact1141, fact231, Shared03.fact1143, Shared03.fact1145, Shared03.fact1157, Shared03.fact1152, Shared03.fact1171, Shared00.fact550, Shared03.fact1149, Shared03.fact1148, fact241, fact243, Shared03.fact1162, Shared03.fact1169, Shared03.fact1177, Shared00.fact549⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises207 : Core.studyRow ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (653328 : Nat).testBit i.val) :=
  Core.mk_realises 653328 (dec_false Shared03.fact1182) (dec_false fact218) (dec_false fact220) (dec_false fact222) (dec_true fact224) (dec_false fact226) (dec_false fact228) (dec_false Shared03.fact1141) (dec_false fact231) (dec_false Shared03.fact1143) (dec_false Shared03.fact1145) (dec_true Shared03.fact1157) (dec_true Shared03.fact1152) (dec_true Shared03.fact1171) (dec_true Shared00.fact550) (dec_true Shared03.fact1149) (dec_true Shared03.fact1148) (dec_false fact241) (dec_false fact243) (dec_true Shared03.fact1162) (dec_false Shared03.fact1169) (dec_false Shared03.fact1177) (dec_false Shared00.fact549)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow207 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (653328 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)), inferInstance, Shared03.fact1184, realises207⟩
-- 10001000000111111001000: open-extension(almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness208 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨Shared01.fact683, Shared01.fact685, Shared01.fact678, Shared01.fact686, Shared01.fact675, Shared01.fact687, Shared01.fact682, Shared01.fact665, Shared01.fact680, Shared01.fact666, Shared01.fact669, Shared01.fact673, fact540, Shared01.fact679, Shared01.fact672, Shared01.fact671, fact541, Shared01.fact688, Shared01.fact676, Shared01.fact674, Shared01.fact677, Shared01.fact681, Shared01.fact668⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises208 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (653329 : Nat).testBit i.val) :=
  Core.mk_realises 653329 (dec_true Shared01.fact683) (dec_false Shared01.fact685) (dec_false Shared01.fact678) (dec_false Shared01.fact686) (dec_true Shared01.fact675) (dec_false Shared01.fact687) (dec_false Shared01.fact682) (dec_false Shared01.fact665) (dec_false Shared01.fact680) (dec_false Shared01.fact666) (dec_false Shared01.fact669) (dec_true Shared01.fact673) (dec_true fact540) (dec_true Shared01.fact679) (dec_true Shared01.fact672) (dec_true Shared01.fact671) (dec_true fact541) (dec_false Shared01.fact688) (dec_false Shared01.fact676) (dec_true Shared01.fact674) (dec_false Shared01.fact677) (dec_false Shared01.fact681) (dec_false Shared01.fact668)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow208 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (653329 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, Shared01.fact684, realises208⟩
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
theorem witness210 : (TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) × (ℚ))) ∧ (T1Space ((TopologyByExample.ArensSpace) × (ℚ))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) × (ℚ))) ∧ (T2Space ((TopologyByExample.ArensSpace) × (ℚ))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ArensSpace) × (ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) × (ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) × (ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) × (ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.ArensSpace) × (ℚ))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (Countable ((TopologyByExample.ArensSpace) × (ℚ))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(BaireSpace ((TopologyByExample.ArensSpace) × (ℚ)))) := ⟨fact542, fact543, fact345, fact344, fact88, fact90, fact92, fact96, fact98, fact100, fact102, fact104, fact106, fact108, fact110, fact346, fact113, fact544, fact116, fact118, fact120, fact122, fact124⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises210 : Core.studyRow ((TopologyByExample.ArensSpace) × (ℚ)) = (fun i ↦ (688255 : Nat).testBit i.val) :=
  Core.mk_realises 688255 (dec_true fact542) (dec_true fact543) (dec_true fact345) (dec_true fact344) (dec_true fact88) (dec_true fact90) (dec_true fact92) (dec_false fact96) (dec_false fact98) (dec_false fact100) (dec_false fact102) (dec_false fact104) (dec_false fact106) (dec_false fact108) (dec_false fact110) (dec_true fact346) (dec_false fact113) (dec_true fact544) (dec_false fact116) (dec_true fact118) (dec_false fact120) (dec_false fact122) (dec_false fact124)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow210 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (688255 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) × (ℚ)), inferInstance, fact126, realises210⟩
-- 00001000000101110000110: sum(product(discrete-naturals, cantor-set), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness405 : (¬(TopologyByExample.TDSpace (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact545, fact546, fact547, fact548, fact550, fact551, fact552, fact553, fact554, fact555, fact556, fact557, fact558, fact559, fact560, fact561, fact562, fact563, fact564, fact565, fact566, fact567, fact568⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises405 : Core.studyRow (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3205136 : Nat).testBit i.val) :=
  Core.mk_realises 3205136 (dec_false fact545) (dec_false fact546) (dec_false fact547) (dec_false fact548) (dec_true fact550) (dec_false fact551) (dec_false fact552) (dec_false fact553) (dec_false fact554) (dec_false fact555) (dec_false fact556) (dec_true fact557) (dec_false fact558) (dec_true fact559) (dec_true fact560) (dec_true fact561) (dec_false fact562) (dec_false fact563) (dec_false fact564) (dec_false fact565) (dec_true fact566) (dec_true fact567) (dec_false fact568)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow405 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3205136 : Nat).testBit i.val) :=
  ⟨(((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact569, realises405⟩
-- 10001000000101110000110: sum(cofinite-naturals, closed-extension(product(discrete-naturals, cantor-set)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness406 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (¬(T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))))) ∧ (¬(Countable ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))))) := ⟨fact571, fact576, fact578, fact580, fact582, fact583, fact584, fact586, fact588, fact590, fact592, fact594, fact596, fact598, fact600, fact602, fact604, fact606, fact609, fact611, fact613, fact615, fact616⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises406 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))) = (fun i ↦ (3205137 : Nat).testBit i.val) :=
  Core.mk_realises 3205137 (dec_true fact571) (dec_false fact576) (dec_false fact578) (dec_false fact580) (dec_true fact582) (dec_false fact583) (dec_false fact584) (dec_false fact586) (dec_false fact588) (dec_false fact590) (dec_false fact592) (dec_true fact594) (dec_false fact596) (dec_true fact598) (dec_true fact600) (dec_true fact602) (dec_false fact604) (dec_false fact606) (dec_false fact609) (dec_false fact611) (dec_true fact613) (dec_true fact615) (dec_false fact616)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow406 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3205137 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))), inferInstance, fact618, realises406⟩
-- 11001000000101110000110: sum(cofinite-naturals, product(discrete-naturals, cantor-set))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness407 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(Countable ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) := ⟨fact619, fact621, fact622, fact623, fact624, fact625, fact626, fact627, fact628, fact629, fact630, fact631, fact632, fact633, fact634, fact635, fact636, fact637, fact638, fact639, fact640, fact641, fact642⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises407 : Core.studyRow ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))) = (fun i ↦ (3205139 : Nat).testBit i.val) :=
  Core.mk_realises 3205139 (dec_true fact619) (dec_true fact621) (dec_false fact622) (dec_false fact623) (dec_true fact624) (dec_false fact625) (dec_false fact626) (dec_false fact627) (dec_false fact628) (dec_false fact629) (dec_false fact630) (dec_true fact631) (dec_false fact632) (dec_true fact633) (dec_true fact634) (dec_true fact635) (dec_false fact636) (dec_false fact637) (dec_false fact638) (dec_false fact639) (dec_true fact640) (dec_true fact641) (dec_false fact642)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow407 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3205139 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))), inferInstance, fact643, realises407⟩
-- 00001000000111110000110: sum(cantor-set, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness413 : (¬(TopologyByExample.TDSpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact644, fact645, fact646, fact647, fact648, fact649, fact650, fact651, fact652, fact653, fact654, fact655, fact656, fact657, fact658, fact659, fact660, fact661, fact662, fact663, fact664, fact665, fact666⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises413 : Core.studyRow ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3209232 : Nat).testBit i.val) :=
  Core.mk_realises 3209232 (dec_false fact644) (dec_false fact645) (dec_false fact646) (dec_false fact647) (dec_true fact648) (dec_false fact649) (dec_false fact650) (dec_false fact651) (dec_false fact652) (dec_false fact653) (dec_false fact654) (dec_true fact655) (dec_true fact656) (dec_true fact657) (dec_true fact658) (dec_true fact659) (dec_false fact660) (dec_false fact661) (dec_false fact662) (dec_false fact663) (dec_true fact664) (dec_true fact665) (dec_false fact666)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow413 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3209232 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact667, realises413⟩
-- 10001000000111110000110: open-extension(sum(cantor-set, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness414 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) := ⟨fact669, fact671, fact672, fact673, fact675, fact677, fact679, fact681, fact683, fact685, fact687, fact689, fact690, fact692, fact694, fact696, fact698, fact699, fact701, fact703, fact705, fact707, fact709⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises414 : Core.studyRow (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (3209233 : Nat).testBit i.val) :=
  Core.mk_realises 3209233 (dec_true fact669) (dec_false fact671) (dec_false fact672) (dec_false fact673) (dec_true fact675) (dec_false fact677) (dec_false fact679) (dec_false fact681) (dec_false fact683) (dec_false fact685) (dec_false fact687) (dec_true fact689) (dec_true fact690) (dec_true fact692) (dec_true fact694) (dec_true fact696) (dec_false fact698) (dec_false fact699) (dec_false fact701) (dec_false fact703) (dec_true fact705) (dec_true fact707) (dec_false fact709)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow414 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3209233 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))), inferInstance, fact711, realises414⟩
-- 11001000000111110000110: sum(cantor-set, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness415 : (TopologyByExample.TDSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))) ∧ (PrespectralSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) := ⟨fact668, fact712, fact713, fact714, fact674, fact676, fact678, fact680, fact682, fact684, fact686, fact688, fact715, fact691, fact693, fact695, fact697, fact716, fact700, fact702, fact704, fact706, fact708⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises415 : Core.studyRow ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3209235 : Nat).testBit i.val) :=
  Core.mk_realises 3209235 (dec_true fact668) (dec_true fact712) (dec_false fact713) (dec_false fact714) (dec_true fact674) (dec_false fact676) (dec_false fact678) (dec_false fact680) (dec_false fact682) (dec_false fact684) (dec_false fact686) (dec_true fact688) (dec_true fact715) (dec_true fact691) (dec_true fact693) (dec_true fact695) (dec_false fact697) (dec_false fact716) (dec_false fact700) (dec_false fact702) (dec_true fact704) (dec_true fact706) (dec_false fact708)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow415 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3209235 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (CofiniteTopology ℕ)), inferInstance, fact710, realises415⟩
-- 11001000000111110000001: sum(cantor-set, cofinite-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness651 : (TopologyByExample.TDSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℝ))) ∧ (T1Space ((ℕ → Bool) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(T2Space ((ℕ → Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((ℕ → Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ → Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℝ))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℝ))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℝ))) ∧ (PrespectralSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℝ))) ∧ (TopologyByExample.CoherentSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Finite ((ℕ → Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((ℕ → Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (BaireSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℝ))) := ⟨fact717, fact718, fact719, fact720, fact721, fact722, fact723, fact724, fact725, fact726, fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact736, fact737, fact738, fact739⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises651 : Core.studyRow ((ℕ → Bool) ⊕ (CofiniteTopology ℝ)) = (fun i ↦ (4257811 : Nat).testBit i.val) :=
  Core.mk_realises 4257811 (dec_true fact717) (dec_true fact718) (dec_false fact719) (dec_false fact720) (dec_true fact721) (dec_false fact722) (dec_false fact723) (dec_false fact724) (dec_false fact725) (dec_false fact726) (dec_false fact727) (dec_true fact728) (dec_true fact729) (dec_true fact730) (dec_true fact731) (dec_true fact732) (dec_false fact733) (dec_false fact734) (dec_false fact735) (dec_false fact736) (dec_false fact737) (dec_false fact738) (dec_true fact739)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow651 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4257811 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (CofiniteTopology ℝ)), inferInstance, fact740, realises651⟩
-- 10000000000000000001001: sum(arens-space, product(closed-ray-bounded-rationals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness674 : (TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact741, fact742, fact743, fact744, fact745, fact746, fact747, fact748, fact749, fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises674 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (4718593 : Nat).testBit i.val) :=
  Core.mk_realises 4718593 (dec_true fact741) (dec_false fact742) (dec_false fact743) (dec_false fact744) (dec_false fact745) (dec_false fact746) (dec_false fact747) (dec_false fact748) (dec_false fact749) (dec_false fact750) (dec_false fact751) (dec_false fact752) (dec_false fact753) (dec_false fact754) (dec_false fact755) (dec_false fact756) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_true fact760) (dec_false fact761) (dec_false fact762) (dec_true fact763)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow674 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718593 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact764, realises674⟩
-- 00001110000000000001001: sum(arens-space, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness679 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact787⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises679 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (4718704 : Nat).testBit i.val) :=
  Core.mk_realises 4718704 (dec_false fact765) (dec_false fact766) (dec_false fact767) (dec_false fact768) (dec_true fact769) (dec_true fact770) (dec_true fact771) (dec_false fact772) (dec_false fact773) (dec_false fact774) (dec_false fact775) (dec_false fact776) (dec_false fact777) (dec_false fact778) (dec_false fact779) (dec_false fact780) (dec_false fact781) (dec_false fact782) (dec_false fact783) (dec_true fact784) (dec_false fact785) (dec_false fact786) (dec_true fact787)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow679 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718704 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact788, realises679⟩
-- 10001110000000000001001: product(arens-space, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness680 : (TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact128, fact131, fact133, fact135, fact137, fact139, fact141, fact143, fact145, fact147, fact149, fact151, fact153, fact155, fact157, fact159, fact161, fact163, fact165, fact167, fact169, fact171, fact789⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises680 : Core.studyRow ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4718705 : Nat).testBit i.val) :=
  Core.mk_realises 4718705 (dec_true fact128) (dec_false fact131) (dec_false fact133) (dec_false fact135) (dec_true fact137) (dec_true fact139) (dec_true fact141) (dec_false fact143) (dec_false fact145) (dec_false fact147) (dec_false fact149) (dec_false fact151) (dec_false fact153) (dec_false fact155) (dec_false fact157) (dec_false fact159) (dec_false fact161) (dec_false fact163) (dec_false fact165) (dec_true fact167) (dec_false fact169) (dec_false fact171) (dec_true fact789)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow680 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718705 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact174, realises680⟩
-- 11001110000000000001001: sum(arens-space, two-limit-sequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness681 : (TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (T1Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T2Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (Countable ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (BaireSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence))) := ⟨fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact806, fact807, fact808, fact809, fact810, fact811, fact812⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises681 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)) = (fun i ↦ (4718707 : Nat).testBit i.val) :=
  Core.mk_realises 4718707 (dec_true fact790) (dec_true fact791) (dec_false fact792) (dec_false fact793) (dec_true fact794) (dec_true fact795) (dec_true fact796) (dec_false fact797) (dec_false fact798) (dec_false fact799) (dec_false fact800) (dec_false fact801) (dec_false fact802) (dec_false fact803) (dec_false fact804) (dec_false fact805) (dec_false fact806) (dec_false fact807) (dec_false fact808) (dec_true fact809) (dec_false fact810) (dec_false fact811) (dec_true fact812)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow681 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718707 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)), inferInstance, fact813, realises681⟩
-- 00000000000101100001001: closed-extension(sum(nat-top-scott, sum(product(khalimsky-line, non-coherent-alexandrov), product(almost-disjoint-noetherian-nat, nat-upper-alexandrov))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness695 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) := ⟨Shared03.fact1127, Shared03.fact1139, Shared02.fact166, Shared02.fact207, Shared03.fact1124, Shared02.fact211, Shared02.fact192, Shared02.fact92, Shared02.fact181, Shared02.fact100, Shared02.fact105, Shared03.fact1105, Shared02.fact119, Shared02.fact171, fact814, Shared02.fact112, Shared02.fact176, Shared02.fact212, Shared02.fact158, Shared03.fact1116, Shared02.fact163, Shared02.fact186, Shared03.fact1096⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises695 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) = (fun i ↦ (4745216 : Nat).testBit i.val) :=
  Core.mk_realises 4745216 (dec_false Shared03.fact1127) (dec_false Shared03.fact1139) (dec_false Shared02.fact166) (dec_false Shared02.fact207) (dec_false Shared03.fact1124) (dec_false Shared02.fact211) (dec_false Shared02.fact192) (dec_false Shared02.fact92) (dec_false Shared02.fact181) (dec_false Shared02.fact100) (dec_false Shared02.fact105) (dec_true Shared03.fact1105) (dec_false Shared02.fact119) (dec_true Shared02.fact171) (dec_true fact814) (dec_false Shared02.fact112) (dec_false Shared02.fact176) (dec_false Shared02.fact212) (dec_false Shared02.fact158) (dec_true Shared03.fact1116) (dec_false Shared02.fact163) (dec_false Shared02.fact186) (dec_true Shared03.fact1096)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow695 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4745216 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))), inferInstance, Shared03.fact1133, realises695⟩
-- 10000000000101100001001: closed-extension(sum(product(khalimsky-line, non-coherent-alexandrov), product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness696 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact815, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises696 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4745217 : Nat).testBit i.val) :=
  Core.mk_realises 4745217 (dec_true fact815) (dec_false fact818) (dec_false fact819) (dec_false fact820) (dec_false fact821) (dec_false fact822) (dec_false fact823) (dec_false fact824) (dec_false fact825) (dec_false fact826) (dec_false fact827) (dec_true fact828) (dec_false fact829) (dec_true fact830) (dec_true fact831) (dec_false fact832) (dec_false fact833) (dec_false fact834) (dec_false fact835) (dec_true fact836) (dec_false fact837) (dec_false fact838) (dec_true fact839)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow696 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4745217 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact840, realises696⟩
-- 00001000000101100001001: closed-extension(sum(product(khalimsky-line, non-coherent-alexandrov), product(almost-disjoint-noetherian-nat, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness697 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact841, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856, fact857, fact858, fact859, fact860, fact861, fact862, fact863, fact864⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises697 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (4745232 : Nat).testBit i.val) :=
  Core.mk_realises 4745232 (dec_false fact841) (dec_false fact843) (dec_false fact844) (dec_false fact845) (dec_true fact846) (dec_false fact847) (dec_false fact848) (dec_false fact849) (dec_false fact850) (dec_false fact851) (dec_false fact852) (dec_true fact853) (dec_false fact854) (dec_true fact855) (dec_true fact856) (dec_false fact857) (dec_false fact858) (dec_false fact859) (dec_false fact860) (dec_true fact861) (dec_false fact862) (dec_false fact863) (dec_true fact864)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow697 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4745232 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact865, realises697⟩
-- 10001000000101100001001: closed-extension(sum(khalimsky-line, product(poset-two-zeros, almost-disjoint-noetherian-nat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness698 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact866, fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises698 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) = (fun i ↦ (4745233 : Nat).testBit i.val) :=
  Core.mk_realises 4745233 (dec_true fact866) (dec_false fact868) (dec_false fact869) (dec_false fact870) (dec_true fact871) (dec_false fact872) (dec_false fact873) (dec_false fact874) (dec_false fact875) (dec_false fact876) (dec_false fact877) (dec_true fact878) (dec_false fact879) (dec_true fact880) (dec_true fact881) (dec_false fact882) (dec_false fact883) (dec_false fact884) (dec_false fact885) (dec_true fact886) (dec_false fact887) (dec_false fact888) (dec_true fact889)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow698 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4745233 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))), inferInstance, fact890, realises698⟩
-- 00000000000111100001001: closed-extension(sum(product(poset-two-zeros, nat-top-scott), product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness699 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨Shared01.fact1197, Shared01.fact1209, Shared00.fact173, Shared00.fact205, Shared01.fact1193, Shared00.fact208, Shared00.fact193, Shared00.fact124, Shared00.fact185, Shared00.fact127, Shared00.fact131, Shared01.fact1177, Shared01.fact1170, Shared00.fact177, fact891, Shared00.fact136, Shared00.fact181, Shared00.fact209, Shared00.fact167, Shared01.fact1186, Shared00.fact170, Shared00.fact188, Shared01.fact1159⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises699 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4749312 : Nat).testBit i.val) :=
  Core.mk_realises 4749312 (dec_false Shared01.fact1197) (dec_false Shared01.fact1209) (dec_false Shared00.fact173) (dec_false Shared00.fact205) (dec_false Shared01.fact1193) (dec_false Shared00.fact208) (dec_false Shared00.fact193) (dec_false Shared00.fact124) (dec_false Shared00.fact185) (dec_false Shared00.fact127) (dec_false Shared00.fact131) (dec_true Shared01.fact1177) (dec_true Shared01.fact1170) (dec_true Shared00.fact177) (dec_true fact891) (dec_false Shared00.fact136) (dec_false Shared00.fact181) (dec_false Shared00.fact209) (dec_false Shared00.fact167) (dec_true Shared01.fact1186) (dec_false Shared00.fact170) (dec_false Shared00.fact188) (dec_true Shared01.fact1159)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow699 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4749312 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))), inferInstance, Shared01.fact1201, realises699⟩
-- 10000000000111100001001: closed-extension(sum(poset-two-zeros, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness700 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact892, fact895, fact896, fact897, fact898, fact899, fact900, fact901, fact902, fact903, fact904, fact905, fact906, fact907, fact908, fact909, fact910, fact911, fact912, fact913, fact914, fact915, fact916⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises700 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4749313 : Nat).testBit i.val) :=
  Core.mk_realises 4749313 (dec_true fact892) (dec_false fact895) (dec_false fact896) (dec_false fact897) (dec_false fact898) (dec_false fact899) (dec_false fact900) (dec_false fact901) (dec_false fact902) (dec_false fact903) (dec_false fact904) (dec_true fact905) (dec_true fact906) (dec_true fact907) (dec_true fact908) (dec_false fact909) (dec_false fact910) (dec_false fact911) (dec_false fact912) (dec_true fact913) (dec_false fact914) (dec_false fact915) (dec_true fact916)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow700 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4749313 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact917, realises700⟩
-- 00001000000111100001001: closed-extension(sum(nat-top-scott, product(poset-two-zeros, almost-disjoint-noetherian-nat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness701 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact918, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact931, fact932, fact933, fact934, fact935, fact936, fact937, fact938, fact939, fact940, fact941⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises701 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) = (fun i ↦ (4749328 : Nat).testBit i.val) :=
  Core.mk_realises 4749328 (dec_false fact918) (dec_false fact920) (dec_false fact921) (dec_false fact922) (dec_true fact923) (dec_false fact924) (dec_false fact925) (dec_false fact926) (dec_false fact927) (dec_false fact928) (dec_false fact929) (dec_true fact930) (dec_true fact931) (dec_true fact932) (dec_true fact933) (dec_false fact934) (dec_false fact935) (dec_false fact936) (dec_false fact937) (dec_true fact938) (dec_false fact939) (dec_false fact940) (dec_true fact941)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow701 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4749328 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))), inferInstance, fact942, realises701⟩
-- 10001000000111100001001: closed-extension(product(poset-two-zeros, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness702 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact943, fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955, fact956, fact957, fact958, fact959, fact960, fact961, fact962, fact963, fact964, fact965, fact966⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises702 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (4749329 : Nat).testBit i.val) :=
  Core.mk_realises 4749329 (dec_true fact943) (dec_false fact945) (dec_false fact946) (dec_false fact947) (dec_true fact948) (dec_false fact949) (dec_false fact950) (dec_false fact951) (dec_false fact952) (dec_false fact953) (dec_false fact954) (dec_true fact955) (dec_true fact956) (dec_true fact957) (dec_true fact958) (dec_false fact959) (dec_false fact960) (dec_false fact961) (dec_false fact962) (dec_true fact963) (dec_false fact964) (dec_false fact965) (dec_true fact966)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow702 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4749329 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact967, realises702⟩
-- 00001110000000010001001: sum(arens-space, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness709 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980, fact981, fact982, fact983, fact984, fact985, fact986, fact987, fact988, fact989, fact990⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises709 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (4751472 : Nat).testBit i.val) :=
  Core.mk_realises 4751472 (dec_false fact968) (dec_false fact969) (dec_false fact970) (dec_false fact971) (dec_true fact972) (dec_true fact973) (dec_true fact974) (dec_false fact975) (dec_false fact976) (dec_false fact977) (dec_false fact978) (dec_false fact979) (dec_false fact980) (dec_false fact981) (dec_false fact982) (dec_true fact983) (dec_false fact984) (dec_false fact985) (dec_false fact986) (dec_true fact987) (dec_false fact988) (dec_false fact989) (dec_true fact990)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow709 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751472 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact991, realises709⟩
-- 10001110000000010001001: closed-extension(arens-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness710 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace))) := ⟨fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013, fact1014⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises710 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)) = (fun i ↦ (4751473 : Nat).testBit i.val) :=
  Core.mk_realises 4751473 (dec_true fact992) (dec_false fact993) (dec_false fact994) (dec_false fact995) (dec_true fact996) (dec_true fact997) (dec_true fact998) (dec_false fact999) (dec_false fact1000) (dec_false fact1001) (dec_false fact1002) (dec_false fact1003) (dec_false fact1004) (dec_false fact1005) (dec_false fact1006) (dec_true fact1007) (dec_false fact1008) (dec_false fact1009) (dec_false fact1010) (dec_true fact1011) (dec_false fact1012) (dec_false fact1013) (dec_true fact1014)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow710 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751473 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)), inferInstance, fact1015, realises710⟩
-- 10001110000010010001001: open-extension(arens-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness723 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))) := ⟨fact356, fact358, fact360, fact362, fact364, fact366, fact368, fact370, fact372, fact374, fact376, fact378, fact1016, fact381, fact383, fact385, fact387, fact389, fact391, fact393, fact395, fact397, fact1017⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises723 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)) = (fun i ↦ (4755569 : Nat).testBit i.val) :=
  Core.mk_realises 4755569 (dec_true fact356) (dec_false fact358) (dec_false fact360) (dec_false fact362) (dec_true fact364) (dec_true fact366) (dec_true fact368) (dec_false fact370) (dec_false fact372) (dec_false fact374) (dec_false fact376) (dec_false fact378) (dec_true fact1016) (dec_false fact381) (dec_false fact383) (dec_true fact385) (dec_false fact387) (dec_false fact389) (dec_false fact391) (dec_true fact393) (dec_false fact395) (dec_false fact397) (dec_true fact1017)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow723 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755569 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)), inferInstance, fact400, realises723⟩
-- 00000000000101110001001: closed-extension(sum(nat-top-scott, sum(khalimsky-line, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness728 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) := ⟨Shared01.fact357, Shared01.fact365, Shared01.fact335, Shared01.fact366, Shared01.fact325, Shared01.fact370, Shared01.fact355, Shared01.fact273, Shared01.fact347, Shared01.fact278, Shared01.fact283, Shared01.fact312, Shared01.fact298, Shared01.fact339, fact1018, Shared01.fact292, Shared01.fact343, Shared01.fact371, Shared01.fact328, Shared01.fact320, Shared01.fact332, Shared01.fact351, Shared01.fact279⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises728 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) = (fun i ↦ (4777984 : Nat).testBit i.val) :=
  Core.mk_realises 4777984 (dec_false Shared01.fact357) (dec_false Shared01.fact365) (dec_false Shared01.fact335) (dec_false Shared01.fact366) (dec_false Shared01.fact325) (dec_false Shared01.fact370) (dec_false Shared01.fact355) (dec_false Shared01.fact273) (dec_false Shared01.fact347) (dec_false Shared01.fact278) (dec_false Shared01.fact283) (dec_true Shared01.fact312) (dec_false Shared01.fact298) (dec_true Shared01.fact339) (dec_true fact1018) (dec_true Shared01.fact292) (dec_false Shared01.fact343) (dec_false Shared01.fact371) (dec_false Shared01.fact328) (dec_true Shared01.fact320) (dec_false Shared01.fact332) (dec_false Shared01.fact351) (dec_true Shared01.fact279)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow728 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4777984 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))), inferInstance, Shared01.fact364, realises728⟩
-- 10000000000101110001001: closed-extension(sum(khalimsky-line, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness729 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1019, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises729 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4777985 : Nat).testBit i.val) :=
  Core.mk_realises 4777985 (dec_true fact1019) (dec_false fact1021) (dec_false fact1022) (dec_false fact1023) (dec_false fact1024) (dec_false fact1025) (dec_false fact1026) (dec_false fact1027) (dec_false fact1028) (dec_false fact1029) (dec_false fact1030) (dec_true fact1031) (dec_false fact1032) (dec_true fact1033) (dec_true fact1034) (dec_true fact1035) (dec_false fact1036) (dec_false fact1037) (dec_false fact1038) (dec_true fact1039) (dec_false fact1040) (dec_false fact1041) (dec_true fact1042)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow729 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4777985 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1043, realises729⟩
-- 00001000000101110001001: closed-extension(sum(khalimsky-line, product(almost-disjoint-noetherian-nat, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness730 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises730 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (4778000 : Nat).testBit i.val) :=
  Core.mk_realises 4778000 (dec_false fact1044) (dec_false fact1045) (dec_false fact1046) (dec_false fact1047) (dec_true fact1048) (dec_false fact1049) (dec_false fact1050) (dec_false fact1051) (dec_false fact1052) (dec_false fact1053) (dec_false fact1054) (dec_true fact1055) (dec_false fact1056) (dec_true fact1057) (dec_true fact1058) (dec_true fact1059) (dec_false fact1060) (dec_false fact1061) (dec_false fact1062) (dec_true fact1063) (dec_false fact1064) (dec_false fact1065) (dec_true fact1066)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow730 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4778000 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1067, realises730⟩
-- 10001000000101110001001: closed-extension(sum(khalimsky-line, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness731 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084, fact1085, fact1086, fact1087, fact1088, fact1089, fact1090⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises731 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (4778001 : Nat).testBit i.val) :=
  Core.mk_realises 4778001 (dec_true fact1068) (dec_false fact1069) (dec_false fact1070) (dec_false fact1071) (dec_true fact1072) (dec_false fact1073) (dec_false fact1074) (dec_false fact1075) (dec_false fact1076) (dec_false fact1077) (dec_false fact1078) (dec_true fact1079) (dec_false fact1080) (dec_true fact1081) (dec_true fact1082) (dec_true fact1083) (dec_false fact1084) (dec_false fact1085) (dec_false fact1086) (dec_true fact1087) (dec_false fact1088) (dec_false fact1089) (dec_true fact1090)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow731 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4778001 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact1091, realises731⟩
-- 00001000000111110001001: closed-extension(open-extension(sum(khalimsky-line, product(almost-disjoint-noetherian-nat, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness734 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1092, fact1093, fact1095, fact1099, fact1100, fact1094, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111, fact1118, fact1119, fact1120, fact1116, fact1121, fact1122⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises734 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (4782096 : Nat).testBit i.val) :=
  Core.mk_realises 4782096 (dec_false fact1092) (dec_false fact1093) (dec_false fact1095) (dec_false fact1099) (dec_true fact1100) (dec_false fact1094) (dec_false fact1101) (dec_false fact1102) (dec_false fact1103) (dec_false fact1104) (dec_false fact1105) (dec_true fact1106) (dec_true fact1107) (dec_true fact1108) (dec_true fact1109) (dec_true fact1110) (dec_false fact1111) (dec_false fact1118) (dec_false fact1119) (dec_true fact1120) (dec_false fact1116) (dec_false fact1121) (dec_true fact1122)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow734 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4782096 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1123, realises734⟩
-- 10001000000111110001001: closed-extension(open-extension(sum(khalimsky-line, almost-disjoint-noetherian-nat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness735 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact1124, fact1133, fact1135, fact1139, fact1140, fact1134, fact1141, fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1154, fact1155, fact1125, fact1131, fact1156, fact1157⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises735 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) = (fun i ↦ (4782097 : Nat).testBit i.val) :=
  Core.mk_realises 4782097 (dec_true fact1124) (dec_false fact1133) (dec_false fact1135) (dec_false fact1139) (dec_true fact1140) (dec_false fact1134) (dec_false fact1141) (dec_false fact1142) (dec_false fact1143) (dec_false fact1144) (dec_false fact1145) (dec_true fact1146) (dec_true fact1147) (dec_true fact1148) (dec_true fact1149) (dec_true fact1150) (dec_false fact1151) (dec_false fact1154) (dec_false fact1155) (dec_true fact1125) (dec_false fact1131) (dec_false fact1156) (dec_true fact1157)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow735 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4782097 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))), inferInstance, fact1158, realises735⟩
-- 00000000000111111001001: closed-extension(sum(nat-top-scott, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness736 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1159, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises736 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4847616 : Nat).testBit i.val) :=
  Core.mk_realises 4847616 (dec_false fact1159) (dec_false fact1161) (dec_false fact1162) (dec_false fact1163) (dec_false fact1164) (dec_false fact1165) (dec_false fact1166) (dec_false fact1167) (dec_false fact1168) (dec_false fact1169) (dec_false fact1170) (dec_true fact1171) (dec_true fact1172) (dec_true fact1173) (dec_true fact1174) (dec_true fact1175) (dec_true fact1176) (dec_false fact1177) (dec_false fact1178) (dec_true fact1179) (dec_false fact1180) (dec_false fact1181) (dec_true fact1182)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow736 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4847616 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1183, realises736⟩
-- 10000000000111111001001: closed-extension(product(almost-disjoint-noetherian-nat, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness737 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := ⟨fact1184, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises737 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (4847617 : Nat).testBit i.val) :=
  Core.mk_realises 4847617 (dec_true fact1184) (dec_false fact1187) (dec_false fact1188) (dec_false fact1189) (dec_false fact1190) (dec_false fact1191) (dec_false fact1192) (dec_false fact1193) (dec_false fact1194) (dec_false fact1195) (dec_false fact1196) (dec_true fact1197) (dec_true fact1198) (dec_true fact1199) (dec_true fact1200) (dec_true fact1201) (dec_true fact1202) (dec_false fact1203) (dec_false fact1204) (dec_true fact1205) (dec_false fact1206) (dec_false fact1207) (dec_true fact1208)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow737 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4847617 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))), inferInstance, fact1209, realises737⟩
-- 00001000000111111001001: closed-extension(product(almost-disjoint-noetherian-nat, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness738 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1210, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises738 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (4847632 : Nat).testBit i.val) :=
  Core.mk_realises 4847632 (dec_false fact1210) (dec_false fact1212) (dec_false fact1213) (dec_false fact1214) (dec_true fact1215) (dec_false fact1216) (dec_false fact1217) (dec_false fact1218) (dec_false fact1219) (dec_false fact1220) (dec_false fact1221) (dec_true fact1222) (dec_true fact1223) (dec_true fact1224) (dec_true fact1225) (dec_true fact1226) (dec_true fact1227) (dec_false fact1228) (dec_false fact1229) (dec_true fact1230) (dec_false fact1231) (dec_false fact1232) (dec_true fact1233)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow738 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4847632 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1234, realises738⟩
-- 10001000000111111001001: closed-extension(almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness739 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat))) := ⟨fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises739 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (4847633 : Nat).testBit i.val) :=
  Core.mk_realises 4847633 (dec_true fact1235) (dec_false fact1236) (dec_false fact1237) (dec_false fact1238) (dec_true fact1239) (dec_false fact1240) (dec_false fact1241) (dec_false fact1242) (dec_false fact1243) (dec_false fact1244) (dec_false fact1245) (dec_true fact1246) (dec_true fact1247) (dec_true fact1248) (dec_true fact1249) (dec_true fact1250) (dec_true fact1251) (dec_false fact1252) (dec_false fact1253) (dec_true fact1254) (dec_false fact1255) (dec_false fact1256) (dec_true fact1257)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow739 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4847633 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact1258, realises739⟩
-- 11111110000000010101001: arens-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness740 : (TopologyByExample.TDSpace TopologyByExample.ArensSpace) ∧ (T1Space TopologyByExample.ArensSpace) ∧ (TopologyByExample.KCSpace TopologyByExample.ArensSpace) ∧ (T2Space TopologyByExample.ArensSpace) ∧ (TopologyByExample.DSpace TopologyByExample.ArensSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.ArensSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.ArensSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.ArensSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.ArensSpace)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.ArensSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.ArensSpace)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.ArensSpace)) ∧ (¬(CompactSpace TopologyByExample.ArensSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.ArensSpace)) ∧ (¬(PrespectralSpace TopologyByExample.ArensSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.ArensSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.ArensSpace)) ∧ (ZeroDimensionalSpace TopologyByExample.ArensSpace) ∧ (¬(Finite TopologyByExample.ArensSpace)) ∧ (Countable TopologyByExample.ArensSpace) ∧ (¬(FirstCountableTopology TopologyByExample.ArensSpace)) ∧ (¬(SecondCountableTopology TopologyByExample.ArensSpace)) ∧ (BaireSpace TopologyByExample.ArensSpace) := ⟨Shared01.fact28, Shared01.fact27, Shared01.fact13, Shared01.fact12, Shared01.fact24, Shared01.fact23, Shared01.fact21, Shared01.fact2, Shared01.fact29, Shared01.fact6, Shared01.fact5, Shared01.fact22, Shared01.fact18, Shared01.fact19, Shared01.fact20, Shared01.fact14, Shared01.fact26, Shared01.fact9, Shared01.fact25, Shared01.fact3, Shared01.fact1, Shared01.fact4, Shared01.fact8⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises740 : Core.studyRow (TopologyByExample.ArensSpace) = (fun i ↦ (4882559 : Nat).testBit i.val) :=
  Core.mk_realises 4882559 (dec_true Shared01.fact28) (dec_true Shared01.fact27) (dec_true Shared01.fact13) (dec_true Shared01.fact12) (dec_true Shared01.fact24) (dec_true Shared01.fact23) (dec_true Shared01.fact21) (dec_false Shared01.fact2) (dec_false Shared01.fact29) (dec_false Shared01.fact6) (dec_false Shared01.fact5) (dec_false Shared01.fact22) (dec_false Shared01.fact18) (dec_false Shared01.fact19) (dec_false Shared01.fact20) (dec_true Shared01.fact14) (dec_false Shared01.fact26) (dec_true Shared01.fact9) (dec_false Shared01.fact25) (dec_true Shared01.fact3) (dec_false Shared01.fact1) (dec_false Shared01.fact4) (dec_true Shared01.fact8)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow740 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4882559 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ArensSpace), inferInstance, Shared01.fact10, realises740⟩
-- 10001110000000000000111: product(baire-space, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness893 : (TopologyByExample.TDSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (SecondCountableTopology ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (BaireSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact1261, fact1263, fact1264, fact1265, fact1267, fact1269, fact1271, fact1277, fact1279, fact1282, fact1285, fact1287, fact1289, fact1290, fact1291, fact1292, fact1294, fact1295, fact1298, fact1301, fact1303, fact1305, fact1308⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises893 : Core.studyRow ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (7340145 : Nat).testBit i.val) :=
  Core.mk_realises 7340145 (dec_true fact1261) (dec_false fact1263) (dec_false fact1264) (dec_false fact1265) (dec_true fact1267) (dec_true fact1269) (dec_true fact1271) (dec_false fact1277) (dec_false fact1279) (dec_false fact1282) (dec_false fact1285) (dec_false fact1287) (dec_false fact1289) (dec_false fact1290) (dec_false fact1291) (dec_false fact1292) (dec_false fact1294) (dec_false fact1295) (dec_false fact1298) (dec_false fact1301) (dec_true fact1303) (dec_true fact1305) (dec_true fact1308)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow893 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340145 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1310, realises893⟩
-- 10001110000000010000111: closed-extension(baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness956 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (ℕ → ℕ))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (ℕ → ℕ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (ℕ → ℕ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (ℕ → ℕ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (ℕ → ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (ℕ → ℕ))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (ℕ → ℕ))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (ℕ → ℕ))) := ⟨fact1311, fact1312, fact1313, fact1314, fact1315, fact1316, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1329, fact1330, fact1331, fact1332, fact1333, fact1334, fact1335, fact1336⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises956 : Core.studyRow (TopologyByExample.ClosedExtension (ℕ → ℕ)) = (fun i ↦ (7372913 : Nat).testBit i.val) :=
  Core.mk_realises 7372913 (dec_true fact1311) (dec_false fact1312) (dec_false fact1313) (dec_false fact1314) (dec_true fact1315) (dec_true fact1316) (dec_true fact1317) (dec_false fact1318) (dec_false fact1319) (dec_false fact1320) (dec_false fact1321) (dec_false fact1322) (dec_false fact1323) (dec_false fact1324) (dec_false fact1325) (dec_true fact1329) (dec_false fact1330) (dec_false fact1331) (dec_false fact1332) (dec_false fact1333) (dec_true fact1334) (dec_true fact1335) (dec_true fact1336)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow956 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372913 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (ℕ → ℕ)), inferInstance, fact1337, realises956⟩
-- 10000000000101110000111: sum(nat-two-tops-alexandrov, product(discrete-naturals, cantor-set))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness991 : (TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))) := ⟨fact1338, fact1339, fact1340, fact1341, Shared03.fact1277, Shared03.fact1285, Shared03.fact1283, fact1342, Shared03.fact1281, Shared03.fact1264, Shared03.fact1266, Shared03.fact1275, Shared03.fact1270, Shared03.fact1279, Shared03.fact1272, Shared03.fact1269, Shared03.fact1280, fact1343, fact1344, Shared03.fact1276, Shared03.fact1278, Shared03.fact1282, Shared03.fact1265⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises991 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))) = (fun i ↦ (7399425 : Nat).testBit i.val) :=
  Core.mk_realises 7399425 (dec_true fact1338) (dec_false fact1339) (dec_false fact1340) (dec_false fact1341) (dec_false Shared03.fact1277) (dec_false Shared03.fact1285) (dec_false Shared03.fact1283) (dec_false fact1342) (dec_false Shared03.fact1281) (dec_false Shared03.fact1264) (dec_false Shared03.fact1266) (dec_true Shared03.fact1275) (dec_false Shared03.fact1270) (dec_true Shared03.fact1279) (dec_true Shared03.fact1272) (dec_true Shared03.fact1269) (dec_false Shared03.fact1280) (dec_false fact1343) (dec_false fact1344) (dec_false Shared03.fact1276) (dec_true Shared03.fact1278) (dec_true Shared03.fact1282) (dec_true Shared03.fact1265)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow991 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7399425 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))), inferInstance, Shared03.fact1284, realises991⟩
-- 00001000000101110000111: closed-extension(sum(product(discrete-naturals, cantor-set), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness992 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1345, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357, fact1358, fact1359, fact1360, fact1361, fact1362, fact1363, fact1364, fact1365, fact1366, fact1367, fact1368⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises992 : Core.studyRow (TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7399440 : Nat).testBit i.val) :=
  Core.mk_realises 7399440 (dec_false fact1345) (dec_false fact1347) (dec_false fact1348) (dec_false fact1349) (dec_true fact1350) (dec_false fact1351) (dec_false fact1352) (dec_false fact1353) (dec_false fact1354) (dec_false fact1355) (dec_false fact1356) (dec_true fact1357) (dec_false fact1358) (dec_true fact1359) (dec_true fact1360) (dec_true fact1361) (dec_false fact1362) (dec_false fact1363) (dec_false fact1364) (dec_false fact1365) (dec_true fact1366) (dec_true fact1367) (dec_true fact1368)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow992 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7399440 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1369, realises992⟩
-- 10001000000101110000111: closed-extension(sum(cofinite-naturals, product(discrete-naturals, cantor-set)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness993 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) := ⟨fact1370, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386, fact1387, fact1388, fact1389, fact1390, fact1391, fact1392, fact1393, fact1394⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises993 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))) = (fun i ↦ (7399441 : Nat).testBit i.val) :=
  Core.mk_realises 7399441 (dec_true fact1370) (dec_false fact1373) (dec_false fact1374) (dec_false fact1375) (dec_true fact1376) (dec_false fact1377) (dec_false fact1378) (dec_false fact1379) (dec_false fact1380) (dec_false fact1381) (dec_false fact1382) (dec_true fact1383) (dec_false fact1384) (dec_true fact1385) (dec_true fact1386) (dec_true fact1387) (dec_false fact1388) (dec_false fact1389) (dec_false fact1390) (dec_false fact1391) (dec_true fact1392) (dec_true fact1393) (dec_true fact1394)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow993 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7399441 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))), inferInstance, fact1395, realises993⟩
-- 00001110000101110000111: sum(nat-top-scott, product(discrete-naturals, cantor-set))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness994 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool)))) := ⟨fact1396, fact1397, fact1398, fact1399, fact1400, fact1402, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413, fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1420⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises994 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool))) = (fun i ↦ (7399536 : Nat).testBit i.val) :=
  Core.mk_realises 7399536 (dec_false fact1396) (dec_false fact1397) (dec_false fact1398) (dec_false fact1399) (dec_true fact1400) (dec_true fact1402) (dec_true fact1404) (dec_false fact1405) (dec_false fact1406) (dec_false fact1407) (dec_false fact1408) (dec_true fact1409) (dec_false fact1410) (dec_true fact1411) (dec_true fact1412) (dec_true fact1413) (dec_false fact1414) (dec_false fact1415) (dec_false fact1416) (dec_false fact1417) (dec_true fact1418) (dec_true fact1419) (dec_true fact1420)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow994 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7399536 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool))), inferInstance, fact1421, realises994⟩
-- 10001110000101110000111: closed-extension(product(discrete-naturals, cantor-set))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness995 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))) := ⟨fact570, fact575, fact577, fact579, fact581, fact1422, fact1423, fact585, fact587, fact589, fact591, fact593, fact595, fact597, fact599, fact601, fact603, fact605, fact608, fact610, fact612, fact614, fact1424⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises995 : Core.studyRow (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))) = (fun i ↦ (7399537 : Nat).testBit i.val) :=
  Core.mk_realises 7399537 (dec_true fact570) (dec_false fact575) (dec_false fact577) (dec_false fact579) (dec_true fact581) (dec_true fact1422) (dec_true fact1423) (dec_false fact585) (dec_false fact587) (dec_false fact589) (dec_false fact591) (dec_true fact593) (dec_false fact595) (dec_true fact597) (dec_true fact599) (dec_true fact601) (dec_false fact603) (dec_false fact605) (dec_false fact608) (dec_false fact610) (dec_true fact612) (dec_true fact614) (dec_true fact1424)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow995 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7399537 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))), inferInstance, fact617, realises995⟩
-- 00001000000111110000111: closed-extension(sum(cantor-set, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1003 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1425, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1003 : Core.studyRow (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7403536 : Nat).testBit i.val) :=
  Core.mk_realises 7403536 (dec_false fact1425) (dec_false fact1427) (dec_false fact1428) (dec_false fact1429) (dec_true fact1430) (dec_false fact1431) (dec_false fact1432) (dec_false fact1433) (dec_false fact1434) (dec_false fact1435) (dec_false fact1436) (dec_true fact1437) (dec_true fact1438) (dec_true fact1439) (dec_true fact1440) (dec_true fact1441) (dec_false fact1442) (dec_false fact1443) (dec_false fact1444) (dec_false fact1445) (dec_true fact1446) (dec_true fact1447) (dec_true fact1448)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1003 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7403536 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1449, realises1003⟩
-- 10001000000111110000111: closed-extension(sum(cantor-set, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1004 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467, fact1468, fact1469, fact1470, fact1471, fact1472⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1004 : Core.studyRow (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (7403537 : Nat).testBit i.val) :=
  Core.mk_realises 7403537 (dec_true fact1450) (dec_false fact1451) (dec_false fact1452) (dec_false fact1453) (dec_true fact1454) (dec_false fact1455) (dec_false fact1456) (dec_false fact1457) (dec_false fact1458) (dec_false fact1459) (dec_false fact1460) (dec_true fact1461) (dec_true fact1462) (dec_true fact1463) (dec_true fact1464) (dec_true fact1465) (dec_false fact1466) (dec_false fact1467) (dec_false fact1468) (dec_false fact1469) (dec_true fact1470) (dec_true fact1471) (dec_true fact1472)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1004 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7403537 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1473, realises1004⟩
-- 10001110000111110000111: open-extension(cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1006 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (CompactSpace (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (BaireSpace (TopologyByExample.OpenExtension (ℕ → Bool))) := ⟨fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493, fact1494, fact1495, fact1496⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1006 : Core.studyRow (TopologyByExample.OpenExtension (ℕ → Bool)) = (fun i ↦ (7403633 : Nat).testBit i.val) :=
  Core.mk_realises 7403633 (dec_true fact1474) (dec_false fact1475) (dec_false fact1476) (dec_false fact1477) (dec_true fact1478) (dec_true fact1479) (dec_true fact1480) (dec_false fact1481) (dec_false fact1482) (dec_false fact1483) (dec_false fact1484) (dec_true fact1485) (dec_true fact1486) (dec_true fact1487) (dec_true fact1488) (dec_true fact1489) (dec_false fact1490) (dec_false fact1491) (dec_false fact1492) (dec_false fact1493) (dec_true fact1494) (dec_true fact1495) (dec_true fact1496)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1006 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7403633 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (ℕ → Bool)), inferInstance, fact1497, realises1006⟩
-- 11111110000000010100111: baire-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1012 : (TopologyByExample.TDSpace (ℕ → ℕ)) ∧ (T1Space (ℕ → ℕ)) ∧ (TopologyByExample.KCSpace (ℕ → ℕ)) ∧ (T2Space (ℕ → ℕ)) ∧ (TopologyByExample.DSpace (ℕ → ℕ)) ∧ (TopologyByExample.WellFilteredSpace (ℕ → ℕ)) ∧ (TopologyByExample.SoberSpace (ℕ → ℕ)) ∧ (¬(AlexandrovDiscrete (ℕ → ℕ))) ∧ (¬(TopologyByExample.ScottTopologySpace (ℕ → ℕ))) ∧ (¬(TopologyByExample.BSpace (ℕ → ℕ))) ∧ (¬(TopologyByExample.CSpace (ℕ → ℕ))) ∧ (¬(TopologyByExample.CoreCompactSpace (ℕ → ℕ))) ∧ (¬(CompactSpace (ℕ → ℕ))) ∧ (¬(LocallyCompactSpace (ℕ → ℕ))) ∧ (¬(PrespectralSpace (ℕ → ℕ))) ∧ (TopologyByExample.CoherentSpace (ℕ → ℕ)) ∧ (¬(TopologicalSpace.NoetherianSpace (ℕ → ℕ))) ∧ (ZeroDimensionalSpace (ℕ → ℕ)) ∧ (¬(Finite (ℕ → ℕ))) ∧ (¬(Countable (ℕ → ℕ))) ∧ (FirstCountableTopology (ℕ → ℕ)) ∧ (SecondCountableTopology (ℕ → ℕ)) ∧ (BaireSpace (ℕ → ℕ)) := ⟨fact1260, fact1259, fact1327, fact1326, fact1266, fact1268, fact1270, fact1276, fact1278, fact1281, fact1284, fact1286, fact1288, fact1283, fact1280, fact1328, fact1293, fact1498, fact1297, fact1300, fact1302, fact1304, fact1307⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1012 : Core.studyRow (ℕ → ℕ) = (fun i ↦ (7503999 : Nat).testBit i.val) :=
  Core.mk_realises 7503999 (dec_true fact1260) (dec_true fact1259) (dec_true fact1327) (dec_true fact1326) (dec_true fact1266) (dec_true fact1268) (dec_true fact1270) (dec_false fact1276) (dec_false fact1278) (dec_false fact1281) (dec_false fact1284) (dec_false fact1286) (dec_false fact1288) (dec_false fact1283) (dec_false fact1280) (dec_true fact1328) (dec_false fact1293) (dec_true fact1498) (dec_false fact1297) (dec_false fact1300) (dec_true fact1302) (dec_true fact1304) (dec_true fact1307)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1012 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7503999 : Nat).testBit i.val) :=
  ⟨(ℕ → ℕ), inferInstance, fact1309, realises1012⟩
-- 11111110000101110100111: product(discrete-naturals, cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1013 : (TopologyByExample.TDSpace ((ℕ) × (ℕ → Bool))) ∧ (T1Space ((ℕ) × (ℕ → Bool))) ∧ (TopologyByExample.KCSpace ((ℕ) × (ℕ → Bool))) ∧ (T2Space ((ℕ) × (ℕ → Bool))) ∧ (TopologyByExample.DSpace ((ℕ) × (ℕ → Bool))) ∧ (TopologyByExample.WellFilteredSpace ((ℕ) × (ℕ → Bool))) ∧ (TopologyByExample.SoberSpace ((ℕ) × (ℕ → Bool))) ∧ (¬(AlexandrovDiscrete ((ℕ) × (ℕ → Bool)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ) × (ℕ → Bool)))) ∧ (¬(TopologyByExample.BSpace ((ℕ) × (ℕ → Bool)))) ∧ (¬(TopologyByExample.CSpace ((ℕ) × (ℕ → Bool)))) ∧ (TopologyByExample.CoreCompactSpace ((ℕ) × (ℕ → Bool))) ∧ (¬(CompactSpace ((ℕ) × (ℕ → Bool)))) ∧ (LocallyCompactSpace ((ℕ) × (ℕ → Bool))) ∧ (PrespectralSpace ((ℕ) × (ℕ → Bool))) ∧ (TopologyByExample.CoherentSpace ((ℕ) × (ℕ → Bool))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ) × (ℕ → Bool)))) ∧ (ZeroDimensionalSpace ((ℕ) × (ℕ → Bool))) ∧ (¬(Finite ((ℕ) × (ℕ → Bool)))) ∧ (¬(Countable ((ℕ) × (ℕ → Bool)))) ∧ (FirstCountableTopology ((ℕ) × (ℕ → Bool))) ∧ (SecondCountableTopology ((ℕ) × (ℕ → Bool))) ∧ (BaireSpace ((ℕ) × (ℕ → Bool))) := ⟨Shared03.fact951, fact620, Shared03.fact910, Shared03.fact909, fact549, fact1401, fact1403, Shared03.fact884, Shared03.fact945, Shared03.fact892, Shared03.fact905, Shared03.fact927, Shared03.fact914, Shared03.fact937, Shared03.fact923, Shared03.fact911, Shared03.fact943, fact1500, fact607, Shared03.fact929, Shared03.fact936, Shared03.fact946, Shared03.fact904⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1013 : Core.studyRow ((ℕ) × (ℕ → Bool)) = (fun i ↦ (7530623 : Nat).testBit i.val) :=
  Core.mk_realises 7530623 (dec_true Shared03.fact951) (dec_true fact620) (dec_true Shared03.fact910) (dec_true Shared03.fact909) (dec_true fact549) (dec_true fact1401) (dec_true fact1403) (dec_false Shared03.fact884) (dec_false Shared03.fact945) (dec_false Shared03.fact892) (dec_false Shared03.fact905) (dec_true Shared03.fact927) (dec_false Shared03.fact914) (dec_true Shared03.fact937) (dec_true Shared03.fact923) (dec_true Shared03.fact911) (dec_false Shared03.fact943) (dec_true fact1500) (dec_false fact607) (dec_false Shared03.fact929) (dec_true Shared03.fact936) (dec_true Shared03.fact946) (dec_true Shared03.fact904)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1013 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7530623 : Nat).testBit i.val) :=
  ⟨((ℕ) × (ℕ → Bool)), inferInstance, Shared03.fact952, realises1013⟩
-- 11111110000111110100111: cantor-set
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1014 : (TopologyByExample.TDSpace (ℕ → Bool)) ∧ (T1Space (ℕ → Bool)) ∧ (TopologyByExample.KCSpace (ℕ → Bool)) ∧ (T2Space (ℕ → Bool)) ∧ (TopologyByExample.DSpace (ℕ → Bool)) ∧ (TopologyByExample.WellFilteredSpace (ℕ → Bool)) ∧ (TopologyByExample.SoberSpace (ℕ → Bool)) ∧ (¬(AlexandrovDiscrete (ℕ → Bool))) ∧ (¬(TopologyByExample.ScottTopologySpace (ℕ → Bool))) ∧ (¬(TopologyByExample.BSpace (ℕ → Bool))) ∧ (¬(TopologyByExample.CSpace (ℕ → Bool))) ∧ (TopologyByExample.CoreCompactSpace (ℕ → Bool)) ∧ (CompactSpace (ℕ → Bool)) ∧ (LocallyCompactSpace (ℕ → Bool)) ∧ (PrespectralSpace (ℕ → Bool)) ∧ (TopologyByExample.CoherentSpace (ℕ → Bool)) ∧ (¬(TopologicalSpace.NoetherianSpace (ℕ → Bool))) ∧ (ZeroDimensionalSpace (ℕ → Bool)) ∧ (¬(Finite (ℕ → Bool))) ∧ (¬(Countable (ℕ → Bool))) ∧ (FirstCountableTopology (ℕ → Bool)) ∧ (SecondCountableTopology (ℕ → Bool)) ∧ (BaireSpace (ℕ → Bool)) := ⟨Shared03.fact889, Shared03.fact888, Shared01.fact47, Shared03.fact908, Shared01.fact60, Shared03.fact903, Shared01.fact74, Shared03.fact881, Shared03.fact944, Shared03.fact891, Shared03.fact890, Shared03.fact926, Shared01.fact51, Shared03.fact900, Shared03.fact922, Shared01.fact48, Shared03.fact942, fact1499, Shared01.fact61, Shared03.fact928, Shared03.fact935, Shared03.fact941, Shared01.fact45⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1014 : Core.studyRow (ℕ → Bool) = (fun i ↦ (7534719 : Nat).testBit i.val) :=
  Core.mk_realises 7534719 (dec_true Shared03.fact889) (dec_true Shared03.fact888) (dec_true Shared01.fact47) (dec_true Shared03.fact908) (dec_true Shared01.fact60) (dec_true Shared03.fact903) (dec_true Shared01.fact74) (dec_false Shared03.fact881) (dec_false Shared03.fact944) (dec_false Shared03.fact891) (dec_false Shared03.fact890) (dec_true Shared03.fact926) (dec_true Shared01.fact51) (dec_true Shared03.fact900) (dec_true Shared03.fact922) (dec_true Shared01.fact48) (dec_false Shared03.fact942) (dec_true fact1499) (dec_false Shared01.fact61) (dec_false Shared03.fact928) (dec_true Shared03.fact935) (dec_true Shared03.fact941) (dec_true Shared01.fact45)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1014 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7534719 : Nat).testBit i.val) :=
  ⟨(ℕ → Bool), inferInstance, Shared03.fact940, realises1014⟩
-- 11001000000010000000110: sum(cofinite-point(arens-square), countable-power-cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1231 : (TopologyByExample.TDSpace ((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)))) ∧ (CompactSpace ((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ))) ∧ (SecondCountableTopology ((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ))) ∧ (¬(BaireSpace ((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)))) := ⟨fact1507, fact1508, fact1521, fact1522, fact1525, fact1527, fact1529, fact1537, fact1540, fact1545, fact1547, fact1551, fact1554, fact1555, fact1556, fact1558, fact1560, fact1564, fact1570, fact1573, fact1575, fact1578, fact1582⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1231 : Core.studyRow ((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)) = (fun i ↦ (3149843 : Nat).testBit i.val) :=
  Core.mk_realises 3149843 (dec_true fact1507) (dec_true fact1508) (dec_false fact1521) (dec_false fact1522) (dec_true fact1525) (dec_false fact1527) (dec_false fact1529) (dec_false fact1537) (dec_false fact1540) (dec_false fact1545) (dec_false fact1547) (dec_false fact1551) (dec_true fact1554) (dec_false fact1555) (dec_false fact1556) (dec_false fact1558) (dec_false fact1560) (dec_false fact1564) (dec_false fact1570) (dec_false fact1573) (dec_true fact1575) (dec_true fact1578) (dec_false fact1582)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1231 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3149843 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)), inferInstance, fact1584, realises1231⟩
-- 11001000000010000000100: sum(sum(cofinite-point(arens-square), countable-power-cofinite-naturals), helly-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1232 : (TopologyByExample.TDSpace (((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.Helly.Space))) ∧ (T1Space (((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.Helly.Space))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(T2Space (((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (TopologyByExample.DSpace (((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.Helly.Space))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (CompactSpace (((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.Helly.Space))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(PrespectralSpace (((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(Finite (((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(Countable (((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (FirstCountableTopology (((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.Helly.Space))) ∧ (¬(SecondCountableTopology (((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(BaireSpace (((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.Helly.Space)))) := ⟨fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591, fact1592, fact1593, fact1594, fact1595, fact1596, fact1597, fact1598, fact1599, fact1600, fact1601, fact1602, fact1603, fact1604, fact1605, fact1606, fact1607⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1232 : Core.studyRow (((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.Helly.Space)) = (fun i ↦ (1052691 : Nat).testBit i.val) :=
  Core.mk_realises 1052691 (dec_true fact1585) (dec_true fact1586) (dec_false fact1587) (dec_false fact1588) (dec_true fact1589) (dec_false fact1590) (dec_false fact1591) (dec_false fact1592) (dec_false fact1593) (dec_false fact1594) (dec_false fact1595) (dec_false fact1596) (dec_true fact1597) (dec_false fact1598) (dec_false fact1599) (dec_false fact1600) (dec_false fact1601) (dec_false fact1602) (dec_false fact1603) (dec_false fact1604) (dec_true fact1605) (dec_false fact1606) (dec_false fact1607)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1232 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052691 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.Helly.Space)), inferInstance, fact1608, realises1232⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
