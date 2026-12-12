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
public import TopologyByExample.Spaces.BranchingChains
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CofiniteReal
public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Spaces.CountableScottLattice
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.KhalimskyLine
public import TopologyByExample.Spaces.MetricFan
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
import TopologyByExample.Theorems.ParaClosures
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
private noncomputable abbrev sp0 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private noncomputable abbrev sp1 := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp2 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp3 := TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp4 := TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp5 := TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))
private noncomputable abbrev sp6 := TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp7 := TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp8 := TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))
private noncomputable abbrev sp9 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))
private noncomputable abbrev sp10 := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))) ⊕ (ℕ → Bool)
private noncomputable abbrev sp11 := ((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.Helly.Space)
private noncomputable abbrev sp12 := (TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp13 := TopologyByExample.OpenExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp14 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp15 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp16 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp17 := TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp18 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp19 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp20 := (TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp21 := TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp22 := TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp23 := TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp24 := TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp25 := TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp26 := ((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp27 := TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp28 := (TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp29 := (TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp30 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))
private noncomputable abbrev sp31 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp32 := TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp33 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))
private noncomputable abbrev sp34 := (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)
private noncomputable abbrev sp35 := (TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp36 := (TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.CountableScottLattice.Space)
private noncomputable abbrev sp37 := (ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp38 := (TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp39 := (TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp40 := (TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp41 := (TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp42 := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → Bool)) ⊕ (ℕ)
private noncomputable abbrev sp43 := ((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp44 := TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp45 := (TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp46 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))
private noncomputable abbrev sp47 := (TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))
private noncomputable abbrev sp48 := (TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp49 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))
private noncomputable abbrev sp50 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))
private noncomputable abbrev sp51 := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → Bool)
private noncomputable abbrev sp52 := (ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp53 := TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp54 := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → ℕ)
private noncomputable abbrev sp55 := (ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))
private noncomputable abbrev sp56 := (TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp57 := (TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)
private noncomputable abbrev sp58 := TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp59 := TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp60 := (CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp61 := TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)
private noncomputable abbrev sp62 := TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)
private noncomputable abbrev sp63 := (TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))
private noncomputable abbrev sp64 := (ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp65 := (TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool))
private noncomputable abbrev sp66 := (ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp67 := (TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))
private noncomputable abbrev sp68 := (ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp69 := TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))
private noncomputable abbrev sp70 := (ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp71 := (ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp72 := TopologyByExample.OpenExtension (ℕ → Bool)
private noncomputable abbrev sp73 := (CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))
private noncomputable abbrev sp74 := TopologyByExample.ClosedExtension (ℕ → ℕ)
private noncomputable abbrev sp75 := (TopologyByExample.ArensSpace) × (ℚ)
private noncomputable abbrev sp76 := (ℕ → Bool) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp77 := (ℕ → Bool) ⊕ (CofiniteTopology ℝ)
private theorem fact0 : TopologyByExample.TDSpace (sp13) :=
  propLogic23 _ _ Shared03.fact1040 («conditional_rule.open-extension-t-d» (X := (sp35)))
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
private theorem condition3 : Nonempty (sp35) := by
  have h6 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h6
  have h8 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition2
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h8
  have h4 : Nonempty (sp35) := inferInstance
  exact h4
private theorem fact4 : ¬(T1Space (sp13)) :=
  have _h9 : Nonempty (sp35) := condition3
  propLogic8 _ («conditional_rule.open-extension-not-t1» (X := (sp35)))
private theorem fact5 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have _h12 : Nonempty (sp35) := condition3
  propLogic8 _ («conditional_rule.open-extension-not-kc-space» (X := (sp35)))
private theorem fact6 : ¬(T2Space (sp13)) :=
  have _h15 : Nonempty (sp35) := condition3
  propLogic8 _ («conditional_rule.open-extension-not-t2» (X := (sp35)))
private theorem fact7 : TopologyByExample.DSpace (sp13) :=
  propLogic23 _ _ Shared03.fact1034 («conditional_rule.open-extension-d-space» (X := (sp35)))
private theorem fact8 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic20 _ _ Shared03.fact1045 («conditional_rule.open-extension-well-filtered» (X := (sp35)))
private theorem fact9 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic20 _ _ Shared03.fact1038 («conditional_rule.open-extension-sober» (X := (sp35)))
private theorem fact10 : ¬(AlexandrovDiscrete (sp35)) :=
  have _h25 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1
  have _h26 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition2
  propLogic32 _ _ _ Shared03.fact374 («conditional_rule.product-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact11 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic20 _ _ fact10 («conditional_rule.open-extension-alexandrov» (X := (sp35)))
private theorem fact12 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  have _h31 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1
  have _h32 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition2
  propLogic35 _ _ _ _ _ Shared03.fact343 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact13 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic20 _ _ fact12 («conditional_rule.open-extension-scott» (X := (sp35)))
private theorem fact14 : ¬(TopologyByExample.BSpace (sp35)) :=
  have _h37 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1
  have _h38 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition2
  propLogic32 _ _ _ Shared03.fact271 («conditional_rule.product-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact15 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic20 _ _ fact14 («conditional_rule.open-extension-b-space» (X := (sp35)))
private theorem fact16 : ¬(TopologyByExample.CSpace (sp35)) :=
  have _h43 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1
  have _h44 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition2
  propLogic32 _ _ _ Shared03.fact270 («conditional_rule.product-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact17 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic20 _ _ fact16 («conditional_rule.open-extension-c-space» (X := (sp35)))
private theorem fact18 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic23 _ _ Shared03.fact1031 («conditional_rule.open-extension-core-compact» (X := (sp35)))
private theorem fact19 : CompactSpace (sp13) :=
  propLogic9 _ («conditional_rule.open-extension-compact» (X := (sp35)))
private theorem fact20 : LocallyCompactSpace (sp13) :=
  propLogic23 _ _ Shared03.fact1037 («conditional_rule.open-extension-locally-compact» (X := (sp35)))
private theorem fact21 : PrespectralSpace (sp13) :=
  propLogic23 _ _ Shared03.fact1028 («conditional_rule.open-extension-compact-open-basis» (X := (sp35)))
private theorem fact22 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic20 _ _ Shared03.fact1026 («conditional_rule.open-extension-coherent» (X := (sp35)))
private theorem fact23 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  have _h59 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1
  have _h60 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition2
  propLogic34 _ _ _ Shared02.fact938 («conditional_rule.product-noetherian» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact24 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic20 _ _ fact23 («conditional_rule.open-extension-noetherian» (X := (sp35)))
private theorem fact25 : ¬(ZeroDimensionalSpace (sp13)) :=
  have _h64 : Nonempty (sp35) := condition3
  propLogic8 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp35)))
private theorem fact26 : ¬(Finite (sp35)) :=
  have _h68 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1
  have _h69 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition2
  propLogic32 _ _ _ Shared03.fact11 («conditional_rule.product-finite» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact27 : ¬(Finite (sp13)) :=
  propLogic20 _ _ fact26 («conditional_rule.open-extension-finite» (X := (sp35)))
private theorem fact28 : ¬(Countable (sp35)) :=
  have _h74 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1
  have _h75 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition2
  propLogic34 _ _ _ Shared02.fact925 («conditional_rule.product-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact29 : ¬(Countable (sp13)) :=
  propLogic20 _ _ fact28 («conditional_rule.open-extension-countable» (X := (sp35)))
private theorem fact30 : ¬(FirstCountableTopology (sp13)) :=
  propLogic20 _ _ Shared03.fact1035 («conditional_rule.open-extension-first-countable» (X := (sp35)))
private theorem fact31 : ¬(SecondCountableTopology (sp35)) :=
  have _h82 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition2
  propLogic7 _ _ Shared03.fact348 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact32 : ¬(SecondCountableTopology (sp13)) :=
  propLogic20 _ _ fact31 («conditional_rule.open-extension-second-countable» (X := (sp35)))
private theorem fact33 : ¬(BaireSpace (sp13)) :=
  propLogic20 _ _ Shared03.fact1024 («conditional_rule.open-extension-baire» (X := (sp35)))
private theorem fact34 : T0Space (sp13) :=
  propLogic23 _ _ Shared03.fact1042 («conditional_rule.open-extension-t0» (X := (sp35)))
private theorem fact35 : CompactSpace (sp35) :=
  propLogic3 _ _ _ Shared03.fact14 Shared03.fact1097 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact36 : TopologyByExample.TDSpace (ℕ → Bool) :=
  propLogic129 _ _ Shared01.fact588 («conditional_rule.countable-power-t-d» (X := (Bool)))
private theorem fact37 : TopologyByExample.TDSpace (sp64) :=
  propLogic61 _ _ _ fact36 Shared03.fact912 («conditional_rule.sum-t-d» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact38 : T1Space (ℕ → Bool) :=
  propLogic23 _ _ Shared01.fact588 («conditional_rule.countable-power-t1» (X := (Bool)))
private theorem fact39 : T1Space (sp64) :=
  propLogic61 _ _ _ fact38 Shared03.fact9 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact40 : ¬(TopologyByExample.KCSpace (sp64)) :=
  propLogic18 _ _ _ Shared03.fact30 («conditional_rule.sum-kc-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact41 : ¬(T2Space (sp64)) :=
  propLogic18 _ _ _ Shared03.fact40 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact42 : TopologyByExample.DSpace (ℕ → Bool) :=
  propLogic23 _ _ Shared01.fact589 («conditional_rule.countable-power-d-space» (X := (Bool)))
private theorem fact43 : TopologyByExample.DSpace (sp64) :=
  propLogic61 _ _ _ fact42 Shared03.fact422 («conditional_rule.sum-d-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact44 : ¬(TopologyByExample.WellFilteredSpace (sp64)) :=
  propLogic18 _ _ _ Shared03.fact29 («conditional_rule.sum-well-filtered» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact45 : ¬(TopologyByExample.SoberSpace (sp64)) :=
  propLogic18 _ _ _ Shared03.fact35 («conditional_rule.sum-sober» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact46 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic18 _ _ _ Shared03.fact374 («conditional_rule.sum-alexandrov» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact47 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic18 _ _ _ Shared03.fact343 («conditional_rule.sum-scott» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact48 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic18 _ _ _ Shared03.fact271 («conditional_rule.sum-b-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact49 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic18 _ _ _ Shared03.fact270 («conditional_rule.sum-c-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact50 : TopologyByExample.CoreCompactSpace (ℕ → Bool) :=
  propLogic99 _ _ _ Shared03.fact724 Shared03.fact715 («conditional_rule.countable-power-core-compact» (X := (Bool)))
private theorem fact51 : TopologyByExample.CoreCompactSpace (sp64) :=
  propLogic61 _ _ _ fact50 Shared03.fact24 («conditional_rule.sum-core-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact52 : CompactSpace (ℕ → Bool) :=
  propLogic23 _ _ Shared03.fact715 («conditional_rule.countable-power-compact» (X := (Bool)))
private theorem fact53 : CompactSpace (sp64) :=
  propLogic61 _ _ _ fact52 Shared03.fact14 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact54 : LocallyCompactSpace (ℕ → Bool) :=
  propLogic99 _ _ _ Shared03.fact723 Shared03.fact715 («conditional_rule.countable-power-locally-compact» (X := (Bool)))
private theorem fact55 : LocallyCompactSpace (sp64) :=
  propLogic61 _ _ _ fact54 Shared03.fact23 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact56 : PrespectralSpace (ℕ → Bool) :=
  propLogic99 _ _ _ Shared03.fact719 Shared03.fact715 («conditional_rule.countable-power-compact-open-basis» (X := (Bool)))
private theorem fact57 : PrespectralSpace (sp64) :=
  propLogic61 _ _ _ fact56 Shared03.fact16 («conditional_rule.sum-compact-open-basis» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact58 : T2Space (ℕ → Bool) :=
  propLogic23 _ _ Shared03.fact751 («conditional_rule.countable-power-t2» (X := (Bool)))
private theorem fact59 : TopologyByExample.KCSpace (ℕ → Bool) :=
  propLogic12 _ _ fact58 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℕ → Bool)))
private theorem fact60 : TopologyByExample.CoherentSpace (ℕ → Bool) :=
  propLogic12 _ _ fact59 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℕ → Bool)))
private theorem fact61 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic61 _ _ _ fact60 Shared03.fact899 («conditional_rule.sum-coherent» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact62 : ¬(Subsingleton Bool) :=
  have h147 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h147
  (by
    let X := Bool
    let h_nontrivial := h147
    exact (not_subsingleton X))
private theorem fact63 : ¬(IndiscreteTopology Bool) :=
  propLogic25 _ _ _ Shared03.fact706 fact62 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (Bool)))
private theorem fact64 : ¬(TopologicalSpace.NoetherianSpace (ℕ → Bool)) :=
  propLogic130 _ _ _ _ fact63 («conditional_rule.countable-power-indiscrete» (X := (Bool)))
private theorem fact65 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic24 _ _ _ fact64 («conditional_rule.sum-noetherian» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact66 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic18 _ _ _ Shared03.fact1047 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact67 : ¬(Finite (sp64)) :=
  propLogic18 _ _ _ Shared03.fact11 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact68 : ¬(Countable (ℕ → Bool)) := TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable
private theorem fact69 : ¬(Countable (sp64)) :=
  propLogic24 _ _ _ fact68 («conditional_rule.sum-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact70 : ¬(FirstCountableTopology (sp64)) :=
  propLogic18 _ _ _ Shared03.fact0 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact71 : ¬(SecondCountableTopology (sp64)) :=
  propLogic18 _ _ _ Shared03.fact348 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact72 : ¬(BaireSpace (sp64)) :=
  propLogic18 _ _ _ Shared03.fact19 («conditional_rule.sum-baire» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact73 : T0Space (ℕ → Bool) :=
  propLogic23 _ _ Shared03.fact758 («conditional_rule.countable-power-t0» (X := (Bool)))
private theorem fact74 : T0Space (sp64) :=
  propLogic61 _ _ _ fact73 Shared03.fact38 («conditional_rule.sum-t0» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact75 : TopologyByExample.TDSpace (sp29) :=
  propLogic61 _ _ _ Shared02.fact91 Shared03.fact254 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact76 : ¬(T1Space (sp29)) :=
  propLogic18 _ _ _ Shared03.fact1405 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact77 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic18 _ _ _ Shared03.fact1404 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact78 : ¬(T2Space (sp29)) :=
  propLogic18 _ _ _ Shared03.fact1407 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact79 : ¬(TopologyByExample.DSpace (sp29)) :=
  propLogic18 _ _ _ Shared03.fact225 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact80 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic18 _ _ _ Shared03.fact262 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact81 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic18 _ _ _ Shared03.fact250 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact82 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic24 _ _ _ Shared02.fact66 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact83 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic24 _ _ _ Shared02.fact92 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact84 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic24 _ _ _ Shared02.fact70 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact85 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic24 _ _ _ Shared02.fact69 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact86 : ¬(TopologyByExample.CoreCompactSpace (sp29)) :=
  propLogic24 _ _ _ Shared02.fact86 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact87 : ¬(CompactSpace (sp29)) :=
  propLogic24 _ _ _ Shared02.fact82 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact88 : ¬(LocallyCompactSpace (sp29)) :=
  propLogic24 _ _ _ Shared02.fact83 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact89 : ¬(PrespectralSpace (sp29)) :=
  propLogic24 _ _ _ Shared02.fact84 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact90 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic18 _ _ _ Shared03.fact203 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact91 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic24 _ _ _ Shared02.fact90 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact92 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic18 _ _ _ Shared03.fact1410 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact93 : ¬(Finite (sp29)) :=
  propLogic24 _ _ _ Shared02.fact89 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact94 : Countable (sp29) :=
  propLogic61 _ _ _ Shared02.fact67 Shared03.fact222 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact95 : ¬(FirstCountableTopology (sp29)) :=
  propLogic24 _ _ _ Shared02.fact65 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact96 : ¬(SecondCountableTopology (sp29)) :=
  propLogic24 _ _ _ Shared02.fact68 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact97 : ¬(BaireSpace (sp29)) :=
  propLogic18 _ _ _ Shared03.fact1401 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact98 : T0Space (sp29) :=
  propLogic61 _ _ _ Shared02.fact74 Shared03.fact257 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact99 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic34 _ _ _ Shared03.fact1338 («conditional_rule.sum-t-d» (X := (sp75)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact100 : ¬(T1Space (sp26)) :=
  propLogic34 _ _ _ Shared03.fact1340 («conditional_rule.sum-t1» (X := (sp75)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact101 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic34 _ _ _ Shared03.fact1330 («conditional_rule.sum-kc-space» (X := (sp75)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact102 : ¬(T2Space (sp26)) :=
  propLogic34 _ _ _ Shared03.fact1342 («conditional_rule.sum-t2» (X := (sp75)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact103 : TopologyByExample.DSpace (sp75) :=
  propLogic3 _ _ _ Shared02.fact88 Shared03.fact1425 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact104 : TopologyByExample.DSpace (sp26) :=
  propLogic60 _ _ _ fact103 Shared03.fact1326 («conditional_rule.sum-d-space» (X := (sp75)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact105 : TopologyByExample.WellFilteredSpace (sp75) :=
  propLogic3 _ _ _ Shared02.fact87 Shared03.fact1432 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact106 : TopologyByExample.WellFilteredSpace (sp26) :=
  propLogic60 _ _ _ fact105 Shared03.fact1344 («conditional_rule.sum-well-filtered» (X := (sp75)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact107 : TopologyByExample.SoberSpace (sp75) :=
  propLogic3 _ _ _ Shared02.fact85 Shared03.fact1255 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact108 : TopologyByExample.SoberSpace (sp26) :=
  propLogic60 _ _ _ fact107 Shared03.fact1337 («conditional_rule.sum-sober» (X := (sp75)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition109 : Nonempty TopologyByExample.ArensSpace := by
  have h237 : Nonempty TopologyByExample.ArensSpace := inferInstance
  exact h237
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition110 : Nonempty ℚ := by
  have h239 : Nonempty ℚ := inferInstance
  exact h239
private theorem fact111 : ¬(AlexandrovDiscrete (sp75)) :=
  have _h238 : Nonempty TopologyByExample.ArensSpace := condition109
  have _h240 : Nonempty ℚ := condition110
  propLogic32 _ _ _ Shared02.fact66 («conditional_rule.product-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact112 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic32 _ _ _ fact111 («conditional_rule.sum-alexandrov» (X := (sp75)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact113 : ¬(TopologyByExample.ScottTopologySpace (sp75)) :=
  have _h245 : Nonempty TopologyByExample.ArensSpace := condition109
  have _h246 : Nonempty ℚ := condition110
  propLogic35 _ _ _ _ _ Shared02.fact92 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact114 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic32 _ _ _ fact113 («conditional_rule.sum-scott» (X := (sp75)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact115 : ¬(TopologyByExample.BSpace (sp75)) :=
  have _h251 : Nonempty TopologyByExample.ArensSpace := condition109
  have _h252 : Nonempty ℚ := condition110
  propLogic32 _ _ _ Shared02.fact70 («conditional_rule.product-b-space» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact116 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic32 _ _ _ fact115 («conditional_rule.sum-b-space» (X := (sp75)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact117 : ¬(TopologyByExample.CSpace (sp75)) :=
  have _h257 : Nonempty TopologyByExample.ArensSpace := condition109
  have _h258 : Nonempty ℚ := condition110
  propLogic32 _ _ _ Shared02.fact69 («conditional_rule.product-c-space» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact118 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic32 _ _ _ fact117 («conditional_rule.sum-c-space» (X := (sp75)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact119 : ¬(TopologyByExample.CoreCompactSpace (sp75)) :=
  have _h263 : Nonempty TopologyByExample.ArensSpace := condition109
  have _h264 : Nonempty ℚ := condition110
  propLogic32 _ _ _ Shared02.fact86 («conditional_rule.product-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact120 : ¬(TopologyByExample.CoreCompactSpace (sp26)) :=
  propLogic32 _ _ _ fact119 («conditional_rule.sum-core-compact» (X := (sp75)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact121 : ¬(CompactSpace (sp75)) :=
  have _h269 : Nonempty TopologyByExample.ArensSpace := condition109
  have _h270 : Nonempty ℚ := condition110
  propLogic32 _ _ _ Shared02.fact82 («conditional_rule.product-compact» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact122 : ¬(CompactSpace (sp26)) :=
  propLogic32 _ _ _ fact121 («conditional_rule.sum-compact» (X := (sp75)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact123 : ¬(LocallyCompactSpace (sp75)) :=
  have _h275 : Nonempty TopologyByExample.ArensSpace := condition109
  have _h276 : Nonempty ℚ := condition110
  propLogic65 _ _ _ Shared02.fact83 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact124 : ¬(LocallyCompactSpace (sp26)) :=
  propLogic32 _ _ _ fact123 («conditional_rule.sum-locally-compact» (X := (sp75)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact125 : ¬(PrespectralSpace (sp75)) :=
  have _h281 : Nonempty TopologyByExample.ArensSpace := condition109
  have _h282 : Nonempty ℚ := condition110
  propLogic32 _ _ _ Shared02.fact84 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact126 : ¬(PrespectralSpace (sp26)) :=
  propLogic32 _ _ _ fact125 («conditional_rule.sum-compact-open-basis» (X := (sp75)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact127 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic34 _ _ _ Shared03.fact1320 («conditional_rule.sum-coherent» (X := (sp75)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact128 : ¬(TopologicalSpace.NoetherianSpace (sp75)) :=
  have _h289 : Nonempty TopologyByExample.ArensSpace := condition109
  have _h290 : Nonempty ℚ := condition110
  propLogic32 _ _ _ Shared02.fact90 («conditional_rule.product-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact129 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic32 _ _ _ fact128 («conditional_rule.sum-noetherian» (X := (sp75)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact130 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic34 _ _ _ Shared03.fact1348 («conditional_rule.sum-zero-dimensional» (X := (sp75)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact131 : ¬(Finite (sp75)) :=
  have _h297 : Nonempty TopologyByExample.ArensSpace := condition109
  have _h298 : Nonempty ℚ := condition110
  propLogic32 _ _ _ Shared02.fact89 («conditional_rule.product-finite» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact132 : ¬(Finite (sp26)) :=
  propLogic32 _ _ _ fact131 («conditional_rule.sum-finite» (X := (sp75)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact133 : Countable (sp75) :=
  propLogic3 _ _ _ Shared02.fact67 Shared03.fact1242 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact134 : Countable (sp26) :=
  propLogic60 _ _ _ fact133 Shared03.fact1325 («conditional_rule.sum-countable» (X := (sp75)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact135 : ¬(FirstCountableTopology (sp75)) :=
  have _h307 : Nonempty ℚ := condition110
  propLogic7 _ _ Shared02.fact65 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact136 : ¬(FirstCountableTopology (sp26)) :=
  propLogic32 _ _ _ fact135 («conditional_rule.sum-first-countable» (X := (sp75)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact137 : ¬(SecondCountableTopology (sp75)) :=
  have _h312 : Nonempty ℚ := condition110
  propLogic7 _ _ Shared02.fact68 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact138 : ¬(SecondCountableTopology (sp26)) :=
  propLogic32 _ _ _ fact137 («conditional_rule.sum-second-countable» (X := (sp75)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact139 : ¬(BaireSpace (sp75)) :=
  have _h317 : Nonempty TopologyByExample.ArensSpace := condition109
  have _h318 : Nonempty ℚ := condition110
  propLogic72 _ _ _ _ _ _ _ Shared03.fact1246 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact140 : ¬(BaireSpace (sp26)) :=
  propLogic32 _ _ _ fact139 («conditional_rule.sum-baire» (X := (sp75)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact141 : T0Space (sp75) :=
  propLogic3 _ _ _ Shared02.fact74 Shared03.fact1277 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact142 : T0Space (sp26) :=
  propLogic60 _ _ _ fact141 Shared03.fact1339 («conditional_rule.sum-t0» (X := (sp75)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact143 : TopologyByExample.TDSpace (sp45) :=
  propLogic3 _ _ _ Shared02.fact91 Shared03.fact864 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact144 : TopologyByExample.TDSpace (sp37) :=
  propLogic30 _ _ _ Shared03.fact1431 fact143 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp45)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition145 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h332 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h332
private theorem fact146 : ¬(T1Space (sp45)) :=
  have _h331 : Nonempty TopologyByExample.ArensSpace := condition109
  have _h333 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition145
  propLogic34 _ _ _ Shared03.fact865 («conditional_rule.product-t1» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact147 : ¬(T1Space (sp37)) :=
  propLogic33 _ _ _ fact146 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp45)))
private theorem fact148 : ¬(TopologyByExample.KCSpace (sp45)) :=
  have _h338 : Nonempty TopologyByExample.ArensSpace := condition109
  have _h339 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition145
  propLogic69 _ _ _ Shared03.fact858 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact149 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic33 _ _ _ fact148 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp45)))
private theorem fact150 : ¬(T2Space (sp45)) :=
  have _h344 : Nonempty TopologyByExample.ArensSpace := condition109
  have _h345 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition145
  propLogic34 _ _ _ Shared03.fact866 («conditional_rule.product-t2» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact151 : ¬(T2Space (sp37)) :=
  propLogic33 _ _ _ fact150 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp45)))
private theorem fact152 : TopologyByExample.DSpace (sp45) :=
  propLogic3 _ _ _ Shared02.fact88 Shared03.fact853 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact153 : TopologyByExample.DSpace (sp37) :=
  propLogic30 _ _ _ Shared03.fact1425 fact152 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp45)))
private theorem fact154 : TopologyByExample.WellFilteredSpace (sp45) :=
  propLogic3 _ _ _ Shared02.fact87 Shared03.fact867 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact155 : TopologyByExample.WellFilteredSpace (sp37) :=
  propLogic30 _ _ _ Shared03.fact1432 fact154 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp45)))
private theorem fact156 : TopologyByExample.SoberSpace (sp45) :=
  propLogic3 _ _ _ Shared02.fact85 Shared03.fact863 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact157 : TopologyByExample.SoberSpace (sp37) :=
  propLogic30 _ _ _ Shared03.fact1255 fact156 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp45)))
private theorem fact158 : ¬(AlexandrovDiscrete (sp45)) :=
  have _h362 : Nonempty TopologyByExample.ArensSpace := condition109
  have _h363 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition145
  propLogic32 _ _ _ Shared02.fact66 («conditional_rule.product-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact159 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic33 _ _ _ fact158 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp45)))
private theorem fact160 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  have _h368 : Nonempty TopologyByExample.ArensSpace := condition109
  have _h369 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition145
  propLogic35 _ _ _ _ _ Shared02.fact92 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact161 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic33 _ _ _ fact160 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp45)))
private theorem fact162 : ¬(TopologyByExample.BSpace (sp45)) :=
  have _h374 : Nonempty TopologyByExample.ArensSpace := condition109
  have _h375 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition145
  propLogic32 _ _ _ Shared02.fact70 («conditional_rule.product-b-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact163 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic33 _ _ _ fact162 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp45)))
private theorem fact164 : ¬(TopologyByExample.CSpace (sp45)) :=
  have _h380 : Nonempty TopologyByExample.ArensSpace := condition109
  have _h381 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition145
  propLogic32 _ _ _ Shared02.fact69 («conditional_rule.product-c-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact165 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic33 _ _ _ fact164 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp45)))
private theorem fact166 : ¬(TopologyByExample.CoreCompactSpace (sp45)) :=
  have _h386 : Nonempty TopologyByExample.ArensSpace := condition109
  have _h387 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition145
  propLogic32 _ _ _ Shared02.fact86 («conditional_rule.product-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact167 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic33 _ _ _ fact166 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp45)))
private theorem fact168 : ¬(CompactSpace (sp45)) :=
  have _h392 : Nonempty TopologyByExample.ArensSpace := condition109
  have _h393 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition145
  propLogic32 _ _ _ Shared02.fact82 («conditional_rule.product-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact169 : ¬(CompactSpace (sp37)) :=
  propLogic33 _ _ _ fact168 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp45)))
private theorem fact170 : ¬(LocallyCompactSpace (sp45)) :=
  have _h398 : Nonempty TopologyByExample.ArensSpace := condition109
  have _h399 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition145
  propLogic65 _ _ _ Shared02.fact83 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact171 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic33 _ _ _ fact170 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp45)))
private theorem fact172 : ¬(PrespectralSpace (sp45)) :=
  have _h404 : Nonempty TopologyByExample.ArensSpace := condition109
  have _h405 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition145
  propLogic32 _ _ _ Shared02.fact84 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact173 : ¬(PrespectralSpace (sp37)) :=
  propLogic33 _ _ _ fact172 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp45)))
private theorem fact174 : ¬(TopologyByExample.CoherentSpace (sp45)) :=
  have _h410 : Nonempty TopologyByExample.ArensSpace := condition109
  have _h411 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition145
  propLogic68 _ _ _ _ _ Shared03.fact282 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact175 : ¬(TopologyByExample.CoherentSpace (sp37)) :=
  propLogic33 _ _ _ fact174 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp45)))
private theorem fact176 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  have _h416 : Nonempty TopologyByExample.ArensSpace := condition109
  have _h417 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition145
  propLogic32 _ _ _ Shared02.fact90 («conditional_rule.product-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact177 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic33 _ _ _ fact176 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp45)))
private theorem fact178 : ¬(ZeroDimensionalSpace (sp45)) :=
  have _h422 : Nonempty TopologyByExample.ArensSpace := condition109
  have _h423 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition145
  propLogic34 _ _ _ Shared03.fact868 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact179 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic33 _ _ _ fact178 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp45)))
private theorem fact180 : ¬(Finite (sp45)) :=
  have _h428 : Nonempty TopologyByExample.ArensSpace := condition109
  have _h429 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition145
  propLogic32 _ _ _ Shared02.fact89 («conditional_rule.product-finite» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact181 : ¬(Finite (sp37)) :=
  propLogic33 _ _ _ fact180 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp45)))
private theorem fact182 : Countable (sp45) :=
  propLogic3 _ _ _ Shared02.fact67 Shared03.fact313 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact183 : Countable (sp37) :=
  propLogic30 _ _ _ Shared03.fact1242 fact182 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp45)))
private theorem fact184 : ¬(FirstCountableTopology (sp45)) :=
  have _h438 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition145
  propLogic7 _ _ Shared02.fact65 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact185 : ¬(FirstCountableTopology (sp37)) :=
  propLogic33 _ _ _ fact184 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp45)))
private theorem fact186 : ¬(SecondCountableTopology (sp45)) :=
  have _h443 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition145
  propLogic7 _ _ Shared02.fact68 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact187 : ¬(SecondCountableTopology (sp37)) :=
  propLogic33 _ _ _ fact186 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp45)))
private theorem fact188 : ¬(BaireSpace (sp37)) :=
  propLogic28 _ _ _ Shared03.fact1246 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp45)))
private theorem fact189 : T0Space (sp45) :=
  propLogic3 _ _ _ Shared02.fact74 Shared03.fact361 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact190 : T0Space (sp37) :=
  propLogic30 _ _ _ Shared03.fact1277 fact189 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp45)))
private theorem fact191 : TopologyByExample.TDSpace (sp47) :=
  propLogic61 _ _ _ Shared02.fact91 Shared02.fact1301 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact192 : T1Space (sp47) :=
  propLogic61 _ _ _ Shared02.fact93 Shared02.fact1304 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact193 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic18 _ _ _ Shared02.fact1296 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact194 : ¬(T2Space (sp47)) :=
  propLogic18 _ _ _ Shared02.fact1306 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact195 : TopologyByExample.DSpace (sp47) :=
  propLogic61 _ _ _ Shared02.fact88 Shared02.fact1294 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact196 : TopologyByExample.WellFilteredSpace (sp47) :=
  propLogic61 _ _ _ Shared02.fact87 Shared02.fact1309 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact197 : TopologyByExample.SoberSpace (sp47) :=
  propLogic61 _ _ _ Shared02.fact85 Shared02.fact1298 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact198 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic24 _ _ _ Shared02.fact66 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact199 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic24 _ _ _ Shared02.fact92 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact200 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic24 _ _ _ Shared02.fact70 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact201 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic24 _ _ _ Shared02.fact69 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact202 : ¬(TopologyByExample.CoreCompactSpace (sp47)) :=
  propLogic24 _ _ _ Shared02.fact86 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact203 : ¬(CompactSpace (sp47)) :=
  propLogic24 _ _ _ Shared02.fact82 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact204 : ¬(LocallyCompactSpace (sp47)) :=
  propLogic24 _ _ _ Shared02.fact83 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact205 : ¬(PrespectralSpace (sp47)) :=
  propLogic24 _ _ _ Shared02.fact84 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact206 : ¬(TopologyByExample.CoherentSpace (sp47)) :=
  propLogic18 _ _ _ Shared02.fact1286 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact207 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic24 _ _ _ Shared02.fact90 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact208 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic18 _ _ _ Shared02.fact1312 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact209 : ¬(Finite (sp47)) :=
  propLogic24 _ _ _ Shared02.fact89 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact210 : Countable (sp47) :=
  propLogic61 _ _ _ Shared02.fact67 Shared02.fact1290 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact211 : ¬(FirstCountableTopology (sp47)) :=
  propLogic24 _ _ _ Shared02.fact65 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact212 : ¬(SecondCountableTopology (sp47)) :=
  propLogic24 _ _ _ Shared02.fact68 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact213 : ¬(BaireSpace (sp47)) :=
  propLogic18 _ _ _ Shared02.fact1284 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact214 : T0Space (sp47) :=
  propLogic61 _ _ _ Shared02.fact74 Shared02.fact1303 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
private theorem fact215 : TopologyByExample.TDSpace (sp19) :=
  propLogic61 _ _ _ Shared03.fact795 Shared03.fact1305 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact216 : ¬(T1Space (sp19)) :=
  propLogic24 _ _ _ Shared03.fact797 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact217 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic24 _ _ _ Shared03.fact787 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact218 : ¬(T2Space (sp19)) :=
  propLogic24 _ _ _ Shared03.fact798 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact219 : TopologyByExample.DSpace (sp19) :=
  propLogic61 _ _ _ Shared03.fact781 Shared03.fact1294 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact220 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic18 _ _ _ Shared03.fact1313 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact221 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic18 _ _ _ Shared03.fact1303 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact222 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic18 _ _ _ Shared03.fact1283 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact223 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic18 _ _ _ Shared03.fact1301 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact224 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic18 _ _ _ Shared03.fact1284 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact225 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic18 _ _ _ Shared03.fact1286 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact226 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic61 _ _ _ Shared03.fact302 Shared03.fact1292 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact227 : ¬(CompactSpace (sp19)) :=
  propLogic24 _ _ _ Shared03.fact291 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact228 : LocallyCompactSpace (sp19) :=
  propLogic61 _ _ _ Shared03.fact301 Shared03.fact1298 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact229 : PrespectralSpace (sp19) :=
  propLogic61 _ _ _ Shared03.fact779 Shared03.fact1289 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact230 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic18 _ _ _ Shared03.fact1287 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact231 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic24 _ _ _ Shared03.fact338 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact232 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic24 _ _ _ Shared03.fact786 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact233 : ¬(Finite (sp19)) :=
  propLogic24 _ _ _ Shared03.fact782 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact234 : Countable (sp19) :=
  propLogic61 _ _ _ Shared03.fact312 Shared03.fact1293 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact235 : ¬(FirstCountableTopology (sp19)) :=
  propLogic18 _ _ _ Shared03.fact1296 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact236 : ¬(SecondCountableTopology (sp19)) :=
  propLogic18 _ _ _ Shared03.fact1302 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact237 : ¬(BaireSpace (sp19)) :=
  propLogic18 _ _ _ Shared03.fact1285 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact238 : T0Space (sp19) :=
  propLogic61 _ _ _ Shared03.fact360 Shared03.fact1306 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact239 : ¬(T1Space (sp1)) :=
  propLogic18 _ _ _ Shared03.fact1060 («conditional_rule.sum-t1» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp39)))
private theorem fact240 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic18 _ _ _ Shared03.fact1057 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp39)))
private theorem fact241 : ¬(T2Space (sp1)) :=
  propLogic18 _ _ _ Shared03.fact1061 («conditional_rule.sum-t2» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp39)))
private theorem fact242 : PrespectralSpace (sp1) :=
  propLogic61 _ _ _ Shared03.fact1323 Shared03.fact1055 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp39)))
private theorem fact243 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic18 _ _ _ Shared03.fact1062 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp39)))
private theorem fact244 : ¬(BaireSpace (sp1)) :=
  propLogic18 _ _ _ Shared03.fact1050 («conditional_rule.sum-baire» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp39)))
private theorem fact245 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic28 _ _ _ Shared01.fact937 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp39)))
private theorem fact246 : ¬(T2Space (sp20)) :=
  propLogic28 _ _ _ Shared01.fact946 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp39)))
private theorem fact247 : PrespectralSpace (sp20) :=
  propLogic30 _ _ _ Shared03.fact1288 Shared03.fact1055 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp39)))
private theorem fact248 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic28 _ _ _ Shared01.fact948 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp39)))
private theorem fact249 : ¬(BaireSpace (sp20)) :=
  propLogic33 _ _ _ Shared03.fact1050 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp39)))
private theorem fact250 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic24 _ _ _ Shared03.fact266 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact251 : ¬(T1Space (sp16)) :=
  propLogic24 _ _ _ Shared03.fact1174 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact252 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic24 _ _ _ Shared03.fact1329 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact253 : ¬(T2Space (sp16)) :=
  propLogic24 _ _ _ Shared03.fact1341 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact254 : TopologyByExample.DSpace (sp16) :=
  propLogic61 _ _ _ Shared03.fact1091 Shared03.fact1294 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact255 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic18 _ _ _ Shared03.fact1313 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact256 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic18 _ _ _ Shared03.fact1303 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact257 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic24 _ _ _ Shared03.fact267 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact258 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic18 _ _ _ Shared03.fact1301 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact259 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic18 _ _ _ Shared03.fact1284 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact260 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic18 _ _ _ Shared03.fact1286 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact261 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic61 _ _ _ Shared03.fact299 Shared03.fact1292 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact262 : CompactSpace (sp41) :=
  propLogic22 _ _ _ Shared03.fact1321 Shared03.fact14 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact263 : CompactSpace (sp16) :=
  propLogic61 _ _ _ Shared03.fact1099 fact262 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact264 : LocallyCompactSpace (sp16) :=
  propLogic61 _ _ _ Shared03.fact298 Shared03.fact1298 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact265 : PrespectralSpace (sp16) :=
  propLogic61 _ _ _ Shared03.fact1101 Shared03.fact1289 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact266 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic18 _ _ _ Shared03.fact1287 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact267 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic18 _ _ _ Shared03.fact1300 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact268 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic24 _ _ _ Shared03.fact1347 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact269 : ¬(Finite (sp16)) :=
  propLogic24 _ _ _ Shared03.fact323 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact270 : Countable (sp16) :=
  propLogic61 _ _ _ Shared03.fact311 Shared03.fact1293 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact271 : ¬(FirstCountableTopology (sp16)) :=
  propLogic18 _ _ _ Shared03.fact1296 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact272 : ¬(SecondCountableTopology (sp16)) :=
  propLogic18 _ _ _ Shared03.fact1302 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact273 : ¬(BaireSpace (sp16)) :=
  propLogic18 _ _ _ Shared03.fact1285 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact274 : T0Space (sp16) :=
  propLogic61 _ _ _ Shared03.fact265 Shared03.fact1306 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact275 : ¬(TopologyByExample.TDSpace (sp49)) :=
  propLogic28 _ _ _ Shared03.fact266 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp75)))
private theorem fact276 : ¬(T1Space (sp49)) :=
  propLogic28 _ _ _ Shared03.fact1174 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp75)))
private theorem fact277 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic28 _ _ _ Shared03.fact1329 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp75)))
private theorem fact278 : ¬(T2Space (sp49)) :=
  propLogic28 _ _ _ Shared03.fact1341 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp75)))
private theorem fact279 : TopologyByExample.DSpace (sp49) :=
  propLogic30 _ _ _ Shared03.fact1091 fact103 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp75)))
private theorem fact280 : TopologyByExample.WellFilteredSpace (sp49) :=
  propLogic30 _ _ _ Shared03.fact1093 fact105 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp75)))
private theorem fact281 : TopologyByExample.SoberSpace (sp49) :=
  propLogic30 _ _ _ Shared03.fact1092 fact107 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp75)))
private theorem fact282 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic28 _ _ _ Shared03.fact267 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp75)))
private theorem fact283 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic33 _ _ _ fact113 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp75)))
private theorem fact284 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic33 _ _ _ fact115 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp75)))
private theorem fact285 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic33 _ _ _ fact117 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp75)))
private theorem fact286 : ¬(TopologyByExample.CoreCompactSpace (sp49)) :=
  propLogic33 _ _ _ fact119 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp75)))
private theorem fact287 : ¬(CompactSpace (sp49)) :=
  propLogic33 _ _ _ fact121 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp75)))
private theorem fact288 : ¬(LocallyCompactSpace (sp49)) :=
  propLogic33 _ _ _ fact123 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp75)))
private theorem fact289 : ¬(PrespectralSpace (sp49)) :=
  propLogic33 _ _ _ fact125 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp75)))
private theorem fact290 : T2Space (sp75) :=
  propLogic3 _ _ _ Shared02.fact76 Shared03.fact1245 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact291 : TopologyByExample.KCSpace (sp75) :=
  propLogic12 _ _ fact290 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (sp75)))
private theorem fact292 : TopologyByExample.CoherentSpace (sp75) :=
  propLogic12 _ _ fact291 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp75)))
private theorem fact293 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic30 _ _ _ Shared03.fact1558 fact292 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp75)))
private theorem fact294 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic33 _ _ _ fact128 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp75)))
private theorem fact295 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic28 _ _ _ Shared03.fact1347 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp75)))
private theorem fact296 : ¬(Finite (sp49)) :=
  propLogic28 _ _ _ Shared03.fact323 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp75)))
private theorem fact297 : Countable (sp49) :=
  propLogic30 _ _ _ Shared03.fact311 fact133 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp75)))
private theorem fact298 : ¬(FirstCountableTopology (sp49)) :=
  propLogic33 _ _ _ fact135 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp75)))
private theorem fact299 : ¬(SecondCountableTopology (sp49)) :=
  propLogic33 _ _ _ fact137 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp75)))
private theorem fact300 : ¬(BaireSpace (sp49)) :=
  propLogic33 _ _ _ fact139 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp75)))
private theorem fact301 : T0Space (sp49) :=
  propLogic30 _ _ _ Shared03.fact265 fact141 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp75)))
private theorem fact302 : TopologyByExample.TDSpace (sp62) :=
  propLogic23 _ _ Shared02.fact91 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.ArensSpace)))
private theorem fact303 : TopologyByExample.TDSpace (sp55) :=
  propLogic61 _ _ _ Shared03.fact1431 fact302 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp62)))
private theorem fact304 : ¬(T1Space (sp62)) :=
  have _h680 : Nonempty TopologyByExample.ArensSpace := condition109
  propLogic8 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.ArensSpace)))
private theorem fact305 : ¬(T1Space (sp55)) :=
  propLogic18 _ _ _ fact304 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp62)))
private theorem fact306 : ¬(TopologyByExample.KCSpace (sp62)) :=
  have _h685 : Nonempty TopologyByExample.ArensSpace := condition109
  propLogic8 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.ArensSpace)))
private theorem fact307 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic18 _ _ _ fact306 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp62)))
private theorem fact308 : ¬(T2Space (sp62)) :=
  have _h690 : Nonempty TopologyByExample.ArensSpace := condition109
  propLogic8 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.ArensSpace)))
private theorem fact309 : ¬(T2Space (sp55)) :=
  propLogic18 _ _ _ fact308 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp62)))
private theorem fact310 : TopologyByExample.DSpace (sp62) :=
  propLogic23 _ _ Shared02.fact88 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.ArensSpace)))
private theorem fact311 : TopologyByExample.DSpace (sp55) :=
  propLogic61 _ _ _ Shared03.fact1425 fact310 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp62)))
private theorem fact312 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic23 _ _ Shared02.fact87 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.ArensSpace)))
private theorem fact313 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic61 _ _ _ Shared03.fact1432 fact312 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp62)))
private theorem fact314 : TopologyByExample.SoberSpace (sp62) :=
  propLogic23 _ _ Shared02.fact85 («conditional_rule.open-extension-sober» (X := (TopologyByExample.ArensSpace)))
private theorem fact315 : TopologyByExample.SoberSpace (sp55) :=
  propLogic61 _ _ _ Shared03.fact1255 fact314 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp62)))
private theorem fact316 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic20 _ _ Shared02.fact66 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.ArensSpace)))
private theorem fact317 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic18 _ _ _ fact316 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp62)))
private theorem fact318 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic20 _ _ Shared02.fact92 («conditional_rule.open-extension-scott» (X := (TopologyByExample.ArensSpace)))
private theorem fact319 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic18 _ _ _ fact318 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp62)))
private theorem fact320 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic20 _ _ Shared02.fact70 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.ArensSpace)))
private theorem fact321 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic18 _ _ _ fact320 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp62)))
private theorem fact322 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic20 _ _ Shared02.fact69 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.ArensSpace)))
private theorem fact323 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic18 _ _ _ fact322 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp62)))
private theorem fact324 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  propLogic20 _ _ Shared02.fact86 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.ArensSpace)))
private theorem fact325 : ¬(TopologyByExample.CoreCompactSpace (sp55)) :=
  propLogic18 _ _ _ fact324 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp62)))
private theorem fact326 : ¬(CompactSpace (sp55)) :=
  propLogic24 _ _ _ Shared03.fact1421 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp62)))
private theorem fact327 : ¬(LocallyCompactSpace (sp62)) :=
  propLogic20 _ _ Shared02.fact83 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.ArensSpace)))
private theorem fact328 : ¬(LocallyCompactSpace (sp55)) :=
  propLogic18 _ _ _ fact327 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp62)))
private theorem fact329 : ¬(PrespectralSpace (sp62)) :=
  propLogic20 _ _ Shared02.fact84 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.ArensSpace)))
private theorem fact330 : ¬(PrespectralSpace (sp55)) :=
  propLogic18 _ _ _ fact329 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp62)))
private theorem fact331 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic23 _ _ Shared02.fact78 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.ArensSpace)))
private theorem fact332 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic61 _ _ _ Shared03.fact1420 fact331 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp62)))
private theorem fact333 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic20 _ _ Shared02.fact90 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.ArensSpace)))
private theorem fact334 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic18 _ _ _ fact333 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp62)))
private theorem fact335 : ¬(ZeroDimensionalSpace (sp62)) :=
  have _h745 : Nonempty TopologyByExample.ArensSpace := condition109
  propLogic8 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.ArensSpace)))
private theorem fact336 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic18 _ _ _ fact335 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp62)))
private theorem fact337 : ¬(Finite (sp62)) :=
  propLogic20 _ _ Shared02.fact89 («conditional_rule.open-extension-finite» (X := (TopologyByExample.ArensSpace)))
private theorem fact338 : ¬(Finite (sp55)) :=
  propLogic18 _ _ _ fact337 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp62)))
private theorem fact339 : Countable (sp62) :=
  propLogic23 _ _ Shared02.fact67 («conditional_rule.open-extension-countable» (X := (TopologyByExample.ArensSpace)))
private theorem fact340 : Countable (sp55) :=
  propLogic61 _ _ _ Shared03.fact1242 fact339 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp62)))
private theorem fact341 : ¬(FirstCountableTopology (sp62)) :=
  propLogic20 _ _ Shared02.fact65 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.ArensSpace)))
private theorem fact342 : ¬(FirstCountableTopology (sp55)) :=
  propLogic18 _ _ _ fact341 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp62)))
private theorem fact343 : ¬(SecondCountableTopology (sp62)) :=
  propLogic20 _ _ Shared02.fact68 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.ArensSpace)))
private theorem fact344 : ¬(SecondCountableTopology (sp55)) :=
  propLogic18 _ _ _ fact343 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp62)))
private theorem fact345 : ¬(BaireSpace (sp55)) :=
  propLogic24 _ _ _ Shared03.fact1246 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp62)))
private theorem fact346 : T0Space (sp62) :=
  propLogic23 _ _ Shared02.fact74 («conditional_rule.open-extension-t0» (X := (TopologyByExample.ArensSpace)))
private theorem fact347 : T0Space (sp55) :=
  propLogic61 _ _ _ Shared03.fact1277 fact346 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp62)))
private theorem fact348 : ¬(T1Space (sp2)) :=
  propLogic28 _ _ _ Shared03.fact1174 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp18)))
private theorem fact349 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic28 _ _ _ Shared03.fact1329 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp18)))
private theorem fact350 : ¬(T2Space (sp2)) :=
  propLogic28 _ _ _ Shared03.fact1341 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp18)))
private theorem fact351 : PrespectralSpace (sp18) :=
  propLogic30 _ _ _ Shared03.fact779 Shared03.fact1055 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact352 : PrespectralSpace (sp2) :=
  propLogic30 _ _ _ Shared03.fact1101 fact351 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp18)))
private theorem fact353 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic28 _ _ _ Shared03.fact1347 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp18)))
private theorem fact354 : ¬(BaireSpace (sp18)) :=
  propLogic33 _ _ _ Shared03.fact1050 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact355 : ¬(BaireSpace (sp2)) :=
  propLogic33 _ _ _ fact354 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp18)))
private theorem fact356 : TopologyByExample.TDSpace (sp18) :=
  propLogic30 _ _ _ Shared03.fact795 Shared03.fact1058 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact357 : ¬(T1Space (sp18)) :=
  propLogic28 _ _ _ Shared03.fact797 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact358 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic28 _ _ _ Shared03.fact787 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact359 : ¬(T2Space (sp18)) :=
  propLogic28 _ _ _ Shared03.fact798 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact360 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic33 _ _ _ Shared03.fact1049 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact361 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic28 _ _ _ Shared03.fact786 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact362 : ¬(Finite (sp18)) :=
  propLogic28 _ _ _ Shared03.fact782 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact363 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic33 _ _ _ Shared02.fact1354 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact364 : ¬(T1Space (sp14)) :=
  propLogic28 _ _ _ Shared03.fact797 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact365 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic28 _ _ _ Shared03.fact787 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact366 : ¬(T2Space (sp14)) :=
  propLogic28 _ _ _ Shared03.fact798 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact367 : TopologyByExample.DSpace (sp14) :=
  propLogic30 _ _ _ Shared03.fact781 Shared00.fact923 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact368 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic33 _ _ _ Shared00.fact938 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact369 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic33 _ _ _ Shared00.fact931 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact370 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic33 _ _ _ Shared02.fact1313 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact371 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic33 _ _ _ Shared00.fact929 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact372 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic33 _ _ _ Shared02.fact1315 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact373 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic33 _ _ _ Shared02.fact1317 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact374 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic30 _ _ _ Shared03.fact302 Shared02.fact1329 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact375 : ¬(CompactSpace (sp14)) :=
  propLogic28 _ _ _ Shared03.fact291 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact376 : LocallyCompactSpace (sp14) :=
  propLogic30 _ _ _ Shared03.fact301 Shared02.fact1343 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact377 : PrespectralSpace (sp14) :=
  propLogic30 _ _ _ Shared03.fact779 Shared00.fact920 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact378 : TopologyByExample.CoherentSpace (sp14) :=
  propLogic30 _ _ _ Shared03.fact778 Shared02.fact1321 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact379 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic28 _ _ _ Shared03.fact338 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact380 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic28 _ _ _ Shared03.fact786 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact381 : ¬(Finite (sp14)) :=
  propLogic28 _ _ _ Shared03.fact782 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact382 : Countable (sp14) :=
  propLogic30 _ _ _ Shared03.fact312 Shared02.fact1334 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact383 : ¬(FirstCountableTopology (sp14)) :=
  propLogic33 _ _ _ Shared02.fact1341 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact384 : ¬(SecondCountableTopology (sp14)) :=
  propLogic33 _ _ _ Shared02.fact1349 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact385 : ¬(BaireSpace (sp14)) :=
  propLogic33 _ _ _ Shared00.fact913 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact386 : T0Space (sp14) :=
  propLogic30 _ _ _ Shared03.fact360 Shared02.fact1356 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact387 : TopologyByExample.TDSpace (sp40) :=
  propLogic61 _ _ _ Shared03.fact795 Shared03.fact912 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact388 : ¬(T1Space (sp40)) :=
  propLogic24 _ _ _ Shared03.fact797 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact389 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic18 _ _ _ Shared03.fact30 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact390 : ¬(T2Space (sp40)) :=
  propLogic18 _ _ _ Shared03.fact40 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact391 : TopologyByExample.DSpace (sp40) :=
  propLogic61 _ _ _ Shared03.fact781 Shared03.fact422 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact392 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic18 _ _ _ Shared03.fact29 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact393 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic18 _ _ _ Shared03.fact35 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact394 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic18 _ _ _ Shared03.fact374 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact395 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic18 _ _ _ Shared03.fact343 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact396 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic18 _ _ _ Shared03.fact271 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact397 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic18 _ _ _ Shared03.fact270 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact398 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic61 _ _ _ Shared03.fact302 Shared03.fact24 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact399 : ¬(CompactSpace (sp40)) :=
  propLogic24 _ _ _ Shared03.fact291 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact400 : LocallyCompactSpace (sp40) :=
  propLogic61 _ _ _ Shared03.fact301 Shared03.fact23 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact401 : PrespectralSpace (sp40) :=
  propLogic61 _ _ _ Shared03.fact779 Shared03.fact16 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact402 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic61 _ _ _ Shared03.fact778 Shared03.fact899 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact403 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic24 _ _ _ Shared03.fact338 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact404 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic18 _ _ _ Shared03.fact1047 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact405 : ¬(Finite (sp40)) :=
  propLogic18 _ _ _ Shared03.fact11 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact406 : Countable (sp40) :=
  propLogic61 _ _ _ Shared03.fact312 Shared03.fact3 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact407 : ¬(FirstCountableTopology (sp40)) :=
  propLogic18 _ _ _ Shared03.fact0 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact408 : ¬(SecondCountableTopology (sp40)) :=
  propLogic18 _ _ _ Shared03.fact348 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact409 : ¬(BaireSpace (sp40)) :=
  propLogic18 _ _ _ Shared03.fact19 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact410 : T0Space (sp40) :=
  propLogic61 _ _ _ Shared03.fact360 Shared03.fact38 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact411 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic20 _ _ fact363 («conditional_rule.open-extension-t-d» (X := (sp14)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition412 : Nonempty TopologyByExample.KhalimskyLine := by
  have h900 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  exact h900
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition413 : Nonempty (sp14) := by
  have h901 : Nonempty TopologyByExample.KhalimskyLine := condition412
  let : Nonempty TopologyByExample.KhalimskyLine := h901
  have h899 : Nonempty (sp14) := inferInstance
  exact h899
private theorem fact414 : ¬(T1Space (sp6)) :=
  have _h902 : Nonempty (sp14) := condition413
  propLogic8 _ («conditional_rule.open-extension-not-t1» (X := (sp14)))
private theorem fact415 : ¬(TopologyByExample.KCSpace (sp6)) :=
  have _h905 : Nonempty (sp14) := condition413
  propLogic8 _ («conditional_rule.open-extension-not-kc-space» (X := (sp14)))
private theorem fact416 : ¬(T2Space (sp6)) :=
  have _h908 : Nonempty (sp14) := condition413
  propLogic8 _ («conditional_rule.open-extension-not-t2» (X := (sp14)))
private theorem fact417 : TopologyByExample.DSpace (sp6) :=
  propLogic23 _ _ fact367 («conditional_rule.open-extension-d-space» (X := (sp14)))
private theorem fact418 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic20 _ _ fact368 («conditional_rule.open-extension-well-filtered» (X := (sp14)))
private theorem fact419 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic20 _ _ fact369 («conditional_rule.open-extension-sober» (X := (sp14)))
private theorem fact420 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic20 _ _ fact370 («conditional_rule.open-extension-alexandrov» (X := (sp14)))
private theorem fact421 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic20 _ _ fact371 («conditional_rule.open-extension-scott» (X := (sp14)))
private theorem fact422 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic20 _ _ fact372 («conditional_rule.open-extension-b-space» (X := (sp14)))
private theorem fact423 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic20 _ _ fact373 («conditional_rule.open-extension-c-space» (X := (sp14)))
private theorem fact424 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic23 _ _ fact374 («conditional_rule.open-extension-core-compact» (X := (sp14)))
private theorem fact425 : CompactSpace (sp6) :=
  propLogic9 _ («conditional_rule.open-extension-compact» (X := (sp14)))
private theorem fact426 : LocallyCompactSpace (sp6) :=
  propLogic23 _ _ fact376 («conditional_rule.open-extension-locally-compact» (X := (sp14)))
private theorem fact427 : PrespectralSpace (sp6) :=
  propLogic23 _ _ fact377 («conditional_rule.open-extension-compact-open-basis» (X := (sp14)))
private theorem fact428 : TopologyByExample.CoherentSpace (sp6) :=
  propLogic23 _ _ fact378 («conditional_rule.open-extension-coherent» (X := (sp14)))
private theorem fact429 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic20 _ _ fact379 («conditional_rule.open-extension-noetherian» (X := (sp14)))
private theorem fact430 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h937 : Nonempty (sp14) := condition413
  propLogic8 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp14)))
private theorem fact431 : ¬(Finite (sp6)) :=
  propLogic20 _ _ fact381 («conditional_rule.open-extension-finite» (X := (sp14)))
private theorem fact432 : Countable (sp6) :=
  propLogic23 _ _ fact382 («conditional_rule.open-extension-countable» (X := (sp14)))
private theorem fact433 : ¬(FirstCountableTopology (sp6)) :=
  propLogic20 _ _ fact383 («conditional_rule.open-extension-first-countable» (X := (sp14)))
private theorem fact434 : ¬(SecondCountableTopology (sp6)) :=
  propLogic20 _ _ fact384 («conditional_rule.open-extension-second-countable» (X := (sp14)))
private theorem fact435 : ¬(BaireSpace (sp6)) :=
  propLogic20 _ _ fact385 («conditional_rule.open-extension-baire» (X := (sp14)))
private theorem fact436 : T0Space (sp6) :=
  propLogic23 _ _ fact386 («conditional_rule.open-extension-t0» (X := (sp14)))
private theorem fact437 : TopologyByExample.TDSpace (sp25) :=
  propLogic23 _ _ fact387 («conditional_rule.open-extension-t-d» (X := (sp40)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition438 : Nonempty (sp40) := by
  have h955 : Nonempty TopologyByExample.KhalimskyLine := condition412
  let : Nonempty TopologyByExample.KhalimskyLine := h955
  have h954 : Nonempty (sp40) := inferInstance
  exact h954
private theorem fact439 : ¬(T1Space (sp25)) :=
  have _h956 : Nonempty (sp40) := condition438
  propLogic8 _ («conditional_rule.open-extension-not-t1» (X := (sp40)))
private theorem fact440 : ¬(TopologyByExample.KCSpace (sp25)) :=
  have _h959 : Nonempty (sp40) := condition438
  propLogic8 _ («conditional_rule.open-extension-not-kc-space» (X := (sp40)))
private theorem fact441 : ¬(T2Space (sp25)) :=
  have _h962 : Nonempty (sp40) := condition438
  propLogic8 _ («conditional_rule.open-extension-not-t2» (X := (sp40)))
private theorem fact442 : TopologyByExample.DSpace (sp25) :=
  propLogic23 _ _ fact391 («conditional_rule.open-extension-d-space» (X := (sp40)))
private theorem fact443 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic20 _ _ fact392 («conditional_rule.open-extension-well-filtered» (X := (sp40)))
private theorem fact444 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic20 _ _ fact393 («conditional_rule.open-extension-sober» (X := (sp40)))
private theorem fact445 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic20 _ _ fact394 («conditional_rule.open-extension-alexandrov» (X := (sp40)))
private theorem fact446 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic20 _ _ fact395 («conditional_rule.open-extension-scott» (X := (sp40)))
private theorem fact447 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic20 _ _ fact396 («conditional_rule.open-extension-b-space» (X := (sp40)))
private theorem fact448 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic20 _ _ fact397 («conditional_rule.open-extension-c-space» (X := (sp40)))
private theorem fact449 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic23 _ _ fact398 («conditional_rule.open-extension-core-compact» (X := (sp40)))
private theorem fact450 : CompactSpace (sp25) :=
  propLogic9 _ («conditional_rule.open-extension-compact» (X := (sp40)))
private theorem fact451 : LocallyCompactSpace (sp25) :=
  propLogic23 _ _ fact400 («conditional_rule.open-extension-locally-compact» (X := (sp40)))
private theorem fact452 : PrespectralSpace (sp25) :=
  propLogic23 _ _ fact401 («conditional_rule.open-extension-compact-open-basis» (X := (sp40)))
private theorem fact453 : TopologyByExample.CoherentSpace (sp25) :=
  propLogic23 _ _ fact402 («conditional_rule.open-extension-coherent» (X := (sp40)))
private theorem fact454 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic20 _ _ fact403 («conditional_rule.open-extension-noetherian» (X := (sp40)))
private theorem fact455 : ¬(ZeroDimensionalSpace (sp25)) :=
  have _h991 : Nonempty (sp40) := condition438
  propLogic8 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp40)))
private theorem fact456 : ¬(Finite (sp25)) :=
  propLogic20 _ _ fact405 («conditional_rule.open-extension-finite» (X := (sp40)))
private theorem fact457 : Countable (sp25) :=
  propLogic23 _ _ fact406 («conditional_rule.open-extension-countable» (X := (sp40)))
private theorem fact458 : ¬(FirstCountableTopology (sp25)) :=
  propLogic20 _ _ fact407 («conditional_rule.open-extension-first-countable» (X := (sp40)))
private theorem fact459 : ¬(SecondCountableTopology (sp25)) :=
  propLogic20 _ _ fact408 («conditional_rule.open-extension-second-countable» (X := (sp40)))
private theorem fact460 : ¬(BaireSpace (sp25)) :=
  propLogic20 _ _ fact409 («conditional_rule.open-extension-baire» (X := (sp40)))
private theorem fact461 : T0Space (sp25) :=
  propLogic23 _ _ fact410 («conditional_rule.open-extension-t0» (X := (sp40)))
private theorem fact462 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic28 _ _ _ Shared03.fact266 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact463 : ¬(T1Space (sp15)) :=
  propLogic28 _ _ _ Shared03.fact1174 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact464 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic28 _ _ _ Shared03.fact1329 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact465 : ¬(T2Space (sp15)) :=
  propLogic28 _ _ _ Shared03.fact1341 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact466 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic33 _ _ _ Shared03.fact319 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact467 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic33 _ _ _ Shared03.fact369 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact468 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic33 _ _ _ Shared03.fact353 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact469 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic28 _ _ _ Shared03.fact267 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact470 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic33 _ _ _ Shared03.fact344 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact471 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic33 _ _ _ Shared03.fact273 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact472 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic33 _ _ _ Shared03.fact278 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact473 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic30 _ _ _ Shared03.fact299 Shared03.fact307 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact474 : CompactSpace (sp15) :=
  propLogic30 _ _ _ Shared03.fact1099 Shared03.fact1053 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact475 : LocallyCompactSpace (sp15) :=
  propLogic30 _ _ _ Shared03.fact298 Shared03.fact334 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact476 : PrespectralSpace (sp15) :=
  propLogic30 _ _ _ Shared03.fact1101 Shared03.fact1055 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact477 : TopologyByExample.CoherentSpace (sp15) :=
  propLogic30 _ _ _ Shared03.fact1558 Shared03.fact1052 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact478 : TopologicalSpace.NoetherianSpace (sp15) :=
  propLogic30 _ _ _ Shared03.fact1098 Shared03.fact1051 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact479 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic28 _ _ _ Shared03.fact1347 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact480 : ¬(Finite (sp15)) :=
  propLogic28 _ _ _ Shared03.fact323 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact481 : Countable (sp15) :=
  propLogic30 _ _ _ Shared03.fact311 Shared03.fact315 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact482 : ¬(FirstCountableTopology (sp15)) :=
  propLogic33 _ _ _ Shared03.fact326 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact483 : ¬(SecondCountableTopology (sp15)) :=
  propLogic33 _ _ _ Shared03.fact349 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact484 : ¬(BaireSpace (sp15)) :=
  propLogic33 _ _ _ Shared03.fact1050 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact485 : T0Space (sp15) :=
  propLogic30 _ _ _ Shared03.fact265 Shared03.fact363 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact486 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic9 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact487 : TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic23 _ _ Shared03.fact10 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact488 : TopologyByExample.TDSpace (sp75) :=
  propLogic3 _ _ _ Shared02.fact91 Shared03.fact1431 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact489 : T1Space (sp75) :=
  propLogic3 _ _ _ Shared02.fact93 Shared03.fact1261 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact490 : ZeroDimensionalSpace (sp75) :=
  propLogic3 _ _ _ Shared02.fact73 Shared03.fact1433 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (TopologyByExample.ArensSpace)) (Y := (ℚ)))
private theorem fact491 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic23 _ _ Shared02.fact1367 («conditional_rule.open-extension-core-compact» (X := (sp60)))
private theorem fact492 : CompactSpace (sp32) :=
  propLogic9 _ («conditional_rule.open-extension-compact» (X := (sp60)))
private theorem fact493 : LocallyCompactSpace (sp32) :=
  propLogic23 _ _ Shared00.fact1031 («conditional_rule.open-extension-locally-compact» (X := (sp60)))
private theorem fact494 : PrespectralSpace (sp32) :=
  propLogic23 _ _ Shared00.fact1016 («conditional_rule.open-extension-compact-open-basis» (X := (sp60)))
private theorem fact495 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic24 _ _ _ Shared03.fact266 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact496 : ¬(T1Space (sp33)) :=
  propLogic24 _ _ _ Shared03.fact1174 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact497 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic24 _ _ _ Shared03.fact1329 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact498 : ¬(T2Space (sp33)) :=
  propLogic24 _ _ _ Shared03.fact1341 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact499 : ¬(TopologyByExample.DSpace (sp67)) :=
  propLogic24 _ _ _ Shared03.fact224 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact500 : ¬(TopologyByExample.DSpace (sp33)) :=
  propLogic18 _ _ _ fact499 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact501 : ¬(TopologyByExample.WellFilteredSpace (sp67)) :=
  propLogic24 _ _ _ Shared03.fact261 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact502 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic18 _ _ _ fact501 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact503 : ¬(TopologyByExample.SoberSpace (sp67)) :=
  propLogic24 _ _ _ Shared03.fact249 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact504 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic18 _ _ _ fact503 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact505 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic24 _ _ _ Shared03.fact267 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact506 : ¬(PreconnectedSpace Bool) :=
  propLogic51 _ _ _ Shared03.fact706 fact62 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
private theorem fact507 : ¬(TopologyByExample.PathPreconnectedSpace Bool) :=
  propLogic0 _ _ fact506 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Bool)))
private theorem fact508 : ¬(TopologyByExample.UltraconnectedSpace Bool) :=
  propLogic0 _ _ fact507 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (Bool)))
private theorem fact509 : ¬(TopologyByExample.ScottTopologySpace (ℕ → Bool)) :=
  propLogic131 _ _ _ _ _ fact508 («conditional_rule.countable-power-scott» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition510 : Nonempty ℕ := by
  have h1105 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1105
  have h1104 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1105
    exact (inferInstance))
  exact h1104
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition511 : Nonempty (ℕ → Bool) := by
  have h1107 : Nonempty (ℕ → Bool) := inferInstance
  exact h1107
private theorem fact512 : ¬(TopologyByExample.ScottTopologySpace ((ℕ) × (ℕ → Bool))) :=
  have _h1106 : Nonempty ℕ := condition510
  have _h1108 : Nonempty (ℕ → Bool) := condition511
  propLogic70 _ _ _ _ _ fact509 («conditional_rule.product-scott-transfers» (X := (ℕ)) (Y := (ℕ → Bool)))
private theorem fact513 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic18 _ _ _ fact512 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact514 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic18 _ _ _ fact513 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact515 : ¬(TopologyByExample.BSpace (ℕ → Bool)) :=
  propLogic132 _ _ _ _ fact508 («conditional_rule.countable-power-b-space» (X := (Bool)))
private theorem fact516 : ¬(TopologyByExample.BSpace ((ℕ) × (ℕ → Bool))) :=
  have _h1117 : Nonempty ℕ := condition510
  have _h1118 : Nonempty (ℕ → Bool) := condition511
  propLogic34 _ _ _ fact515 («conditional_rule.product-b-space» (X := (ℕ)) (Y := (ℕ → Bool)))
private theorem fact517 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic18 _ _ _ fact516 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact518 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic18 _ _ _ fact517 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact519 : ¬(TopologyByExample.CSpace (ℕ → Bool)) :=
  propLogic132 _ _ _ _ fact508 («conditional_rule.countable-power-c-space» (X := (Bool)))
private theorem fact520 : ¬(TopologyByExample.CSpace ((ℕ) × (ℕ → Bool))) :=
  have _h1127 : Nonempty ℕ := condition510
  have _h1128 : Nonempty (ℕ → Bool) := condition511
  propLogic34 _ _ _ fact519 («conditional_rule.product-c-space» (X := (ℕ)) (Y := (ℕ → Bool)))
private theorem fact521 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic18 _ _ _ fact520 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact522 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic18 _ _ _ fact521 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact523 : TopologyByExample.CoreCompactSpace ((ℕ) × (ℕ → Bool)) :=
  propLogic3 _ _ _ Shared03.fact624 fact50 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (ℕ)) (Y := (ℕ → Bool)))
private theorem fact524 : TopologyByExample.CoreCompactSpace (sp67) :=
  propLogic61 _ _ _ Shared03.fact215 fact523 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact525 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic61 _ _ _ Shared03.fact299 fact524 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact526 : ¬(CompactSpace ((ℕ) × (ℕ → Bool))) :=
  have _h1141 : Nonempty ℕ := condition510
  have _h1142 : Nonempty (ℕ → Bool) := condition511
  propLogic32 _ _ _ Shared03.fact620 («conditional_rule.product-compact» (X := (ℕ)) (Y := (ℕ → Bool)))
private theorem fact527 : ¬(CompactSpace (sp67)) :=
  propLogic18 _ _ _ fact526 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact528 : ¬(CompactSpace (sp33)) :=
  propLogic18 _ _ _ fact527 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact529 : LocallyCompactSpace ((ℕ) × (ℕ → Bool)) :=
  propLogic3 _ _ _ Shared03.fact622 fact54 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ)) (Y := (ℕ → Bool)))
private theorem fact530 : LocallyCompactSpace (sp67) :=
  propLogic61 _ _ _ Shared03.fact214 fact529 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact531 : LocallyCompactSpace (sp33) :=
  propLogic61 _ _ _ Shared03.fact298 fact530 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact532 : PrespectralSpace ((ℕ) × (ℕ → Bool)) :=
  propLogic3 _ _ _ Shared03.fact623 fact56 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (ℕ)) (Y := (ℕ → Bool)))
private theorem fact533 : PrespectralSpace (sp67) :=
  propLogic61 _ _ _ Shared03.fact1054 fact532 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact534 : PrespectralSpace (sp33) :=
  propLogic61 _ _ _ Shared03.fact1101 fact533 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact535 : T2Space ((ℕ) × (ℕ → Bool)) :=
  propLogic3 _ _ _ Shared03.fact616 fact58 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ)) (Y := (ℕ → Bool)))
private theorem fact536 : TopologyByExample.KCSpace ((ℕ) × (ℕ → Bool)) :=
  propLogic12 _ _ fact535 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact537 : TopologyByExample.CoherentSpace ((ℕ) × (ℕ → Bool)) :=
  propLogic12 _ _ fact536 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact538 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic61 _ _ _ Shared03.fact1664 fact537 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact539 : TopologyByExample.CoherentSpace (sp33) :=
  propLogic61 _ _ _ Shared03.fact1558 fact538 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact540 : ¬(TopologicalSpace.NoetherianSpace ((ℕ) × (ℕ → Bool))) :=
  have _h1171 : Nonempty ℕ := condition510
  have _h1172 : Nonempty (ℕ → Bool) := condition511
  propLogic34 _ _ _ fact64 («conditional_rule.product-noetherian» (X := (ℕ)) (Y := (ℕ → Bool)))
private theorem fact541 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic18 _ _ _ fact540 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact542 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic18 _ _ _ fact541 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact543 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic24 _ _ _ Shared03.fact1347 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact544 : ¬(Finite (sp33)) :=
  propLogic24 _ _ _ Shared03.fact323 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact545 : ¬(Countable ((ℕ) × (ℕ → Bool))) :=
  have _h1183 : Nonempty ℕ := condition510
  have _h1184 : Nonempty (ℕ → Bool) := condition511
  propLogic34 _ _ _ fact68 («conditional_rule.product-countable» (X := (ℕ)) (Y := (ℕ → Bool)))
private theorem fact546 : ¬(Countable (sp67)) :=
  propLogic18 _ _ _ fact545 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact547 : ¬(Countable (sp33)) :=
  propLogic18 _ _ _ fact546 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact548 : FirstCountableTopology (ℕ → Bool) :=
  propLogic23 _ _ Shared03.fact734 («conditional_rule.countable-power-first-countable» (X := (Bool)))
private theorem fact549 : FirstCountableTopology ((ℕ) × (ℕ → Bool)) :=
  propLogic3 _ _ _ Shared03.fact631 fact548 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℕ)) (Y := (ℕ → Bool)))
private theorem fact550 : FirstCountableTopology (sp67) :=
  propLogic61 _ _ _ Shared03.fact231 fact549 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact551 : FirstCountableTopology (sp33) :=
  propLogic61 _ _ _ Shared03.fact1108 fact550 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact552 : SecondCountableTopology (ℕ → Bool) :=
  propLogic23 _ _ Shared03.fact733 («conditional_rule.countable-power-second-countable» (X := (Bool)))
private theorem fact553 : SecondCountableTopology ((ℕ) × (ℕ → Bool)) :=
  propLogic3 _ _ _ Shared03.fact630 fact552 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ)) (Y := (ℕ → Bool)))
private theorem fact554 : SecondCountableTopology (sp67) :=
  propLogic61 _ _ _ Shared03.fact244 fact553 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact555 : SecondCountableTopology (sp33) :=
  propLogic61 _ _ _ Shared03.fact1107 fact554 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact556 : ¬(BaireSpace (sp67)) :=
  propLogic24 _ _ _ Shared03.fact248 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact557 : ¬(BaireSpace (sp33)) :=
  propLogic18 _ _ _ fact556 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact558 : T0Space ((ℕ) × (ℕ → Bool)) :=
  propLogic3 _ _ _ Shared03.fact637 fact73 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ)) (Y := (ℕ → Bool)))
private theorem fact559 : T0Space (sp67) :=
  propLogic61 _ _ _ Shared03.fact252 fact558 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact560 : T0Space (sp33) :=
  propLogic61 _ _ _ Shared03.fact265 fact559 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact561 : TopologyByExample.TDSpace ((ℕ) × (ℕ → Bool)) :=
  propLogic3 _ _ _ Shared03.fact636 fact36 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (ℕ)) (Y := (ℕ → Bool)))
private theorem fact562 : TopologyByExample.TDSpace (sp67) :=
  propLogic61 _ _ _ Shared03.fact253 fact561 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact563 : ¬(T1Space (sp67)) :=
  propLogic24 _ _ _ Shared03.fact1059 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact564 : ¬(TopologyByExample.KCSpace (sp67)) :=
  propLogic24 _ _ _ Shared03.fact1403 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact565 : ¬(T2Space (sp67)) :=
  propLogic24 _ _ _ Shared03.fact1406 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact566 : ¬(LocallyPathConnectedSpace (ℕ → Bool)) :=
  propLogic133 _ _ _ fact507 («conditional_rule.countable-power-locally-path-connected» (X := (Bool)))
private theorem fact567 : ¬(AlexandrovDiscrete (ℕ → Bool)) :=
  propLogic1 _ _ fact566 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (ℕ → Bool)))
private theorem fact568 : ¬(AlexandrovDiscrete ((ℕ) × (ℕ → Bool))) :=
  have _h1230 : Nonempty ℕ := condition510
  have _h1231 : Nonempty (ℕ → Bool) := condition511
  propLogic34 _ _ _ fact567 («conditional_rule.product-alexandrov» (X := (ℕ)) (Y := (ℕ → Bool)))
private theorem fact569 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic18 _ _ _ fact568 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact570 : ¬(ZeroDimensionalSpace (sp67)) :=
  propLogic24 _ _ _ Shared03.fact1409 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact571 : ¬(Finite (sp67)) :=
  propLogic24 _ _ _ Shared03.fact227 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact572 : ¬(TopologyByExample.TDSpace (sp43)) :=
  propLogic18 _ _ _ Shared03.fact1172 («conditional_rule.sum-t-d» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact573 : ¬(T1Space (sp43)) :=
  propLogic18 _ _ _ Shared03.fact1175 («conditional_rule.sum-t1» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact574 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic18 _ _ _ Shared03.fact1166 («conditional_rule.sum-kc-space» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact575 : ¬(T2Space (sp43)) :=
  propLogic18 _ _ _ Shared03.fact1176 («conditional_rule.sum-t2» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact576 : TopologyByExample.DSpace ((ℕ) × (ℕ → Bool)) :=
  propLogic3 _ _ _ Shared03.fact629 fact42 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (ℕ)) (Y := (ℕ → Bool)))
private theorem fact577 : TopologyByExample.DSpace (sp43) :=
  propLogic61 _ _ _ fact576 Shared03.fact1163 («conditional_rule.sum-d-space» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact578 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic18 _ _ _ Shared03.fact1177 («conditional_rule.sum-well-filtered» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact579 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic18 _ _ _ Shared03.fact1171 («conditional_rule.sum-sober» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact580 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic18 _ _ _ Shared03.fact1148 («conditional_rule.sum-alexandrov» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact581 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic18 _ _ _ Shared03.fact1169 («conditional_rule.sum-scott» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact582 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic18 _ _ _ Shared03.fact1152 («conditional_rule.sum-b-space» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact583 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic18 _ _ _ Shared03.fact1156 («conditional_rule.sum-c-space» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact584 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic61 _ _ _ fact523 Shared03.fact1161 («conditional_rule.sum-core-compact» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact585 : ¬(CompactSpace (sp43)) :=
  propLogic24 _ _ _ fact526 («conditional_rule.sum-compact» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact586 : LocallyCompactSpace (sp43) :=
  propLogic61 _ _ _ fact529 Shared03.fact1167 («conditional_rule.sum-locally-compact» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact587 : PrespectralSpace (sp43) :=
  propLogic61 _ _ _ fact532 Shared03.fact1160 («conditional_rule.sum-compact-open-basis» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact588 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic61 _ _ _ fact537 Shared03.fact1158 («conditional_rule.sum-coherent» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact589 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic24 _ _ _ fact540 («conditional_rule.sum-noetherian» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact590 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic18 _ _ _ Shared03.fact1178 («conditional_rule.sum-zero-dimensional» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact591 : ¬(Finite (sp43)) :=
  propLogic18 _ _ _ Shared03.fact1164 («conditional_rule.sum-finite» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact592 : ¬(Countable (sp43)) :=
  propLogic24 _ _ _ fact545 («conditional_rule.sum-countable» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact593 : FirstCountableTopology (sp43) :=
  propLogic61 _ _ _ fact549 Shared03.fact1165 («conditional_rule.sum-first-countable» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact594 : SecondCountableTopology (sp43) :=
  propLogic61 _ _ _ fact553 Shared03.fact1170 («conditional_rule.sum-second-countable» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact595 : ¬(BaireSpace (sp43)) :=
  propLogic18 _ _ _ Shared03.fact1155 («conditional_rule.sum-baire» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact596 : T0Space (sp43) :=
  propLogic61 _ _ _ fact558 Shared03.fact1173 («conditional_rule.sum-t0» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact597 : TopologyByExample.TDSpace (sp69) :=
  propLogic23 _ _ fact561 («conditional_rule.closed-extension-t-d» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact598 : TopologyByExample.TDSpace (sp46) :=
  propLogic60 _ _ _ Shared02.fact1119 fact597 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (sp69)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition599 : Nonempty ((ℕ) × (ℕ → Bool)) := by
  have h1295 : Nonempty ℕ := condition510
  let : Nonempty ℕ := h1295
  have h1296 : Nonempty (ℕ → Bool) := condition511
  let : Nonempty (ℕ → Bool) := h1296
  have h1294 : Nonempty ((ℕ) × (ℕ → Bool)) := inferInstance
  exact h1294
private theorem fact600 : ¬(T1Space (sp69)) :=
  have _h1297 : Nonempty ((ℕ) × (ℕ → Bool)) := condition599
  propLogic8 _ («conditional_rule.closed-extension-not-t1» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact601 : ¬(T1Space (sp46)) :=
  propLogic34 _ _ _ fact600 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp69)))
private theorem fact602 : ¬(TopologyByExample.KCSpace (sp69)) :=
  have _h1302 : Nonempty ((ℕ) × (ℕ → Bool)) := condition599
  propLogic8 _ («conditional_rule.closed-extension-not-kc-space» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact603 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic34 _ _ _ fact602 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (sp69)))
private theorem fact604 : ¬(T2Space (sp69)) :=
  have _h1307 : Nonempty ((ℕ) × (ℕ → Bool)) := condition599
  propLogic8 _ («conditional_rule.closed-extension-not-t2» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact605 : ¬(T2Space (sp46)) :=
  propLogic34 _ _ _ fact604 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp69)))
private theorem fact606 : TopologyByExample.DSpace (sp69) :=
  propLogic23 _ _ fact576 («conditional_rule.closed-extension-d-space» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact607 : TopologyByExample.DSpace (sp46) :=
  propLogic60 _ _ _ Shared03.fact1149 fact606 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (sp69)))
private theorem fact608 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic32 _ _ _ Shared03.fact51 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (sp69)))
private theorem fact609 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic32 _ _ _ Shared03.fact52 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (sp69)))
private theorem fact610 : ¬(AlexandrovDiscrete (sp69)) :=
  propLogic19 _ _ fact568 («conditional_rule.closed-extension-alexandrov-reflection» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact611 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic34 _ _ _ fact610 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (sp69)))
private theorem fact612 : ¬(TopologyByExample.ScottTopologySpace (sp69)) :=
  propLogic27 _ _ _ fact512 («conditional_rule.closed-extension-scott» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact613 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic34 _ _ _ fact612 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (sp69)))
private theorem fact614 : ¬(TopologyByExample.BSpace (sp69)) :=
  propLogic20 _ _ fact516 («conditional_rule.closed-extension-b-space» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact615 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic34 _ _ _ fact614 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (sp69)))
private theorem fact616 : ¬(TopologyByExample.CSpace (sp69)) :=
  propLogic20 _ _ fact520 («conditional_rule.closed-extension-c-space» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact617 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic34 _ _ _ fact616 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (sp69)))
private theorem fact618 : TopologyByExample.CoreCompactSpace (sp69) :=
  propLogic23 _ _ fact523 («conditional_rule.closed-extension-core-compact» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact619 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic60 _ _ _ Shared03.fact74 fact618 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (sp69)))
private theorem fact620 : ¬(CompactSpace (sp69)) :=
  propLogic20 _ _ fact526 («conditional_rule.closed-extension-compact» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact621 : ¬(CompactSpace (sp46)) :=
  propLogic34 _ _ _ fact620 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp69)))
private theorem fact622 : LocallyCompactSpace (sp69) :=
  propLogic23 _ _ fact529 («conditional_rule.closed-extension-locally-compact» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact623 : LocallyCompactSpace (sp46) :=
  propLogic60 _ _ _ Shared03.fact73 fact622 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp69)))
private theorem fact624 : PrespectralSpace (sp69) :=
  propLogic23 _ _ fact532 («conditional_rule.closed-extension-compact-open-basis» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact625 : PrespectralSpace (sp46) :=
  propLogic60 _ _ _ Shared03.fact65 fact624 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (sp69)))
private theorem fact626 : TopologyByExample.CoherentSpace (sp69) :=
  propLogic23 _ _ fact537 («conditional_rule.closed-extension-coherent» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact627 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic60 _ _ _ Shared01.fact460 fact626 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (sp69)))
private theorem fact628 : ¬(TopologicalSpace.NoetherianSpace (sp69)) :=
  propLogic20 _ _ fact540 («conditional_rule.closed-extension-noetherian» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact629 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic34 _ _ _ fact628 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (sp69)))
private theorem fact630 : ¬(ZeroDimensionalSpace (sp69)) :=
  have _h1360 : Nonempty ((ℕ) × (ℕ → Bool)) := condition599
  propLogic8 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact631 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic34 _ _ _ fact630 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (sp69)))
private theorem fact632 : ¬(Finite (ℕ → Bool)) :=
  propLogic0 _ _ fact68 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (ℕ → Bool)))
private theorem fact633 : ¬(Finite ((ℕ) × (ℕ → Bool))) :=
  have _h1368 : Nonempty ℕ := condition510
  have _h1369 : Nonempty (ℕ → Bool) := condition511
  propLogic34 _ _ _ fact632 («conditional_rule.product-finite» (X := (ℕ)) (Y := (ℕ → Bool)))
private theorem fact634 : ¬(Finite (sp69)) :=
  propLogic20 _ _ fact633 («conditional_rule.closed-extension-finite» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact635 : ¬(Finite (sp46)) :=
  propLogic34 _ _ _ fact634 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (sp69)))
private theorem fact636 : ¬(Countable (sp69)) :=
  propLogic20 _ _ fact545 («conditional_rule.closed-extension-countable» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact637 : ¬(Countable (sp46)) :=
  propLogic34 _ _ _ fact636 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (sp69)))
private theorem fact638 : FirstCountableTopology (sp69) :=
  propLogic23 _ _ fact549 («conditional_rule.closed-extension-first-countable» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact639 : FirstCountableTopology (sp46) :=
  propLogic60 _ _ _ Shared03.fact58 fact638 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (sp69)))
private theorem fact640 : SecondCountableTopology (sp69) :=
  propLogic23 _ _ fact553 («conditional_rule.closed-extension-second-countable» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact641 : SecondCountableTopology (sp46) :=
  propLogic60 _ _ _ Shared03.fact57 fact640 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (sp69)))
private theorem fact642 : ¬(BaireSpace (sp46)) :=
  propLogic32 _ _ _ Shared03.fact1154 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (sp69)))
private theorem fact643 : T0Space (sp69) :=
  propLogic23 _ _ fact558 («conditional_rule.closed-extension-t0» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact644 : T0Space (sp46) :=
  propLogic60 _ _ _ Shared03.fact89 fact643 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (sp69)))
private theorem fact645 : TopologyByExample.TDSpace (sp73) :=
  propLogic61 _ _ _ Shared02.fact1119 fact561 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact646 : T1Space ((ℕ) × (ℕ → Bool)) :=
  propLogic3 _ _ _ Shared03.fact628 fact38 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ)) (Y := (ℕ → Bool)))
private theorem fact647 : T1Space (sp73) :=
  propLogic61 _ _ _ Shared03.fact44 fact646 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact648 : ¬(TopologyByExample.KCSpace (sp73)) :=
  propLogic24 _ _ _ Shared03.fact82 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact649 : ¬(T2Space (sp73)) :=
  propLogic24 _ _ _ Shared03.fact59 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact650 : TopologyByExample.DSpace (sp73) :=
  propLogic61 _ _ _ Shared03.fact1149 fact576 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact651 : ¬(TopologyByExample.WellFilteredSpace (sp73)) :=
  propLogic24 _ _ _ Shared03.fact51 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact652 : ¬(TopologyByExample.SoberSpace (sp73)) :=
  propLogic24 _ _ _ Shared03.fact52 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact653 : ¬(AlexandrovDiscrete (sp73)) :=
  propLogic24 _ _ _ Shared03.fact1147 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact654 : ¬(TopologyByExample.ScottTopologySpace (sp73)) :=
  propLogic24 _ _ _ Shared03.fact1168 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact655 : ¬(TopologyByExample.BSpace (sp73)) :=
  propLogic24 _ _ _ Shared03.fact1151 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact656 : ¬(TopologyByExample.CSpace (sp73)) :=
  propLogic24 _ _ _ Shared03.fact1150 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact657 : TopologyByExample.CoreCompactSpace (sp73) :=
  propLogic61 _ _ _ Shared03.fact74 fact523 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact658 : ¬(CompactSpace (sp73)) :=
  propLogic18 _ _ _ fact526 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact659 : LocallyCompactSpace (sp73) :=
  propLogic61 _ _ _ Shared03.fact73 fact529 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact660 : PrespectralSpace (sp73) :=
  propLogic61 _ _ _ Shared03.fact65 fact532 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact661 : TopologyByExample.CoherentSpace (sp73) :=
  propLogic61 _ _ _ Shared01.fact460 fact537 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact662 : ¬(TopologicalSpace.NoetherianSpace (sp73)) :=
  propLogic18 _ _ _ fact540 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact663 : ¬(ZeroDimensionalSpace (sp73)) :=
  propLogic24 _ _ _ Shared03.fact70 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact664 : ¬(Finite (sp73)) :=
  propLogic24 _ _ _ Shared03.fact79 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact665 : ¬(Countable (sp73)) :=
  propLogic18 _ _ _ fact545 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact666 : FirstCountableTopology (sp73) :=
  propLogic61 _ _ _ Shared03.fact58 fact549 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact667 : SecondCountableTopology (sp73) :=
  propLogic61 _ _ _ Shared03.fact57 fact553 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact668 : ¬(BaireSpace (sp73)) :=
  propLogic24 _ _ _ Shared03.fact1154 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact669 : T0Space (sp73) :=
  propLogic61 _ _ _ Shared03.fact89 fact558 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact670 : TopologyByExample.TDSpace (sp71) :=
  propLogic61 _ _ _ fact36 Shared03.fact253 («conditional_rule.sum-t-d» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact671 : ¬(T1Space (sp71)) :=
  propLogic18 _ _ _ Shared03.fact1059 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact672 : ¬(TopologyByExample.KCSpace (sp71)) :=
  propLogic18 _ _ _ Shared03.fact1403 («conditional_rule.sum-kc-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact673 : ¬(T2Space (sp71)) :=
  propLogic18 _ _ _ Shared03.fact1406 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact674 : ¬(TopologyByExample.DSpace (sp71)) :=
  propLogic18 _ _ _ Shared03.fact224 («conditional_rule.sum-d-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact675 : ¬(TopologyByExample.WellFilteredSpace (sp71)) :=
  propLogic18 _ _ _ Shared03.fact261 («conditional_rule.sum-well-filtered» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact676 : ¬(TopologyByExample.SoberSpace (sp71)) :=
  propLogic18 _ _ _ Shared03.fact249 («conditional_rule.sum-sober» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact677 : ¬(AlexandrovDiscrete (sp71)) :=
  propLogic24 _ _ _ fact567 («conditional_rule.sum-alexandrov» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact678 : ¬(TopologyByExample.ScottTopologySpace (sp71)) :=
  propLogic24 _ _ _ fact509 («conditional_rule.sum-scott» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact679 : ¬(TopologyByExample.BSpace (sp71)) :=
  propLogic24 _ _ _ fact515 («conditional_rule.sum-b-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact680 : ¬(TopologyByExample.CSpace (sp71)) :=
  propLogic24 _ _ _ fact519 («conditional_rule.sum-c-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact681 : TopologyByExample.CoreCompactSpace (sp71) :=
  propLogic61 _ _ _ fact50 Shared03.fact215 («conditional_rule.sum-core-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact682 : CompactSpace (sp71) :=
  propLogic61 _ _ _ fact52 Shared03.fact207 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact683 : LocallyCompactSpace (sp71) :=
  propLogic61 _ _ _ fact54 Shared03.fact214 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact684 : PrespectralSpace (sp71) :=
  propLogic61 _ _ _ fact56 Shared03.fact1054 («conditional_rule.sum-compact-open-basis» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact685 : TopologyByExample.CoherentSpace (sp71) :=
  propLogic61 _ _ _ fact60 Shared03.fact1664 («conditional_rule.sum-coherent» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact686 : ¬(TopologicalSpace.NoetherianSpace (sp71)) :=
  propLogic24 _ _ _ fact64 («conditional_rule.sum-noetherian» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact687 : ¬(ZeroDimensionalSpace (sp71)) :=
  propLogic18 _ _ _ Shared03.fact1409 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact688 : ¬(Finite (sp71)) :=
  propLogic24 _ _ _ fact632 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact689 : ¬(Countable (sp71)) :=
  propLogic24 _ _ _ fact68 («conditional_rule.sum-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact690 : FirstCountableTopology (sp71) :=
  propLogic61 _ _ _ fact548 Shared03.fact231 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact691 : SecondCountableTopology (sp71) :=
  propLogic61 _ _ _ fact552 Shared03.fact244 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact692 : ¬(BaireSpace (sp71)) :=
  propLogic18 _ _ _ Shared03.fact248 («conditional_rule.sum-baire» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact693 : T0Space (sp71) :=
  propLogic61 _ _ _ fact73 Shared03.fact252 («conditional_rule.sum-t0» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact694 : ¬(TopologyByExample.TDSpace (sp52)) :=
  propLogic33 _ _ _ Shared03.fact1172 («conditional_rule.sum-t-d» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact695 : ¬(T1Space (sp52)) :=
  propLogic33 _ _ _ Shared03.fact1175 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact696 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic33 _ _ _ Shared03.fact1166 («conditional_rule.sum-kc-space» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact697 : ¬(T2Space (sp52)) :=
  propLogic33 _ _ _ Shared03.fact1176 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact698 : TopologyByExample.DSpace (sp52) :=
  propLogic30 _ _ _ fact42 Shared03.fact1163 («conditional_rule.sum-d-space» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact699 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic33 _ _ _ Shared03.fact1177 («conditional_rule.sum-well-filtered» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact700 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic33 _ _ _ Shared03.fact1171 («conditional_rule.sum-sober» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact701 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic28 _ _ _ fact567 («conditional_rule.sum-alexandrov» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact702 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic28 _ _ _ fact509 («conditional_rule.sum-scott» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact703 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic28 _ _ _ fact515 («conditional_rule.sum-b-space» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact704 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic28 _ _ _ fact519 («conditional_rule.sum-c-space» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact705 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic30 _ _ _ fact50 Shared03.fact1161 («conditional_rule.sum-core-compact» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact706 : CompactSpace (sp52) :=
  propLogic30 _ _ _ fact52 Shared03.fact1159 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact707 : LocallyCompactSpace (sp52) :=
  propLogic30 _ _ _ fact54 Shared03.fact1167 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact708 : PrespectralSpace (sp52) :=
  propLogic30 _ _ _ fact56 Shared03.fact1160 («conditional_rule.sum-compact-open-basis» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact709 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic30 _ _ _ fact60 Shared03.fact1158 («conditional_rule.sum-coherent» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact710 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic28 _ _ _ fact64 («conditional_rule.sum-noetherian» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact711 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic33 _ _ _ Shared03.fact1178 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact712 : ¬(Finite (sp52)) :=
  propLogic28 _ _ _ fact632 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact713 : ¬(Countable (sp52)) :=
  propLogic28 _ _ _ fact68 («conditional_rule.sum-countable» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact714 : FirstCountableTopology (sp52) :=
  propLogic30 _ _ _ fact548 Shared03.fact1165 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact715 : SecondCountableTopology (sp52) :=
  propLogic30 _ _ _ fact552 Shared03.fact1170 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact716 : ¬(BaireSpace (sp52)) :=
  propLogic33 _ _ _ Shared03.fact1155 («conditional_rule.sum-baire» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact717 : T0Space (sp52) :=
  propLogic30 _ _ _ fact73 Shared03.fact1173 («conditional_rule.sum-t0» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact718 : TopologyByExample.TDSpace (sp76) :=
  propLogic61 _ _ _ fact36 Shared02.fact1119 («conditional_rule.sum-t-d» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact719 : TopologyByExample.TDSpace (sp59) :=
  propLogic23 _ _ fact718 («conditional_rule.open-extension-t-d» (X := (sp76)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition720 : Nonempty (sp76) := by
  have h1543 : Nonempty (ℕ → Bool) := condition511
  let : Nonempty (ℕ → Bool) := h1543
  have h1542 : Nonempty (sp76) := inferInstance
  exact h1542
private theorem fact721 : ¬(T1Space (sp59)) :=
  have _h1544 : Nonempty (sp76) := condition720
  propLogic8 _ («conditional_rule.open-extension-not-t1» (X := (sp76)))
private theorem fact722 : ¬(TopologyByExample.KCSpace (sp59)) :=
  have _h1547 : Nonempty (sp76) := condition720
  propLogic8 _ («conditional_rule.open-extension-not-kc-space» (X := (sp76)))
private theorem fact723 : ¬(T2Space (sp59)) :=
  have _h1550 : Nonempty (sp76) := condition720
  propLogic8 _ («conditional_rule.open-extension-not-t2» (X := (sp76)))
private theorem fact724 : TopologyByExample.DSpace (sp76) :=
  propLogic61 _ _ _ fact42 Shared03.fact1149 («conditional_rule.sum-d-space» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact725 : TopologyByExample.DSpace (sp59) :=
  propLogic23 _ _ fact724 («conditional_rule.open-extension-d-space» (X := (sp76)))
private theorem fact726 : ¬(TopologyByExample.WellFilteredSpace (sp76)) :=
  propLogic18 _ _ _ Shared03.fact51 («conditional_rule.sum-well-filtered» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact727 : ¬(TopologyByExample.WellFilteredSpace (sp59)) :=
  propLogic20 _ _ fact726 («conditional_rule.open-extension-well-filtered» (X := (sp76)))
private theorem fact728 : ¬(TopologyByExample.SoberSpace (sp76)) :=
  propLogic18 _ _ _ Shared03.fact52 («conditional_rule.sum-sober» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact729 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  propLogic20 _ _ fact728 («conditional_rule.open-extension-sober» (X := (sp76)))
private theorem fact730 : ¬(AlexandrovDiscrete (sp76)) :=
  propLogic24 _ _ _ fact567 («conditional_rule.sum-alexandrov» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact731 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic20 _ _ fact730 («conditional_rule.open-extension-alexandrov» (X := (sp76)))
private theorem fact732 : ¬(TopologyByExample.ScottTopologySpace (sp76)) :=
  propLogic24 _ _ _ fact509 («conditional_rule.sum-scott» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact733 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic20 _ _ fact732 («conditional_rule.open-extension-scott» (X := (sp76)))
private theorem fact734 : ¬(TopologyByExample.BSpace (sp76)) :=
  propLogic24 _ _ _ fact515 («conditional_rule.sum-b-space» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact735 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic20 _ _ fact734 («conditional_rule.open-extension-b-space» (X := (sp76)))
private theorem fact736 : ¬(TopologyByExample.CSpace (sp76)) :=
  propLogic24 _ _ _ fact519 («conditional_rule.sum-c-space» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact737 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic20 _ _ fact736 («conditional_rule.open-extension-c-space» (X := (sp76)))
private theorem fact738 : TopologyByExample.CoreCompactSpace (sp76) :=
  propLogic61 _ _ _ fact50 Shared03.fact74 («conditional_rule.sum-core-compact» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact739 : TopologyByExample.CoreCompactSpace (sp59) :=
  propLogic23 _ _ fact738 («conditional_rule.open-extension-core-compact» (X := (sp76)))
private theorem fact740 : CompactSpace (sp59) :=
  propLogic9 _ («conditional_rule.open-extension-compact» (X := (sp76)))
private theorem fact741 : LocallyCompactSpace (sp76) :=
  propLogic61 _ _ _ fact54 Shared03.fact73 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact742 : LocallyCompactSpace (sp59) :=
  propLogic23 _ _ fact741 («conditional_rule.open-extension-locally-compact» (X := (sp76)))
private theorem fact743 : PrespectralSpace (sp76) :=
  propLogic61 _ _ _ fact56 Shared03.fact65 («conditional_rule.sum-compact-open-basis» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact744 : PrespectralSpace (sp59) :=
  propLogic23 _ _ fact743 («conditional_rule.open-extension-compact-open-basis» (X := (sp76)))
private theorem fact745 : TopologyByExample.CoherentSpace (sp76) :=
  propLogic61 _ _ _ fact60 Shared01.fact460 («conditional_rule.sum-coherent» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact746 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic23 _ _ fact745 («conditional_rule.open-extension-coherent» (X := (sp76)))
private theorem fact747 : ¬(TopologicalSpace.NoetherianSpace (sp76)) :=
  propLogic24 _ _ _ fact64 («conditional_rule.sum-noetherian» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact748 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic20 _ _ fact747 («conditional_rule.open-extension-noetherian» (X := (sp76)))
private theorem fact749 : ¬(ZeroDimensionalSpace (sp59)) :=
  have _h1603 : Nonempty (sp76) := condition720
  propLogic8 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp76)))
private theorem fact750 : ¬(Finite (sp76)) :=
  propLogic24 _ _ _ fact632 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact751 : ¬(Finite (sp59)) :=
  propLogic20 _ _ fact750 («conditional_rule.open-extension-finite» (X := (sp76)))
private theorem fact752 : ¬(Countable (sp76)) :=
  propLogic24 _ _ _ fact68 («conditional_rule.sum-countable» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact753 : ¬(Countable (sp59)) :=
  propLogic20 _ _ fact752 («conditional_rule.open-extension-countable» (X := (sp76)))
private theorem fact754 : FirstCountableTopology (sp76) :=
  propLogic61 _ _ _ fact548 Shared03.fact58 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact755 : FirstCountableTopology (sp59) :=
  propLogic23 _ _ fact754 («conditional_rule.open-extension-first-countable» (X := (sp76)))
private theorem fact756 : SecondCountableTopology (sp76) :=
  propLogic61 _ _ _ fact552 Shared03.fact57 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact757 : SecondCountableTopology (sp59) :=
  propLogic23 _ _ fact756 («conditional_rule.open-extension-second-countable» (X := (sp76)))
private theorem fact758 : ¬(BaireSpace (sp76)) :=
  propLogic18 _ _ _ Shared03.fact1154 («conditional_rule.sum-baire» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact759 : ¬(BaireSpace (sp59)) :=
  propLogic20 _ _ fact758 («conditional_rule.open-extension-baire» (X := (sp76)))
private theorem fact760 : T0Space (sp76) :=
  propLogic61 _ _ _ fact73 Shared03.fact89 («conditional_rule.sum-t0» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact761 : T0Space (sp59) :=
  propLogic23 _ _ fact760 («conditional_rule.open-extension-t0» (X := (sp76)))
private theorem fact762 : T1Space (sp76) :=
  propLogic61 _ _ _ fact38 Shared03.fact44 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact763 : ¬(TopologyByExample.KCSpace (sp76)) :=
  propLogic18 _ _ _ Shared03.fact82 («conditional_rule.sum-kc-space» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact764 : ¬(T2Space (sp76)) :=
  propLogic18 _ _ _ Shared03.fact59 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact765 : CompactSpace (sp76) :=
  propLogic61 _ _ _ fact52 Shared03.fact62 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact766 : ¬(ZeroDimensionalSpace (sp76)) :=
  propLogic18 _ _ _ Shared03.fact70 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact767 : TopologyByExample.TDSpace (sp77) :=
  propLogic61 _ _ _ fact36 Shared03.fact1216 («conditional_rule.sum-t-d» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact768 : T1Space (sp77) :=
  propLogic61 _ _ _ fact38 Shared03.fact1183 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact769 : ¬(TopologyByExample.KCSpace (sp77)) :=
  propLogic18 _ _ _ Shared03.fact1213 («conditional_rule.sum-kc-space» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact770 : ¬(T2Space (sp77)) :=
  propLogic18 _ _ _ Shared03.fact1226 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact771 : TopologyByExample.DSpace (sp77) :=
  propLogic61 _ _ _ fact42 Shared03.fact1184 («conditional_rule.sum-d-space» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact772 : ¬(TopologyByExample.WellFilteredSpace (sp77)) :=
  propLogic18 _ _ _ Shared03.fact1185 («conditional_rule.sum-well-filtered» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact773 : ¬(TopologyByExample.SoberSpace (sp77)) :=
  propLogic18 _ _ _ Shared03.fact1186 («conditional_rule.sum-sober» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact774 : ¬(AlexandrovDiscrete (sp77)) :=
  propLogic24 _ _ _ fact567 («conditional_rule.sum-alexandrov» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact775 : ¬(TopologyByExample.ScottTopologySpace (sp77)) :=
  propLogic24 _ _ _ fact509 («conditional_rule.sum-scott» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact776 : ¬(TopologyByExample.BSpace (sp77)) :=
  propLogic24 _ _ _ fact515 («conditional_rule.sum-b-space» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact777 : ¬(TopologyByExample.CSpace (sp77)) :=
  propLogic24 _ _ _ fact519 («conditional_rule.sum-c-space» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact778 : TopologyByExample.CoreCompactSpace (sp77) :=
  propLogic61 _ _ _ fact50 Shared03.fact1202 («conditional_rule.sum-core-compact» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact779 : CompactSpace (sp77) :=
  propLogic61 _ _ _ fact52 Shared03.fact1196 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact780 : LocallyCompactSpace (sp77) :=
  propLogic61 _ _ _ fact54 Shared03.fact1201 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact781 : PrespectralSpace (sp77) :=
  propLogic61 _ _ _ fact56 Shared03.fact1199 («conditional_rule.sum-compact-open-basis» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact782 : TopologyByExample.CoherentSpace (sp77) :=
  propLogic61 _ _ _ fact60 Shared02.fact687 («conditional_rule.sum-coherent» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact783 : ¬(TopologicalSpace.NoetherianSpace (sp77)) :=
  propLogic24 _ _ _ fact64 («conditional_rule.sum-noetherian» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact784 : ¬(ZeroDimensionalSpace (sp77)) :=
  propLogic18 _ _ _ Shared03.fact1230 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact785 : ¬(Finite (sp77)) :=
  propLogic24 _ _ _ fact632 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact786 : ¬(Countable (sp77)) :=
  propLogic24 _ _ _ fact68 («conditional_rule.sum-countable» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact787 : ¬(FirstCountableTopology (sp77)) :=
  propLogic18 _ _ _ Shared03.fact1179 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact788 : ¬(SecondCountableTopology (sp77)) :=
  propLogic18 _ _ _ Shared03.fact1209 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact789 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic23 _ _ Shared03.fact707 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
private theorem fact790 : BaireSpace (ℕ → Bool) :=
  propLogic12 _ _ fact789 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → Bool)))
private theorem fact791 : BaireSpace (sp77) :=
  propLogic61 _ _ _ fact790 Shared03.fact1190 («conditional_rule.sum-baire» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact792 : T0Space (sp77) :=
  propLogic61 _ _ _ fact73 Shared03.fact1222 («conditional_rule.sum-t0» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact793 : TopologyByExample.TDSpace (sp12) :=
  propLogic30 _ _ _ Shared02.fact91 Shared01.fact1056 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact794 : ¬(T1Space (sp12)) :=
  propLogic33 _ _ _ Shared01.fact1059 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact795 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic33 _ _ _ Shared01.fact1048 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact796 : ¬(T2Space (sp12)) :=
  propLogic33 _ _ _ Shared01.fact1061 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact797 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic33 _ _ _ Shared01.fact1043 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact798 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic33 _ _ _ Shared01.fact1062 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact799 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic33 _ _ _ Shared01.fact1053 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact800 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic28 _ _ _ Shared02.fact66 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact801 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic28 _ _ _ Shared02.fact92 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact802 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic28 _ _ _ Shared02.fact70 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact803 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic28 _ _ _ Shared02.fact69 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact804 : ¬(TopologyByExample.CoreCompactSpace (sp12)) :=
  propLogic28 _ _ _ Shared02.fact86 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact805 : ¬(CompactSpace (sp12)) :=
  propLogic28 _ _ _ Shared02.fact82 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact806 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic28 _ _ _ Shared02.fact83 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact807 : ¬(PrespectralSpace (sp12)) :=
  propLogic28 _ _ _ Shared02.fact84 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact808 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic33 _ _ _ Shared03.fact1699 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact809 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic28 _ _ _ Shared02.fact90 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact810 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic33 _ _ _ Shared01.fact1069 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact811 : ¬(Finite (sp12)) :=
  propLogic28 _ _ _ Shared02.fact89 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact812 : Countable (sp12) :=
  propLogic30 _ _ _ Shared02.fact67 Shared01.fact1042 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact813 : ¬(FirstCountableTopology (sp12)) :=
  propLogic28 _ _ _ Shared02.fact65 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact814 : ¬(SecondCountableTopology (sp12)) :=
  propLogic28 _ _ _ Shared02.fact68 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact815 : BaireSpace (sp12) :=
  propLogic30 _ _ _ Shared02.fact72 Shared01.fact1028 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact816 : T0Space (sp12) :=
  propLogic30 _ _ _ Shared02.fact74 Shared03.fact1725 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact817 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic18 _ _ _ Shared03.fact1338 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact818 : ¬(T1Space (sp28)) :=
  propLogic18 _ _ _ Shared03.fact1340 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact819 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic18 _ _ _ Shared03.fact1330 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact820 : ¬(T2Space (sp28)) :=
  propLogic18 _ _ _ Shared03.fact1342 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact821 : TopologyByExample.DSpace (sp28) :=
  propLogic61 _ _ _ Shared02.fact88 Shared03.fact1326 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact822 : TopologyByExample.WellFilteredSpace (sp28) :=
  propLogic61 _ _ _ Shared02.fact87 Shared03.fact1344 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact823 : TopologyByExample.SoberSpace (sp28) :=
  propLogic61 _ _ _ Shared02.fact85 Shared03.fact1337 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact824 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic24 _ _ _ Shared02.fact66 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact825 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic24 _ _ _ Shared02.fact92 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact826 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic24 _ _ _ Shared02.fact70 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact827 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic24 _ _ _ Shared02.fact69 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact828 : ¬(TopologyByExample.CoreCompactSpace (sp28)) :=
  propLogic24 _ _ _ Shared02.fact86 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact829 : ¬(CompactSpace (sp28)) :=
  propLogic24 _ _ _ Shared02.fact82 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact830 : ¬(LocallyCompactSpace (sp28)) :=
  propLogic24 _ _ _ Shared02.fact83 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact831 : ¬(PrespectralSpace (sp28)) :=
  propLogic24 _ _ _ Shared02.fact84 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact832 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic18 _ _ _ Shared03.fact1320 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact833 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic24 _ _ _ Shared02.fact90 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact834 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic18 _ _ _ Shared03.fact1348 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact835 : ¬(Finite (sp28)) :=
  propLogic24 _ _ _ Shared02.fact89 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact836 : Countable (sp28) :=
  propLogic61 _ _ _ Shared02.fact67 Shared03.fact1325 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact837 : ¬(FirstCountableTopology (sp28)) :=
  propLogic24 _ _ _ Shared02.fact65 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact838 : ¬(SecondCountableTopology (sp28)) :=
  propLogic24 _ _ _ Shared02.fact68 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact839 : BaireSpace (sp28) :=
  propLogic61 _ _ _ Shared02.fact72 Shared03.fact1318 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact840 : T0Space (sp28) :=
  propLogic61 _ _ _ Shared02.fact74 Shared03.fact1339 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact841 : BaireSpace (sp45) :=
  have _h1788 : Nonempty TopologyByExample.ArensSpace := condition109
  have _h1789 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition145
  propLogic66 _ _ _ _ _ _ _ Shared02.fact72 Shared03.fact304 Shared03.fact867 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact842 : TopologyByExample.TDSpace (sp57) :=
  propLogic60 _ _ _ Shared02.fact91 Shared03.fact194 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact843 : T1Space (sp57) :=
  propLogic60 _ _ _ Shared02.fact93 Shared03.fact186 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact844 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic34 _ _ _ Shared02.fact1295 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact845 : ¬(T2Space (sp57)) :=
  propLogic34 _ _ _ Shared02.fact1305 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact846 : TopologyByExample.DSpace (sp57) :=
  propLogic60 _ _ _ Shared02.fact88 Shared02.fact1292 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact847 : TopologyByExample.WellFilteredSpace (sp57) :=
  propLogic60 _ _ _ Shared02.fact87 Shared02.fact1307 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact848 : TopologyByExample.SoberSpace (sp57) :=
  propLogic60 _ _ _ Shared02.fact85 Shared02.fact1297 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact849 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic32 _ _ _ Shared02.fact66 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact850 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic32 _ _ _ Shared02.fact92 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact851 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic32 _ _ _ Shared02.fact70 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact852 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic32 _ _ _ Shared02.fact69 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact853 : ¬(TopologyByExample.CoreCompactSpace (sp57)) :=
  propLogic32 _ _ _ Shared02.fact86 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact854 : ¬(CompactSpace (sp57)) :=
  propLogic32 _ _ _ Shared02.fact82 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact855 : ¬(LocallyCompactSpace (sp57)) :=
  propLogic32 _ _ _ Shared02.fact83 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact856 : ¬(PrespectralSpace (sp57)) :=
  propLogic32 _ _ _ Shared02.fact84 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact857 : ¬(TopologyByExample.CoherentSpace (sp57)) :=
  propLogic34 _ _ _ Shared03.fact202 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact858 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic32 _ _ _ Shared02.fact90 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact859 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic34 _ _ _ Shared02.fact1311 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact860 : ¬(Finite (sp57)) :=
  propLogic32 _ _ _ Shared02.fact89 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact861 : Countable (sp57) :=
  propLogic60 _ _ _ Shared02.fact67 Shared03.fact220 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact862 : ¬(FirstCountableTopology (sp57)) :=
  propLogic32 _ _ _ Shared02.fact65 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact863 : ¬(SecondCountableTopology (sp57)) :=
  propLogic32 _ _ _ Shared02.fact68 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact864 : BaireSpace (sp57) :=
  propLogic60 _ _ _ Shared02.fact72 Shared03.fact1435 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact865 : T0Space (sp57) :=
  propLogic60 _ _ _ Shared02.fact74 Shared03.fact256 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact866 : TopologyByExample.TDSpace (sp8) :=
  propLogic23 _ _ fact215 («conditional_rule.closed-extension-t-d» (X := (sp19)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition867 : Nonempty (sp19) := by
  have h1843 : Nonempty TopologyByExample.KhalimskyLine := condition412
  let : Nonempty TopologyByExample.KhalimskyLine := h1843
  have h1842 : Nonempty (sp19) := inferInstance
  exact h1842
private theorem fact868 : ¬(T1Space (sp8)) :=
  have _h1844 : Nonempty (sp19) := condition867
  propLogic8 _ («conditional_rule.closed-extension-not-t1» (X := (sp19)))
private theorem fact869 : ¬(TopologyByExample.KCSpace (sp8)) :=
  have _h1847 : Nonempty (sp19) := condition867
  propLogic8 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp19)))
private theorem fact870 : ¬(T2Space (sp8)) :=
  have _h1850 : Nonempty (sp19) := condition867
  propLogic8 _ («conditional_rule.closed-extension-not-t2» (X := (sp19)))
private theorem fact871 : TopologyByExample.DSpace (sp8) :=
  propLogic23 _ _ fact219 («conditional_rule.closed-extension-d-space» (X := (sp19)))
private theorem fact872 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic20 _ _ fact220 («conditional_rule.closed-extension-well-filtered» (X := (sp19)))
private theorem fact873 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic20 _ _ fact221 («conditional_rule.closed-extension-sober» (X := (sp19)))
private theorem fact874 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic19 _ _ fact222 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp19)))
private theorem fact875 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic27 _ _ _ fact223 («conditional_rule.closed-extension-scott» (X := (sp19)))
private theorem fact876 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic20 _ _ fact224 («conditional_rule.closed-extension-b-space» (X := (sp19)))
private theorem fact877 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic20 _ _ fact225 («conditional_rule.closed-extension-c-space» (X := (sp19)))
private theorem fact878 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic23 _ _ fact226 («conditional_rule.closed-extension-core-compact» (X := (sp19)))
private theorem fact879 : ¬(CompactSpace (sp8)) :=
  propLogic20 _ _ fact227 («conditional_rule.closed-extension-compact» (X := (sp19)))
private theorem fact880 : LocallyCompactSpace (sp8) :=
  propLogic23 _ _ fact228 («conditional_rule.closed-extension-locally-compact» (X := (sp19)))
private theorem fact881 : PrespectralSpace (sp8) :=
  propLogic23 _ _ fact229 («conditional_rule.closed-extension-compact-open-basis» (X := (sp19)))
private theorem fact882 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic20 _ _ fact230 («conditional_rule.closed-extension-coherent» (X := (sp19)))
private theorem fact883 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic20 _ _ fact231 («conditional_rule.closed-extension-noetherian» (X := (sp19)))
private theorem fact884 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h1879 : Nonempty (sp19) := condition867
  propLogic8 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp19)))
private theorem fact885 : ¬(Finite (sp8)) :=
  propLogic20 _ _ fact233 («conditional_rule.closed-extension-finite» (X := (sp19)))
private theorem fact886 : Countable (sp8) :=
  propLogic23 _ _ fact234 («conditional_rule.closed-extension-countable» (X := (sp19)))
private theorem fact887 : ¬(FirstCountableTopology (sp8)) :=
  propLogic20 _ _ fact235 («conditional_rule.closed-extension-first-countable» (X := (sp19)))
private theorem fact888 : ¬(SecondCountableTopology (sp8)) :=
  propLogic20 _ _ fact236 («conditional_rule.closed-extension-second-countable» (X := (sp19)))
private theorem fact889 : BaireSpace (sp8) :=
  propLogic9 _ («conditional_rule.closed-extension-baire» (X := (sp19)))
private theorem fact890 : T0Space (sp8) :=
  propLogic23 _ _ fact238 («conditional_rule.closed-extension-t0» (X := (sp19)))
private theorem fact891 : PrespectralSpace (TopologyByExample.ClosedExtension (sp1)) :=
  propLogic23 _ _ fact242 («conditional_rule.closed-extension-compact-open-basis» (X := (sp1)))
private theorem fact892 : PrespectralSpace (TopologyByExample.ClosedExtension (sp20)) :=
  propLogic23 _ _ fact247 («conditional_rule.closed-extension-compact-open-basis» (X := (sp20)))
private theorem fact893 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic20 _ _ fact250 («conditional_rule.closed-extension-t-d» (X := (sp16)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition894 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h1901 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h1901
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition895 : Nonempty (sp16) := by
  have h1902 : Nonempty TopologyByExample.NatTopScottSpace := condition894
  let : Nonempty TopologyByExample.NatTopScottSpace := h1902
  have h1900 : Nonempty (sp16) := inferInstance
  exact h1900
private theorem fact896 : ¬(T1Space (sp5)) :=
  have _h1903 : Nonempty (sp16) := condition895
  propLogic8 _ («conditional_rule.closed-extension-not-t1» (X := (sp16)))
private theorem fact897 : ¬(TopologyByExample.KCSpace (sp5)) :=
  have _h1906 : Nonempty (sp16) := condition895
  propLogic8 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp16)))
private theorem fact898 : ¬(T2Space (sp5)) :=
  have _h1909 : Nonempty (sp16) := condition895
  propLogic8 _ («conditional_rule.closed-extension-not-t2» (X := (sp16)))
private theorem fact899 : TopologyByExample.DSpace (sp5) :=
  propLogic23 _ _ fact254 («conditional_rule.closed-extension-d-space» (X := (sp16)))
private theorem fact900 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic20 _ _ fact255 («conditional_rule.closed-extension-well-filtered» (X := (sp16)))
private theorem fact901 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic20 _ _ fact256 («conditional_rule.closed-extension-sober» (X := (sp16)))
private theorem fact902 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic19 _ _ fact257 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp16)))
private theorem fact903 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic27 _ _ _ fact258 («conditional_rule.closed-extension-scott» (X := (sp16)))
private theorem fact904 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic20 _ _ fact259 («conditional_rule.closed-extension-b-space» (X := (sp16)))
private theorem fact905 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic20 _ _ fact260 («conditional_rule.closed-extension-c-space» (X := (sp16)))
private theorem fact906 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic23 _ _ fact261 («conditional_rule.closed-extension-core-compact» (X := (sp16)))
private theorem fact907 : CompactSpace (sp5) :=
  propLogic23 _ _ fact263 («conditional_rule.closed-extension-compact» (X := (sp16)))
private theorem fact908 : LocallyCompactSpace (sp5) :=
  propLogic23 _ _ fact264 («conditional_rule.closed-extension-locally-compact» (X := (sp16)))
private theorem fact909 : PrespectralSpace (sp5) :=
  propLogic23 _ _ fact265 («conditional_rule.closed-extension-compact-open-basis» (X := (sp16)))
private theorem fact910 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic20 _ _ fact266 («conditional_rule.closed-extension-coherent» (X := (sp16)))
private theorem fact911 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic20 _ _ fact267 («conditional_rule.closed-extension-noetherian» (X := (sp16)))
private theorem fact912 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h1938 : Nonempty (sp16) := condition895
  propLogic8 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp16)))
private theorem fact913 : ¬(Finite (sp5)) :=
  propLogic20 _ _ fact269 («conditional_rule.closed-extension-finite» (X := (sp16)))
private theorem fact914 : Countable (sp5) :=
  propLogic23 _ _ fact270 («conditional_rule.closed-extension-countable» (X := (sp16)))
private theorem fact915 : ¬(FirstCountableTopology (sp5)) :=
  propLogic20 _ _ fact271 («conditional_rule.closed-extension-first-countable» (X := (sp16)))
private theorem fact916 : ¬(SecondCountableTopology (sp5)) :=
  propLogic20 _ _ fact272 («conditional_rule.closed-extension-second-countable» (X := (sp16)))
private theorem fact917 : BaireSpace (sp5) :=
  propLogic9 _ («conditional_rule.closed-extension-baire» (X := (sp16)))
private theorem fact918 : T0Space (sp5) :=
  propLogic23 _ _ fact274 («conditional_rule.closed-extension-t0» (X := (sp16)))
private theorem fact919 : TopologyByExample.TDSpace (sp23) :=
  propLogic23 _ _ Shared03.fact1305 («conditional_rule.closed-extension-t-d» (X := (sp41)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition920 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h1956 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h1956
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition921 : Nonempty (sp41) := by
  have h1957 : Nonempty TopologyByExample.PosetTwoZeros := condition920
  let : Nonempty TopologyByExample.PosetTwoZeros := h1957
  have h1958 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h1958
  have h1955 : Nonempty (sp41) := inferInstance
  exact h1955
private theorem fact922 : ¬(T1Space (sp23)) :=
  have _h1959 : Nonempty (sp41) := condition921
  propLogic8 _ («conditional_rule.closed-extension-not-t1» (X := (sp41)))
private theorem fact923 : ¬(TopologyByExample.KCSpace (sp23)) :=
  have _h1962 : Nonempty (sp41) := condition921
  propLogic8 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp41)))
private theorem fact924 : ¬(T2Space (sp23)) :=
  have _h1965 : Nonempty (sp41) := condition921
  propLogic8 _ («conditional_rule.closed-extension-not-t2» (X := (sp41)))
private theorem fact925 : TopologyByExample.DSpace (sp23) :=
  propLogic23 _ _ Shared03.fact1294 («conditional_rule.closed-extension-d-space» (X := (sp41)))
private theorem fact926 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic20 _ _ Shared03.fact1313 («conditional_rule.closed-extension-well-filtered» (X := (sp41)))
private theorem fact927 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic20 _ _ Shared03.fact1303 («conditional_rule.closed-extension-sober» (X := (sp41)))
private theorem fact928 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic19 _ _ Shared03.fact1283 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp41)))
private theorem fact929 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic27 _ _ _ Shared03.fact1301 («conditional_rule.closed-extension-scott» (X := (sp41)))
private theorem fact930 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic20 _ _ Shared03.fact1284 («conditional_rule.closed-extension-b-space» (X := (sp41)))
private theorem fact931 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic20 _ _ Shared03.fact1286 («conditional_rule.closed-extension-c-space» (X := (sp41)))
private theorem fact932 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic23 _ _ Shared03.fact1292 («conditional_rule.closed-extension-core-compact» (X := (sp41)))
private theorem fact933 : CompactSpace (sp23) :=
  propLogic23 _ _ fact262 («conditional_rule.closed-extension-compact» (X := (sp41)))
private theorem fact934 : LocallyCompactSpace (sp23) :=
  propLogic23 _ _ Shared03.fact1298 («conditional_rule.closed-extension-locally-compact» (X := (sp41)))
private theorem fact935 : PrespectralSpace (sp23) :=
  propLogic23 _ _ Shared03.fact1289 («conditional_rule.closed-extension-compact-open-basis» (X := (sp41)))
private theorem fact936 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic20 _ _ Shared03.fact1287 («conditional_rule.closed-extension-coherent» (X := (sp41)))
private theorem fact937 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic20 _ _ Shared03.fact1300 («conditional_rule.closed-extension-noetherian» (X := (sp41)))
private theorem fact938 : ¬(ZeroDimensionalSpace (sp23)) :=
  have _h1994 : Nonempty (sp41) := condition921
  propLogic8 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp41)))
private theorem fact939 : ¬(Finite (sp23)) :=
  propLogic20 _ _ Shared03.fact1295 («conditional_rule.closed-extension-finite» (X := (sp41)))
private theorem fact940 : Countable (sp23) :=
  propLogic23 _ _ Shared03.fact1293 («conditional_rule.closed-extension-countable» (X := (sp41)))
private theorem fact941 : ¬(FirstCountableTopology (sp23)) :=
  propLogic20 _ _ Shared03.fact1296 («conditional_rule.closed-extension-first-countable» (X := (sp41)))
private theorem fact942 : ¬(SecondCountableTopology (sp23)) :=
  propLogic20 _ _ Shared03.fact1302 («conditional_rule.closed-extension-second-countable» (X := (sp41)))
private theorem fact943 : BaireSpace (sp23) :=
  propLogic9 _ («conditional_rule.closed-extension-baire» (X := (sp41)))
private theorem fact944 : T0Space (sp23) :=
  propLogic23 _ _ Shared03.fact1306 («conditional_rule.closed-extension-t0» (X := (sp41)))
private theorem fact945 : ¬(TopologyByExample.TDSpace (sp56)) :=
  propLogic34 _ _ _ Shared03.fact266 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact946 : ¬(T1Space (sp56)) :=
  propLogic34 _ _ _ Shared03.fact1174 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact947 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic34 _ _ _ Shared03.fact1329 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact948 : ¬(T2Space (sp56)) :=
  propLogic34 _ _ _ Shared03.fact1341 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact949 : TopologyByExample.DSpace (sp56) :=
  propLogic60 _ _ _ Shared02.fact88 Shared03.fact1091 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact950 : TopologyByExample.WellFilteredSpace (sp56) :=
  propLogic60 _ _ _ Shared02.fact87 Shared03.fact1093 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact951 : TopologyByExample.SoberSpace (sp56) :=
  propLogic60 _ _ _ Shared02.fact85 Shared03.fact1092 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact952 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic32 _ _ _ Shared02.fact66 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact953 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic32 _ _ _ Shared02.fact92 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact954 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic32 _ _ _ Shared02.fact70 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact955 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic32 _ _ _ Shared02.fact69 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact956 : ¬(TopologyByExample.CoreCompactSpace (sp56)) :=
  propLogic32 _ _ _ Shared02.fact86 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact957 : ¬(CompactSpace (sp56)) :=
  propLogic32 _ _ _ Shared02.fact82 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact958 : ¬(LocallyCompactSpace (sp56)) :=
  propLogic32 _ _ _ Shared02.fact83 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact959 : ¬(PrespectralSpace (sp56)) :=
  propLogic32 _ _ _ Shared02.fact84 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact960 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic60 _ _ _ Shared02.fact78 Shared03.fact1558 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact961 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic32 _ _ _ Shared02.fact90 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact962 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic34 _ _ _ Shared03.fact1347 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact963 : ¬(Finite (sp56)) :=
  propLogic32 _ _ _ Shared02.fact89 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact964 : Countable (sp56) :=
  propLogic60 _ _ _ Shared02.fact67 Shared03.fact311 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact965 : ¬(FirstCountableTopology (sp56)) :=
  propLogic32 _ _ _ Shared02.fact65 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact966 : ¬(SecondCountableTopology (sp56)) :=
  propLogic32 _ _ _ Shared02.fact68 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact967 : BaireSpace (sp56) :=
  propLogic60 _ _ _ Shared02.fact72 Shared01.fact635 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact968 : T0Space (sp56) :=
  propLogic60 _ _ _ Shared02.fact74 Shared03.fact265 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact969 : TopologyByExample.TDSpace (sp61) :=
  propLogic23 _ _ Shared02.fact91 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.ArensSpace)))
private theorem fact970 : ¬(T1Space (sp61)) :=
  have _h2059 : Nonempty TopologyByExample.ArensSpace := condition109
  propLogic8 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.ArensSpace)))
private theorem fact971 : ¬(TopologyByExample.KCSpace (sp61)) :=
  have _h2062 : Nonempty TopologyByExample.ArensSpace := condition109
  propLogic8 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.ArensSpace)))
private theorem fact972 : ¬(T2Space (sp61)) :=
  have _h2065 : Nonempty TopologyByExample.ArensSpace := condition109
  propLogic8 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.ArensSpace)))
private theorem fact973 : TopologyByExample.DSpace (sp61) :=
  propLogic23 _ _ Shared02.fact88 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.ArensSpace)))
private theorem fact974 : TopologyByExample.WellFilteredSpace (sp61) :=
  propLogic23 _ _ Shared02.fact87 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.ArensSpace)))
private theorem fact975 : TopologyByExample.SoberSpace (sp61) :=
  propLogic23 _ _ Shared02.fact85 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.ArensSpace)))
private theorem fact976 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic19 _ _ Shared02.fact66 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.ArensSpace)))
private theorem fact977 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic27 _ _ _ Shared02.fact92 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.ArensSpace)))
private theorem fact978 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic20 _ _ Shared02.fact70 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.ArensSpace)))
private theorem fact979 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic20 _ _ Shared02.fact69 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.ArensSpace)))
private theorem fact980 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  propLogic20 _ _ Shared02.fact86 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.ArensSpace)))
private theorem fact981 : ¬(CompactSpace (sp61)) :=
  propLogic20 _ _ Shared02.fact82 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.ArensSpace)))
private theorem fact982 : ¬(LocallyCompactSpace (sp61)) :=
  propLogic20 _ _ Shared02.fact83 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.ArensSpace)))
private theorem fact983 : ¬(PrespectralSpace (sp61)) :=
  propLogic20 _ _ Shared02.fact84 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.ArensSpace)))
private theorem fact984 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic23 _ _ Shared02.fact78 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.ArensSpace)))
private theorem fact985 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic20 _ _ Shared02.fact90 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.ArensSpace)))
private theorem fact986 : ¬(ZeroDimensionalSpace (sp61)) :=
  have _h2094 : Nonempty TopologyByExample.ArensSpace := condition109
  propLogic8 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.ArensSpace)))
private theorem fact987 : ¬(Finite (sp61)) :=
  propLogic20 _ _ Shared02.fact89 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.ArensSpace)))
private theorem fact988 : Countable (sp61) :=
  propLogic23 _ _ Shared02.fact67 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.ArensSpace)))
private theorem fact989 : ¬(FirstCountableTopology (sp61)) :=
  propLogic20 _ _ Shared02.fact65 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.ArensSpace)))
private theorem fact990 : ¬(SecondCountableTopology (sp61)) :=
  propLogic20 _ _ Shared02.fact68 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.ArensSpace)))
private theorem fact991 : BaireSpace (sp61) :=
  propLogic9 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.ArensSpace)))
private theorem fact992 : T0Space (sp61) :=
  propLogic23 _ _ Shared02.fact74 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.ArensSpace)))
private theorem fact993 : CompactSpace (sp62) :=
  propLogic9 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.ArensSpace)))
private theorem fact994 : BaireSpace (sp62) :=
  propLogic23 _ _ Shared02.fact72 («conditional_rule.open-extension-baire» (X := (TopologyByExample.ArensSpace)))
private theorem fact995 : PrespectralSpace (TopologyByExample.ClosedExtension (sp2)) :=
  propLogic23 _ _ fact352 («conditional_rule.closed-extension-compact-open-basis» (X := (sp2)))
private theorem fact996 : TopologyByExample.TDSpace (sp7) :=
  propLogic23 _ _ fact356 («conditional_rule.closed-extension-t-d» (X := (sp18)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition997 : Nonempty (sp18) := by
  have h2118 : Nonempty TopologyByExample.KhalimskyLine := condition412
  let : Nonempty TopologyByExample.KhalimskyLine := h2118
  have h2117 : Nonempty (sp18) := inferInstance
  exact h2117
private theorem fact998 : ¬(T1Space (sp7)) :=
  have _h2119 : Nonempty (sp18) := condition997
  propLogic8 _ («conditional_rule.closed-extension-not-t1» (X := (sp18)))
private theorem fact999 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have _h2122 : Nonempty (sp18) := condition997
  propLogic8 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp18)))
private theorem fact1000 : ¬(T2Space (sp7)) :=
  have _h2125 : Nonempty (sp18) := condition997
  propLogic8 _ («conditional_rule.closed-extension-not-t2» (X := (sp18)))
private theorem fact1001 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic20 _ _ Shared03.fact1567 («conditional_rule.closed-extension-d-space» (X := (sp18)))
private theorem fact1002 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic20 _ _ Shared03.fact1585 («conditional_rule.closed-extension-well-filtered» (X := (sp18)))
private theorem fact1003 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic20 _ _ Shared03.fact1580 («conditional_rule.closed-extension-sober» (X := (sp18)))
private theorem fact1004 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic19 _ _ fact360 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp18)))
private theorem fact1005 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic27 _ _ _ Shared03.fact1576 («conditional_rule.closed-extension-scott» (X := (sp18)))
private theorem fact1006 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic20 _ _ Shared03.fact1554 («conditional_rule.closed-extension-b-space» (X := (sp18)))
private theorem fact1007 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic20 _ _ Shared03.fact1556 («conditional_rule.closed-extension-c-space» (X := (sp18)))
private theorem fact1008 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic23 _ _ Shared03.fact1563 («conditional_rule.closed-extension-core-compact» (X := (sp18)))
private theorem fact1009 : ¬(CompactSpace (sp7)) :=
  propLogic20 _ _ Shared03.fact1561 («conditional_rule.closed-extension-compact» (X := (sp18)))
private theorem fact1010 : LocallyCompactSpace (sp7) :=
  propLogic23 _ _ Shared03.fact1572 («conditional_rule.closed-extension-locally-compact» (X := (sp18)))
private theorem fact1011 : PrespectralSpace (sp7) :=
  propLogic23 _ _ fact351 («conditional_rule.closed-extension-compact-open-basis» (X := (sp18)))
private theorem fact1012 : TopologyByExample.CoherentSpace (sp7) :=
  propLogic23 _ _ Shared03.fact1559 («conditional_rule.closed-extension-coherent» (X := (sp18)))
private theorem fact1013 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic20 _ _ Shared03.fact1574 («conditional_rule.closed-extension-noetherian» (X := (sp18)))
private theorem fact1014 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h2154 : Nonempty (sp18) := condition997
  propLogic8 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp18)))
private theorem fact1015 : ¬(Finite (sp7)) :=
  propLogic20 _ _ fact362 («conditional_rule.closed-extension-finite» (X := (sp18)))
private theorem fact1016 : Countable (sp7) :=
  propLogic23 _ _ Shared03.fact1565 («conditional_rule.closed-extension-countable» (X := (sp18)))
private theorem fact1017 : ¬(FirstCountableTopology (sp7)) :=
  propLogic20 _ _ Shared03.fact1570 («conditional_rule.closed-extension-first-countable» (X := (sp18)))
private theorem fact1018 : ¬(SecondCountableTopology (sp7)) :=
  propLogic20 _ _ Shared03.fact1578 («conditional_rule.closed-extension-second-countable» (X := (sp18)))
private theorem fact1019 : BaireSpace (sp7) :=
  propLogic9 _ («conditional_rule.closed-extension-baire» (X := (sp18)))
private theorem fact1020 : T0Space (sp7) :=
  propLogic23 _ _ Shared03.fact1583 («conditional_rule.closed-extension-t0» (X := (sp18)))
private theorem fact1021 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic20 _ _ fact363 («conditional_rule.closed-extension-t-d» (X := (sp14)))
private theorem fact1022 : ¬(T1Space (sp3)) :=
  have _h2171 : Nonempty (sp14) := condition413
  propLogic8 _ («conditional_rule.closed-extension-not-t1» (X := (sp14)))
private theorem fact1023 : ¬(TopologyByExample.KCSpace (sp3)) :=
  have _h2174 : Nonempty (sp14) := condition413
  propLogic8 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp14)))
private theorem fact1024 : ¬(T2Space (sp3)) :=
  have _h2177 : Nonempty (sp14) := condition413
  propLogic8 _ («conditional_rule.closed-extension-not-t2» (X := (sp14)))
private theorem fact1025 : TopologyByExample.DSpace (sp3) :=
  propLogic23 _ _ fact367 («conditional_rule.closed-extension-d-space» (X := (sp14)))
private theorem fact1026 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic20 _ _ fact368 («conditional_rule.closed-extension-well-filtered» (X := (sp14)))
private theorem fact1027 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic20 _ _ fact369 («conditional_rule.closed-extension-sober» (X := (sp14)))
private theorem fact1028 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic19 _ _ fact370 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp14)))
private theorem fact1029 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic27 _ _ _ fact371 («conditional_rule.closed-extension-scott» (X := (sp14)))
private theorem fact1030 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic20 _ _ fact372 («conditional_rule.closed-extension-b-space» (X := (sp14)))
private theorem fact1031 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic20 _ _ fact373 («conditional_rule.closed-extension-c-space» (X := (sp14)))
private theorem fact1032 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic23 _ _ fact374 («conditional_rule.closed-extension-core-compact» (X := (sp14)))
private theorem fact1033 : ¬(CompactSpace (sp3)) :=
  propLogic20 _ _ fact375 («conditional_rule.closed-extension-compact» (X := (sp14)))
private theorem fact1034 : LocallyCompactSpace (sp3) :=
  propLogic23 _ _ fact376 («conditional_rule.closed-extension-locally-compact» (X := (sp14)))
private theorem fact1035 : PrespectralSpace (sp3) :=
  propLogic23 _ _ fact377 («conditional_rule.closed-extension-compact-open-basis» (X := (sp14)))
private theorem fact1036 : TopologyByExample.CoherentSpace (sp3) :=
  propLogic23 _ _ fact378 («conditional_rule.closed-extension-coherent» (X := (sp14)))
private theorem fact1037 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic20 _ _ fact379 («conditional_rule.closed-extension-noetherian» (X := (sp14)))
private theorem fact1038 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h2206 : Nonempty (sp14) := condition413
  propLogic8 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp14)))
private theorem fact1039 : ¬(Finite (sp3)) :=
  propLogic20 _ _ fact381 («conditional_rule.closed-extension-finite» (X := (sp14)))
private theorem fact1040 : Countable (sp3) :=
  propLogic23 _ _ fact382 («conditional_rule.closed-extension-countable» (X := (sp14)))
private theorem fact1041 : ¬(FirstCountableTopology (sp3)) :=
  propLogic20 _ _ fact383 («conditional_rule.closed-extension-first-countable» (X := (sp14)))
private theorem fact1042 : ¬(SecondCountableTopology (sp3)) :=
  propLogic20 _ _ fact384 («conditional_rule.closed-extension-second-countable» (X := (sp14)))
private theorem fact1043 : BaireSpace (sp3) :=
  propLogic9 _ («conditional_rule.closed-extension-baire» (X := (sp14)))
private theorem fact1044 : T0Space (sp3) :=
  propLogic23 _ _ fact386 («conditional_rule.closed-extension-t0» (X := (sp14)))
private theorem fact1045 : TopologyByExample.TDSpace (sp22) :=
  propLogic23 _ _ fact387 («conditional_rule.closed-extension-t-d» (X := (sp40)))
private theorem fact1046 : ¬(T1Space (sp22)) :=
  have _h2223 : Nonempty (sp40) := condition438
  propLogic8 _ («conditional_rule.closed-extension-not-t1» (X := (sp40)))
private theorem fact1047 : ¬(TopologyByExample.KCSpace (sp22)) :=
  have _h2226 : Nonempty (sp40) := condition438
  propLogic8 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp40)))
private theorem fact1048 : ¬(T2Space (sp22)) :=
  have _h2229 : Nonempty (sp40) := condition438
  propLogic8 _ («conditional_rule.closed-extension-not-t2» (X := (sp40)))
private theorem fact1049 : TopologyByExample.DSpace (sp22) :=
  propLogic23 _ _ fact391 («conditional_rule.closed-extension-d-space» (X := (sp40)))
private theorem fact1050 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic20 _ _ fact392 («conditional_rule.closed-extension-well-filtered» (X := (sp40)))
private theorem fact1051 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic20 _ _ fact393 («conditional_rule.closed-extension-sober» (X := (sp40)))
private theorem fact1052 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic19 _ _ fact394 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp40)))
private theorem fact1053 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic27 _ _ _ fact395 («conditional_rule.closed-extension-scott» (X := (sp40)))
private theorem fact1054 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic20 _ _ fact396 («conditional_rule.closed-extension-b-space» (X := (sp40)))
private theorem fact1055 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic20 _ _ fact397 («conditional_rule.closed-extension-c-space» (X := (sp40)))
private theorem fact1056 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic23 _ _ fact398 («conditional_rule.closed-extension-core-compact» (X := (sp40)))
private theorem fact1057 : ¬(CompactSpace (sp22)) :=
  propLogic20 _ _ fact399 («conditional_rule.closed-extension-compact» (X := (sp40)))
private theorem fact1058 : LocallyCompactSpace (sp22) :=
  propLogic23 _ _ fact400 («conditional_rule.closed-extension-locally-compact» (X := (sp40)))
private theorem fact1059 : PrespectralSpace (sp22) :=
  propLogic23 _ _ fact401 («conditional_rule.closed-extension-compact-open-basis» (X := (sp40)))
private theorem fact1060 : TopologyByExample.CoherentSpace (sp22) :=
  propLogic23 _ _ fact402 («conditional_rule.closed-extension-coherent» (X := (sp40)))
private theorem fact1061 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic20 _ _ fact403 («conditional_rule.closed-extension-noetherian» (X := (sp40)))
private theorem fact1062 : ¬(ZeroDimensionalSpace (sp22)) :=
  have _h2258 : Nonempty (sp40) := condition438
  propLogic8 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp40)))
private theorem fact1063 : ¬(Finite (sp22)) :=
  propLogic20 _ _ fact405 («conditional_rule.closed-extension-finite» (X := (sp40)))
private theorem fact1064 : Countable (sp22) :=
  propLogic23 _ _ fact406 («conditional_rule.closed-extension-countable» (X := (sp40)))
private theorem fact1065 : ¬(FirstCountableTopology (sp22)) :=
  propLogic20 _ _ fact407 («conditional_rule.closed-extension-first-countable» (X := (sp40)))
private theorem fact1066 : ¬(SecondCountableTopology (sp22)) :=
  propLogic20 _ _ fact408 («conditional_rule.closed-extension-second-countable» (X := (sp40)))
private theorem fact1067 : BaireSpace (sp22) :=
  propLogic9 _ («conditional_rule.closed-extension-baire» (X := (sp40)))
private theorem fact1068 : T0Space (sp22) :=
  propLogic23 _ _ fact410 («conditional_rule.closed-extension-t0» (X := (sp40)))
private theorem fact1069 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic6 _ _ fact411 («conditional_rule.closed-extension-t-d» (X := (sp6)))
private theorem fact1070 : ¬(T1Space (sp0)) :=
  propLogic0 _ _ fact1069 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp0)))
private theorem fact1071 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic6 _ _ fact418 («conditional_rule.closed-extension-well-filtered» (X := (sp6)))
private theorem fact1072 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic1 _ _ fact1071 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp0)))
private theorem fact1073 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic9 _ («conditional_rule.closed-extension-path-connected» (X := (sp6)))
private theorem fact1074 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  have _h2285 : Nonempty (sp14) := condition413
  propLogic8 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp14)))
private theorem fact1075 : ¬(TopologyByExample.ArcConnectedSpace (sp0)) :=
  propLogic7 _ _ fact1074 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp6)))
private theorem fact1076 : ¬(T2Space (sp0)) :=
  propLogic5 _ _ _ fact1073 fact1075 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp0)))
private theorem fact1077 : TopologyByExample.DSpace (sp0) :=
  propLogic11 _ _ fact417 («conditional_rule.closed-extension-d-space» (X := (sp6)))
private theorem fact1078 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic6 _ _ fact419 («conditional_rule.closed-extension-sober» (X := (sp6)))
private theorem fact1079 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic7 _ _ fact420 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp6)))
private theorem fact1080 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic134 _ _ _ fact421 («conditional_rule.closed-extension-scott» (X := (sp6)))
private theorem fact1081 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic6 _ _ fact422 («conditional_rule.closed-extension-b-space» (X := (sp6)))
private theorem fact1082 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic6 _ _ fact423 («conditional_rule.closed-extension-c-space» (X := (sp6)))
private theorem fact1083 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic11 _ _ fact424 («conditional_rule.closed-extension-core-compact» (X := (sp6)))
private theorem fact1084 : CompactSpace (sp0) :=
  propLogic11 _ _ fact425 («conditional_rule.closed-extension-compact» (X := (sp6)))
private theorem fact1085 : LocallyCompactSpace (sp0) :=
  propLogic11 _ _ fact426 («conditional_rule.closed-extension-locally-compact» (X := (sp6)))
private theorem fact1086 : PrespectralSpace (sp0) :=
  propLogic11 _ _ fact427 («conditional_rule.closed-extension-compact-open-basis» (X := (sp6)))
private theorem fact1087 : TopologyByExample.CoherentSpace (sp0) :=
  propLogic11 _ _ fact428 («conditional_rule.closed-extension-coherent» (X := (sp6)))
private theorem fact1088 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic6 _ _ fact429 («conditional_rule.closed-extension-noetherian» (X := (sp6)))
private theorem fact1089 : LocallyPathConnectedSpace (sp0) :=
  propLogic9 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp6)))
private theorem fact1090 : LocallyConnectedSpace (sp0) :=
  propLogic12 _ _ fact1089 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp0)))
private theorem fact1091 : CountablyCompactSpace (sp6) :=
  propLogic9 _ («conditional_rule.open-extension-countably-compact» (X := (sp14)))
private theorem fact1092 : CountablyCompactSpace (sp0) :=
  propLogic11 _ _ fact1091 («conditional_rule.closed-extension-countably-compact» (X := (sp6)))
private theorem fact1093 : ¬(FirstCountableTopology (sp0)) :=
  propLogic6 _ _ fact433 («conditional_rule.closed-extension-first-countable» (X := (sp6)))
private theorem fact1094 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic17 _ _ _ fact1092 fact1093 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp0)))
private theorem fact1095 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic17 _ _ _ fact1090 fact1094 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp0)))
private theorem fact1096 : ¬(Finite (sp0)) :=
  propLogic6 _ _ fact431 («conditional_rule.closed-extension-finite» (X := (sp6)))
private theorem fact1097 : Countable (sp0) :=
  propLogic11 _ _ fact432 («conditional_rule.closed-extension-countable» (X := (sp6)))
private theorem fact1098 : ¬(SecondCountableTopology (sp0)) :=
  propLogic6 _ _ fact434 («conditional_rule.closed-extension-second-countable» (X := (sp6)))
private theorem fact1099 : BaireSpace (sp0) :=
  propLogic9 _ («conditional_rule.closed-extension-baire» (X := (sp6)))
private theorem fact1100 : T0Space (sp0) :=
  propLogic11 _ _ fact436 («conditional_rule.closed-extension-t0» (X := (sp6)))
private theorem fact1101 : TopologyByExample.TDSpace (sp9) :=
  propLogic11 _ _ fact437 («conditional_rule.closed-extension-t-d» (X := (sp25)))
private theorem fact1102 : Countable (sp9) :=
  propLogic11 _ _ fact457 («conditional_rule.closed-extension-countable» (X := (sp25)))
private theorem fact1103 : TopologyByExample.UltraconnectedSpace (sp25) :=
  propLogic9 _ («conditional_rule.open-extension-ultraconnected» (X := (sp40)))
private theorem fact1104 : TopologyByExample.UltraconnectedSpace (sp9) :=
  propLogic11 _ _ fact1103 («conditional_rule.closed-extension-ultraconnected» (X := (sp25)))
private theorem fact1105 : NormalSpace (sp9) :=
  propLogic12 _ _ fact1104 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (sp9)))
private theorem fact1106 : CountablyCompactSpace (sp25) :=
  propLogic9 _ («conditional_rule.open-extension-countably-compact» (X := (sp40)))
private theorem fact1107 : CountablyCompactSpace (sp9) :=
  propLogic11 _ _ fact1106 («conditional_rule.closed-extension-countably-compact» (X := (sp25)))
private theorem fact1108 : ¬(FirstCountableTopology (sp9)) :=
  propLogic6 _ _ fact458 («conditional_rule.closed-extension-first-countable» (X := (sp25)))
private theorem fact1109 : ¬(PerfectlyNormalSpace (sp9)) :=
  propLogic17 _ _ _ fact1107 fact1108 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp9)))
private theorem fact1110 : ¬(T1Space (sp9)) :=
  propLogic80 _ _ _ _ fact1102 fact1105 fact1109 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (sp9)))
private theorem fact1111 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic6 _ _ fact443 («conditional_rule.closed-extension-well-filtered» (X := (sp25)))
private theorem fact1112 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic1 _ _ fact1111 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp9)))
private theorem fact1113 : TopologyByExample.PathPreconnectedSpace (sp9) :=
  propLogic9 _ («conditional_rule.closed-extension-path-connected» (X := (sp25)))
private theorem fact1114 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp25)) :=
  have _h2366 : Nonempty (sp40) := condition438
  propLogic8 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp40)))
private theorem fact1115 : ¬(TopologyByExample.ArcConnectedSpace (sp9)) :=
  propLogic7 _ _ fact1114 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp25)))
private theorem fact1116 : ¬(T2Space (sp9)) :=
  propLogic5 _ _ _ fact1113 fact1115 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp9)))
private theorem fact1117 : TopologyByExample.DSpace (sp9) :=
  propLogic11 _ _ fact442 («conditional_rule.closed-extension-d-space» (X := (sp25)))
private theorem fact1118 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic6 _ _ fact444 («conditional_rule.closed-extension-sober» (X := (sp25)))
private theorem fact1119 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic7 _ _ fact445 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp25)))
private theorem fact1120 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic134 _ _ _ fact446 («conditional_rule.closed-extension-scott» (X := (sp25)))
private theorem fact1121 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic6 _ _ fact447 («conditional_rule.closed-extension-b-space» (X := (sp25)))
private theorem fact1122 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic6 _ _ fact448 («conditional_rule.closed-extension-c-space» (X := (sp25)))
private theorem fact1123 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic11 _ _ fact449 («conditional_rule.closed-extension-core-compact» (X := (sp25)))
private theorem fact1124 : CompactSpace (sp9) :=
  propLogic11 _ _ fact450 («conditional_rule.closed-extension-compact» (X := (sp25)))
private theorem fact1125 : LocallyCompactSpace (sp9) :=
  propLogic11 _ _ fact451 («conditional_rule.closed-extension-locally-compact» (X := (sp25)))
private theorem fact1126 : PrespectralSpace (sp9) :=
  propLogic11 _ _ fact452 («conditional_rule.closed-extension-compact-open-basis» (X := (sp25)))
private theorem fact1127 : TopologyByExample.CoherentSpace (sp9) :=
  propLogic11 _ _ fact453 («conditional_rule.closed-extension-coherent» (X := (sp25)))
private theorem fact1128 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic6 _ _ fact454 («conditional_rule.closed-extension-noetherian» (X := (sp25)))
private theorem fact1129 : LocallyPathConnectedSpace (sp9) :=
  propLogic9 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp25)))
private theorem fact1130 : LocallyConnectedSpace (sp9) :=
  propLogic12 _ _ fact1129 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp9)))
private theorem fact1131 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic17 _ _ _ fact1130 fact1109 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp9)))
private theorem fact1132 : ¬(Finite (sp9)) :=
  propLogic6 _ _ fact456 («conditional_rule.closed-extension-finite» (X := (sp25)))
private theorem fact1133 : ¬(SecondCountableTopology (sp9)) :=
  propLogic6 _ _ fact459 («conditional_rule.closed-extension-second-countable» (X := (sp25)))
private theorem fact1134 : BaireSpace (sp9) :=
  propLogic9 _ («conditional_rule.closed-extension-baire» (X := (sp25)))
private theorem fact1135 : T0Space (sp9) :=
  propLogic11 _ _ fact461 («conditional_rule.closed-extension-t0» (X := (sp25)))
private theorem fact1136 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic20 _ _ fact462 («conditional_rule.closed-extension-t-d» (X := (sp15)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1137 : Nonempty (sp15) := by
  have h2412 : Nonempty TopologyByExample.NatTopScottSpace := condition894
  let : Nonempty TopologyByExample.NatTopScottSpace := h2412
  have h2411 : Nonempty (sp15) := inferInstance
  exact h2411
private theorem fact1138 : ¬(T1Space (sp4)) :=
  have _h2413 : Nonempty (sp15) := condition1137
  propLogic8 _ («conditional_rule.closed-extension-not-t1» (X := (sp15)))
private theorem fact1139 : ¬(TopologyByExample.KCSpace (sp4)) :=
  have _h2416 : Nonempty (sp15) := condition1137
  propLogic8 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp15)))
private theorem fact1140 : ¬(T2Space (sp4)) :=
  have _h2419 : Nonempty (sp15) := condition1137
  propLogic8 _ («conditional_rule.closed-extension-not-t2» (X := (sp15)))
private theorem fact1141 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic20 _ _ fact466 («conditional_rule.closed-extension-d-space» (X := (sp15)))
private theorem fact1142 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic20 _ _ fact467 («conditional_rule.closed-extension-well-filtered» (X := (sp15)))
private theorem fact1143 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic20 _ _ fact468 («conditional_rule.closed-extension-sober» (X := (sp15)))
private theorem fact1144 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic19 _ _ fact469 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp15)))
private theorem fact1145 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic27 _ _ _ fact470 («conditional_rule.closed-extension-scott» (X := (sp15)))
private theorem fact1146 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic20 _ _ fact471 («conditional_rule.closed-extension-b-space» (X := (sp15)))
private theorem fact1147 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic20 _ _ fact472 («conditional_rule.closed-extension-c-space» (X := (sp15)))
private theorem fact1148 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic23 _ _ fact473 («conditional_rule.closed-extension-core-compact» (X := (sp15)))
private theorem fact1149 : CompactSpace (sp4) :=
  propLogic23 _ _ fact474 («conditional_rule.closed-extension-compact» (X := (sp15)))
private theorem fact1150 : LocallyCompactSpace (sp4) :=
  propLogic23 _ _ fact475 («conditional_rule.closed-extension-locally-compact» (X := (sp15)))
private theorem fact1151 : PrespectralSpace (sp4) :=
  propLogic23 _ _ fact476 («conditional_rule.closed-extension-compact-open-basis» (X := (sp15)))
private theorem fact1152 : TopologyByExample.CoherentSpace (sp4) :=
  propLogic23 _ _ fact477 («conditional_rule.closed-extension-coherent» (X := (sp15)))
private theorem fact1153 : TopologicalSpace.NoetherianSpace (sp4) :=
  propLogic23 _ _ fact478 («conditional_rule.closed-extension-noetherian» (X := (sp15)))
private theorem fact1154 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h2448 : Nonempty (sp15) := condition1137
  propLogic8 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp15)))
private theorem fact1155 : ¬(Finite (sp4)) :=
  propLogic20 _ _ fact480 («conditional_rule.closed-extension-finite» (X := (sp15)))
private theorem fact1156 : Countable (sp4) :=
  propLogic23 _ _ fact481 («conditional_rule.closed-extension-countable» (X := (sp15)))
private theorem fact1157 : ¬(FirstCountableTopology (sp4)) :=
  propLogic20 _ _ fact482 («conditional_rule.closed-extension-first-countable» (X := (sp15)))
private theorem fact1158 : ¬(SecondCountableTopology (sp4)) :=
  propLogic20 _ _ fact483 («conditional_rule.closed-extension-second-countable» (X := (sp15)))
private theorem fact1159 : BaireSpace (sp4) :=
  propLogic9 _ («conditional_rule.closed-extension-baire» (X := (sp15)))
private theorem fact1160 : T0Space (sp4) :=
  propLogic23 _ _ fact485 («conditional_rule.closed-extension-t0» (X := (sp15)))
private theorem fact1161 : TopologyByExample.TDSpace (sp21) :=
  propLogic23 _ _ Shared03.fact1058 («conditional_rule.closed-extension-t-d» (X := (sp39)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1162 : Nonempty TopologyByExample.NatUpperSpace := by
  have h2467 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  exact h2467
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1163 : Nonempty (sp39) := by
  have h2466 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h2466
  have h2468 : Nonempty TopologyByExample.NatUpperSpace := condition1162
  let : Nonempty TopologyByExample.NatUpperSpace := h2468
  have h2465 : Nonempty (sp39) := inferInstance
  exact h2465
private theorem fact1164 : ¬(T1Space (sp21)) :=
  have _h2469 : Nonempty (sp39) := condition1163
  propLogic8 _ («conditional_rule.closed-extension-not-t1» (X := (sp39)))
private theorem fact1165 : ¬(TopologyByExample.KCSpace (sp21)) :=
  have _h2472 : Nonempty (sp39) := condition1163
  propLogic8 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp39)))
private theorem fact1166 : ¬(T2Space (sp21)) :=
  have _h2475 : Nonempty (sp39) := condition1163
  propLogic8 _ («conditional_rule.closed-extension-not-t2» (X := (sp39)))
private theorem fact1167 : ¬(TopologyByExample.DSpace (sp21)) :=
  propLogic20 _ _ Shared03.fact319 («conditional_rule.closed-extension-d-space» (X := (sp39)))
private theorem fact1168 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic20 _ _ Shared03.fact369 («conditional_rule.closed-extension-well-filtered» (X := (sp39)))
private theorem fact1169 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic20 _ _ Shared03.fact353 («conditional_rule.closed-extension-sober» (X := (sp39)))
private theorem fact1170 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic19 _ _ Shared03.fact1049 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp39)))
private theorem fact1171 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic27 _ _ _ Shared03.fact344 («conditional_rule.closed-extension-scott» (X := (sp39)))
private theorem fact1172 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic20 _ _ Shared03.fact273 («conditional_rule.closed-extension-b-space» (X := (sp39)))
private theorem fact1173 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic20 _ _ Shared03.fact278 («conditional_rule.closed-extension-c-space» (X := (sp39)))
private theorem fact1174 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic23 _ _ Shared03.fact307 («conditional_rule.closed-extension-core-compact» (X := (sp39)))
private theorem fact1175 : CompactSpace (sp21) :=
  propLogic23 _ _ Shared03.fact1053 («conditional_rule.closed-extension-compact» (X := (sp39)))
private theorem fact1176 : LocallyCompactSpace (sp21) :=
  propLogic23 _ _ Shared03.fact334 («conditional_rule.closed-extension-locally-compact» (X := (sp39)))
private theorem fact1177 : PrespectralSpace (sp21) :=
  propLogic23 _ _ Shared03.fact1055 («conditional_rule.closed-extension-compact-open-basis» (X := (sp39)))
private theorem fact1178 : TopologyByExample.CoherentSpace (sp21) :=
  propLogic23 _ _ Shared03.fact1052 («conditional_rule.closed-extension-coherent» (X := (sp39)))
private theorem fact1179 : TopologicalSpace.NoetherianSpace (sp21) :=
  propLogic23 _ _ Shared03.fact1051 («conditional_rule.closed-extension-noetherian» (X := (sp39)))
private theorem fact1180 : ¬(ZeroDimensionalSpace (sp21)) :=
  have _h2504 : Nonempty (sp39) := condition1163
  propLogic8 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp39)))
private theorem fact1181 : ¬(Finite (sp21)) :=
  propLogic20 _ _ Shared03.fact1056 («conditional_rule.closed-extension-finite» (X := (sp39)))
private theorem fact1182 : Countable (sp21) :=
  propLogic23 _ _ Shared03.fact315 («conditional_rule.closed-extension-countable» (X := (sp39)))
private theorem fact1183 : ¬(FirstCountableTopology (sp21)) :=
  propLogic20 _ _ Shared03.fact326 («conditional_rule.closed-extension-first-countable» (X := (sp39)))
private theorem fact1184 : ¬(SecondCountableTopology (sp21)) :=
  propLogic20 _ _ Shared03.fact349 («conditional_rule.closed-extension-second-countable» (X := (sp39)))
private theorem fact1185 : BaireSpace (sp21) :=
  propLogic9 _ («conditional_rule.closed-extension-baire» (X := (sp39)))
private theorem fact1186 : T0Space (sp21) :=
  propLogic23 _ _ Shared03.fact363 («conditional_rule.closed-extension-t0» (X := (sp39)))
private theorem fact1187 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic20 _ _ Shared02.fact1354 («conditional_rule.closed-extension-t-d» (X := (sp38)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1188 : Nonempty (sp38) := by
  have h2522 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h2522
  have h2523 : Nonempty TopologyByExample.NatTopScottSpace := condition894
  let : Nonempty TopologyByExample.NatTopScottSpace := h2523
  have h2521 : Nonempty (sp38) := inferInstance
  exact h2521
private theorem fact1189 : ¬(T1Space (sp17)) :=
  have _h2524 : Nonempty (sp38) := condition1188
  propLogic8 _ («conditional_rule.closed-extension-not-t1» (X := (sp38)))
private theorem fact1190 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have _h2527 : Nonempty (sp38) := condition1188
  propLogic8 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp38)))
private theorem fact1191 : ¬(T2Space (sp17)) :=
  have _h2530 : Nonempty (sp38) := condition1188
  propLogic8 _ («conditional_rule.closed-extension-not-t2» (X := (sp38)))
private theorem fact1192 : TopologyByExample.DSpace (sp17) :=
  propLogic23 _ _ Shared00.fact923 («conditional_rule.closed-extension-d-space» (X := (sp38)))
private theorem fact1193 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic20 _ _ Shared00.fact938 («conditional_rule.closed-extension-well-filtered» (X := (sp38)))
private theorem fact1194 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic20 _ _ Shared00.fact931 («conditional_rule.closed-extension-sober» (X := (sp38)))
private theorem fact1195 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic19 _ _ Shared02.fact1313 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp38)))
private theorem fact1196 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic27 _ _ _ Shared00.fact929 («conditional_rule.closed-extension-scott» (X := (sp38)))
private theorem fact1197 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic20 _ _ Shared02.fact1315 («conditional_rule.closed-extension-b-space» (X := (sp38)))
private theorem fact1198 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic20 _ _ Shared02.fact1317 («conditional_rule.closed-extension-c-space» (X := (sp38)))
private theorem fact1199 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic23 _ _ Shared02.fact1329 («conditional_rule.closed-extension-core-compact» (X := (sp38)))
private theorem fact1200 : CompactSpace (sp17) :=
  propLogic23 _ _ Shared02.fact1324 («conditional_rule.closed-extension-compact» (X := (sp38)))
private theorem fact1201 : LocallyCompactSpace (sp17) :=
  propLogic23 _ _ Shared02.fact1343 («conditional_rule.closed-extension-locally-compact» (X := (sp38)))
private theorem fact1202 : PrespectralSpace (sp17) :=
  propLogic23 _ _ Shared00.fact920 («conditional_rule.closed-extension-compact-open-basis» (X := (sp38)))
private theorem fact1203 : TopologyByExample.CoherentSpace (sp17) :=
  propLogic23 _ _ Shared02.fact1321 («conditional_rule.closed-extension-coherent» (X := (sp38)))
private theorem fact1204 : TopologicalSpace.NoetherianSpace (sp17) :=
  propLogic23 _ _ Shared02.fact1320 («conditional_rule.closed-extension-noetherian» (X := (sp38)))
private theorem fact1205 : ¬(ZeroDimensionalSpace (sp17)) :=
  have _h2559 : Nonempty (sp38) := condition1188
  propLogic8 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp38)))
private theorem fact1206 : ¬(Finite (sp17)) :=
  propLogic20 _ _ Shared00.fact924 («conditional_rule.closed-extension-finite» (X := (sp38)))
private theorem fact1207 : Countable (sp17) :=
  propLogic23 _ _ Shared02.fact1334 («conditional_rule.closed-extension-countable» (X := (sp38)))
private theorem fact1208 : ¬(FirstCountableTopology (sp17)) :=
  propLogic20 _ _ Shared02.fact1341 («conditional_rule.closed-extension-first-countable» (X := (sp38)))
private theorem fact1209 : ¬(SecondCountableTopology (sp17)) :=
  propLogic20 _ _ Shared02.fact1349 («conditional_rule.closed-extension-second-countable» (X := (sp38)))
private theorem fact1210 : BaireSpace (sp17) :=
  propLogic9 _ («conditional_rule.closed-extension-baire» (X := (sp38)))
private theorem fact1211 : T0Space (sp17) :=
  propLogic23 _ _ Shared02.fact1356 («conditional_rule.closed-extension-t0» (X := (sp38)))
private theorem fact1212 : TopologyByExample.TDSpace (sp44) :=
  propLogic23 _ _ Shared03.fact912 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1213 : ¬(T1Space (sp44)) :=
  have _h2576 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1
  propLogic8 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1214 : ¬(TopologyByExample.KCSpace (sp44)) :=
  have _h2579 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1
  propLogic8 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1215 : ¬(T2Space (sp44)) :=
  have _h2582 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1
  propLogic8 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1216 : TopologyByExample.DSpace (sp44) :=
  propLogic23 _ _ Shared03.fact422 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1217 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic20 _ _ Shared03.fact29 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1218 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic20 _ _ Shared03.fact35 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1219 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic19 _ _ Shared03.fact374 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1220 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic27 _ _ _ Shared03.fact343 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1221 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic20 _ _ Shared03.fact271 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1222 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic20 _ _ Shared03.fact270 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1223 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic23 _ _ Shared03.fact24 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1224 : CompactSpace (sp44) :=
  propLogic23 _ _ Shared03.fact14 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1225 : LocallyCompactSpace (sp44) :=
  propLogic23 _ _ Shared03.fact23 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1226 : PrespectralSpace (sp44) :=
  propLogic23 _ _ Shared03.fact16 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1227 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic23 _ _ Shared03.fact899 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1228 : TopologicalSpace.NoetherianSpace (sp44) :=
  propLogic23 _ _ Shared03.fact10 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1229 : ¬(ZeroDimensionalSpace (sp44)) :=
  have _h2611 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1
  propLogic8 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1230 : ¬(Finite (sp44)) :=
  propLogic20 _ _ Shared03.fact11 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1231 : Countable (sp44) :=
  propLogic23 _ _ Shared03.fact3 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1232 : ¬(FirstCountableTopology (sp44)) :=
  propLogic20 _ _ Shared03.fact0 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1233 : ¬(SecondCountableTopology (sp44)) :=
  propLogic20 _ _ Shared03.fact348 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1234 : BaireSpace (sp44) :=
  propLogic9 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1235 : T0Space (sp44) :=
  propLogic23 _ _ Shared03.fact38 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1236 : TopologyByExample.TDSpace (ℕ → ℕ) :=
  propLogic129 _ _ Shared03.fact628 («conditional_rule.countable-power-t-d» (X := (ℕ)))
private theorem fact1237 : TopologyByExample.TDSpace (sp66) :=
  propLogic22 _ _ _ fact1236 Shared03.fact864 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1238 : Nonempty (ℕ → ℕ) := by
  have h2630 : Nonempty (ℕ → ℕ) := inferInstance
  exact h2630
private theorem fact1239 : ¬(T1Space (sp66)) :=
  have _h2631 : Nonempty (ℕ → ℕ) := condition1238
  have _h2632 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition145
  propLogic18 _ _ _ Shared03.fact865 («conditional_rule.product-t1» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1240 : ¬(TopologyByExample.KCSpace (sp66)) :=
  have _h2635 : Nonempty (ℕ → ℕ) := condition1238
  have _h2636 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition145
  propLogic81 _ _ _ Shared03.fact858 («conditional_rule.product-kc-space-factors» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1241 : ¬(T2Space (sp66)) :=
  have _h2639 : Nonempty (ℕ → ℕ) := condition1238
  have _h2640 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition145
  propLogic18 _ _ _ Shared03.fact866 («conditional_rule.product-t2» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1242 : TopologyByExample.DSpace (ℕ → ℕ) :=
  propLogic23 _ _ Shared03.fact629 («conditional_rule.countable-power-d-space» (X := (ℕ)))
private theorem fact1243 : TopologyByExample.DSpace (sp66) :=
  propLogic22 _ _ _ fact1242 Shared03.fact853 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1244 : TopologyByExample.WellFilteredSpace (ℕ → ℕ) :=
  propLogic23 _ _ Shared03.fact638 («conditional_rule.countable-power-well-filtered» (X := (ℕ)))
private theorem fact1245 : TopologyByExample.WellFilteredSpace (sp66) :=
  propLogic22 _ _ _ fact1244 Shared03.fact867 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1246 : TopologyByExample.SoberSpace (ℕ → ℕ) :=
  propLogic23 _ _ Shared03.fact635 («conditional_rule.countable-power-sober» (X := (ℕ)))
private theorem fact1247 : TopologyByExample.SoberSpace (sp66) :=
  propLogic22 _ _ _ fact1246 Shared03.fact863 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1248 : ¬(Subsingleton ℕ) :=
  propLogic0 _ _ Shared03.fact619 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
private theorem fact1249 : ¬(PreconnectedSpace ℕ) :=
  propLogic51 _ _ _ Shared03.fact607 fact1248 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
private theorem fact1250 : ¬(TopologyByExample.PathPreconnectedSpace ℕ) :=
  propLogic0 _ _ fact1249 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℕ)))
private theorem fact1251 : ¬(LocallyPathConnectedSpace (ℕ → ℕ)) :=
  propLogic133 _ _ _ fact1250 («conditional_rule.countable-power-locally-path-connected» (X := (ℕ)))
private theorem fact1252 : ¬(AlexandrovDiscrete (ℕ → ℕ)) :=
  propLogic1 _ _ fact1251 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (ℕ → ℕ)))
private theorem fact1253 : ¬(AlexandrovDiscrete (sp66)) :=
  have _h2665 : Nonempty (ℕ → ℕ) := condition1238
  have _h2666 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition145
  propLogic24 _ _ _ fact1252 («conditional_rule.product-alexandrov» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1254 : TopologyByExample.LocallyArcConnectedSpace ℕ :=
  propLogic2 _ _ Shared03.fact607 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (ℕ)))
private theorem fact1255 : ¬(TopologyByExample.ArcConnectedSpace ℕ) :=
  propLogic37 _ _ _ Shared03.fact633 fact1248 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (ℕ)))
private theorem fact1256 : ¬(TopologyByExample.UltraconnectedSpace ℕ) :=
  propLogic5 _ _ _ fact1254 fact1255 (fun _ _ ↦ «conditional_rule.ultraconnected-locally-arc-connected-implies-arc-connected» (X := (ℕ)))
private theorem fact1257 : ¬(TopologyByExample.ScottTopologySpace (ℕ → ℕ)) :=
  propLogic131 _ _ _ _ _ fact1256 («conditional_rule.countable-power-scott» (X := (ℕ)))
private theorem fact1258 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  have _h2677 : Nonempty (ℕ → ℕ) := condition1238
  have _h2678 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition145
  propLogic108 _ _ _ _ _ fact1257 («conditional_rule.product-scott-transfers» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1259 : ¬(TopologyByExample.BSpace (ℕ → ℕ)) :=
  propLogic135 _ _ _ _ Shared03.fact620 («conditional_rule.countable-power-b-space» (X := (ℕ)))
private theorem fact1260 : ¬(TopologyByExample.BSpace (sp66)) :=
  have _h2683 : Nonempty (ℕ → ℕ) := condition1238
  have _h2684 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition145
  propLogic24 _ _ _ fact1259 («conditional_rule.product-b-space» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1261 : ¬(TopologyByExample.CSpace (ℕ → ℕ)) :=
  propLogic135 _ _ _ _ Shared03.fact620 («conditional_rule.countable-power-c-space» (X := (ℕ)))
private theorem fact1262 : ¬(TopologyByExample.CSpace (sp66)) :=
  have _h2689 : Nonempty (ℕ → ℕ) := condition1238
  have _h2690 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition145
  propLogic24 _ _ _ fact1261 («conditional_rule.product-c-space» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1263 : ¬(TopologyByExample.CoreCompactSpace (ℕ → ℕ)) :=
  propLogic136 _ _ _ Shared03.fact620 («conditional_rule.countable-power-core-compact» (X := (ℕ)))
private theorem fact1264 : ¬(TopologyByExample.CoreCompactSpace (sp66)) :=
  have _h2695 : Nonempty (ℕ → ℕ) := condition1238
  have _h2696 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition145
  propLogic24 _ _ _ fact1263 («conditional_rule.product-core-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1265 : ¬(CompactSpace (ℕ → ℕ)) :=
  propLogic20 _ _ Shared03.fact620 («conditional_rule.countable-power-compact» (X := (ℕ)))
private theorem fact1266 : ¬(CompactSpace (sp66)) :=
  have _h2701 : Nonempty (ℕ → ℕ) := condition1238
  have _h2702 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition145
  propLogic24 _ _ _ fact1265 («conditional_rule.product-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1267 : ¬(LocallyCompactSpace (ℕ → ℕ)) :=
  propLogic136 _ _ _ Shared03.fact620 («conditional_rule.countable-power-locally-compact» (X := (ℕ)))
private theorem fact1268 : ¬(LocallyCompactSpace (sp66)) :=
  have _h2707 : Nonempty (ℕ → ℕ) := condition1238
  have _h2708 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition145
  propLogic137 _ _ _ fact1267 («conditional_rule.product-locally-compact-factors» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1269 : ¬(PrespectralSpace (ℕ → ℕ)) :=
  propLogic136 _ _ _ Shared03.fact620 («conditional_rule.countable-power-compact-open-basis» (X := (ℕ)))
private theorem fact1270 : ¬(PrespectralSpace (sp66)) :=
  have _h2713 : Nonempty (ℕ → ℕ) := condition1238
  have _h2714 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition145
  propLogic24 _ _ _ fact1269 («conditional_rule.product-compact-open-basis» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1271 : ¬(TopologyByExample.CoherentSpace (sp66)) :=
  have _h2717 : Nonempty (ℕ → ℕ) := condition1238
  have _h2718 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition145
  propLogic75 _ _ _ _ _ Shared03.fact282 («conditional_rule.product-coherent-transfers» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1272 : ¬(IndiscreteTopology ℕ) :=
  propLogic0 _ _ Shared03.fact620 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℕ)))
private theorem fact1273 : ¬(TopologicalSpace.NoetherianSpace (ℕ → ℕ)) :=
  propLogic130 _ _ _ _ fact1272 («conditional_rule.countable-power-indiscrete» (X := (ℕ)))
private theorem fact1274 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  have _h2725 : Nonempty (ℕ → ℕ) := condition1238
  have _h2726 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition145
  propLogic24 _ _ _ fact1273 («conditional_rule.product-noetherian» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1275 : ¬(ZeroDimensionalSpace (sp66)) :=
  have _h2729 : Nonempty (ℕ → ℕ) := condition1238
  have _h2730 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition145
  propLogic18 _ _ _ Shared03.fact868 («conditional_rule.product-zero-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1276 : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → ℕ)) := TopologyByExample.HomeoGroups.baire_not_compactOpenHomeoGroup
private theorem fact1277 : ¬(Finite (ℕ → ℕ)) :=
  propLogic0 _ _ fact1276 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (ℕ → ℕ)))
private theorem fact1278 : ¬(Finite (sp66)) :=
  have _h2735 : Nonempty (ℕ → ℕ) := condition1238
  have _h2736 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition145
  propLogic24 _ _ _ fact1277 («conditional_rule.product-finite» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1279 : ¬(SigmaCompactSpace (ℕ → ℕ)) :=
  propLogic46 _ _ Shared03.fact620 («conditional_rule.countable-power-sigma-compact» (X := (ℕ)))
private theorem fact1280 : ¬(Countable (ℕ → ℕ)) :=
  propLogic1 _ _ fact1279 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ → ℕ)))
private theorem fact1281 : ¬(Countable (sp66)) :=
  have _h2743 : Nonempty (ℕ → ℕ) := condition1238
  have _h2744 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition145
  propLogic24 _ _ _ fact1280 («conditional_rule.product-countable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1282 : FirstCountableTopology (ℕ → ℕ) :=
  propLogic23 _ _ Shared03.fact631 («conditional_rule.countable-power-first-countable» (X := (ℕ)))
private theorem fact1283 : FirstCountableTopology (sp66) :=
  propLogic22 _ _ _ fact1282 Shared03.fact855 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1284 : SecondCountableTopology (ℕ → ℕ) :=
  propLogic23 _ _ Shared03.fact630 («conditional_rule.countable-power-second-countable» (X := (ℕ)))
private theorem fact1285 : SecondCountableTopology (sp66) :=
  propLogic22 _ _ _ fact1284 Shared03.fact862 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1286 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℕ) :=
  propLogic23 _ _ Shared03.fact612 («conditional_rule.countable-power-completely-metrizable» (X := (ℕ)))
private theorem fact1287 : BaireSpace (ℕ → ℕ) :=
  propLogic12 _ _ fact1286 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → ℕ)))
private theorem fact1288 : BaireSpace (sp66) :=
  have _h2759 : Nonempty (ℕ → ℕ) := condition1238
  have _h2760 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition145
  propLogic74 _ _ _ _ _ _ _ fact1287 Shared03.fact304 Shared03.fact867 («conditional_rule.product-baire-transfers» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1289 : T0Space (ℕ → ℕ) :=
  propLogic23 _ _ Shared03.fact637 («conditional_rule.countable-power-t0» (X := (ℕ)))
private theorem fact1290 : T0Space (sp66) :=
  propLogic22 _ _ _ fact1289 Shared03.fact361 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1291 : TopologyByExample.TDSpace (sp31) :=
  propLogic23 _ _ Shared02.fact1382 («conditional_rule.closed-extension-t-d» (X := (sp60)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1292 : Nonempty (CofiniteTopology ℕ) := by
  have h2771 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2771
  have h2770 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2771
    exact (inferInstance))
  exact h2770
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1293 : Nonempty (sp60) := by
  have h2772 : Nonempty (CofiniteTopology ℕ) := condition1292
  let : Nonempty (CofiniteTopology ℕ) := h2772
  have h2773 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition2
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2773
  have h2769 : Nonempty (sp60) := inferInstance
  exact h2769
private theorem fact1294 : ¬(T1Space (sp31)) :=
  have _h2774 : Nonempty (sp60) := condition1293
  propLogic8 _ («conditional_rule.closed-extension-not-t1» (X := (sp60)))
private theorem fact1295 : ¬(TopologyByExample.KCSpace (sp31)) :=
  have _h2777 : Nonempty (sp60) := condition1293
  propLogic8 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp60)))
private theorem fact1296 : ¬(T2Space (sp31)) :=
  have _h2780 : Nonempty (sp60) := condition1293
  propLogic8 _ («conditional_rule.closed-extension-not-t2» (X := (sp60)))
private theorem fact1297 : TopologyByExample.DSpace (sp31) :=
  propLogic23 _ _ Shared02.fact1374 («conditional_rule.closed-extension-d-space» (X := (sp60)))
private theorem fact1298 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic20 _ _ Shared01.fact833 («conditional_rule.closed-extension-well-filtered» (X := (sp60)))
private theorem fact1299 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic20 _ _ Shared01.fact825 («conditional_rule.closed-extension-sober» (X := (sp60)))
private theorem fact1300 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic19 _ _ Shared01.fact799 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp60)))
private theorem fact1301 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic27 _ _ _ Shared01.fact821 («conditional_rule.closed-extension-scott» (X := (sp60)))
private theorem fact1302 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic20 _ _ Shared01.fact801 («conditional_rule.closed-extension-b-space» (X := (sp60)))
private theorem fact1303 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic20 _ _ Shared01.fact805 («conditional_rule.closed-extension-c-space» (X := (sp60)))
private theorem fact1304 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic23 _ _ Shared02.fact1367 («conditional_rule.closed-extension-core-compact» (X := (sp60)))
private theorem fact1305 : CompactSpace (sp31) :=
  propLogic23 _ _ Shared02.fact1360 («conditional_rule.closed-extension-compact» (X := (sp60)))
private theorem fact1306 : LocallyCompactSpace (sp31) :=
  propLogic23 _ _ Shared00.fact1031 («conditional_rule.closed-extension-locally-compact» (X := (sp60)))
private theorem fact1307 : PrespectralSpace (sp31) :=
  propLogic23 _ _ Shared00.fact1016 («conditional_rule.closed-extension-compact-open-basis» (X := (sp60)))
private theorem fact1308 : ¬(TopologyByExample.CoherentSpace (sp31)) :=
  propLogic20 _ _ Shared01.fact807 («conditional_rule.closed-extension-coherent» (X := (sp60)))
private theorem fact1309 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic20 _ _ Shared01.fact819 («conditional_rule.closed-extension-noetherian» (X := (sp60)))
private theorem fact1310 : ¬(ZeroDimensionalSpace (sp31)) :=
  have _h2809 : Nonempty (sp60) := condition1293
  propLogic8 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp60)))
private theorem fact1311 : ¬(Finite (sp31)) :=
  propLogic20 _ _ Shared01.fact813 («conditional_rule.closed-extension-finite» (X := (sp60)))
private theorem fact1312 : ¬(Countable (sp31)) :=
  propLogic20 _ _ Shared01.fact809 («conditional_rule.closed-extension-countable» (X := (sp60)))
private theorem fact1313 : FirstCountableTopology (sp31) :=
  propLogic23 _ _ Shared02.fact1377 («conditional_rule.closed-extension-first-countable» (X := (sp60)))
private theorem fact1314 : SecondCountableTopology (sp31) :=
  propLogic23 _ _ Shared01.fact823 («conditional_rule.closed-extension-second-countable» (X := (sp60)))
private theorem fact1315 : BaireSpace (sp31) :=
  propLogic9 _ («conditional_rule.closed-extension-baire» (X := (sp60)))
private theorem fact1316 : T0Space (sp31) :=
  propLogic23 _ _ Shared02.fact1385 («conditional_rule.closed-extension-t0» (X := (sp60)))
private theorem fact1317 : TopologyByExample.TDSpace (sp53) :=
  propLogic23 _ _ Shared03.fact1039 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1318 : ¬(T1Space (sp53)) :=
  have _h2826 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition2
  propLogic8 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1319 : ¬(TopologyByExample.KCSpace (sp53)) :=
  have _h2829 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition2
  propLogic8 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1320 : ¬(T2Space (sp53)) :=
  have _h2832 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition2
  propLogic8 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1321 : TopologyByExample.DSpace (sp53) :=
  propLogic23 _ _ Shared03.fact1033 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1322 : TopologyByExample.WellFilteredSpace (sp53) :=
  propLogic23 _ _ Shared03.fact1089 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1323 : TopologyByExample.SoberSpace (sp53) :=
  propLogic23 _ _ Shared03.fact1088 («conditional_rule.open-extension-sober» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1324 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic20 _ _ Shared03.fact1083 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1325 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic20 _ _ Shared03.fact1111 («conditional_rule.open-extension-scott» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1326 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic20 _ _ Shared03.fact1086 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1327 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic20 _ _ Shared03.fact1085 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1328 : TopologyByExample.CoreCompactSpace (sp53) :=
  propLogic23 _ _ Shared03.fact1030 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1329 : CompactSpace (sp53) :=
  propLogic9 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1330 : LocallyCompactSpace (sp53) :=
  propLogic23 _ _ Shared03.fact1029 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1331 : PrespectralSpace (sp53) :=
  propLogic23 _ _ Shared03.fact1027 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1332 : ¬(TopologyByExample.CoherentSpace (sp53)) :=
  propLogic20 _ _ Shared03.fact1025 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1333 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic20 _ _ Shared02.fact938 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1334 : ¬(ZeroDimensionalSpace (sp53)) :=
  have _h2861 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition2
  propLogic8 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1335 : ¬(Finite (sp53)) :=
  propLogic20 _ _ Shared02.fact929 («conditional_rule.open-extension-finite» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1336 : ¬(Countable (sp53)) :=
  propLogic20 _ _ Shared02.fact925 («conditional_rule.open-extension-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1337 : FirstCountableTopology (sp53) :=
  propLogic23 _ _ Shared03.fact1106 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1338 : SecondCountableTopology (sp53) :=
  propLogic23 _ _ Shared03.fact1105 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1339 : BaireSpace (sp53) :=
  propLogic23 _ _ Shared03.fact1090 («conditional_rule.open-extension-baire» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1340 : T0Space (sp53) :=
  propLogic23 _ _ Shared03.fact1041 («conditional_rule.open-extension-t0» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1341 : TopologyByExample.TDSpace (sp74) :=
  propLogic11 _ _ fact1236 («conditional_rule.closed-extension-t-d» (X := (ℕ → ℕ)))
private theorem fact1342 : ¬(T1Space (sp74)) :=
  have _h2878 : Nonempty (ℕ → ℕ) := condition1238
  propLogic8 _ («conditional_rule.closed-extension-not-t1» (X := (ℕ → ℕ)))
private theorem fact1343 : ¬(TopologyByExample.KCSpace (sp74)) :=
  have _h2881 : Nonempty (ℕ → ℕ) := condition1238
  propLogic8 _ («conditional_rule.closed-extension-not-kc-space» (X := (ℕ → ℕ)))
private theorem fact1344 : ¬(T2Space (sp74)) :=
  have _h2884 : Nonempty (ℕ → ℕ) := condition1238
  propLogic8 _ («conditional_rule.closed-extension-not-t2» (X := (ℕ → ℕ)))
private theorem fact1345 : TopologyByExample.DSpace (sp74) :=
  propLogic11 _ _ fact1242 («conditional_rule.closed-extension-d-space» (X := (ℕ → ℕ)))
private theorem fact1346 : TopologyByExample.WellFilteredSpace (sp74) :=
  propLogic11 _ _ fact1244 («conditional_rule.closed-extension-well-filtered» (X := (ℕ → ℕ)))
private theorem fact1347 : TopologyByExample.SoberSpace (sp74) :=
  propLogic11 _ _ fact1246 («conditional_rule.closed-extension-sober» (X := (ℕ → ℕ)))
private theorem fact1348 : ¬(AlexandrovDiscrete (sp74)) :=
  propLogic7 _ _ fact1252 («conditional_rule.closed-extension-alexandrov-reflection» (X := (ℕ → ℕ)))
private theorem fact1349 : ¬(TopologyByExample.ScottTopologySpace (sp74)) :=
  propLogic134 _ _ _ fact1257 («conditional_rule.closed-extension-scott» (X := (ℕ → ℕ)))
private theorem fact1350 : ¬(TopologyByExample.BSpace (sp74)) :=
  propLogic6 _ _ fact1259 («conditional_rule.closed-extension-b-space» (X := (ℕ → ℕ)))
private theorem fact1351 : ¬(TopologyByExample.CSpace (sp74)) :=
  propLogic6 _ _ fact1261 («conditional_rule.closed-extension-c-space» (X := (ℕ → ℕ)))
private theorem fact1352 : ¬(TopologyByExample.CoreCompactSpace (sp74)) :=
  propLogic6 _ _ fact1263 («conditional_rule.closed-extension-core-compact» (X := (ℕ → ℕ)))
private theorem fact1353 : ¬(CompactSpace (sp74)) :=
  propLogic6 _ _ fact1265 («conditional_rule.closed-extension-compact» (X := (ℕ → ℕ)))
private theorem fact1354 : ¬(LocallyCompactSpace (sp74)) :=
  propLogic6 _ _ fact1267 («conditional_rule.closed-extension-locally-compact» (X := (ℕ → ℕ)))
private theorem fact1355 : ¬(PrespectralSpace (sp74)) :=
  propLogic6 _ _ fact1269 («conditional_rule.closed-extension-compact-open-basis» (X := (ℕ → ℕ)))
private theorem fact1356 : T2Space (ℕ → ℕ) :=
  propLogic23 _ _ Shared03.fact616 («conditional_rule.countable-power-t2» (X := (ℕ)))
private theorem fact1357 : TopologyByExample.KCSpace (ℕ → ℕ) :=
  propLogic12 _ _ fact1356 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℕ → ℕ)))
private theorem fact1358 : TopologyByExample.CoherentSpace (ℕ → ℕ) :=
  propLogic12 _ _ fact1357 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℕ → ℕ)))
private theorem fact1359 : TopologyByExample.CoherentSpace (sp74) :=
  propLogic11 _ _ fact1358 («conditional_rule.closed-extension-coherent» (X := (ℕ → ℕ)))
private theorem fact1360 : ¬(TopologicalSpace.NoetherianSpace (sp74)) :=
  propLogic6 _ _ fact1273 («conditional_rule.closed-extension-noetherian» (X := (ℕ → ℕ)))
private theorem fact1361 : ¬(ZeroDimensionalSpace (sp74)) :=
  have _h2919 : Nonempty (ℕ → ℕ) := condition1238
  propLogic8 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (ℕ → ℕ)))
private theorem fact1362 : ¬(Finite (sp74)) :=
  propLogic6 _ _ fact1277 («conditional_rule.closed-extension-finite» (X := (ℕ → ℕ)))
private theorem fact1363 : ¬(Countable (sp74)) :=
  propLogic6 _ _ fact1280 («conditional_rule.closed-extension-countable» (X := (ℕ → ℕ)))
private theorem fact1364 : FirstCountableTopology (sp74) :=
  propLogic11 _ _ fact1282 («conditional_rule.closed-extension-first-countable» (X := (ℕ → ℕ)))
private theorem fact1365 : SecondCountableTopology (sp74) :=
  propLogic11 _ _ fact1284 («conditional_rule.closed-extension-second-countable» (X := (ℕ → ℕ)))
private theorem fact1366 : BaireSpace (sp74) :=
  propLogic9 _ («conditional_rule.closed-extension-baire» (X := (ℕ → ℕ)))
private theorem fact1367 : T0Space (sp74) :=
  propLogic11 _ _ fact1289 («conditional_rule.closed-extension-t0» (X := (ℕ → ℕ)))
private theorem fact1368 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic24 _ _ _ Shared03.fact266 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1369 : ¬(T1Space (sp30)) :=
  propLogic24 _ _ _ Shared03.fact1174 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1370 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic24 _ _ _ Shared03.fact1329 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1371 : ¬(T2Space (sp30)) :=
  propLogic24 _ _ _ Shared03.fact1341 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1372 : ¬(TopologyByExample.DSpace (sp63)) :=
  propLogic24 _ _ _ Shared03.fact1603 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1373 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic18 _ _ _ fact1372 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1374 : ¬(TopologyByExample.WellFilteredSpace (sp63)) :=
  propLogic24 _ _ _ Shared03.fact1620 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1375 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic18 _ _ _ fact1374 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1376 : ¬(TopologyByExample.SoberSpace (sp63)) :=
  propLogic24 _ _ _ Shared03.fact1621 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1377 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic18 _ _ _ fact1376 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1378 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic24 _ _ _ Shared03.fact267 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1379 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic18 _ _ _ fact512 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1380 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic18 _ _ _ fact1379 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1381 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic18 _ _ _ fact516 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1382 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic18 _ _ _ fact1381 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1383 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic18 _ _ _ fact520 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1384 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic18 _ _ _ fact1383 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1385 : TopologyByExample.CoreCompactSpace (sp63) :=
  propLogic61 _ _ _ Shared03.fact1635 fact523 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1386 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic61 _ _ _ Shared03.fact299 fact1385 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1387 : ¬(CompactSpace (sp63)) :=
  propLogic18 _ _ _ fact526 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1388 : ¬(CompactSpace (sp30)) :=
  propLogic18 _ _ _ fact1387 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1389 : LocallyCompactSpace (sp63) :=
  propLogic61 _ _ _ Shared03.fact1634 fact529 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1390 : LocallyCompactSpace (sp30) :=
  propLogic61 _ _ _ Shared03.fact298 fact1389 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1391 : PrespectralSpace (sp63) :=
  propLogic61 _ _ _ Shared02.fact1550 fact532 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1392 : PrespectralSpace (sp30) :=
  propLogic61 _ _ _ Shared03.fact1101 fact1391 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1393 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic61 _ _ _ Shared03.fact1887 fact537 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1394 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic61 _ _ _ Shared03.fact1558 fact1393 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1395 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic18 _ _ _ fact540 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1396 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic18 _ _ _ fact1395 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1397 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic24 _ _ _ Shared03.fact1347 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1398 : ¬(Finite (sp30)) :=
  propLogic24 _ _ _ Shared03.fact323 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1399 : ¬(Countable (sp63)) :=
  propLogic18 _ _ _ fact545 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1400 : ¬(Countable (sp30)) :=
  propLogic18 _ _ _ fact1399 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1401 : FirstCountableTopology (sp63) :=
  propLogic61 _ _ _ Shared03.fact1606 fact549 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1402 : FirstCountableTopology (sp30) :=
  propLogic61 _ _ _ Shared03.fact1108 fact1401 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1403 : SecondCountableTopology (sp63) :=
  propLogic61 _ _ _ Shared03.fact1616 fact553 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1404 : SecondCountableTopology (sp30) :=
  propLogic61 _ _ _ Shared03.fact1107 fact1403 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1405 : TopologyByExample.WellFilteredSpace (ℕ → Bool) :=
  propLogic23 _ _ Shared03.fact765 («conditional_rule.countable-power-well-filtered» (X := (Bool)))
private theorem fact1406 : BaireSpace ((ℕ) × (ℕ → Bool)) :=
  have _h3012 : Nonempty ℕ := condition510
  have _h3013 : Nonempty (ℕ → Bool) := condition511
  propLogic66 _ _ _ _ _ _ _ Shared03.fact613 fact54 fact1405 («conditional_rule.product-baire-transfers» (X := (ℕ)) (Y := (ℕ → Bool)))
private theorem fact1407 : BaireSpace (sp63) :=
  propLogic61 _ _ _ Shared03.fact1587 fact1406 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1408 : BaireSpace (sp30) :=
  propLogic61 _ _ _ Shared01.fact635 fact1407 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1409 : T0Space (sp63) :=
  propLogic61 _ _ _ Shared03.fact1619 fact558 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1410 : T0Space (sp30) :=
  propLogic61 _ _ _ Shared03.fact265 fact1409 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1411 : TopologyByExample.TDSpace (sp63) :=
  propLogic61 _ _ _ Shared01.fact671 fact561 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1412 : ¬(T1Space (sp63)) :=
  propLogic24 _ _ _ Shared02.fact1583 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1413 : ¬(TopologyByExample.KCSpace (sp63)) :=
  propLogic24 _ _ _ Shared02.fact1568 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1414 : ¬(T2Space (sp63)) :=
  propLogic24 _ _ _ Shared02.fact1585 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1415 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic18 _ _ _ fact568 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1416 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic24 _ _ _ Shared02.fact1593 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1417 : ¬(Finite (sp63)) :=
  propLogic24 _ _ _ Shared02.fact1564 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1418 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic20 _ _ fact572 («conditional_rule.closed-extension-t-d» (X := (sp43)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1419 : Nonempty (sp43) := by
  have h3039 : Nonempty ((ℕ) × (ℕ → Bool)) := condition599
  let : Nonempty ((ℕ) × (ℕ → Bool)) := h3039
  have h3038 : Nonempty (sp43) := inferInstance
  exact h3038
private theorem fact1420 : ¬(T1Space (sp24)) :=
  have _h3040 : Nonempty (sp43) := condition1419
  propLogic8 _ («conditional_rule.closed-extension-not-t1» (X := (sp43)))
private theorem fact1421 : ¬(TopologyByExample.KCSpace (sp24)) :=
  have _h3043 : Nonempty (sp43) := condition1419
  propLogic8 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp43)))
private theorem fact1422 : ¬(T2Space (sp24)) :=
  have _h3046 : Nonempty (sp43) := condition1419
  propLogic8 _ («conditional_rule.closed-extension-not-t2» (X := (sp43)))
private theorem fact1423 : TopologyByExample.DSpace (sp24) :=
  propLogic23 _ _ fact577 («conditional_rule.closed-extension-d-space» (X := (sp43)))
private theorem fact1424 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic20 _ _ fact578 («conditional_rule.closed-extension-well-filtered» (X := (sp43)))
private theorem fact1425 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic20 _ _ fact579 («conditional_rule.closed-extension-sober» (X := (sp43)))
private theorem fact1426 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic19 _ _ fact580 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp43)))
private theorem fact1427 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic27 _ _ _ fact581 («conditional_rule.closed-extension-scott» (X := (sp43)))
private theorem fact1428 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic20 _ _ fact582 («conditional_rule.closed-extension-b-space» (X := (sp43)))
private theorem fact1429 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic20 _ _ fact583 («conditional_rule.closed-extension-c-space» (X := (sp43)))
private theorem fact1430 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic23 _ _ fact584 («conditional_rule.closed-extension-core-compact» (X := (sp43)))
private theorem fact1431 : ¬(CompactSpace (sp24)) :=
  propLogic20 _ _ fact585 («conditional_rule.closed-extension-compact» (X := (sp43)))
private theorem fact1432 : LocallyCompactSpace (sp24) :=
  propLogic23 _ _ fact586 («conditional_rule.closed-extension-locally-compact» (X := (sp43)))
private theorem fact1433 : PrespectralSpace (sp24) :=
  propLogic23 _ _ fact587 («conditional_rule.closed-extension-compact-open-basis» (X := (sp43)))
private theorem fact1434 : TopologyByExample.CoherentSpace (sp24) :=
  propLogic23 _ _ fact588 («conditional_rule.closed-extension-coherent» (X := (sp43)))
private theorem fact1435 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic20 _ _ fact589 («conditional_rule.closed-extension-noetherian» (X := (sp43)))
private theorem fact1436 : ¬(ZeroDimensionalSpace (sp24)) :=
  have _h3075 : Nonempty (sp43) := condition1419
  propLogic8 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp43)))
private theorem fact1437 : ¬(Finite (sp24)) :=
  propLogic20 _ _ fact591 («conditional_rule.closed-extension-finite» (X := (sp43)))
private theorem fact1438 : ¬(Countable (sp24)) :=
  propLogic20 _ _ fact592 («conditional_rule.closed-extension-countable» (X := (sp43)))
private theorem fact1439 : FirstCountableTopology (sp24) :=
  propLogic23 _ _ fact593 («conditional_rule.closed-extension-first-countable» (X := (sp43)))
private theorem fact1440 : SecondCountableTopology (sp24) :=
  propLogic23 _ _ fact594 («conditional_rule.closed-extension-second-countable» (X := (sp43)))
private theorem fact1441 : BaireSpace (sp24) :=
  propLogic9 _ («conditional_rule.closed-extension-baire» (X := (sp43)))
private theorem fact1442 : T0Space (sp24) :=
  propLogic23 _ _ fact596 («conditional_rule.closed-extension-t0» (X := (sp43)))
private theorem fact1443 : TopologyByExample.TDSpace (sp50) :=
  propLogic23 _ _ fact645 («conditional_rule.closed-extension-t-d» (X := (sp73)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1444 : Nonempty (sp73) := by
  have h3093 : Nonempty (CofiniteTopology ℕ) := condition1292
  let : Nonempty (CofiniteTopology ℕ) := h3093
  have h3092 : Nonempty (sp73) := inferInstance
  exact h3092
private theorem fact1445 : ¬(T1Space (sp50)) :=
  have _h3094 : Nonempty (sp73) := condition1444
  propLogic8 _ («conditional_rule.closed-extension-not-t1» (X := (sp73)))
private theorem fact1446 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have _h3097 : Nonempty (sp73) := condition1444
  propLogic8 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp73)))
private theorem fact1447 : ¬(T2Space (sp50)) :=
  have _h3100 : Nonempty (sp73) := condition1444
  propLogic8 _ («conditional_rule.closed-extension-not-t2» (X := (sp73)))
private theorem fact1448 : TopologyByExample.DSpace (sp50) :=
  propLogic23 _ _ fact650 («conditional_rule.closed-extension-d-space» (X := (sp73)))
private theorem fact1449 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic20 _ _ fact651 («conditional_rule.closed-extension-well-filtered» (X := (sp73)))
private theorem fact1450 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic20 _ _ fact652 («conditional_rule.closed-extension-sober» (X := (sp73)))
private theorem fact1451 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic19 _ _ fact653 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp73)))
private theorem fact1452 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic27 _ _ _ fact654 («conditional_rule.closed-extension-scott» (X := (sp73)))
private theorem fact1453 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic20 _ _ fact655 («conditional_rule.closed-extension-b-space» (X := (sp73)))
private theorem fact1454 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic20 _ _ fact656 («conditional_rule.closed-extension-c-space» (X := (sp73)))
private theorem fact1455 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic23 _ _ fact657 («conditional_rule.closed-extension-core-compact» (X := (sp73)))
private theorem fact1456 : ¬(CompactSpace (sp50)) :=
  propLogic20 _ _ fact658 («conditional_rule.closed-extension-compact» (X := (sp73)))
private theorem fact1457 : LocallyCompactSpace (sp50) :=
  propLogic23 _ _ fact659 («conditional_rule.closed-extension-locally-compact» (X := (sp73)))
private theorem fact1458 : PrespectralSpace (sp50) :=
  propLogic23 _ _ fact660 («conditional_rule.closed-extension-compact-open-basis» (X := (sp73)))
private theorem fact1459 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic23 _ _ fact661 («conditional_rule.closed-extension-coherent» (X := (sp73)))
private theorem fact1460 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic20 _ _ fact662 («conditional_rule.closed-extension-noetherian» (X := (sp73)))
private theorem fact1461 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h3129 : Nonempty (sp73) := condition1444
  propLogic8 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp73)))
private theorem fact1462 : ¬(Finite (sp50)) :=
  propLogic20 _ _ fact664 («conditional_rule.closed-extension-finite» (X := (sp73)))
private theorem fact1463 : ¬(Countable (sp50)) :=
  propLogic20 _ _ fact665 («conditional_rule.closed-extension-countable» (X := (sp73)))
private theorem fact1464 : FirstCountableTopology (sp50) :=
  propLogic23 _ _ fact666 («conditional_rule.closed-extension-first-countable» (X := (sp73)))
private theorem fact1465 : SecondCountableTopology (sp50) :=
  propLogic23 _ _ fact667 («conditional_rule.closed-extension-second-countable» (X := (sp73)))
private theorem fact1466 : BaireSpace (sp50) :=
  propLogic9 _ («conditional_rule.closed-extension-baire» (X := (sp73)))
private theorem fact1467 : T0Space (sp50) :=
  propLogic23 _ _ fact669 («conditional_rule.closed-extension-t0» (X := (sp73)))
private theorem fact1468 : ¬(TopologyByExample.TDSpace (sp65)) :=
  propLogic24 _ _ _ Shared03.fact266 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1469 : ¬(T1Space (sp65)) :=
  propLogic24 _ _ _ Shared03.fact1174 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1470 : ¬(TopologyByExample.KCSpace (sp65)) :=
  propLogic24 _ _ _ Shared03.fact1329 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1471 : ¬(T2Space (sp65)) :=
  propLogic24 _ _ _ Shared03.fact1341 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1472 : TopologyByExample.DSpace (sp65) :=
  propLogic61 _ _ _ Shared03.fact1091 fact576 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1473 : TopologyByExample.WellFilteredSpace ((ℕ) × (ℕ → Bool)) :=
  propLogic3 _ _ _ Shared03.fact638 fact1405 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (ℕ)) (Y := (ℕ → Bool)))
private theorem fact1474 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic61 _ _ _ Shared03.fact1093 fact1473 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1475 : TopologyByExample.SoberSpace (ℕ → Bool) :=
  propLogic23 _ _ Shared03.fact752 («conditional_rule.countable-power-sober» (X := (Bool)))
private theorem fact1476 : TopologyByExample.SoberSpace ((ℕ) × (ℕ → Bool)) :=
  propLogic3 _ _ _ Shared03.fact635 fact1475 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (ℕ)) (Y := (ℕ → Bool)))
private theorem fact1477 : TopologyByExample.SoberSpace (sp65) :=
  propLogic61 _ _ _ Shared03.fact1092 fact1476 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1478 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic24 _ _ _ Shared03.fact267 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1479 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic18 _ _ _ fact512 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1480 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic18 _ _ _ fact516 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1481 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic18 _ _ _ fact520 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1482 : TopologyByExample.CoreCompactSpace (sp65) :=
  propLogic61 _ _ _ Shared03.fact299 fact523 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1483 : ¬(CompactSpace (sp65)) :=
  propLogic18 _ _ _ fact526 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1484 : LocallyCompactSpace (sp65) :=
  propLogic61 _ _ _ Shared03.fact298 fact529 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1485 : PrespectralSpace (sp65) :=
  propLogic61 _ _ _ Shared03.fact1101 fact532 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1486 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic61 _ _ _ Shared03.fact1558 fact537 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1487 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic18 _ _ _ fact540 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1488 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic24 _ _ _ Shared03.fact1347 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1489 : ¬(Finite (sp65)) :=
  propLogic24 _ _ _ Shared03.fact323 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1490 : ¬(Countable (sp65)) :=
  propLogic18 _ _ _ fact545 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1491 : FirstCountableTopology (sp65) :=
  propLogic61 _ _ _ Shared03.fact1108 fact549 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1492 : SecondCountableTopology (sp65) :=
  propLogic61 _ _ _ Shared03.fact1107 fact553 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1493 : BaireSpace (sp65) :=
  propLogic61 _ _ _ Shared01.fact635 fact1406 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1494 : T0Space (sp65) :=
  propLogic61 _ _ _ Shared03.fact265 fact558 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1495 : TopologyByExample.WellFilteredSpace (sp69) :=
  propLogic23 _ _ fact1473 («conditional_rule.closed-extension-well-filtered» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact1496 : TopologyByExample.SoberSpace (sp69) :=
  propLogic23 _ _ fact1476 («conditional_rule.closed-extension-sober» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact1497 : BaireSpace (sp69) :=
  propLogic9 _ («conditional_rule.closed-extension-baire» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact1498 : TopologyByExample.TDSpace (sp68) :=
  propLogic61 _ _ _ fact36 Shared01.fact671 («conditional_rule.sum-t-d» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1499 : ¬(T1Space (sp68)) :=
  propLogic18 _ _ _ Shared02.fact1583 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1500 : ¬(TopologyByExample.KCSpace (sp68)) :=
  propLogic18 _ _ _ Shared02.fact1568 («conditional_rule.sum-kc-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1501 : ¬(T2Space (sp68)) :=
  propLogic18 _ _ _ Shared02.fact1585 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1502 : ¬(TopologyByExample.DSpace (sp68)) :=
  propLogic18 _ _ _ Shared03.fact1603 («conditional_rule.sum-d-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1503 : ¬(TopologyByExample.WellFilteredSpace (sp68)) :=
  propLogic18 _ _ _ Shared03.fact1620 («conditional_rule.sum-well-filtered» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1504 : ¬(TopologyByExample.SoberSpace (sp68)) :=
  propLogic18 _ _ _ Shared03.fact1621 («conditional_rule.sum-sober» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1505 : ¬(AlexandrovDiscrete (sp68)) :=
  propLogic24 _ _ _ fact567 («conditional_rule.sum-alexandrov» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1506 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  propLogic24 _ _ _ fact509 («conditional_rule.sum-scott» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1507 : ¬(TopologyByExample.BSpace (sp68)) :=
  propLogic24 _ _ _ fact515 («conditional_rule.sum-b-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1508 : ¬(TopologyByExample.CSpace (sp68)) :=
  propLogic24 _ _ _ fact519 («conditional_rule.sum-c-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1509 : TopologyByExample.CoreCompactSpace (sp68) :=
  propLogic61 _ _ _ fact50 Shared03.fact1635 («conditional_rule.sum-core-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1510 : CompactSpace (sp68) :=
  propLogic61 _ _ _ fact52 Shared03.fact1599 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1511 : LocallyCompactSpace (sp68) :=
  propLogic61 _ _ _ fact54 Shared03.fact1634 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1512 : PrespectralSpace (sp68) :=
  propLogic61 _ _ _ fact56 Shared02.fact1550 («conditional_rule.sum-compact-open-basis» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1513 : TopologyByExample.CoherentSpace (sp68) :=
  propLogic61 _ _ _ fact60 Shared03.fact1887 («conditional_rule.sum-coherent» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1514 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  propLogic24 _ _ _ fact64 («conditional_rule.sum-noetherian» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1515 : ¬(ZeroDimensionalSpace (sp68)) :=
  propLogic18 _ _ _ Shared02.fact1593 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1516 : ¬(Finite (sp68)) :=
  propLogic24 _ _ _ fact632 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1517 : ¬(Countable (sp68)) :=
  propLogic24 _ _ _ fact68 («conditional_rule.sum-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1518 : FirstCountableTopology (sp68) :=
  propLogic61 _ _ _ fact548 Shared03.fact1606 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1519 : SecondCountableTopology (sp68) :=
  propLogic61 _ _ _ fact552 Shared03.fact1616 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1520 : BaireSpace (sp68) :=
  propLogic61 _ _ _ fact790 Shared03.fact1587 («conditional_rule.sum-baire» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1521 : T0Space (sp68) :=
  propLogic61 _ _ _ fact73 Shared03.fact1619 («conditional_rule.sum-t0» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1522 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic20 _ _ fact694 («conditional_rule.closed-extension-t-d» (X := (sp52)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1523 : Nonempty (sp52) := by
  have h3255 : Nonempty (ℕ → Bool) := condition511
  let : Nonempty (ℕ → Bool) := h3255
  have h3254 : Nonempty (sp52) := inferInstance
  exact h3254
private theorem fact1524 : ¬(T1Space (sp27)) :=
  have _h3256 : Nonempty (sp52) := condition1523
  propLogic8 _ («conditional_rule.closed-extension-not-t1» (X := (sp52)))
private theorem fact1525 : ¬(TopologyByExample.KCSpace (sp27)) :=
  have _h3259 : Nonempty (sp52) := condition1523
  propLogic8 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp52)))
private theorem fact1526 : ¬(T2Space (sp27)) :=
  have _h3262 : Nonempty (sp52) := condition1523
  propLogic8 _ («conditional_rule.closed-extension-not-t2» (X := (sp52)))
private theorem fact1527 : TopologyByExample.DSpace (sp27) :=
  propLogic23 _ _ fact698 («conditional_rule.closed-extension-d-space» (X := (sp52)))
private theorem fact1528 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic20 _ _ fact699 («conditional_rule.closed-extension-well-filtered» (X := (sp52)))
private theorem fact1529 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic20 _ _ fact700 («conditional_rule.closed-extension-sober» (X := (sp52)))
private theorem fact1530 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic19 _ _ fact701 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp52)))
private theorem fact1531 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic27 _ _ _ fact702 («conditional_rule.closed-extension-scott» (X := (sp52)))
private theorem fact1532 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic20 _ _ fact703 («conditional_rule.closed-extension-b-space» (X := (sp52)))
private theorem fact1533 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic20 _ _ fact704 («conditional_rule.closed-extension-c-space» (X := (sp52)))
private theorem fact1534 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic23 _ _ fact705 («conditional_rule.closed-extension-core-compact» (X := (sp52)))
private theorem fact1535 : CompactSpace (sp27) :=
  propLogic23 _ _ fact706 («conditional_rule.closed-extension-compact» (X := (sp52)))
private theorem fact1536 : LocallyCompactSpace (sp27) :=
  propLogic23 _ _ fact707 («conditional_rule.closed-extension-locally-compact» (X := (sp52)))
private theorem fact1537 : PrespectralSpace (sp27) :=
  propLogic23 _ _ fact708 («conditional_rule.closed-extension-compact-open-basis» (X := (sp52)))
private theorem fact1538 : TopologyByExample.CoherentSpace (sp27) :=
  propLogic23 _ _ fact709 («conditional_rule.closed-extension-coherent» (X := (sp52)))
private theorem fact1539 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic20 _ _ fact710 («conditional_rule.closed-extension-noetherian» (X := (sp52)))
private theorem fact1540 : ¬(ZeroDimensionalSpace (sp27)) :=
  have _h3291 : Nonempty (sp52) := condition1523
  propLogic8 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp52)))
private theorem fact1541 : ¬(Finite (sp27)) :=
  propLogic20 _ _ fact712 («conditional_rule.closed-extension-finite» (X := (sp52)))
private theorem fact1542 : ¬(Countable (sp27)) :=
  propLogic20 _ _ fact713 («conditional_rule.closed-extension-countable» (X := (sp52)))
private theorem fact1543 : FirstCountableTopology (sp27) :=
  propLogic23 _ _ fact714 («conditional_rule.closed-extension-first-countable» (X := (sp52)))
private theorem fact1544 : SecondCountableTopology (sp27) :=
  propLogic23 _ _ fact715 («conditional_rule.closed-extension-second-countable» (X := (sp52)))
private theorem fact1545 : BaireSpace (sp27) :=
  propLogic9 _ («conditional_rule.closed-extension-baire» (X := (sp52)))
private theorem fact1546 : T0Space (sp27) :=
  propLogic23 _ _ fact717 («conditional_rule.closed-extension-t0» (X := (sp52)))
private theorem fact1547 : TopologyByExample.TDSpace (sp58) :=
  propLogic23 _ _ fact718 («conditional_rule.closed-extension-t-d» (X := (sp76)))
private theorem fact1548 : ¬(T1Space (sp58)) :=
  have _h3308 : Nonempty (sp76) := condition720
  propLogic8 _ («conditional_rule.closed-extension-not-t1» (X := (sp76)))
private theorem fact1549 : ¬(TopologyByExample.KCSpace (sp58)) :=
  have _h3311 : Nonempty (sp76) := condition720
  propLogic8 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp76)))
private theorem fact1550 : ¬(T2Space (sp58)) :=
  have _h3314 : Nonempty (sp76) := condition720
  propLogic8 _ («conditional_rule.closed-extension-not-t2» (X := (sp76)))
private theorem fact1551 : TopologyByExample.DSpace (sp58) :=
  propLogic23 _ _ fact724 («conditional_rule.closed-extension-d-space» (X := (sp76)))
private theorem fact1552 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic20 _ _ fact726 («conditional_rule.closed-extension-well-filtered» (X := (sp76)))
private theorem fact1553 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic20 _ _ fact728 («conditional_rule.closed-extension-sober» (X := (sp76)))
private theorem fact1554 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic19 _ _ fact730 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp76)))
private theorem fact1555 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic27 _ _ _ fact732 («conditional_rule.closed-extension-scott» (X := (sp76)))
private theorem fact1556 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic20 _ _ fact734 («conditional_rule.closed-extension-b-space» (X := (sp76)))
private theorem fact1557 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic20 _ _ fact736 («conditional_rule.closed-extension-c-space» (X := (sp76)))
private theorem fact1558 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic23 _ _ fact738 («conditional_rule.closed-extension-core-compact» (X := (sp76)))
private theorem fact1559 : CompactSpace (sp58) :=
  propLogic23 _ _ fact765 («conditional_rule.closed-extension-compact» (X := (sp76)))
private theorem fact1560 : LocallyCompactSpace (sp58) :=
  propLogic23 _ _ fact741 («conditional_rule.closed-extension-locally-compact» (X := (sp76)))
private theorem fact1561 : PrespectralSpace (sp58) :=
  propLogic23 _ _ fact743 («conditional_rule.closed-extension-compact-open-basis» (X := (sp76)))
private theorem fact1562 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic23 _ _ fact745 («conditional_rule.closed-extension-coherent» (X := (sp76)))
private theorem fact1563 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic20 _ _ fact747 («conditional_rule.closed-extension-noetherian» (X := (sp76)))
private theorem fact1564 : ¬(ZeroDimensionalSpace (sp58)) :=
  have _h3343 : Nonempty (sp76) := condition720
  propLogic8 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp76)))
private theorem fact1565 : ¬(Finite (sp58)) :=
  propLogic20 _ _ fact750 («conditional_rule.closed-extension-finite» (X := (sp76)))
private theorem fact1566 : ¬(Countable (sp58)) :=
  propLogic20 _ _ fact752 («conditional_rule.closed-extension-countable» (X := (sp76)))
private theorem fact1567 : FirstCountableTopology (sp58) :=
  propLogic23 _ _ fact754 («conditional_rule.closed-extension-first-countable» (X := (sp76)))
private theorem fact1568 : SecondCountableTopology (sp58) :=
  propLogic23 _ _ fact756 («conditional_rule.closed-extension-second-countable» (X := (sp76)))
private theorem fact1569 : BaireSpace (sp58) :=
  propLogic9 _ («conditional_rule.closed-extension-baire» (X := (sp76)))
private theorem fact1570 : T0Space (sp58) :=
  propLogic23 _ _ fact760 («conditional_rule.closed-extension-t0» (X := (sp76)))
private theorem fact1571 : ¬(TopologyByExample.TDSpace (sp70)) :=
  propLogic18 _ _ _ Shared03.fact266 («conditional_rule.sum-t-d» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1572 : ¬(T1Space (sp70)) :=
  propLogic18 _ _ _ Shared03.fact1174 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1573 : ¬(TopologyByExample.KCSpace (sp70)) :=
  propLogic18 _ _ _ Shared03.fact1329 («conditional_rule.sum-kc-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1574 : ¬(T2Space (sp70)) :=
  propLogic18 _ _ _ Shared03.fact1341 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1575 : TopologyByExample.DSpace (sp70) :=
  propLogic61 _ _ _ fact42 Shared03.fact1091 («conditional_rule.sum-d-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1576 : TopologyByExample.WellFilteredSpace (sp70) :=
  propLogic61 _ _ _ fact1405 Shared03.fact1093 («conditional_rule.sum-well-filtered» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1577 : TopologyByExample.SoberSpace (sp70) :=
  propLogic61 _ _ _ fact1475 Shared03.fact1092 («conditional_rule.sum-sober» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1578 : ¬(AlexandrovDiscrete (sp70)) :=
  propLogic24 _ _ _ fact567 («conditional_rule.sum-alexandrov» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1579 : ¬(TopologyByExample.ScottTopologySpace (sp70)) :=
  propLogic24 _ _ _ fact509 («conditional_rule.sum-scott» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1580 : ¬(TopologyByExample.BSpace (sp70)) :=
  propLogic24 _ _ _ fact515 («conditional_rule.sum-b-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1581 : ¬(TopologyByExample.CSpace (sp70)) :=
  propLogic24 _ _ _ fact519 («conditional_rule.sum-c-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1582 : TopologyByExample.CoreCompactSpace (sp70) :=
  propLogic61 _ _ _ fact50 Shared03.fact299 («conditional_rule.sum-core-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1583 : CompactSpace (sp70) :=
  propLogic61 _ _ _ fact52 Shared03.fact1099 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1584 : LocallyCompactSpace (sp70) :=
  propLogic61 _ _ _ fact54 Shared03.fact298 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1585 : PrespectralSpace (sp70) :=
  propLogic61 _ _ _ fact56 Shared03.fact1101 («conditional_rule.sum-compact-open-basis» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1586 : TopologyByExample.CoherentSpace (sp70) :=
  propLogic61 _ _ _ fact60 Shared03.fact1558 («conditional_rule.sum-coherent» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1587 : ¬(TopologicalSpace.NoetherianSpace (sp70)) :=
  propLogic24 _ _ _ fact64 («conditional_rule.sum-noetherian» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1588 : ¬(ZeroDimensionalSpace (sp70)) :=
  propLogic18 _ _ _ Shared03.fact1347 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1589 : ¬(Finite (sp70)) :=
  propLogic24 _ _ _ fact632 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1590 : ¬(Countable (sp70)) :=
  propLogic24 _ _ _ fact68 («conditional_rule.sum-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1591 : FirstCountableTopology (sp70) :=
  propLogic61 _ _ _ fact548 Shared03.fact1108 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1592 : SecondCountableTopology (sp70) :=
  propLogic61 _ _ _ fact552 Shared03.fact1107 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1593 : BaireSpace (sp70) :=
  propLogic61 _ _ _ fact790 Shared01.fact635 («conditional_rule.sum-baire» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1594 : T0Space (sp70) :=
  propLogic61 _ _ _ fact73 Shared03.fact265 («conditional_rule.sum-t0» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1595 : TopologyByExample.TDSpace (sp72) :=
  propLogic11 _ _ fact36 («conditional_rule.open-extension-t-d» (X := (ℕ → Bool)))
private theorem fact1596 : ¬(T1Space (sp72)) :=
  have _h3408 : Nonempty (ℕ → Bool) := condition511
  propLogic8 _ («conditional_rule.open-extension-not-t1» (X := (ℕ → Bool)))
private theorem fact1597 : ¬(TopologyByExample.KCSpace (sp72)) :=
  have _h3411 : Nonempty (ℕ → Bool) := condition511
  propLogic8 _ («conditional_rule.open-extension-not-kc-space» (X := (ℕ → Bool)))
private theorem fact1598 : ¬(T2Space (sp72)) :=
  have _h3414 : Nonempty (ℕ → Bool) := condition511
  propLogic8 _ («conditional_rule.open-extension-not-t2» (X := (ℕ → Bool)))
private theorem fact1599 : TopologyByExample.DSpace (sp72) :=
  propLogic11 _ _ fact42 («conditional_rule.open-extension-d-space» (X := (ℕ → Bool)))
private theorem fact1600 : TopologyByExample.WellFilteredSpace (sp72) :=
  propLogic11 _ _ fact1405 («conditional_rule.open-extension-well-filtered» (X := (ℕ → Bool)))
private theorem fact1601 : TopologyByExample.SoberSpace (sp72) :=
  propLogic11 _ _ fact1475 («conditional_rule.open-extension-sober» (X := (ℕ → Bool)))
private theorem fact1602 : ¬(AlexandrovDiscrete (sp72)) :=
  propLogic6 _ _ fact567 («conditional_rule.open-extension-alexandrov» (X := (ℕ → Bool)))
private theorem fact1603 : ¬(TopologyByExample.ScottTopologySpace (sp72)) :=
  propLogic6 _ _ fact509 («conditional_rule.open-extension-scott» (X := (ℕ → Bool)))
private theorem fact1604 : ¬(TopologyByExample.BSpace (sp72)) :=
  propLogic6 _ _ fact515 («conditional_rule.open-extension-b-space» (X := (ℕ → Bool)))
private theorem fact1605 : ¬(TopologyByExample.CSpace (sp72)) :=
  propLogic6 _ _ fact519 («conditional_rule.open-extension-c-space» (X := (ℕ → Bool)))
private theorem fact1606 : TopologyByExample.CoreCompactSpace (sp72) :=
  propLogic11 _ _ fact50 («conditional_rule.open-extension-core-compact» (X := (ℕ → Bool)))
private theorem fact1607 : CompactSpace (sp72) :=
  propLogic9 _ («conditional_rule.open-extension-compact» (X := (ℕ → Bool)))
private theorem fact1608 : LocallyCompactSpace (sp72) :=
  propLogic11 _ _ fact54 («conditional_rule.open-extension-locally-compact» (X := (ℕ → Bool)))
private theorem fact1609 : PrespectralSpace (sp72) :=
  propLogic11 _ _ fact56 («conditional_rule.open-extension-compact-open-basis» (X := (ℕ → Bool)))
private theorem fact1610 : TopologyByExample.CoherentSpace (sp72) :=
  propLogic11 _ _ fact60 («conditional_rule.open-extension-coherent» (X := (ℕ → Bool)))
private theorem fact1611 : ¬(TopologicalSpace.NoetherianSpace (sp72)) :=
  propLogic6 _ _ fact64 («conditional_rule.open-extension-noetherian» (X := (ℕ → Bool)))
private theorem fact1612 : ¬(ZeroDimensionalSpace (sp72)) :=
  have _h3443 : Nonempty (ℕ → Bool) := condition511
  propLogic8 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (ℕ → Bool)))
private theorem fact1613 : ¬(Finite (sp72)) :=
  propLogic6 _ _ fact632 («conditional_rule.open-extension-finite» (X := (ℕ → Bool)))
private theorem fact1614 : ¬(Countable (sp72)) :=
  propLogic6 _ _ fact68 («conditional_rule.open-extension-countable» (X := (ℕ → Bool)))
private theorem fact1615 : FirstCountableTopology (sp72) :=
  propLogic11 _ _ fact548 («conditional_rule.open-extension-first-countable» (X := (ℕ → Bool)))
private theorem fact1616 : SecondCountableTopology (sp72) :=
  propLogic11 _ _ fact552 («conditional_rule.open-extension-second-countable» (X := (ℕ → Bool)))
private theorem fact1617 : BaireSpace (sp72) :=
  propLogic11 _ _ fact790 («conditional_rule.open-extension-baire» (X := (ℕ → Bool)))
private theorem fact1618 : T0Space (sp72) :=
  propLogic11 _ _ fact73 («conditional_rule.open-extension-t0» (X := (ℕ → Bool)))
private theorem fact1619 : T1Space (ℕ → ℕ) :=
  propLogic23 _ _ Shared03.fact628 («conditional_rule.countable-power-t1» (X := (ℕ)))
private theorem fact1620 : ZeroDimensionalSpace (ℕ → ℕ) :=
  propLogic23 _ _ Shared03.fact609 («conditional_rule.countable-power-zero-dimensional» (X := (ℕ)))
private theorem fact1621 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic23 _ _ Shared01.fact600 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
private theorem fact1622 : ZeroDimensionalSpace ((ℕ) × (ℕ → Bool)) :=
  propLogic3 _ _ _ Shared03.fact609 fact1621 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ)) (Y := (ℕ → Bool)))
private theorem fact1623 : T2Space TopologyByExample.ArensSquare := inferInstance
private theorem fact1624 : T1Space TopologyByExample.ArensSquare :=
  propLogic12 _ _ fact1623 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ArensSquare)))
private theorem fact1625 : T1Space (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) :=
  propLogic23 _ _ fact1624 («conditional_rule.cofinite-point-t1» (X := (TopologyByExample.ArensSquare)))
private theorem fact1626 : TopologyByExample.TDSpace (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) :=
  propLogic12 _ _ fact1625 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))))
private theorem fact1627 : TopologyByExample.TDSpace (ℕ → CofiniteTopology ℕ) :=
  propLogic129 _ _ Shared03.fact44 («conditional_rule.countable-power-t-d» (X := (CofiniteTopology ℕ)))
private theorem fact1628 : TopologyByExample.TDSpace (sp34) :=
  propLogic60 _ _ _ fact1626 fact1627 («conditional_rule.sum-t-d» (X := (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) (Y := (ℕ → CofiniteTopology ℕ)))
private theorem fact1629 : T1Space (sp34) :=
  propLogic60 _ _ _ fact1625 Shared01.fact1 («conditional_rule.sum-t1» (X := (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) (Y := (ℕ → CofiniteTopology ℕ)))
private theorem fact1630 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ArensSquare) := TopologyByExample.ArensSquare.not_hasIsolatedPoint
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1631 : Nonempty TopologyByExample.ArensSquare := by
  have h3482 : Nonempty TopologyByExample.ArensSquare := ⟨⟨TopologyByExample.ArensPlane.mk 0 0, TopologyByExample.ArensSquare.isArensSet.left_mem⟩⟩
  exact h3482
private theorem fact1632 : ¬(Subsingleton TopologyByExample.ArensSquare) :=
  have _h3483 : Nonempty TopologyByExample.ArensSquare := condition1631
  propLogic0 _ _ fact1630 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.ArensSquare)))
private theorem fact1633 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ArensSquare) :=
  propLogic138 _ _ _ fact1630 fact1632 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X := (TopologyByExample.ArensSquare)) (h2 := h2))
private theorem fact1634 : ¬(DiscreteTopology TopologyByExample.ArensSquare) :=
  propLogic1 _ _ fact1633 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.ArensSquare)))
private theorem fact1635 : ¬(TopologyByExample.KCSpace (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) :=
  propLogic46 _ _ fact1634 («conditional_rule.cofinite-point-kc» (X := (TopologyByExample.ArensSquare)))
private theorem fact1636 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic32 _ _ _ fact1635 («conditional_rule.sum-kc-space» (X := (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) (Y := (ℕ → CofiniteTopology ℕ)))
private theorem fact1637 : ¬(T2Space (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) :=
  propLogic46 _ _ fact1634 («conditional_rule.cofinite-point-t2» (X := (TopologyByExample.ArensSquare)))
private theorem fact1638 : ¬(T2Space (sp34)) :=
  propLogic32 _ _ _ fact1637 («conditional_rule.sum-t2» (X := (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) (Y := (ℕ → CofiniteTopology ℕ)))
private theorem fact1639 : TopologyByExample.DSpace (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) :=
  propLogic12 _ _ fact1625 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))))
private theorem fact1640 : TopologyByExample.DSpace (ℕ → CofiniteTopology ℕ) :=
  propLogic23 _ _ Shared03.fact1149 («conditional_rule.countable-power-d-space» (X := (CofiniteTopology ℕ)))
private theorem fact1641 : TopologyByExample.DSpace (sp34) :=
  propLogic60 _ _ _ fact1639 fact1640 («conditional_rule.sum-d-space» (X := (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) (Y := (ℕ → CofiniteTopology ℕ)))
private theorem fact1642 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic34 _ _ _ Shared01.fact65 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) (Y := (ℕ → CofiniteTopology ℕ)))
private theorem fact1643 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic34 _ _ _ Shared01.fact11 («conditional_rule.sum-sober» (X := (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) (Y := (ℕ → CofiniteTopology ℕ)))
private theorem fact1644 : Countable TopologyByExample.ArensSquare := inferInstance
private theorem fact1645 : T0Space TopologyByExample.ArensSquare :=
  propLogic12 _ _ fact1624 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ArensSquare)))
private theorem fact1646 : ¬(T25Space TopologyByExample.ArensSquare) := TopologyByExample.ArensSquare.not_t25Space
private theorem fact1647 : ¬(TotallySeparatedSpace TopologyByExample.ArensSquare) :=
  propLogic1 _ _ fact1646 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.ArensSquare)))
private theorem fact1648 : ¬(ZeroDimensionalSpace TopologyByExample.ArensSquare) :=
  propLogic48 _ _ _ fact1645 fact1647 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.ArensSquare)))
private theorem fact1649 : ¬(LocallyCompactSpace TopologyByExample.ArensSquare) :=
  propLogic139 _ _ _ _ fact1644 fact1623 fact1648 (fun _ _ _ ↦ «conditional_rule.countable-locally-compact-t2-implies-zero-dimensional» (X := (TopologyByExample.ArensSquare)))
private theorem fact1650 : ¬(LocallyCompactSpace (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) :=
  propLogic20 _ _ fact1649 («conditional_rule.cofinite-point-locally-compact» (X := (TopologyByExample.ArensSquare)))
private theorem fact1651 : ¬(AlexandrovDiscrete (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) :=
  propLogic1 _ _ fact1650 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))))
private theorem fact1652 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic32 _ _ _ fact1651 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) (Y := (ℕ → CofiniteTopology ℕ)))
private theorem fact1653 : Countable (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) :=
  propLogic23 _ _ fact1644 («conditional_rule.cofinite-point-countable» (X := (TopologyByExample.ArensSquare)))
private theorem fact1654 : SecondCountableTopology TopologyByExample.ArensSquare := inferInstance
private theorem fact1655 : FirstCountableTopology TopologyByExample.ArensSquare :=
  propLogic12 _ _ fact1654 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ArensSquare)))
private theorem fact1656 : FirstCountableTopology (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) :=
  propLogic115 _ _ _ _ fact1644 fact1655 («conditional_rule.cofinite-point-first-countable» (X := (TopologyByExample.ArensSquare)))
private theorem fact1657 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) :=
  propLogic47 _ _ _ _ fact1653 fact1656 fact1650 (fun _ _ _ ↦ «conditional_rule.countable-first-countable-scott-implies-locally-compact» (X := (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))))
private theorem fact1658 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic32 _ _ _ fact1657 («conditional_rule.sum-scott» (X := (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) (Y := (ℕ → CofiniteTopology ℕ)))
private theorem fact1659 : TopologyByExample.KCSpace TopologyByExample.ArensSquare :=
  propLogic12 _ _ fact1623 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.ArensSquare)))
private theorem fact1660 : ¬(PrespectralSpace TopologyByExample.ArensSquare) :=
  propLogic51 _ _ _ fact1659 fact1648 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.ArensSquare)))
private theorem fact1661 : ¬(PrespectralSpace (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) :=
  propLogic20 _ _ fact1660 («conditional_rule.cofinite-point-compact-open-basis» (X := (TopologyByExample.ArensSquare)))
private theorem fact1662 : ¬(TopologyByExample.BSpace (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) :=
  propLogic1 _ _ fact1661 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))))
private theorem fact1663 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic32 _ _ _ fact1662 («conditional_rule.sum-b-space» (X := (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) (Y := (ℕ → CofiniteTopology ℕ)))
private theorem fact1664 : ¬(TopologyByExample.CSpace (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) :=
  propLogic1 _ _ fact1650 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))))
private theorem fact1665 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic32 _ _ _ fact1664 («conditional_rule.sum-c-space» (X := (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) (Y := (ℕ → CofiniteTopology ℕ)))
private theorem fact1666 : TopologyByExample.SoberSpace TopologyByExample.ArensSquare :=
  propLogic12 _ _ fact1623 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.ArensSquare)))
private theorem fact1667 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.ArensSquare) :=
  propLogic44 _ _ _ fact1666 fact1649 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.ArensSquare)))
private theorem fact1668 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) :=
  propLogic20 _ _ fact1667 («conditional_rule.cofinite-point-core-compact» (X := (TopologyByExample.ArensSquare)))
private theorem fact1669 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic32 _ _ _ fact1668 («conditional_rule.sum-core-compact» (X := (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) (Y := (ℕ → CofiniteTopology ℕ)))
private theorem fact1670 : CompactSpace (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) :=
  propLogic9 _ («conditional_rule.cofinite-point-compact» (X := (TopologyByExample.ArensSquare)))
private theorem fact1671 : CompactSpace (sp34) :=
  propLogic60 _ _ _ fact1670 Shared01.fact19 («conditional_rule.sum-compact» (X := (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) (Y := (ℕ → CofiniteTopology ℕ)))
private theorem fact1672 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic32 _ _ _ fact1650 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) (Y := (ℕ → CofiniteTopology ℕ)))
private theorem fact1673 : ¬(PrespectralSpace (sp34)) :=
  propLogic32 _ _ _ fact1661 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) (Y := (ℕ → CofiniteTopology ℕ)))
private theorem fact1674 : FrechetUrysohnSpace TopologyByExample.ArensSquare :=
  propLogic2 _ _ fact1655 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ArensSquare)))
private theorem fact1675 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.ArensSquare) :=
  propLogic5 _ _ _ fact1674 fact1634 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.ArensSquare)))
private theorem fact1676 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.ArensSquare) :=
  propLogic40 _ _ _ fact1624 fact1675 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.ArensSquare)))
private theorem fact1677 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) :=
  propLogic43 _ _ _ fact1659 fact1676 («conditional_rule.cofinite-point-coherent-kc-implies-anticompact» (X := (TopologyByExample.ArensSquare)))
private theorem fact1678 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic32 _ _ _ fact1677 («conditional_rule.sum-coherent» (X := (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) (Y := (ℕ → CofiniteTopology ℕ)))
private theorem fact1679 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.ArensSquare) := TopologyByExample.ArensSquare.not_pseudocompactSpace
private theorem fact1680 : ¬(CountablyCompactSpace TopologyByExample.ArensSquare) :=
  propLogic1 _ _ fact1679 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.ArensSquare)))
private theorem fact1681 : ¬(CompactSpace TopologyByExample.ArensSquare) :=
  propLogic1 _ _ fact1680 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ArensSquare)))
private theorem fact1682 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.ArensSquare) :=
  propLogic0 _ _ fact1681 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.ArensSquare)))
private theorem fact1683 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) :=
  propLogic20 _ _ fact1682 («conditional_rule.cofinite-point-noetherian» (X := (TopologyByExample.ArensSquare)))
private theorem fact1684 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic32 _ _ _ fact1683 («conditional_rule.sum-noetherian» (X := (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) (Y := (ℕ → CofiniteTopology ℕ)))
private theorem fact1685 : T0Space (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) :=
  propLogic23 _ _ fact1645 («conditional_rule.cofinite-point-t0» (X := (TopologyByExample.ArensSquare)))
private theorem fact1686 : ¬(TotallySeparatedSpace (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) :=
  propLogic0 _ _ fact1637 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))))
private theorem fact1687 : ¬(ZeroDimensionalSpace (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) :=
  propLogic48 _ _ _ fact1685 fact1686 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))))
private theorem fact1688 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic32 _ _ _ fact1687 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) (Y := (ℕ → CofiniteTopology ℕ)))
private theorem fact1689 : ¬(Finite TopologyByExample.ArensSquare) :=
  propLogic0 _ _ fact1681 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.ArensSquare)))
private theorem fact1690 : ¬(Finite (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) :=
  propLogic20 _ _ fact1689 («conditional_rule.cofinite-point-finite» (X := (TopologyByExample.ArensSquare)))
private theorem fact1691 : ¬(Finite (sp34)) :=
  propLogic32 _ _ _ fact1690 («conditional_rule.sum-finite» (X := (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) (Y := (ℕ → CofiniteTopology ℕ)))
private theorem fact1692 : ¬(Countable (sp34)) :=
  propLogic34 _ _ _ Shared01.fact40 («conditional_rule.sum-countable» (X := (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) (Y := (ℕ → CofiniteTopology ℕ)))
private theorem fact1693 : FirstCountableTopology (sp34) :=
  propLogic60 _ _ _ fact1656 Shared01.fact47 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) (Y := (ℕ → CofiniteTopology ℕ)))
private theorem fact1694 : SecondCountableTopology (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) :=
  propLogic14 _ _ _ fact1653 fact1656 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))))
private theorem fact1695 : SecondCountableTopology (ℕ → CofiniteTopology ℕ) :=
  propLogic23 _ _ Shared03.fact57 («conditional_rule.countable-power-second-countable» (X := (CofiniteTopology ℕ)))
private theorem fact1696 : SecondCountableTopology (sp34) :=
  propLogic60 _ _ _ fact1694 fact1695 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) (Y := (ℕ → CofiniteTopology ℕ)))
private theorem fact1697 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.ArensSquare)) :=
  propLogic58 _ _ _ _ fact1644 fact1624 fact1630 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (TopologyByExample.ArensSquare)) (h3 := h3))
private theorem fact1698 : ¬(BaireSpace TopologyByExample.ArensSquare) :=
  have _h3606 : Nonempty TopologyByExample.ArensSquare := condition1631
  propLogic1 _ _ fact1697 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.ArensSquare)))
private theorem fact1699 : ¬(BaireSpace (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) :=
  propLogic20 _ _ fact1698 («conditional_rule.cofinite-point-baire» (X := (TopologyByExample.ArensSquare)))
private theorem fact1700 : ¬(BaireSpace (sp34)) :=
  propLogic32 _ _ _ fact1699 («conditional_rule.sum-baire» (X := (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) (Y := (ℕ → CofiniteTopology ℕ)))
private theorem fact1701 : T0Space (sp34) :=
  propLogic60 _ _ _ fact1685 Shared01.fact60 («conditional_rule.sum-t0» (X := (TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare))) (Y := (ℕ → CofiniteTopology ℕ)))
private theorem fact1702 : TopologyByExample.TDSpace (sp11) :=
  propLogic60 _ _ _ fact1628 Shared02.fact1381 («conditional_rule.sum-t-d» (X := (sp34)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact1703 : T1Space (sp11) :=
  propLogic60 _ _ _ fact1629 Shared02.fact1372 («conditional_rule.sum-t1» (X := (sp34)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact1704 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic32 _ _ _ fact1636 («conditional_rule.sum-kc-space» (X := (sp34)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact1705 : ¬(T2Space (sp11)) :=
  propLogic32 _ _ _ fact1638 («conditional_rule.sum-t2» (X := (sp34)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact1706 : TopologyByExample.DSpace (sp11) :=
  propLogic60 _ _ _ fact1641 Shared02.fact1373 («conditional_rule.sum-d-space» (X := (sp34)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact1707 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic32 _ _ _ fact1642 («conditional_rule.sum-well-filtered» (X := (sp34)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact1708 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic32 _ _ _ fact1643 («conditional_rule.sum-sober» (X := (sp34)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact1709 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic34 _ _ _ Shared00.fact582 («conditional_rule.sum-alexandrov» (X := (sp34)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact1710 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic34 _ _ _ Shared00.fact605 («conditional_rule.sum-scott» (X := (sp34)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact1711 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic34 _ _ _ Shared00.fact585 («conditional_rule.sum-b-space» (X := (sp34)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact1712 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic34 _ _ _ Shared00.fact584 («conditional_rule.sum-c-space» (X := (sp34)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact1713 : ¬(TopologyByExample.CoreCompactSpace (sp11)) :=
  propLogic32 _ _ _ fact1669 («conditional_rule.sum-core-compact» (X := (sp34)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact1714 : CompactSpace (sp11) :=
  propLogic60 _ _ _ fact1671 Shared02.fact1359 («conditional_rule.sum-compact» (X := (sp34)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact1715 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic32 _ _ _ fact1672 («conditional_rule.sum-locally-compact» (X := (sp34)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact1716 : ¬(PrespectralSpace (sp11)) :=
  propLogic34 _ _ _ Shared00.fact594 («conditional_rule.sum-compact-open-basis» (X := (sp34)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact1717 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic32 _ _ _ fact1678 («conditional_rule.sum-coherent» (X := (sp34)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact1718 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic34 _ _ _ Shared00.fact604 («conditional_rule.sum-noetherian» (X := (sp34)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact1719 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic34 _ _ _ Shared00.fact593 («conditional_rule.sum-zero-dimensional» (X := (sp34)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact1720 : ¬(Finite (sp11)) :=
  propLogic34 _ _ _ Shared00.fact601 («conditional_rule.sum-finite» (X := (sp34)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact1721 : ¬(Countable (sp11)) :=
  propLogic34 _ _ _ Shared02.fact1370 («conditional_rule.sum-countable» (X := (sp34)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact1722 : FirstCountableTopology (sp11) :=
  propLogic60 _ _ _ fact1693 Shared02.fact1376 («conditional_rule.sum-first-countable» (X := (sp34)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact1723 : ¬(SecondCountableTopology (sp11)) :=
  propLogic34 _ _ _ Shared02.fact1379 («conditional_rule.sum-second-countable» (X := (sp34)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact1724 : ¬(BaireSpace (sp11)) :=
  propLogic32 _ _ _ fact1700 («conditional_rule.sum-baire» (X := (sp34)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact1725 : T0Space (sp11) :=
  propLogic60 _ _ _ fact1701 Shared02.fact1384 («conditional_rule.sum-t0» (X := (sp34)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact1726 : TopologyByExample.TDSpace (sp51) :=
  propLogic60 _ _ _ Shared03.fact86 fact36 («conditional_rule.sum-t-d» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ → Bool)))
private theorem fact1727 : T1Space (sp51) :=
  propLogic60 _ _ _ Shared03.fact45 fact38 («conditional_rule.sum-t1» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ → Bool)))
private theorem fact1728 : ¬(TopologyByExample.KCSpace (sp51)) :=
  propLogic32 _ _ _ Shared03.fact83 («conditional_rule.sum-kc-space» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ → Bool)))
private theorem fact1729 : ¬(T2Space (sp51)) :=
  propLogic32 _ _ _ Shared03.fact91 («conditional_rule.sum-t2» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ → Bool)))
private theorem fact1730 : TopologyByExample.DSpace (sp51) :=
  propLogic60 _ _ _ Shared03.fact50 fact42 («conditional_rule.sum-d-space» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ → Bool)))
private theorem fact1731 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  propLogic32 _ _ _ Shared03.fact92 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ → Bool)))
private theorem fact1732 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic32 _ _ _ Shared03.fact53 («conditional_rule.sum-sober» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ → Bool)))
private theorem fact1733 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic32 _ _ _ Shared03.fact49 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ → Bool)))
private theorem fact1734 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic32 _ _ _ Shared03.fact87 («conditional_rule.sum-scott» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ → Bool)))
private theorem fact1735 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic32 _ _ _ Shared03.fact55 («conditional_rule.sum-b-space» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ → Bool)))
private theorem fact1736 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic32 _ _ _ Shared03.fact54 («conditional_rule.sum-c-space» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ → Bool)))
private theorem fact1737 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic60 _ _ _ Shared03.fact75 fact50 («conditional_rule.sum-core-compact» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ → Bool)))
private theorem fact1738 : CompactSpace (sp51) :=
  propLogic60 _ _ _ Shared03.fact63 fact52 («conditional_rule.sum-compact» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ → Bool)))
private theorem fact1739 : LocallyCompactSpace (sp51) :=
  propLogic60 _ _ _ Shared03.fact84 fact54 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ → Bool)))
private theorem fact1740 : PrespectralSpace (sp51) :=
  propLogic60 _ _ _ Shared03.fact66 fact56 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ → Bool)))
private theorem fact1741 : ¬(TopologyByExample.CoherentSpace (sp51)) :=
  propLogic32 _ _ _ Shared03.fact61 («conditional_rule.sum-coherent» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ → Bool)))
private theorem fact1742 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic32 _ _ _ Shared03.fact85 («conditional_rule.sum-noetherian» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ → Bool)))
private theorem fact1743 : ¬(ZeroDimensionalSpace (sp51)) :=
  propLogic32 _ _ _ Shared03.fact93 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ → Bool)))
private theorem fact1744 : ¬(Finite (sp51)) :=
  propLogic32 _ _ _ Shared03.fact80 («conditional_rule.sum-finite» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ → Bool)))
private theorem fact1745 : ¬(Countable (sp51)) :=
  propLogic34 _ _ _ fact68 («conditional_rule.sum-countable» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ → Bool)))
private theorem fact1746 : FirstCountableTopology (sp51) :=
  propLogic60 _ _ _ Shared03.fact81 fact548 («conditional_rule.sum-first-countable» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ → Bool)))
private theorem fact1747 : SecondCountableTopology (sp51) :=
  propLogic60 _ _ _ Shared03.fact88 fact552 («conditional_rule.sum-second-countable» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ → Bool)))
private theorem fact1748 : BaireSpace (sp51) :=
  propLogic60 _ _ _ Shared03.fact56 fact790 («conditional_rule.sum-baire» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ → Bool)))
private theorem fact1749 : T0Space (sp51) :=
  propLogic60 _ _ _ Shared03.fact90 fact73 («conditional_rule.sum-t0» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ → Bool)))
private theorem fact1750 : TopologyByExample.TDSpace (sp42) :=
  propLogic60 _ _ _ fact1726 Shared03.fact636 («conditional_rule.sum-t-d» (X := (sp51)) (Y := (ℕ)))
private theorem fact1751 : T1Space (sp42) :=
  propLogic60 _ _ _ fact1727 Shared03.fact628 («conditional_rule.sum-t1» (X := (sp51)) (Y := (ℕ)))
private theorem fact1752 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic32 _ _ _ fact1728 («conditional_rule.sum-kc-space» (X := (sp51)) (Y := (ℕ)))
private theorem fact1753 : ¬(T2Space (sp42)) :=
  propLogic32 _ _ _ fact1729 («conditional_rule.sum-t2» (X := (sp51)) (Y := (ℕ)))
private theorem fact1754 : TopologyByExample.DSpace (sp42) :=
  propLogic60 _ _ _ fact1730 Shared03.fact629 («conditional_rule.sum-d-space» (X := (sp51)) (Y := (ℕ)))
private theorem fact1755 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic32 _ _ _ fact1731 («conditional_rule.sum-well-filtered» (X := (sp51)) (Y := (ℕ)))
private theorem fact1756 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic32 _ _ _ fact1732 («conditional_rule.sum-sober» (X := (sp51)) (Y := (ℕ)))
private theorem fact1757 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic32 _ _ _ fact1733 («conditional_rule.sum-alexandrov» (X := (sp51)) (Y := (ℕ)))
private theorem fact1758 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic32 _ _ _ fact1734 («conditional_rule.sum-scott» (X := (sp51)) (Y := (ℕ)))
private theorem fact1759 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic32 _ _ _ fact1735 («conditional_rule.sum-b-space» (X := (sp51)) (Y := (ℕ)))
private theorem fact1760 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic32 _ _ _ fact1736 («conditional_rule.sum-c-space» (X := (sp51)) (Y := (ℕ)))
private theorem fact1761 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic60 _ _ _ fact1737 Shared03.fact624 («conditional_rule.sum-core-compact» (X := (sp51)) (Y := (ℕ)))
private theorem fact1762 : ¬(CompactSpace (sp42)) :=
  propLogic34 _ _ _ Shared03.fact620 («conditional_rule.sum-compact» (X := (sp51)) (Y := (ℕ)))
private theorem fact1763 : LocallyCompactSpace (sp42) :=
  propLogic60 _ _ _ fact1739 Shared03.fact622 («conditional_rule.sum-locally-compact» (X := (sp51)) (Y := (ℕ)))
private theorem fact1764 : PrespectralSpace (sp42) :=
  propLogic60 _ _ _ fact1740 Shared03.fact623 («conditional_rule.sum-compact-open-basis» (X := (sp51)) (Y := (ℕ)))
private theorem fact1765 : ¬(TopologyByExample.CoherentSpace (sp42)) :=
  propLogic32 _ _ _ fact1741 («conditional_rule.sum-coherent» (X := (sp51)) (Y := (ℕ)))
private theorem fact1766 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic34 _ _ _ Shared03.fact632 («conditional_rule.sum-noetherian» (X := (sp51)) (Y := (ℕ)))
private theorem fact1767 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic32 _ _ _ fact1743 («conditional_rule.sum-zero-dimensional» (X := (sp51)) (Y := (ℕ)))
private theorem fact1768 : ¬(Finite (sp42)) :=
  propLogic34 _ _ _ Shared03.fact619 («conditional_rule.sum-finite» (X := (sp51)) (Y := (ℕ)))
private theorem fact1769 : ¬(Countable (sp42)) :=
  propLogic32 _ _ _ fact1745 («conditional_rule.sum-countable» (X := (sp51)) (Y := (ℕ)))
private theorem fact1770 : FirstCountableTopology (sp42) :=
  propLogic60 _ _ _ fact1746 Shared03.fact631 («conditional_rule.sum-first-countable» (X := (sp51)) (Y := (ℕ)))
private theorem fact1771 : SecondCountableTopology (sp42) :=
  propLogic60 _ _ _ fact1747 Shared03.fact630 («conditional_rule.sum-second-countable» (X := (sp51)) (Y := (ℕ)))
private theorem fact1772 : BaireSpace (sp42) :=
  propLogic60 _ _ _ fact1748 Shared03.fact613 («conditional_rule.sum-baire» (X := (sp51)) (Y := (ℕ)))
private theorem fact1773 : T0Space (sp42) :=
  propLogic60 _ _ _ fact1749 Shared03.fact637 («conditional_rule.sum-t0» (X := (sp51)) (Y := (ℕ)))
private theorem fact1774 : TopologyByExample.TDSpace (sp54) :=
  propLogic60 _ _ _ Shared03.fact86 fact1236 («conditional_rule.sum-t-d» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ → ℕ)))
private theorem fact1775 : T1Space (sp54) :=
  propLogic60 _ _ _ Shared03.fact45 fact1619 («conditional_rule.sum-t1» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ → ℕ)))
private theorem fact1776 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic32 _ _ _ Shared03.fact83 («conditional_rule.sum-kc-space» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ → ℕ)))
private theorem fact1777 : ¬(T2Space (sp54)) :=
  propLogic32 _ _ _ Shared03.fact91 («conditional_rule.sum-t2» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ → ℕ)))
private theorem fact1778 : TopologyByExample.DSpace (sp54) :=
  propLogic60 _ _ _ Shared03.fact50 fact1242 («conditional_rule.sum-d-space» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ → ℕ)))
private theorem fact1779 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic32 _ _ _ Shared03.fact92 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ → ℕ)))
private theorem fact1780 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic32 _ _ _ Shared03.fact53 («conditional_rule.sum-sober» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ → ℕ)))
private theorem fact1781 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic32 _ _ _ Shared03.fact49 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ → ℕ)))
private theorem fact1782 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic32 _ _ _ Shared03.fact87 («conditional_rule.sum-scott» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ → ℕ)))
private theorem fact1783 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic32 _ _ _ Shared03.fact55 («conditional_rule.sum-b-space» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ → ℕ)))
private theorem fact1784 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic32 _ _ _ Shared03.fact54 («conditional_rule.sum-c-space» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ → ℕ)))
private theorem fact1785 : ¬(TopologyByExample.CoreCompactSpace (sp54)) :=
  propLogic34 _ _ _ fact1263 («conditional_rule.sum-core-compact» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ → ℕ)))
private theorem fact1786 : ¬(CompactSpace (sp54)) :=
  propLogic34 _ _ _ fact1265 («conditional_rule.sum-compact» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ → ℕ)))
private theorem fact1787 : ¬(LocallyCompactSpace (sp54)) :=
  propLogic34 _ _ _ fact1267 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ → ℕ)))
private theorem fact1788 : ¬(PrespectralSpace (sp54)) :=
  propLogic34 _ _ _ fact1269 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ → ℕ)))
private theorem fact1789 : ¬(TopologyByExample.CoherentSpace (sp54)) :=
  propLogic32 _ _ _ Shared03.fact61 («conditional_rule.sum-coherent» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ → ℕ)))
private theorem fact1790 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic32 _ _ _ Shared03.fact85 («conditional_rule.sum-noetherian» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ → ℕ)))
private theorem fact1791 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic32 _ _ _ Shared03.fact93 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ → ℕ)))
private theorem fact1792 : ¬(Finite (sp54)) :=
  propLogic32 _ _ _ Shared03.fact80 («conditional_rule.sum-finite» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ → ℕ)))
private theorem fact1793 : ¬(Countable (sp54)) :=
  propLogic34 _ _ _ fact1280 («conditional_rule.sum-countable» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ → ℕ)))
private theorem fact1794 : FirstCountableTopology (sp54) :=
  propLogic60 _ _ _ Shared03.fact81 fact1282 («conditional_rule.sum-first-countable» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ → ℕ)))
private theorem fact1795 : SecondCountableTopology (sp54) :=
  propLogic60 _ _ _ Shared03.fact88 fact1284 («conditional_rule.sum-second-countable» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ → ℕ)))
private theorem fact1796 : BaireSpace (sp54) :=
  propLogic60 _ _ _ Shared03.fact56 fact1287 («conditional_rule.sum-baire» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ → ℕ)))
private theorem fact1797 : T0Space (sp54) :=
  propLogic60 _ _ _ Shared03.fact90 fact1289 («conditional_rule.sum-t0» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ → ℕ)))
private theorem fact1798 : TopologyByExample.TDSpace (sp10) :=
  propLogic60 _ _ _ Shared01.fact1361 fact36 («conditional_rule.sum-t-d» (X := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) (Y := (ℕ → Bool)))
private theorem fact1799 : T1Space (sp10) :=
  propLogic60 _ _ _ Shared01.fact1364 fact38 («conditional_rule.sum-t1» (X := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) (Y := (ℕ → Bool)))
private theorem fact1800 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic32 _ _ _ Shared01.fact1354 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) (Y := (ℕ → Bool)))
private theorem fact1801 : ¬(T2Space (sp10)) :=
  propLogic32 _ _ _ Shared01.fact1366 («conditional_rule.sum-t2» (X := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) (Y := (ℕ → Bool)))
private theorem fact1802 : TopologyByExample.DSpace (sp10) :=
  propLogic60 _ _ _ Shared01.fact1350 fact42 («conditional_rule.sum-d-space» (X := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) (Y := (ℕ → Bool)))
private theorem fact1803 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic32 _ _ _ Shared01.fact1368 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) (Y := (ℕ → Bool)))
private theorem fact1804 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic32 _ _ _ Shared01.fact1359 («conditional_rule.sum-sober» (X := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) (Y := (ℕ → Bool)))
private theorem fact1805 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic34 _ _ _ fact567 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) (Y := (ℕ → Bool)))
private theorem fact1806 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic34 _ _ _ fact509 («conditional_rule.sum-scott» (X := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) (Y := (ℕ → Bool)))
private theorem fact1807 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic34 _ _ _ fact515 («conditional_rule.sum-b-space» (X := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) (Y := (ℕ → Bool)))
private theorem fact1808 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic34 _ _ _ fact519 («conditional_rule.sum-c-space» (X := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) (Y := (ℕ → Bool)))
private theorem fact1809 : ¬(TopologyByExample.CoreCompactSpace (sp10)) :=
  propLogic32 _ _ _ Shared01.fact1345 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) (Y := (ℕ → Bool)))
private theorem fact1810 : CompactSpace (sp10) :=
  propLogic60 _ _ _ Shared01.fact1343 fact52 («conditional_rule.sum-compact» (X := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) (Y := (ℕ → Bool)))
private theorem fact1811 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic32 _ _ _ Shared01.fact1355 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) (Y := (ℕ → Bool)))
private theorem fact1812 : ¬(PrespectralSpace (sp10)) :=
  propLogic32 _ _ _ Shared01.fact1344 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) (Y := (ℕ → Bool)))
private theorem fact1813 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic32 _ _ _ Shared01.fact1341 («conditional_rule.sum-coherent» (X := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) (Y := (ℕ → Bool)))
private theorem fact1814 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic34 _ _ _ fact64 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) (Y := (ℕ → Bool)))
private theorem fact1815 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic32 _ _ _ Shared01.fact1371 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) (Y := (ℕ → Bool)))
private theorem fact1816 : ¬(Finite (sp10)) :=
  propLogic34 _ _ _ fact632 («conditional_rule.sum-finite» (X := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) (Y := (ℕ → Bool)))
private theorem fact1817 : ¬(Countable (sp10)) :=
  propLogic34 _ _ _ fact68 («conditional_rule.sum-countable» (X := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) (Y := (ℕ → Bool)))
private theorem fact1818 : FirstCountableTopology (sp10) :=
  propLogic60 _ _ _ Shared01.fact1352 fact548 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) (Y := (ℕ → Bool)))
private theorem fact1819 : SecondCountableTopology (sp10) :=
  propLogic60 _ _ _ Shared01.fact1357 fact552 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) (Y := (ℕ → Bool)))
private theorem fact1820 : BaireSpace (sp10) :=
  propLogic60 _ _ _ Shared01.fact1339 fact790 («conditional_rule.sum-baire» (X := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) (Y := (ℕ → Bool)))
private theorem fact1821 : T0Space (sp10) :=
  propLogic60 _ _ _ Shared01.fact1363 fact73 («conditional_rule.sum-t0» (X := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) (Y := (ℕ → Bool)))
private theorem fact1822 : ¬(T1Space TopologyByExample.BranchingChains.Point) :=
  propLogic0 _ _ Shared00.fact19 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.BranchingChains.Point)))
private theorem fact1823 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.BranchingChains.Point) :=
  propLogic0 _ _ fact1822 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.BranchingChains.Point)))
private theorem fact1824 : ¬(TopologyByExample.KCSpace TopologyByExample.BranchingChains.Point) :=
  propLogic1 _ _ fact1823 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.BranchingChains.Point)))
private theorem fact1825 : ¬(T2Space TopologyByExample.BranchingChains.Point) :=
  propLogic0 _ _ fact1822 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.BranchingChains.Point)))
private theorem fact1826 : LindelofSpace TopologyByExample.BranchingChains.Point :=
  propLogic2 _ _ Shared00.fact9 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.BranchingChains.Point)))
private theorem fact1827 : ¬(ParacompactSpace TopologyByExample.BranchingChains.Point) := TopologyByExample.BranchingChains.not_paracompactSpace
private theorem fact1828 : ¬(RegularSpace TopologyByExample.BranchingChains.Point) :=
  propLogic48 _ _ _ fact1826 fact1827 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-paracompact» (X := (TopologyByExample.BranchingChains.Point)))
private theorem fact1829 : ¬(CompletelyRegularSpace TopologyByExample.BranchingChains.Point) :=
  propLogic1 _ _ fact1828 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.BranchingChains.Point)))
private theorem fact1830 : ¬(ZeroDimensionalSpace TopologyByExample.BranchingChains.Point) :=
  propLogic0 _ _ fact1829 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.BranchingChains.Point)))
private theorem fact1831 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic32 _ _ _ Shared00.fact19 («conditional_rule.sum-t-d» (X := (TopologyByExample.BranchingChains.Point)) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1832 : ¬(T1Space (sp36)) :=
  propLogic32 _ _ _ fact1822 («conditional_rule.sum-t1» (X := (TopologyByExample.BranchingChains.Point)) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1833 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic32 _ _ _ fact1824 («conditional_rule.sum-kc-space» (X := (TopologyByExample.BranchingChains.Point)) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1834 : ¬(T2Space (sp36)) :=
  propLogic32 _ _ _ fact1825 («conditional_rule.sum-t2» (X := (TopologyByExample.BranchingChains.Point)) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1835 : TopologyByExample.DSpace (sp36) :=
  propLogic60 _ _ _ Shared00.fact13 Shared02.fact491 («conditional_rule.sum-d-space» (X := (TopologyByExample.BranchingChains.Point)) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1836 : TopologyByExample.WellFilteredSpace (sp36) :=
  propLogic60 _ _ _ Shared00.fact12 Shared02.fact477 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.BranchingChains.Point)) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1837 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic34 _ _ _ Shared02.fact478 («conditional_rule.sum-sober» (X := (TopologyByExample.BranchingChains.Point)) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1838 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic32 _ _ _ Shared00.fact2 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.BranchingChains.Point)) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1839 : TopologyByExample.ScottTopologySpace (sp36) :=
  propLogic60 _ _ _ Shared00.fact15 Shared02.fact500 («conditional_rule.sum-scott» (X := (TopologyByExample.BranchingChains.Point)) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1840 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic32 _ _ _ Shared00.fact4 («conditional_rule.sum-b-space» (X := (TopologyByExample.BranchingChains.Point)) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1841 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic32 _ _ _ Shared00.fact3 («conditional_rule.sum-c-space» (X := (TopologyByExample.BranchingChains.Point)) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1842 : ¬(TopologyByExample.CoreCompactSpace (sp36)) :=
  propLogic32 _ _ _ Shared00.fact0 («conditional_rule.sum-core-compact» (X := (TopologyByExample.BranchingChains.Point)) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1843 : ¬(CompactSpace (sp36)) :=
  propLogic32 _ _ _ Shared00.fact7 («conditional_rule.sum-compact» (X := (TopologyByExample.BranchingChains.Point)) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1844 : ¬(LocallyCompactSpace (sp36)) :=
  propLogic32 _ _ _ Shared00.fact1 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.BranchingChains.Point)) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1845 : ¬(PrespectralSpace (sp36)) :=
  propLogic32 _ _ _ Shared00.fact8 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.BranchingChains.Point)) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1846 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic60 _ _ _ Shared00.fact6 Shared02.fact485 («conditional_rule.sum-coherent» (X := (TopologyByExample.BranchingChains.Point)) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1847 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic32 _ _ _ Shared00.fact17 («conditional_rule.sum-noetherian» (X := (TopologyByExample.BranchingChains.Point)) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1848 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic32 _ _ _ fact1830 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.BranchingChains.Point)) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1849 : ¬(Finite (sp36)) :=
  propLogic32 _ _ _ Shared00.fact14 («conditional_rule.sum-finite» (X := (TopologyByExample.BranchingChains.Point)) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1850 : Countable (sp36) :=
  propLogic60 _ _ _ Shared00.fact9 Shared02.fact489 («conditional_rule.sum-countable» (X := (TopologyByExample.BranchingChains.Point)) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1851 : ¬(FirstCountableTopology (sp36)) :=
  propLogic32 _ _ _ Shared00.fact16 («conditional_rule.sum-first-countable» (X := (TopologyByExample.BranchingChains.Point)) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1852 : ¬(SecondCountableTopology (sp36)) :=
  propLogic32 _ _ _ Shared00.fact18 («conditional_rule.sum-second-countable» (X := (TopologyByExample.BranchingChains.Point)) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1853 : ¬(BaireSpace (sp36)) :=
  propLogic32 _ _ _ Shared00.fact5 («conditional_rule.sum-baire» (X := (TopologyByExample.BranchingChains.Point)) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1854 : T0Space (sp36) :=
  propLogic60 _ _ _ Shared00.fact11 Shared02.fact476 («conditional_rule.sum-t0» (X := (TopologyByExample.BranchingChains.Point)) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1855 : ¬(TopologyByExample.TDSpace (sp48)) :=
  propLogic32 _ _ _ Shared00.fact19 («conditional_rule.sum-t-d» (X := (TopologyByExample.BranchingChains.Point)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1856 : ¬(T1Space (sp48)) :=
  propLogic32 _ _ _ fact1822 («conditional_rule.sum-t1» (X := (TopologyByExample.BranchingChains.Point)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1857 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic32 _ _ _ fact1824 («conditional_rule.sum-kc-space» (X := (TopologyByExample.BranchingChains.Point)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1858 : ¬(T2Space (sp48)) :=
  propLogic32 _ _ _ fact1825 («conditional_rule.sum-t2» (X := (TopologyByExample.BranchingChains.Point)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1859 : TopologyByExample.DSpace (sp48) :=
  propLogic60 _ _ _ Shared00.fact13 Shared03.fact977 («conditional_rule.sum-d-space» (X := (TopologyByExample.BranchingChains.Point)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1860 : TopologyByExample.WellFilteredSpace (sp48) :=
  propLogic60 _ _ _ Shared00.fact12 Shared03.fact1343 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.BranchingChains.Point)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1861 : TopologyByExample.SoberSpace (sp48) :=
  propLogic60 _ _ _ Shared00.fact10 Shared03.fact1336 («conditional_rule.sum-sober» (X := (TopologyByExample.BranchingChains.Point)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1862 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic32 _ _ _ Shared00.fact2 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.BranchingChains.Point)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1863 : TopologyByExample.ScottTopologySpace (sp48) :=
  propLogic60 _ _ _ Shared00.fact15 Shared03.fact978 («conditional_rule.sum-scott» (X := (TopologyByExample.BranchingChains.Point)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1864 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic32 _ _ _ Shared00.fact4 («conditional_rule.sum-b-space» (X := (TopologyByExample.BranchingChains.Point)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1865 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic32 _ _ _ Shared00.fact3 («conditional_rule.sum-c-space» (X := (TopologyByExample.BranchingChains.Point)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1866 : ¬(TopologyByExample.CoreCompactSpace (sp48)) :=
  propLogic32 _ _ _ Shared00.fact0 («conditional_rule.sum-core-compact» (X := (TopologyByExample.BranchingChains.Point)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1867 : ¬(CompactSpace (sp48)) :=
  propLogic32 _ _ _ Shared00.fact7 («conditional_rule.sum-compact» (X := (TopologyByExample.BranchingChains.Point)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1868 : ¬(LocallyCompactSpace (sp48)) :=
  propLogic32 _ _ _ Shared00.fact1 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.BranchingChains.Point)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1869 : ¬(PrespectralSpace (sp48)) :=
  propLogic32 _ _ _ Shared00.fact8 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.BranchingChains.Point)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1870 : ¬(TopologyByExample.CoherentSpace (sp48)) :=
  propLogic34 _ _ _ Shared03.fact957 («conditional_rule.sum-coherent» (X := (TopologyByExample.BranchingChains.Point)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1871 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic32 _ _ _ Shared00.fact17 («conditional_rule.sum-noetherian» (X := (TopologyByExample.BranchingChains.Point)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1872 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic32 _ _ _ fact1830 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.BranchingChains.Point)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1873 : ¬(Finite (sp48)) :=
  propLogic32 _ _ _ Shared00.fact14 («conditional_rule.sum-finite» (X := (TopologyByExample.BranchingChains.Point)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1874 : Countable (sp48) :=
  propLogic60 _ _ _ Shared00.fact9 Shared03.fact983 («conditional_rule.sum-countable» (X := (TopologyByExample.BranchingChains.Point)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1875 : ¬(FirstCountableTopology (sp48)) :=
  propLogic32 _ _ _ Shared00.fact16 («conditional_rule.sum-first-countable» (X := (TopologyByExample.BranchingChains.Point)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1876 : ¬(SecondCountableTopology (sp48)) :=
  propLogic32 _ _ _ Shared00.fact18 («conditional_rule.sum-second-countable» (X := (TopologyByExample.BranchingChains.Point)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1877 : ¬(BaireSpace (sp48)) :=
  propLogic32 _ _ _ Shared00.fact5 («conditional_rule.sum-baire» (X := (TopologyByExample.BranchingChains.Point)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1878 : T0Space (sp48) :=
  propLogic60 _ _ _ Shared00.fact11 Shared03.fact995 («conditional_rule.sum-t0» (X := (TopologyByExample.BranchingChains.Point)) (Y := (TopologyByExample.PosetTwoZeros)))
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
theorem witness55 : (TopologyByExample.TDSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨Shared03.fact1040, Shared03.fact1043, Shared03.fact1036, Shared03.fact1044, Shared03.fact1034, Shared03.fact1045, Shared03.fact1038, fact10, fact12, fact14, fact16, Shared03.fact1031, fact35, Shared03.fact1037, Shared03.fact1028, Shared03.fact1026, fact23, Shared03.fact1048, fact26, fact28, Shared03.fact1035, fact31, Shared03.fact1024⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises55 : Core.studyRow ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (30739 : Nat).testBit i.val) :=
  Core.mk_realises 30739 (dec_true Shared03.fact1040) (dec_true Shared03.fact1043) (dec_false Shared03.fact1036) (dec_false Shared03.fact1044) (dec_true Shared03.fact1034) (dec_false Shared03.fact1045) (dec_false Shared03.fact1038) (dec_false fact10) (dec_false fact12) (dec_false fact14) (dec_false fact16) (dec_true Shared03.fact1031) (dec_true fact35) (dec_true Shared03.fact1037) (dec_true Shared03.fact1028) (dec_false Shared03.fact1026) (dec_false fact23) (dec_false Shared03.fact1048) (dec_false fact26) (dec_false fact28) (dec_false Shared03.fact1035) (dec_false fact31) (dec_false Shared03.fact1024)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow55 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (30739 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, Shared03.fact1042, realises55⟩
-- 11001000000111110000000: sum(cantor-set, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness118 : (TopologyByExample.TDSpace ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (T1Space ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.KCSpace ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (PrespectralSpace ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (TopologyByExample.CoherentSpace ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact37, fact39, fact40, fact41, fact43, fact44, fact45, fact46, fact47, fact48, fact49, fact51, fact53, fact55, fact57, fact61, fact65, fact66, fact67, fact69, fact70, fact71, fact72⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises118 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (63507 : Nat).testBit i.val) :=
  Core.mk_realises 63507 (dec_true fact37) (dec_true fact39) (dec_false fact40) (dec_false fact41) (dec_true fact43) (dec_false fact44) (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_true fact51) (dec_true fact53) (dec_true fact55) (dec_true fact57) (dec_true fact61) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact69) (dec_false fact70) (dec_false fact71) (dec_false fact72)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow118 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (63507 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact74, realises118⟩
-- 10000000000000000001000: sum(arens-space, product(two-limit-sequence, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness132 : (TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) := ⟨fact75, fact76, fact77, fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact87, fact88, fact89, fact90, fact91, fact92, fact93, fact94, fact95, fact96, fact97⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises132 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (524289 : Nat).testBit i.val) :=
  Core.mk_realises 524289 (dec_true fact75) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_true fact94) (dec_false fact95) (dec_false fact96) (dec_false fact97)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow132 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524289 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))), inferInstance, fact98, realises132⟩
-- 00001110000000000001000: sum(product(arens-space, rationals), product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness139 : (¬(TopologyByExample.TDSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(FirstCountableTopology (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact99, fact100, fact101, fact102, fact104, fact106, fact108, fact112, fact114, fact116, fact118, fact120, fact122, fact124, fact126, fact127, fact129, fact130, fact132, fact134, fact136, fact138, fact140⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises139 : Core.studyRow (((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (524400 : Nat).testBit i.val) :=
  Core.mk_realises 524400 (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_true fact104) (dec_true fact106) (dec_true fact108) (dec_false fact112) (dec_false fact114) (dec_false fact116) (dec_false fact118) (dec_false fact120) (dec_false fact122) (dec_false fact124) (dec_false fact126) (dec_false fact127) (dec_false fact129) (dec_false fact130) (dec_false fact132) (dec_true fact134) (dec_false fact136) (dec_false fact138) (dec_false fact140)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow139 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524400 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.ArensSpace) × (ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact142, realises139⟩
-- 10001110000000000001000: sum(rationals, product(arens-space, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness140 : (TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact144, fact147, fact149, fact151, fact153, fact155, fact157, fact159, fact161, fact163, fact165, fact167, fact169, fact171, fact173, fact175, fact177, fact179, fact181, fact183, fact185, fact187, fact188⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises140 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (524401 : Nat).testBit i.val) :=
  Core.mk_realises 524401 (dec_true fact144) (dec_false fact147) (dec_false fact149) (dec_false fact151) (dec_true fact153) (dec_true fact155) (dec_true fact157) (dec_false fact159) (dec_false fact161) (dec_false fact163) (dec_false fact165) (dec_false fact167) (dec_false fact169) (dec_false fact171) (dec_false fact173) (dec_false fact175) (dec_false fact177) (dec_false fact179) (dec_false fact181) (dec_true fact183) (dec_false fact185) (dec_false fact187) (dec_false fact188)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow140 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524401 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact190, realises140⟩
-- 11001110000000000001000: sum(arens-space, product(two-limit-sequence, rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness141 : (TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (T1Space ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(T2Space ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (Countable ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(BaireSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) := ⟨fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact213⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises141 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))) = (fun i ↦ (524403 : Nat).testBit i.val) :=
  Core.mk_realises 524403 (dec_true fact191) (dec_true fact192) (dec_false fact193) (dec_false fact194) (dec_true fact195) (dec_true fact196) (dec_true fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_true fact210) (dec_false fact211) (dec_false fact212) (dec_false fact213)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow141 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524403 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))), inferInstance, fact214, realises141⟩
-- 10001000000101100001000: sum(khalimsky-line, product(poset-two-zeros, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness159 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact215, fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises159 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (550929 : Nat).testBit i.val) :=
  Core.mk_realises 550929 (dec_true fact215) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_true fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_false fact225) (dec_true fact226) (dec_false fact227) (dec_true fact228) (dec_true fact229) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_true fact234) (dec_false fact235) (dec_false fact236) (dec_false fact237)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow159 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (550929 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact238, realises159⟩
-- 00000000000111100001000: sum(product(poset-two-zeros, nat-top-scott), product(almost-disjoint-noetherian-nat, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness161 : (¬(TopologyByExample.TDSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨Shared03.fact1812, fact239, fact240, fact241, Shared03.fact1804, Shared03.fact1814, Shared03.fact1811, Shared03.fact1797, Shared03.fact1809, Shared03.fact1798, Shared03.fact1799, Shared03.fact1802, Shared03.fact1801, Shared03.fact1807, fact242, Shared03.fact1800, Shared03.fact1808, fact243, Shared03.fact1805, Shared03.fact1803, Shared03.fact1806, Shared03.fact1810, fact244⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises161 : Core.studyRow (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (555008 : Nat).testBit i.val) :=
  Core.mk_realises 555008 (dec_false Shared03.fact1812) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false Shared03.fact1804) (dec_false Shared03.fact1814) (dec_false Shared03.fact1811) (dec_false Shared03.fact1797) (dec_false Shared03.fact1809) (dec_false Shared03.fact1798) (dec_false Shared03.fact1799) (dec_true Shared03.fact1802) (dec_true Shared03.fact1801) (dec_true Shared03.fact1807) (dec_true fact242) (dec_false Shared03.fact1800) (dec_false Shared03.fact1808) (dec_false fact243) (dec_false Shared03.fact1805) (dec_true Shared03.fact1803) (dec_false Shared03.fact1806) (dec_false Shared03.fact1810) (dec_false fact244)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow161 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (555008 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))), inferInstance, Shared03.fact1813, realises161⟩
-- 10000000000111100001000: sum(poset-two-zeros, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness162 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨Shared02.fact1739, Shared02.fact1745, fact245, fact246, Shared02.fact1728, Shared02.fact1746, Shared02.fact1736, Shared02.fact1721, Shared02.fact1734, Shared02.fact1722, Shared02.fact1723, Shared02.fact1726, Shared02.fact1725, Shared02.fact1732, fact247, Shared02.fact1724, Shared02.fact1733, fact248, Shared02.fact1730, Shared02.fact1727, Shared02.fact1731, Shared02.fact1735, fact249⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises162 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (555009 : Nat).testBit i.val) :=
  Core.mk_realises 555009 (dec_true Shared02.fact1739) (dec_false Shared02.fact1745) (dec_false fact245) (dec_false fact246) (dec_false Shared02.fact1728) (dec_false Shared02.fact1746) (dec_false Shared02.fact1736) (dec_false Shared02.fact1721) (dec_false Shared02.fact1734) (dec_false Shared02.fact1722) (dec_false Shared02.fact1723) (dec_true Shared02.fact1726) (dec_true Shared02.fact1725) (dec_true Shared02.fact1732) (dec_true fact247) (dec_false Shared02.fact1724) (dec_false Shared02.fact1733) (dec_false fact248) (dec_false Shared02.fact1730) (dec_true Shared02.fact1727) (dec_false Shared02.fact1731) (dec_false Shared02.fact1735) (dec_false fact249)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow162 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (555009 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))), inferInstance, Shared02.fact1740, realises162⟩
-- 00001000000111100001000: sum(nat-top-scott, product(poset-two-zeros, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness163 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises163 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (555024 : Nat).testBit i.val) :=
  Core.mk_realises 555024 (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_true fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_true fact261) (dec_true fact263) (dec_true fact264) (dec_true fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_true fact270) (dec_false fact271) (dec_false fact272) (dec_false fact273)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow163 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (555024 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact274, realises163⟩
-- 10001000000111100001000: product(poset-two-zeros, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness164 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨Shared03.fact1305, Shared03.fact1311, Shared03.fact1297, Shared03.fact1312, Shared03.fact1294, Shared03.fact1313, Shared03.fact1303, Shared03.fact1283, Shared03.fact1301, Shared03.fact1284, Shared03.fact1286, Shared03.fact1292, fact262, Shared03.fact1298, Shared03.fact1289, Shared03.fact1287, Shared03.fact1300, Shared03.fact1314, Shared03.fact1295, Shared03.fact1293, Shared03.fact1296, Shared03.fact1302, Shared03.fact1285⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises164 : Core.studyRow ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (555025 : Nat).testBit i.val) :=
  Core.mk_realises 555025 (dec_true Shared03.fact1305) (dec_false Shared03.fact1311) (dec_false Shared03.fact1297) (dec_false Shared03.fact1312) (dec_true Shared03.fact1294) (dec_false Shared03.fact1313) (dec_false Shared03.fact1303) (dec_false Shared03.fact1283) (dec_false Shared03.fact1301) (dec_false Shared03.fact1284) (dec_false Shared03.fact1286) (dec_true Shared03.fact1292) (dec_true fact262) (dec_true Shared03.fact1298) (dec_true Shared03.fact1289) (dec_false Shared03.fact1287) (dec_false Shared03.fact1300) (dec_false Shared03.fact1314) (dec_false Shared03.fact1295) (dec_true Shared03.fact1293) (dec_false Shared03.fact1296) (dec_false Shared03.fact1302) (dec_false Shared03.fact1285)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow164 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (555025 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, Shared03.fact1306, realises164⟩
-- 00001110000000010001000: sum(nat-top-scott, product(arens-space, rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness175 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))))) := ⟨fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises175 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))) = (fun i ↦ (557168 : Nat).testBit i.val) :=
  Core.mk_realises 557168 (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_true fact279) (dec_true fact280) (dec_true fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_true fact293) (dec_false fact294) (dec_false fact295) (dec_false fact296) (dec_true fact297) (dec_false fact298) (dec_false fact299) (dec_false fact300)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow175 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557168 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.ArensSpace) × (ℚ))), inferInstance, fact301, realises175⟩
-- 10001110000000010001000: sum(rationals, open-extension(arens-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness176 : (TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))))) := ⟨fact303, fact305, fact307, fact309, fact311, fact313, fact315, fact317, fact319, fact321, fact323, fact325, fact326, fact328, fact330, fact332, fact334, fact336, fact338, fact340, fact342, fact344, fact345⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises176 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))) = (fun i ↦ (557169 : Nat).testBit i.val) :=
  Core.mk_realises 557169 (dec_true fact303) (dec_false fact305) (dec_false fact307) (dec_false fact309) (dec_true fact311) (dec_true fact313) (dec_true fact315) (dec_false fact317) (dec_false fact319) (dec_false fact321) (dec_false fact323) (dec_false fact325) (dec_false fact326) (dec_false fact328) (dec_false fact330) (dec_true fact332) (dec_false fact334) (dec_false fact336) (dec_false fact338) (dec_true fact340) (dec_false fact342) (dec_false fact344) (dec_false fact345)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow176 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557169 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))), inferInstance, fact347, realises176⟩
-- 00000000000101110001000: sum(nat-top-scott, sum(khalimsky-line, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness195 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) := ⟨Shared03.fact1582, fact348, fact349, fact350, Shared03.fact1568, Shared03.fact1586, Shared03.fact1581, Shared03.fact1553, Shared03.fact1577, Shared03.fact1555, Shared03.fact1557, Shared03.fact1564, Shared03.fact1562, Shared03.fact1573, fact352, Shared03.fact1560, Shared03.fact1575, fact353, Shared03.fact1569, Shared03.fact1566, Shared03.fact1571, Shared03.fact1579, fact355⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises195 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (583680 : Nat).testBit i.val) :=
  Core.mk_realises 583680 (dec_false Shared03.fact1582) (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_false Shared03.fact1568) (dec_false Shared03.fact1586) (dec_false Shared03.fact1581) (dec_false Shared03.fact1553) (dec_false Shared03.fact1577) (dec_false Shared03.fact1555) (dec_false Shared03.fact1557) (dec_true Shared03.fact1564) (dec_false Shared03.fact1562) (dec_true Shared03.fact1573) (dec_true fact352) (dec_true Shared03.fact1560) (dec_false Shared03.fact1575) (dec_false fact353) (dec_false Shared03.fact1569) (dec_true Shared03.fact1566) (dec_false Shared03.fact1571) (dec_false Shared03.fact1579) (dec_false fact355)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow195 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (583680 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))), inferInstance, Shared03.fact1584, realises195⟩
-- 10000000000101110001000: sum(khalimsky-line, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness196 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact356, fact357, fact358, fact359, Shared03.fact1567, Shared03.fact1585, Shared03.fact1580, fact360, Shared03.fact1576, Shared03.fact1554, Shared03.fact1556, Shared03.fact1563, Shared03.fact1561, Shared03.fact1572, fact351, Shared03.fact1559, Shared03.fact1574, fact361, fact362, Shared03.fact1565, Shared03.fact1570, Shared03.fact1578, fact354⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises196 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (583681 : Nat).testBit i.val) :=
  Core.mk_realises 583681 (dec_true fact356) (dec_false fact357) (dec_false fact358) (dec_false fact359) (dec_false Shared03.fact1567) (dec_false Shared03.fact1585) (dec_false Shared03.fact1580) (dec_false fact360) (dec_false Shared03.fact1576) (dec_false Shared03.fact1554) (dec_false Shared03.fact1556) (dec_true Shared03.fact1563) (dec_false Shared03.fact1561) (dec_true Shared03.fact1572) (dec_true fact351) (dec_true Shared03.fact1559) (dec_false Shared03.fact1574) (dec_false fact361) (dec_false fact362) (dec_true Shared03.fact1565) (dec_false Shared03.fact1570) (dec_false Shared03.fact1578) (dec_false fact354)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow196 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (583681 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))), inferInstance, Shared03.fact1583, realises196⟩
-- 00001000000101110001000: sum(khalimsky-line, product(almost-disjoint-noetherian-nat, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness197 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact385⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises197 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (583696 : Nat).testBit i.val) :=
  Core.mk_realises 583696 (dec_false fact363) (dec_false fact364) (dec_false fact365) (dec_false fact366) (dec_true fact367) (dec_false fact368) (dec_false fact369) (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_false fact373) (dec_true fact374) (dec_false fact375) (dec_true fact376) (dec_true fact377) (dec_true fact378) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_true fact382) (dec_false fact383) (dec_false fact384) (dec_false fact385)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow197 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (583696 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact386, realises197⟩
-- 10001000000101110001000: sum(khalimsky-line, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness198 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact409⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises198 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (583697 : Nat).testBit i.val) :=
  Core.mk_realises 583697 (dec_true fact387) (dec_false fact388) (dec_false fact389) (dec_false fact390) (dec_true fact391) (dec_false fact392) (dec_false fact393) (dec_false fact394) (dec_false fact395) (dec_false fact396) (dec_false fact397) (dec_true fact398) (dec_false fact399) (dec_true fact400) (dec_true fact401) (dec_true fact402) (dec_false fact403) (dec_false fact404) (dec_false fact405) (dec_true fact406) (dec_false fact407) (dec_false fact408) (dec_false fact409)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow198 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (583697 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact410, realises198⟩
-- 00001000000111110001000: open-extension(sum(khalimsky-line, product(almost-disjoint-noetherian-nat, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness202 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact411, fact414, fact415, fact416, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises202 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (587792 : Nat).testBit i.val) :=
  Core.mk_realises 587792 (dec_false fact411) (dec_false fact414) (dec_false fact415) (dec_false fact416) (dec_true fact417) (dec_false fact418) (dec_false fact419) (dec_false fact420) (dec_false fact421) (dec_false fact422) (dec_false fact423) (dec_true fact424) (dec_true fact425) (dec_true fact426) (dec_true fact427) (dec_true fact428) (dec_false fact429) (dec_false fact430) (dec_false fact431) (dec_true fact432) (dec_false fact433) (dec_false fact434) (dec_false fact435)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow202 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (587792 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact436, realises202⟩
-- 10001000000111110001000: open-extension(sum(khalimsky-line, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness203 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact437, fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact451, fact452, fact453, fact454, fact455, fact456, fact457, fact458, fact459, fact460⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises203 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (587793 : Nat).testBit i.val) :=
  Core.mk_realises 587793 (dec_true fact437) (dec_false fact439) (dec_false fact440) (dec_false fact441) (dec_true fact442) (dec_false fact443) (dec_false fact444) (dec_false fact445) (dec_false fact446) (dec_false fact447) (dec_false fact448) (dec_true fact449) (dec_true fact450) (dec_true fact451) (dec_true fact452) (dec_true fact453) (dec_false fact454) (dec_false fact455) (dec_false fact456) (dec_true fact457) (dec_false fact458) (dec_false fact459) (dec_false fact460)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow203 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (587793 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact461, realises203⟩
-- 00000000000111111001000: sum(nat-top-scott, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness205 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact462, fact463, fact464, fact465, fact466, fact467, fact468, fact469, fact470, fact471, fact472, fact473, fact474, fact475, fact476, fact477, fact478, fact479, fact480, fact481, fact482, fact483, fact484⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises205 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (653312 : Nat).testBit i.val) :=
  Core.mk_realises 653312 (dec_false fact462) (dec_false fact463) (dec_false fact464) (dec_false fact465) (dec_false fact466) (dec_false fact467) (dec_false fact468) (dec_false fact469) (dec_false fact470) (dec_false fact471) (dec_false fact472) (dec_true fact473) (dec_true fact474) (dec_true fact475) (dec_true fact476) (dec_true fact477) (dec_true fact478) (dec_false fact479) (dec_false fact480) (dec_true fact481) (dec_false fact482) (dec_false fact483) (dec_false fact484)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow205 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (653312 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))), inferInstance, fact485, realises205⟩
-- 10000000000111111001000: product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness206 : (TopologyByExample.TDSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := ⟨Shared03.fact1058, Shared03.fact1060, Shared03.fact1057, Shared03.fact1061, Shared03.fact319, Shared03.fact369, Shared03.fact353, Shared03.fact1049, Shared03.fact344, Shared03.fact273, Shared03.fact278, Shared03.fact307, Shared03.fact1053, Shared03.fact334, Shared03.fact1055, Shared03.fact1052, Shared03.fact1051, Shared03.fact1062, Shared03.fact1056, Shared03.fact315, Shared03.fact326, Shared03.fact349, Shared03.fact1050⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises206 : Core.studyRow ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (653313 : Nat).testBit i.val) :=
  Core.mk_realises 653313 (dec_true Shared03.fact1058) (dec_false Shared03.fact1060) (dec_false Shared03.fact1057) (dec_false Shared03.fact1061) (dec_false Shared03.fact319) (dec_false Shared03.fact369) (dec_false Shared03.fact353) (dec_false Shared03.fact1049) (dec_false Shared03.fact344) (dec_false Shared03.fact273) (dec_false Shared03.fact278) (dec_true Shared03.fact307) (dec_true Shared03.fact1053) (dec_true Shared03.fact334) (dec_true Shared03.fact1055) (dec_true Shared03.fact1052) (dec_true Shared03.fact1051) (dec_false Shared03.fact1062) (dec_false Shared03.fact1056) (dec_true Shared03.fact315) (dec_false Shared03.fact326) (dec_false Shared03.fact349) (dec_false Shared03.fact1050)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow206 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (653313 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)), inferInstance, Shared03.fact363, realises206⟩
-- 00001000000111111001000: product(almost-disjoint-noetherian-nat, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness207 : (¬(TopologyByExample.TDSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) := ⟨Shared02.fact1354, Shared00.fact935, Shared00.fact927, Shared00.fact937, Shared00.fact923, Shared00.fact938, Shared00.fact931, Shared02.fact1313, Shared00.fact929, Shared02.fact1315, Shared02.fact1317, Shared02.fact1329, Shared02.fact1324, Shared02.fact1343, Shared00.fact920, Shared02.fact1321, Shared02.fact1320, Shared00.fact941, Shared00.fact924, Shared02.fact1334, Shared02.fact1341, Shared02.fact1349, Shared00.fact913⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises207 : Core.studyRow ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (653328 : Nat).testBit i.val) :=
  Core.mk_realises 653328 (dec_false Shared02.fact1354) (dec_false Shared00.fact935) (dec_false Shared00.fact927) (dec_false Shared00.fact937) (dec_true Shared00.fact923) (dec_false Shared00.fact938) (dec_false Shared00.fact931) (dec_false Shared02.fact1313) (dec_false Shared00.fact929) (dec_false Shared02.fact1315) (dec_false Shared02.fact1317) (dec_true Shared02.fact1329) (dec_true Shared02.fact1324) (dec_true Shared02.fact1343) (dec_true Shared00.fact920) (dec_true Shared02.fact1321) (dec_true Shared02.fact1320) (dec_false Shared00.fact941) (dec_false Shared00.fact924) (dec_true Shared02.fact1334) (dec_false Shared02.fact1341) (dec_false Shared02.fact1349) (dec_false Shared00.fact913)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow207 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (653328 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)), inferInstance, Shared02.fact1356, realises207⟩
-- 10001000000111111001000: open-extension(almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness208 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨Shared03.fact913, Shared03.fact915, Shared03.fact907, Shared03.fact916, Shared03.fact904, Shared03.fact917, Shared03.fact911, Shared03.fact895, Shared03.fact909, Shared03.fact896, Shared03.fact898, Shared03.fact902, fact486, Shared03.fact908, Shared03.fact901, Shared03.fact900, fact487, Shared03.fact918, Shared03.fact905, Shared03.fact903, Shared03.fact906, Shared03.fact910, Shared03.fact897⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises208 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (653329 : Nat).testBit i.val) :=
  Core.mk_realises 653329 (dec_true Shared03.fact913) (dec_false Shared03.fact915) (dec_false Shared03.fact907) (dec_false Shared03.fact916) (dec_true Shared03.fact904) (dec_false Shared03.fact917) (dec_false Shared03.fact911) (dec_false Shared03.fact895) (dec_false Shared03.fact909) (dec_false Shared03.fact896) (dec_false Shared03.fact898) (dec_true Shared03.fact902) (dec_true fact486) (dec_true Shared03.fact908) (dec_true Shared03.fact901) (dec_true Shared03.fact900) (dec_true fact487) (dec_false Shared03.fact918) (dec_false Shared03.fact905) (dec_true Shared03.fact903) (dec_false Shared03.fact906) (dec_false Shared03.fact910) (dec_false Shared03.fact897)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow208 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (653329 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, Shared03.fact914, realises208⟩
-- 11001000000111111001000: almost-disjoint-noetherian-nat
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness209 : (TopologyByExample.TDSpace TopologyByExample.AlmostDisjointNoetherianNat) ∧ (T1Space TopologyByExample.AlmostDisjointNoetherianNat) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.AlmostDisjointNoetherianNat)) ∧ (¬(T2Space TopologyByExample.AlmostDisjointNoetherianNat)) ∧ (TopologyByExample.DSpace TopologyByExample.AlmostDisjointNoetherianNat) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.AlmostDisjointNoetherianNat)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.AlmostDisjointNoetherianNat)) ∧ (¬(AlexandrovDiscrete TopologyByExample.AlmostDisjointNoetherianNat)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.AlmostDisjointNoetherianNat)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.AlmostDisjointNoetherianNat)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.AlmostDisjointNoetherianNat)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.AlmostDisjointNoetherianNat) ∧ (CompactSpace TopologyByExample.AlmostDisjointNoetherianNat) ∧ (LocallyCompactSpace TopologyByExample.AlmostDisjointNoetherianNat) ∧ (PrespectralSpace TopologyByExample.AlmostDisjointNoetherianNat) ∧ (TopologyByExample.CoherentSpace TopologyByExample.AlmostDisjointNoetherianNat) ∧ (TopologicalSpace.NoetherianSpace TopologyByExample.AlmostDisjointNoetherianNat) ∧ (¬(ZeroDimensionalSpace TopologyByExample.AlmostDisjointNoetherianNat)) ∧ (¬(Finite TopologyByExample.AlmostDisjointNoetherianNat)) ∧ (Countable TopologyByExample.AlmostDisjointNoetherianNat) ∧ (¬(FirstCountableTopology TopologyByExample.AlmostDisjointNoetherianNat)) ∧ (¬(SecondCountableTopology TopologyByExample.AlmostDisjointNoetherianNat)) ∧ (¬(BaireSpace TopologyByExample.AlmostDisjointNoetherianNat)) := ⟨Shared03.fact912, Shared03.fact9, Shared03.fact30, Shared03.fact40, Shared03.fact422, Shared03.fact29, Shared03.fact35, Shared03.fact374, Shared03.fact343, Shared03.fact271, Shared03.fact270, Shared03.fact24, Shared03.fact14, Shared03.fact23, Shared03.fact16, Shared03.fact899, Shared03.fact10, Shared03.fact1047, Shared03.fact11, Shared03.fact3, Shared03.fact0, Shared03.fact348, Shared03.fact19⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises209 : Core.studyRow (TopologyByExample.AlmostDisjointNoetherianNat) = (fun i ↦ (653331 : Nat).testBit i.val) :=
  Core.mk_realises 653331 (dec_true Shared03.fact912) (dec_true Shared03.fact9) (dec_false Shared03.fact30) (dec_false Shared03.fact40) (dec_true Shared03.fact422) (dec_false Shared03.fact29) (dec_false Shared03.fact35) (dec_false Shared03.fact374) (dec_false Shared03.fact343) (dec_false Shared03.fact271) (dec_false Shared03.fact270) (dec_true Shared03.fact24) (dec_true Shared03.fact14) (dec_true Shared03.fact23) (dec_true Shared03.fact16) (dec_true Shared03.fact899) (dec_true Shared03.fact10) (dec_false Shared03.fact1047) (dec_false Shared03.fact11) (dec_true Shared03.fact3) (dec_false Shared03.fact0) (dec_false Shared03.fact348) (dec_false Shared03.fact19)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow209 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (653331 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.AlmostDisjointNoetherianNat), inferInstance, Shared03.fact38, realises209⟩
-- 11111110000000010101000: product(arens-space, rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness210 : (TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) × (ℚ))) ∧ (T1Space ((TopologyByExample.ArensSpace) × (ℚ))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) × (ℚ))) ∧ (T2Space ((TopologyByExample.ArensSpace) × (ℚ))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ArensSpace) × (ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) × (ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) × (ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) × (ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.ArensSpace) × (ℚ))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (Countable ((TopologyByExample.ArensSpace) × (ℚ))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) × (ℚ)))) ∧ (¬(BaireSpace ((TopologyByExample.ArensSpace) × (ℚ)))) := ⟨fact488, fact489, fact291, fact290, fact103, fact105, fact107, fact111, fact113, fact115, fact117, fact119, fact121, fact123, fact125, fact292, fact128, fact490, fact131, fact133, fact135, fact137, fact139⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises210 : Core.studyRow ((TopologyByExample.ArensSpace) × (ℚ)) = (fun i ↦ (688255 : Nat).testBit i.val) :=
  Core.mk_realises 688255 (dec_true fact488) (dec_true fact489) (dec_true fact291) (dec_true fact290) (dec_true fact103) (dec_true fact105) (dec_true fact107) (dec_false fact111) (dec_false fact113) (dec_false fact115) (dec_false fact117) (dec_false fact119) (dec_false fact121) (dec_false fact123) (dec_false fact125) (dec_true fact292) (dec_false fact128) (dec_true fact490) (dec_false fact131) (dec_true fact133) (dec_false fact135) (dec_false fact137) (dec_false fact139)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow210 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (688255 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) × (ℚ)), inferInstance, fact141, realises210⟩
-- 10001000000111100000110: open-extension(product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness366 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨Shared01.fact828, Shared01.fact831, Shared01.fact818, Shared01.fact832, Shared01.fact812, Shared01.fact834, Shared01.fact826, Shared01.fact800, Shared01.fact822, Shared01.fact802, Shared01.fact806, fact491, fact492, fact493, fact494, Shared01.fact808, Shared01.fact820, Shared01.fact835, Shared01.fact814, Shared01.fact810, Shared01.fact816, Shared01.fact824, Shared01.fact804⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises366 : Core.studyRow (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3176465 : Nat).testBit i.val) :=
  Core.mk_realises 3176465 (dec_true Shared01.fact828) (dec_false Shared01.fact831) (dec_false Shared01.fact818) (dec_false Shared01.fact832) (dec_true Shared01.fact812) (dec_false Shared01.fact834) (dec_false Shared01.fact826) (dec_false Shared01.fact800) (dec_false Shared01.fact822) (dec_false Shared01.fact802) (dec_false Shared01.fact806) (dec_true fact491) (dec_true fact492) (dec_true fact493) (dec_true fact494) (dec_false Shared01.fact808) (dec_false Shared01.fact820) (dec_false Shared01.fact835) (dec_false Shared01.fact814) (dec_false Shared01.fact810) (dec_true Shared01.fact816) (dec_true Shared01.fact824) (dec_false Shared01.fact804)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow366 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3176465 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, Shared01.fact830, realises366⟩
-- 11001000000111100000110: product(cofinite-naturals, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness367 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨Shared02.fact1382, Shared02.fact1387, Shared00.fact1030, Shared00.fact1045, Shared02.fact1374, Shared01.fact833, Shared01.fact825, Shared01.fact799, Shared01.fact821, Shared01.fact801, Shared01.fact805, Shared02.fact1367, Shared02.fact1360, Shared00.fact1031, Shared00.fact1016, Shared01.fact807, Shared01.fact819, Shared00.fact1047, Shared01.fact813, Shared01.fact809, Shared02.fact1377, Shared01.fact823, Shared01.fact803⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises367 : Core.studyRow ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (3176467 : Nat).testBit i.val) :=
  Core.mk_realises 3176467 (dec_true Shared02.fact1382) (dec_true Shared02.fact1387) (dec_false Shared00.fact1030) (dec_false Shared00.fact1045) (dec_true Shared02.fact1374) (dec_false Shared01.fact833) (dec_false Shared01.fact825) (dec_false Shared01.fact799) (dec_false Shared01.fact821) (dec_false Shared01.fact801) (dec_false Shared01.fact805) (dec_true Shared02.fact1367) (dec_true Shared02.fact1360) (dec_true Shared00.fact1031) (dec_true Shared00.fact1016) (dec_false Shared01.fact807) (dec_false Shared01.fact819) (dec_false Shared00.fact1047) (dec_false Shared01.fact813) (dec_false Shared01.fact809) (dec_true Shared02.fact1377) (dec_true Shared01.fact823) (dec_false Shared01.fact803)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow367 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3176467 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, Shared02.fact1385, realises367⟩
-- 00000000000101110000110: sum(nat-top-scott, sum(nat-upper-alexandrov, product(discrete-naturals, cantor-set)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness403 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) := ⟨fact495, fact496, fact497, fact498, fact500, fact502, fact504, fact505, fact514, fact518, fact522, fact525, fact528, fact531, fact534, fact539, fact542, fact543, fact544, fact547, fact551, fact555, fact557⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises403 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))) = (fun i ↦ (3205120 : Nat).testBit i.val) :=
  Core.mk_realises 3205120 (dec_false fact495) (dec_false fact496) (dec_false fact497) (dec_false fact498) (dec_false fact500) (dec_false fact502) (dec_false fact504) (dec_false fact505) (dec_false fact514) (dec_false fact518) (dec_false fact522) (dec_true fact525) (dec_false fact528) (dec_true fact531) (dec_true fact534) (dec_true fact539) (dec_false fact542) (dec_false fact543) (dec_false fact544) (dec_false fact547) (dec_true fact551) (dec_true fact555) (dec_false fact557)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow403 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3205120 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))), inferInstance, fact560, realises403⟩
-- 10000000000101110000110: sum(nat-upper-alexandrov, product(discrete-naturals, cantor-set))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness404 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (¬(CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))))) := ⟨fact562, fact563, fact564, fact565, fact499, fact501, fact503, fact569, fact513, fact517, fact521, fact524, fact527, fact530, fact533, fact538, fact541, fact570, fact571, fact546, fact550, fact554, fact556⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises404 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))) = (fun i ↦ (3205121 : Nat).testBit i.val) :=
  Core.mk_realises 3205121 (dec_true fact562) (dec_false fact563) (dec_false fact564) (dec_false fact565) (dec_false fact499) (dec_false fact501) (dec_false fact503) (dec_false fact569) (dec_false fact513) (dec_false fact517) (dec_false fact521) (dec_true fact524) (dec_false fact527) (dec_true fact530) (dec_true fact533) (dec_true fact538) (dec_false fact541) (dec_false fact570) (dec_false fact571) (dec_false fact546) (dec_true fact550) (dec_true fact554) (dec_false fact556)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow404 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3205121 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))), inferInstance, fact559, realises404⟩
-- 00001000000101110000110: sum(product(discrete-naturals, cantor-set), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness405 : (¬(TopologyByExample.TDSpace (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact572, fact573, fact574, fact575, fact577, fact578, fact579, fact580, fact581, fact582, fact583, fact584, fact585, fact586, fact587, fact588, fact589, fact590, fact591, fact592, fact593, fact594, fact595⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises405 : Core.studyRow (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3205136 : Nat).testBit i.val) :=
  Core.mk_realises 3205136 (dec_false fact572) (dec_false fact573) (dec_false fact574) (dec_false fact575) (dec_true fact577) (dec_false fact578) (dec_false fact579) (dec_false fact580) (dec_false fact581) (dec_false fact582) (dec_false fact583) (dec_true fact584) (dec_false fact585) (dec_true fact586) (dec_true fact587) (dec_true fact588) (dec_false fact589) (dec_false fact590) (dec_false fact591) (dec_false fact592) (dec_true fact593) (dec_true fact594) (dec_false fact595)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow405 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3205136 : Nat).testBit i.val) :=
  ⟨(((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact596, realises405⟩
-- 10001000000101110000110: sum(cofinite-naturals, closed-extension(product(discrete-naturals, cantor-set)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness406 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (¬(T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))))) ∧ (¬(Countable ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))))) := ⟨fact598, fact601, fact603, fact605, fact607, fact608, fact609, fact611, fact613, fact615, fact617, fact619, fact621, fact623, fact625, fact627, fact629, fact631, fact635, fact637, fact639, fact641, fact642⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises406 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))) = (fun i ↦ (3205137 : Nat).testBit i.val) :=
  Core.mk_realises 3205137 (dec_true fact598) (dec_false fact601) (dec_false fact603) (dec_false fact605) (dec_true fact607) (dec_false fact608) (dec_false fact609) (dec_false fact611) (dec_false fact613) (dec_false fact615) (dec_false fact617) (dec_true fact619) (dec_false fact621) (dec_true fact623) (dec_true fact625) (dec_true fact627) (dec_false fact629) (dec_false fact631) (dec_false fact635) (dec_false fact637) (dec_true fact639) (dec_true fact641) (dec_false fact642)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow406 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3205137 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))), inferInstance, fact644, realises406⟩
-- 11001000000101110000110: sum(cofinite-naturals, product(discrete-naturals, cantor-set))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness407 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(Countable ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) := ⟨fact645, fact647, fact648, fact649, fact650, fact651, fact652, fact653, fact654, fact655, fact656, fact657, fact658, fact659, fact660, fact661, fact662, fact663, fact664, fact665, fact666, fact667, fact668⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises407 : Core.studyRow ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))) = (fun i ↦ (3205139 : Nat).testBit i.val) :=
  Core.mk_realises 3205139 (dec_true fact645) (dec_true fact647) (dec_false fact648) (dec_false fact649) (dec_true fact650) (dec_false fact651) (dec_false fact652) (dec_false fact653) (dec_false fact654) (dec_false fact655) (dec_false fact656) (dec_true fact657) (dec_false fact658) (dec_true fact659) (dec_true fact660) (dec_true fact661) (dec_false fact662) (dec_false fact663) (dec_false fact664) (dec_false fact665) (dec_true fact666) (dec_true fact667) (dec_false fact668)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow407 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3205139 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))), inferInstance, fact669, realises407⟩
-- 10000000000111110000110: sum(cantor-set, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness412 : (TopologyByExample.TDSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact670, fact671, fact672, fact673, fact674, fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises412 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3209217 : Nat).testBit i.val) :=
  Core.mk_realises 3209217 (dec_true fact670) (dec_false fact671) (dec_false fact672) (dec_false fact673) (dec_false fact674) (dec_false fact675) (dec_false fact676) (dec_false fact677) (dec_false fact678) (dec_false fact679) (dec_false fact680) (dec_true fact681) (dec_true fact682) (dec_true fact683) (dec_true fact684) (dec_true fact685) (dec_false fact686) (dec_false fact687) (dec_false fact688) (dec_false fact689) (dec_true fact690) (dec_true fact691) (dec_false fact692)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow412 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3209217 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact693, realises412⟩
-- 00001000000111110000110: sum(cantor-set, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness413 : (¬(TopologyByExample.TDSpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact694, fact695, fact696, fact697, fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises413 : Core.studyRow ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3209232 : Nat).testBit i.val) :=
  Core.mk_realises 3209232 (dec_false fact694) (dec_false fact695) (dec_false fact696) (dec_false fact697) (dec_true fact698) (dec_false fact699) (dec_false fact700) (dec_false fact701) (dec_false fact702) (dec_false fact703) (dec_false fact704) (dec_true fact705) (dec_true fact706) (dec_true fact707) (dec_true fact708) (dec_true fact709) (dec_false fact710) (dec_false fact711) (dec_false fact712) (dec_false fact713) (dec_true fact714) (dec_true fact715) (dec_false fact716)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow413 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3209232 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact717, realises413⟩
-- 10001000000111110000110: open-extension(sum(cantor-set, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness414 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) := ⟨fact719, fact721, fact722, fact723, fact725, fact727, fact729, fact731, fact733, fact735, fact737, fact739, fact740, fact742, fact744, fact746, fact748, fact749, fact751, fact753, fact755, fact757, fact759⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises414 : Core.studyRow (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (3209233 : Nat).testBit i.val) :=
  Core.mk_realises 3209233 (dec_true fact719) (dec_false fact721) (dec_false fact722) (dec_false fact723) (dec_true fact725) (dec_false fact727) (dec_false fact729) (dec_false fact731) (dec_false fact733) (dec_false fact735) (dec_false fact737) (dec_true fact739) (dec_true fact740) (dec_true fact742) (dec_true fact744) (dec_true fact746) (dec_false fact748) (dec_false fact749) (dec_false fact751) (dec_false fact753) (dec_true fact755) (dec_true fact757) (dec_false fact759)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow414 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3209233 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))), inferInstance, fact761, realises414⟩
-- 11001000000111110000110: sum(cantor-set, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness415 : (TopologyByExample.TDSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))) ∧ (PrespectralSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) := ⟨fact718, fact762, fact763, fact764, fact724, fact726, fact728, fact730, fact732, fact734, fact736, fact738, fact765, fact741, fact743, fact745, fact747, fact766, fact750, fact752, fact754, fact756, fact758⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises415 : Core.studyRow ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3209235 : Nat).testBit i.val) :=
  Core.mk_realises 3209235 (dec_true fact718) (dec_true fact762) (dec_false fact763) (dec_false fact764) (dec_true fact724) (dec_false fact726) (dec_false fact728) (dec_false fact730) (dec_false fact732) (dec_false fact734) (dec_false fact736) (dec_true fact738) (dec_true fact765) (dec_true fact741) (dec_true fact743) (dec_true fact745) (dec_false fact747) (dec_false fact766) (dec_false fact750) (dec_false fact752) (dec_true fact754) (dec_true fact756) (dec_false fact758)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow415 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3209235 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (CofiniteTopology ℕ)), inferInstance, fact760, realises415⟩
-- 11001000000111110000001: sum(cantor-set, cofinite-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness651 : (TopologyByExample.TDSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℝ))) ∧ (T1Space ((ℕ → Bool) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(T2Space ((ℕ → Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((ℕ → Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ → Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℝ))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℝ))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℝ))) ∧ (PrespectralSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℝ))) ∧ (TopologyByExample.CoherentSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Finite ((ℕ → Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((ℕ → Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (BaireSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℝ))) := ⟨fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact791⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises651 : Core.studyRow ((ℕ → Bool) ⊕ (CofiniteTopology ℝ)) = (fun i ↦ (4257811 : Nat).testBit i.val) :=
  Core.mk_realises 4257811 (dec_true fact767) (dec_true fact768) (dec_false fact769) (dec_false fact770) (dec_true fact771) (dec_false fact772) (dec_false fact773) (dec_false fact774) (dec_false fact775) (dec_false fact776) (dec_false fact777) (dec_true fact778) (dec_true fact779) (dec_true fact780) (dec_true fact781) (dec_true fact782) (dec_false fact783) (dec_false fact784) (dec_false fact785) (dec_false fact786) (dec_false fact787) (dec_false fact788) (dec_true fact791)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow651 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4257811 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (CofiniteTopology ℝ)), inferInstance, fact792, realises651⟩
-- 10000000000000000001001: sum(arens-space, product(closed-ray-bounded-rationals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness674 : (TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact806, fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises674 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (4718593 : Nat).testBit i.val) :=
  Core.mk_realises 4718593 (dec_true fact793) (dec_false fact794) (dec_false fact795) (dec_false fact796) (dec_false fact797) (dec_false fact798) (dec_false fact799) (dec_false fact800) (dec_false fact801) (dec_false fact802) (dec_false fact803) (dec_false fact804) (dec_false fact805) (dec_false fact806) (dec_false fact807) (dec_false fact808) (dec_false fact809) (dec_false fact810) (dec_false fact811) (dec_true fact812) (dec_false fact813) (dec_false fact814) (dec_true fact815)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow674 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718593 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact816, realises674⟩
-- 00001110000000000001001: sum(arens-space, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness679 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises679 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (4718704 : Nat).testBit i.val) :=
  Core.mk_realises 4718704 (dec_false fact817) (dec_false fact818) (dec_false fact819) (dec_false fact820) (dec_true fact821) (dec_true fact822) (dec_true fact823) (dec_false fact824) (dec_false fact825) (dec_false fact826) (dec_false fact827) (dec_false fact828) (dec_false fact829) (dec_false fact830) (dec_false fact831) (dec_false fact832) (dec_false fact833) (dec_false fact834) (dec_false fact835) (dec_true fact836) (dec_false fact837) (dec_false fact838) (dec_true fact839)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow679 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718704 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact840, realises679⟩
-- 10001110000000000001001: product(arens-space, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness680 : (TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact143, fact146, fact148, fact150, fact152, fact154, fact156, fact158, fact160, fact162, fact164, fact166, fact168, fact170, fact172, fact174, fact176, fact178, fact180, fact182, fact184, fact186, fact841⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises680 : Core.studyRow ((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4718705 : Nat).testBit i.val) :=
  Core.mk_realises 4718705 (dec_true fact143) (dec_false fact146) (dec_false fact148) (dec_false fact150) (dec_true fact152) (dec_true fact154) (dec_true fact156) (dec_false fact158) (dec_false fact160) (dec_false fact162) (dec_false fact164) (dec_false fact166) (dec_false fact168) (dec_false fact170) (dec_false fact172) (dec_false fact174) (dec_false fact176) (dec_false fact178) (dec_false fact180) (dec_true fact182) (dec_false fact184) (dec_false fact186) (dec_true fact841)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow680 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718705 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact189, realises680⟩
-- 11001110000000000001001: sum(arens-space, two-limit-sequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness681 : (TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (T1Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T2Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (Countable ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (BaireSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence))) := ⟨fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856, fact857, fact858, fact859, fact860, fact861, fact862, fact863, fact864⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises681 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)) = (fun i ↦ (4718707 : Nat).testBit i.val) :=
  Core.mk_realises 4718707 (dec_true fact842) (dec_true fact843) (dec_false fact844) (dec_false fact845) (dec_true fact846) (dec_true fact847) (dec_true fact848) (dec_false fact849) (dec_false fact850) (dec_false fact851) (dec_false fact852) (dec_false fact853) (dec_false fact854) (dec_false fact855) (dec_false fact856) (dec_false fact857) (dec_false fact858) (dec_false fact859) (dec_false fact860) (dec_true fact861) (dec_false fact862) (dec_false fact863) (dec_true fact864)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow681 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718707 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.TwoLimitSequence)), inferInstance, fact865, realises681⟩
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
theorem witness699 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨Shared02.fact388, Shared02.fact394, Shared02.fact372, Shared02.fact395, Shared02.fact364, Shared02.fact397, Shared02.fact385, Shared02.fact336, Shared02.fact381, Shared02.fact338, Shared02.fact341, Shared02.fact358, Shared02.fact352, Shared02.fact375, fact891, Shared02.fact346, Shared02.fact379, Shared02.fact398, Shared02.fact367, Shared02.fact362, Shared02.fact369, Shared02.fact383, Shared02.fact339⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises699 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4749312 : Nat).testBit i.val) :=
  Core.mk_realises 4749312 (dec_false Shared02.fact388) (dec_false Shared02.fact394) (dec_false Shared02.fact372) (dec_false Shared02.fact395) (dec_false Shared02.fact364) (dec_false Shared02.fact397) (dec_false Shared02.fact385) (dec_false Shared02.fact336) (dec_false Shared02.fact381) (dec_false Shared02.fact338) (dec_false Shared02.fact341) (dec_true Shared02.fact358) (dec_true Shared02.fact352) (dec_true Shared02.fact375) (dec_true fact891) (dec_false Shared02.fact346) (dec_false Shared02.fact379) (dec_false Shared02.fact398) (dec_false Shared02.fact367) (dec_true Shared02.fact362) (dec_false Shared02.fact369) (dec_false Shared02.fact383) (dec_true Shared02.fact339)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow699 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4749312 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))), inferInstance, Shared02.fact393, realises699⟩
-- 10000000000111100001001: closed-extension(sum(poset-two-zeros, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness700 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨Shared00.fact358, Shared00.fact363, Shared00.fact336, Shared00.fact364, Shared00.fact327, Shared00.fact367, Shared00.fact351, Shared00.fact292, Shared00.fact345, Shared00.fact295, Shared00.fact299, Shared00.fact317, Shared00.fact308, Shared00.fact339, fact892, Shared00.fact302, Shared00.fact342, Shared00.fact368, Shared00.fact330, Shared00.fact323, Shared00.fact333, Shared00.fact348, Shared00.fact296⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises700 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4749313 : Nat).testBit i.val) :=
  Core.mk_realises 4749313 (dec_true Shared00.fact358) (dec_false Shared00.fact363) (dec_false Shared00.fact336) (dec_false Shared00.fact364) (dec_false Shared00.fact327) (dec_false Shared00.fact367) (dec_false Shared00.fact351) (dec_false Shared00.fact292) (dec_false Shared00.fact345) (dec_false Shared00.fact295) (dec_false Shared00.fact299) (dec_true Shared00.fact317) (dec_true Shared00.fact308) (dec_true Shared00.fact339) (dec_true fact892) (dec_false Shared00.fact302) (dec_false Shared00.fact342) (dec_false Shared00.fact368) (dec_false Shared00.fact330) (dec_true Shared00.fact323) (dec_false Shared00.fact333) (dec_false Shared00.fact348) (dec_true Shared00.fact296)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow700 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4749313 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))), inferInstance, Shared00.fact362, realises700⟩
-- 00001000000111100001001: closed-extension(sum(nat-top-scott, product(poset-two-zeros, almost-disjoint-noetherian-nat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness701 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact893, fact896, fact897, fact898, fact899, fact900, fact901, fact902, fact903, fact904, fact905, fact906, fact907, fact908, fact909, fact910, fact911, fact912, fact913, fact914, fact915, fact916, fact917⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises701 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) = (fun i ↦ (4749328 : Nat).testBit i.val) :=
  Core.mk_realises 4749328 (dec_false fact893) (dec_false fact896) (dec_false fact897) (dec_false fact898) (dec_true fact899) (dec_false fact900) (dec_false fact901) (dec_false fact902) (dec_false fact903) (dec_false fact904) (dec_false fact905) (dec_true fact906) (dec_true fact907) (dec_true fact908) (dec_true fact909) (dec_false fact910) (dec_false fact911) (dec_false fact912) (dec_false fact913) (dec_true fact914) (dec_false fact915) (dec_false fact916) (dec_true fact917)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow701 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4749328 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))), inferInstance, fact918, realises701⟩
-- 10001000000111100001001: closed-extension(product(poset-two-zeros, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness702 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact919, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact931, fact932, fact933, fact934, fact935, fact936, fact937, fact938, fact939, fact940, fact941, fact942, fact943⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises702 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (4749329 : Nat).testBit i.val) :=
  Core.mk_realises 4749329 (dec_true fact919) (dec_false fact922) (dec_false fact923) (dec_false fact924) (dec_true fact925) (dec_false fact926) (dec_false fact927) (dec_false fact928) (dec_false fact929) (dec_false fact930) (dec_false fact931) (dec_true fact932) (dec_true fact933) (dec_true fact934) (dec_true fact935) (dec_false fact936) (dec_false fact937) (dec_false fact938) (dec_false fact939) (dec_true fact940) (dec_false fact941) (dec_false fact942) (dec_true fact943)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow702 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4749329 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact944, realises702⟩
-- 00001110000000010001001: sum(arens-space, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness709 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955, fact956, fact957, fact958, fact959, fact960, fact961, fact962, fact963, fact964, fact965, fact966, fact967⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises709 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (4751472 : Nat).testBit i.val) :=
  Core.mk_realises 4751472 (dec_false fact945) (dec_false fact946) (dec_false fact947) (dec_false fact948) (dec_true fact949) (dec_true fact950) (dec_true fact951) (dec_false fact952) (dec_false fact953) (dec_false fact954) (dec_false fact955) (dec_false fact956) (dec_false fact957) (dec_false fact958) (dec_false fact959) (dec_true fact960) (dec_false fact961) (dec_false fact962) (dec_false fact963) (dec_true fact964) (dec_false fact965) (dec_false fact966) (dec_true fact967)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow709 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751472 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact968, realises709⟩
-- 10001110000000010001001: closed-extension(arens-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness710 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace))) := ⟨fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980, fact981, fact982, fact983, fact984, fact985, fact986, fact987, fact988, fact989, fact990, fact991⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises710 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)) = (fun i ↦ (4751473 : Nat).testBit i.val) :=
  Core.mk_realises 4751473 (dec_true fact969) (dec_false fact970) (dec_false fact971) (dec_false fact972) (dec_true fact973) (dec_true fact974) (dec_true fact975) (dec_false fact976) (dec_false fact977) (dec_false fact978) (dec_false fact979) (dec_false fact980) (dec_false fact981) (dec_false fact982) (dec_false fact983) (dec_true fact984) (dec_false fact985) (dec_false fact986) (dec_false fact987) (dec_true fact988) (dec_false fact989) (dec_false fact990) (dec_true fact991)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow710 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751473 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.ArensSpace)), inferInstance, fact992, realises710⟩
-- 10001110000010010001001: open-extension(arens-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness723 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace))) := ⟨fact302, fact304, fact306, fact308, fact310, fact312, fact314, fact316, fact318, fact320, fact322, fact324, fact993, fact327, fact329, fact331, fact333, fact335, fact337, fact339, fact341, fact343, fact994⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises723 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)) = (fun i ↦ (4755569 : Nat).testBit i.val) :=
  Core.mk_realises 4755569 (dec_true fact302) (dec_false fact304) (dec_false fact306) (dec_false fact308) (dec_true fact310) (dec_true fact312) (dec_true fact314) (dec_false fact316) (dec_false fact318) (dec_false fact320) (dec_false fact322) (dec_false fact324) (dec_true fact993) (dec_false fact327) (dec_false fact329) (dec_true fact331) (dec_false fact333) (dec_false fact335) (dec_false fact337) (dec_true fact339) (dec_false fact341) (dec_false fact343) (dec_true fact994)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow723 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755569 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.ArensSpace)), inferInstance, fact346, realises723⟩
-- 00000000000101110001001: closed-extension(sum(nat-top-scott, sum(khalimsky-line, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness728 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) := ⟨Shared02.fact320, Shared02.fact327, Shared02.fact298, Shared02.fact328, Shared02.fact288, Shared02.fact332, Shared02.fact318, Shared02.fact243, Shared02.fact310, Shared02.fact248, Shared02.fact253, Shared02.fact278, Shared02.fact267, Shared02.fact302, fact995, Shared02.fact261, Shared02.fact306, Shared02.fact333, Shared02.fact291, Shared02.fact284, Shared02.fact295, Shared02.fact314, Shared02.fact249⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises728 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) = (fun i ↦ (4777984 : Nat).testBit i.val) :=
  Core.mk_realises 4777984 (dec_false Shared02.fact320) (dec_false Shared02.fact327) (dec_false Shared02.fact298) (dec_false Shared02.fact328) (dec_false Shared02.fact288) (dec_false Shared02.fact332) (dec_false Shared02.fact318) (dec_false Shared02.fact243) (dec_false Shared02.fact310) (dec_false Shared02.fact248) (dec_false Shared02.fact253) (dec_true Shared02.fact278) (dec_false Shared02.fact267) (dec_true Shared02.fact302) (dec_true fact995) (dec_true Shared02.fact261) (dec_false Shared02.fact306) (dec_false Shared02.fact333) (dec_false Shared02.fact291) (dec_true Shared02.fact284) (dec_false Shared02.fact295) (dec_false Shared02.fact314) (dec_true Shared02.fact249)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow728 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4777984 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))), inferInstance, Shared02.fact326, realises728⟩
-- 10000000000101110001001: closed-extension(sum(khalimsky-line, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness729 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact996, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013, fact1014, fact1015, fact1016, fact1017, fact1018, fact1019⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises729 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4777985 : Nat).testBit i.val) :=
  Core.mk_realises 4777985 (dec_true fact996) (dec_false fact998) (dec_false fact999) (dec_false fact1000) (dec_false fact1001) (dec_false fact1002) (dec_false fact1003) (dec_false fact1004) (dec_false fact1005) (dec_false fact1006) (dec_false fact1007) (dec_true fact1008) (dec_false fact1009) (dec_true fact1010) (dec_true fact1011) (dec_true fact1012) (dec_false fact1013) (dec_false fact1014) (dec_false fact1015) (dec_true fact1016) (dec_false fact1017) (dec_false fact1018) (dec_true fact1019)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow729 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4777985 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1020, realises729⟩
-- 00001000000101110001001: closed-extension(sum(khalimsky-line, product(almost-disjoint-noetherian-nat, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness730 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises730 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (4778000 : Nat).testBit i.val) :=
  Core.mk_realises 4778000 (dec_false fact1021) (dec_false fact1022) (dec_false fact1023) (dec_false fact1024) (dec_true fact1025) (dec_false fact1026) (dec_false fact1027) (dec_false fact1028) (dec_false fact1029) (dec_false fact1030) (dec_false fact1031) (dec_true fact1032) (dec_false fact1033) (dec_true fact1034) (dec_true fact1035) (dec_true fact1036) (dec_false fact1037) (dec_false fact1038) (dec_false fact1039) (dec_true fact1040) (dec_false fact1041) (dec_false fact1042) (dec_true fact1043)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow730 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4778000 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1044, realises730⟩
-- 10001000000101110001001: closed-extension(sum(khalimsky-line, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness731 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises731 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (4778001 : Nat).testBit i.val) :=
  Core.mk_realises 4778001 (dec_true fact1045) (dec_false fact1046) (dec_false fact1047) (dec_false fact1048) (dec_true fact1049) (dec_false fact1050) (dec_false fact1051) (dec_false fact1052) (dec_false fact1053) (dec_false fact1054) (dec_false fact1055) (dec_true fact1056) (dec_false fact1057) (dec_true fact1058) (dec_true fact1059) (dec_true fact1060) (dec_false fact1061) (dec_false fact1062) (dec_false fact1063) (dec_true fact1064) (dec_false fact1065) (dec_false fact1066) (dec_true fact1067)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow731 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4778001 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact1068, realises731⟩
-- 00001000000111110001001: closed-extension(open-extension(sum(khalimsky-line, product(almost-disjoint-noetherian-nat, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness734 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1069, fact1070, fact1072, fact1076, fact1077, fact1071, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084, fact1085, fact1086, fact1087, fact1088, fact1095, fact1096, fact1097, fact1093, fact1098, fact1099⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises734 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (4782096 : Nat).testBit i.val) :=
  Core.mk_realises 4782096 (dec_false fact1069) (dec_false fact1070) (dec_false fact1072) (dec_false fact1076) (dec_true fact1077) (dec_false fact1071) (dec_false fact1078) (dec_false fact1079) (dec_false fact1080) (dec_false fact1081) (dec_false fact1082) (dec_true fact1083) (dec_true fact1084) (dec_true fact1085) (dec_true fact1086) (dec_true fact1087) (dec_false fact1088) (dec_false fact1095) (dec_false fact1096) (dec_true fact1097) (dec_false fact1093) (dec_false fact1098) (dec_true fact1099)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow734 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4782096 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1100, realises734⟩
-- 10001000000111110001001: closed-extension(open-extension(sum(khalimsky-line, almost-disjoint-noetherian-nat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness735 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact1101, fact1110, fact1112, fact1116, fact1117, fact1111, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1131, fact1132, fact1102, fact1108, fact1133, fact1134⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises735 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) = (fun i ↦ (4782097 : Nat).testBit i.val) :=
  Core.mk_realises 4782097 (dec_true fact1101) (dec_false fact1110) (dec_false fact1112) (dec_false fact1116) (dec_true fact1117) (dec_false fact1111) (dec_false fact1118) (dec_false fact1119) (dec_false fact1120) (dec_false fact1121) (dec_false fact1122) (dec_true fact1123) (dec_true fact1124) (dec_true fact1125) (dec_true fact1126) (dec_true fact1127) (dec_false fact1128) (dec_false fact1131) (dec_false fact1132) (dec_true fact1102) (dec_false fact1108) (dec_false fact1133) (dec_true fact1134)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow735 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4782097 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))), inferInstance, fact1135, realises735⟩
-- 00000000000111111001001: closed-extension(sum(nat-top-scott, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness736 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1136, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises736 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4847616 : Nat).testBit i.val) :=
  Core.mk_realises 4847616 (dec_false fact1136) (dec_false fact1138) (dec_false fact1139) (dec_false fact1140) (dec_false fact1141) (dec_false fact1142) (dec_false fact1143) (dec_false fact1144) (dec_false fact1145) (dec_false fact1146) (dec_false fact1147) (dec_true fact1148) (dec_true fact1149) (dec_true fact1150) (dec_true fact1151) (dec_true fact1152) (dec_true fact1153) (dec_false fact1154) (dec_false fact1155) (dec_true fact1156) (dec_false fact1157) (dec_false fact1158) (dec_true fact1159)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow736 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4847616 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1160, realises736⟩
-- 10000000000111111001001: closed-extension(product(almost-disjoint-noetherian-nat, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness737 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := ⟨fact1161, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises737 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (4847617 : Nat).testBit i.val) :=
  Core.mk_realises 4847617 (dec_true fact1161) (dec_false fact1164) (dec_false fact1165) (dec_false fact1166) (dec_false fact1167) (dec_false fact1168) (dec_false fact1169) (dec_false fact1170) (dec_false fact1171) (dec_false fact1172) (dec_false fact1173) (dec_true fact1174) (dec_true fact1175) (dec_true fact1176) (dec_true fact1177) (dec_true fact1178) (dec_true fact1179) (dec_false fact1180) (dec_false fact1181) (dec_true fact1182) (dec_false fact1183) (dec_false fact1184) (dec_true fact1185)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow737 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4847617 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))), inferInstance, fact1186, realises737⟩
-- 00001000000111111001001: closed-extension(product(almost-disjoint-noetherian-nat, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness738 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1187, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises738 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (4847632 : Nat).testBit i.val) :=
  Core.mk_realises 4847632 (dec_false fact1187) (dec_false fact1189) (dec_false fact1190) (dec_false fact1191) (dec_true fact1192) (dec_false fact1193) (dec_false fact1194) (dec_false fact1195) (dec_false fact1196) (dec_false fact1197) (dec_false fact1198) (dec_true fact1199) (dec_true fact1200) (dec_true fact1201) (dec_true fact1202) (dec_true fact1203) (dec_true fact1204) (dec_false fact1205) (dec_false fact1206) (dec_true fact1207) (dec_false fact1208) (dec_false fact1209) (dec_true fact1210)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow738 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4847632 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1211, realises738⟩
-- 10001000000111111001001: closed-extension(almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness739 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat))) := ⟨fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises739 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (4847633 : Nat).testBit i.val) :=
  Core.mk_realises 4847633 (dec_true fact1212) (dec_false fact1213) (dec_false fact1214) (dec_false fact1215) (dec_true fact1216) (dec_false fact1217) (dec_false fact1218) (dec_false fact1219) (dec_false fact1220) (dec_false fact1221) (dec_false fact1222) (dec_true fact1223) (dec_true fact1224) (dec_true fact1225) (dec_true fact1226) (dec_true fact1227) (dec_true fact1228) (dec_false fact1229) (dec_false fact1230) (dec_true fact1231) (dec_false fact1232) (dec_false fact1233) (dec_true fact1234)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow739 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4847633 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact1235, realises739⟩
-- 11111110000000010101001: arens-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness740 : (TopologyByExample.TDSpace TopologyByExample.ArensSpace) ∧ (T1Space TopologyByExample.ArensSpace) ∧ (TopologyByExample.KCSpace TopologyByExample.ArensSpace) ∧ (T2Space TopologyByExample.ArensSpace) ∧ (TopologyByExample.DSpace TopologyByExample.ArensSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.ArensSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.ArensSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.ArensSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.ArensSpace)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.ArensSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.ArensSpace)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.ArensSpace)) ∧ (¬(CompactSpace TopologyByExample.ArensSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.ArensSpace)) ∧ (¬(PrespectralSpace TopologyByExample.ArensSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.ArensSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.ArensSpace)) ∧ (ZeroDimensionalSpace TopologyByExample.ArensSpace) ∧ (¬(Finite TopologyByExample.ArensSpace)) ∧ (Countable TopologyByExample.ArensSpace) ∧ (¬(FirstCountableTopology TopologyByExample.ArensSpace)) ∧ (¬(SecondCountableTopology TopologyByExample.ArensSpace)) ∧ (BaireSpace TopologyByExample.ArensSpace) := ⟨Shared02.fact91, Shared02.fact93, Shared02.fact77, Shared02.fact76, Shared02.fact88, Shared02.fact87, Shared02.fact85, Shared02.fact66, Shared02.fact92, Shared02.fact70, Shared02.fact69, Shared02.fact86, Shared02.fact82, Shared02.fact83, Shared02.fact84, Shared02.fact78, Shared02.fact90, Shared02.fact73, Shared02.fact89, Shared02.fact67, Shared02.fact65, Shared02.fact68, Shared02.fact72⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises740 : Core.studyRow (TopologyByExample.ArensSpace) = (fun i ↦ (4882559 : Nat).testBit i.val) :=
  Core.mk_realises 4882559 (dec_true Shared02.fact91) (dec_true Shared02.fact93) (dec_true Shared02.fact77) (dec_true Shared02.fact76) (dec_true Shared02.fact88) (dec_true Shared02.fact87) (dec_true Shared02.fact85) (dec_false Shared02.fact66) (dec_false Shared02.fact92) (dec_false Shared02.fact70) (dec_false Shared02.fact69) (dec_false Shared02.fact86) (dec_false Shared02.fact82) (dec_false Shared02.fact83) (dec_false Shared02.fact84) (dec_true Shared02.fact78) (dec_false Shared02.fact90) (dec_true Shared02.fact73) (dec_false Shared02.fact89) (dec_true Shared02.fact67) (dec_false Shared02.fact65) (dec_false Shared02.fact68) (dec_true Shared02.fact72)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow740 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4882559 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ArensSpace), inferInstance, Shared02.fact74, realises740⟩
-- 10001110000000000000111: product(baire-space, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness893 : (TopologyByExample.TDSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (SecondCountableTopology ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (BaireSpace ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact1237, fact1239, fact1240, fact1241, fact1243, fact1245, fact1247, fact1253, fact1258, fact1260, fact1262, fact1264, fact1266, fact1268, fact1270, fact1271, fact1274, fact1275, fact1278, fact1281, fact1283, fact1285, fact1288⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises893 : Core.studyRow ((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (7340145 : Nat).testBit i.val) :=
  Core.mk_realises 7340145 (dec_true fact1237) (dec_false fact1239) (dec_false fact1240) (dec_false fact1241) (dec_true fact1243) (dec_true fact1245) (dec_true fact1247) (dec_false fact1253) (dec_false fact1258) (dec_false fact1260) (dec_false fact1262) (dec_false fact1264) (dec_false fact1266) (dec_false fact1268) (dec_false fact1270) (dec_false fact1271) (dec_false fact1274) (dec_false fact1275) (dec_false fact1278) (dec_false fact1281) (dec_true fact1283) (dec_true fact1285) (dec_true fact1288)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow893 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340145 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1290, realises893⟩
-- 10001000000111100000111: closed-extension(product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness942 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1291, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307, fact1308, fact1309, fact1310, fact1311, fact1312, fact1313, fact1314, fact1315⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises942 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7370769 : Nat).testBit i.val) :=
  Core.mk_realises 7370769 (dec_true fact1291) (dec_false fact1294) (dec_false fact1295) (dec_false fact1296) (dec_true fact1297) (dec_false fact1298) (dec_false fact1299) (dec_false fact1300) (dec_false fact1301) (dec_false fact1302) (dec_false fact1303) (dec_true fact1304) (dec_true fact1305) (dec_true fact1306) (dec_true fact1307) (dec_false fact1308) (dec_false fact1309) (dec_false fact1310) (dec_false fact1311) (dec_false fact1312) (dec_true fact1313) (dec_true fact1314) (dec_true fact1315)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow942 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7370769 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1316, realises942⟩
-- 10001110000111100000111: open-extension(cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness944 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331, fact1332, fact1333, fact1334, fact1335, fact1336, fact1337, fact1338, fact1339⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises944 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (7370865 : Nat).testBit i.val) :=
  Core.mk_realises 7370865 (dec_true fact1317) (dec_false fact1318) (dec_false fact1319) (dec_false fact1320) (dec_true fact1321) (dec_true fact1322) (dec_true fact1323) (dec_false fact1324) (dec_false fact1325) (dec_false fact1326) (dec_false fact1327) (dec_true fact1328) (dec_true fact1329) (dec_true fact1330) (dec_true fact1331) (dec_false fact1332) (dec_false fact1333) (dec_false fact1334) (dec_false fact1335) (dec_false fact1336) (dec_true fact1337) (dec_true fact1338) (dec_true fact1339)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow944 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7370865 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact1340, realises944⟩
-- 11001110000111100000111: cantor-two-origins
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness945 : (TopologyByExample.TDSpace TopologyByExample.CantorTwoOriginsSpace) ∧ (T1Space TopologyByExample.CantorTwoOriginsSpace) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.CantorTwoOriginsSpace)) ∧ (¬(T2Space TopologyByExample.CantorTwoOriginsSpace)) ∧ (TopologyByExample.DSpace TopologyByExample.CantorTwoOriginsSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.CantorTwoOriginsSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.CantorTwoOriginsSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.CantorTwoOriginsSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.CantorTwoOriginsSpace)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.CantorTwoOriginsSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.CantorTwoOriginsSpace)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.CantorTwoOriginsSpace) ∧ (CompactSpace TopologyByExample.CantorTwoOriginsSpace) ∧ (LocallyCompactSpace TopologyByExample.CantorTwoOriginsSpace) ∧ (PrespectralSpace TopologyByExample.CantorTwoOriginsSpace) ∧ (¬(TopologyByExample.CoherentSpace TopologyByExample.CantorTwoOriginsSpace)) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.CantorTwoOriginsSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.CantorTwoOriginsSpace)) ∧ (¬(Finite TopologyByExample.CantorTwoOriginsSpace)) ∧ (¬(Countable TopologyByExample.CantorTwoOriginsSpace)) ∧ (FirstCountableTopology TopologyByExample.CantorTwoOriginsSpace) ∧ (SecondCountableTopology TopologyByExample.CantorTwoOriginsSpace) ∧ (BaireSpace TopologyByExample.CantorTwoOriginsSpace) := ⟨Shared03.fact1039, Shared03.fact1032, Shared03.fact1358, Shared03.fact1367, Shared03.fact1033, Shared03.fact1089, Shared03.fact1088, Shared03.fact1083, Shared03.fact1111, Shared03.fact1086, Shared03.fact1085, Shared03.fact1030, Shared03.fact1097, Shared03.fact1029, Shared03.fact1027, Shared03.fact1025, Shared02.fact938, Shared03.fact1081, Shared02.fact929, Shared02.fact925, Shared03.fact1106, Shared03.fact1105, Shared03.fact1090⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises945 : Core.studyRow (TopologyByExample.CantorTwoOriginsSpace) = (fun i ↦ (7370867 : Nat).testBit i.val) :=
  Core.mk_realises 7370867 (dec_true Shared03.fact1039) (dec_true Shared03.fact1032) (dec_false Shared03.fact1358) (dec_false Shared03.fact1367) (dec_true Shared03.fact1033) (dec_true Shared03.fact1089) (dec_true Shared03.fact1088) (dec_false Shared03.fact1083) (dec_false Shared03.fact1111) (dec_false Shared03.fact1086) (dec_false Shared03.fact1085) (dec_true Shared03.fact1030) (dec_true Shared03.fact1097) (dec_true Shared03.fact1029) (dec_true Shared03.fact1027) (dec_false Shared03.fact1025) (dec_false Shared02.fact938) (dec_false Shared03.fact1081) (dec_false Shared02.fact929) (dec_false Shared02.fact925) (dec_true Shared03.fact1106) (dec_true Shared03.fact1105) (dec_true Shared03.fact1090)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow945 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7370867 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CantorTwoOriginsSpace), inferInstance, Shared03.fact1041, realises945⟩
-- 10001110000000010000111: closed-extension(baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness956 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (ℕ → ℕ))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (ℕ → ℕ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (ℕ → ℕ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (ℕ → ℕ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (ℕ → ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (ℕ → ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (ℕ → ℕ))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (ℕ → ℕ))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (ℕ → ℕ))) := ⟨fact1341, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1359, fact1360, fact1361, fact1362, fact1363, fact1364, fact1365, fact1366⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises956 : Core.studyRow (TopologyByExample.ClosedExtension (ℕ → ℕ)) = (fun i ↦ (7372913 : Nat).testBit i.val) :=
  Core.mk_realises 7372913 (dec_true fact1341) (dec_false fact1342) (dec_false fact1343) (dec_false fact1344) (dec_true fact1345) (dec_true fact1346) (dec_true fact1347) (dec_false fact1348) (dec_false fact1349) (dec_false fact1350) (dec_false fact1351) (dec_false fact1352) (dec_false fact1353) (dec_false fact1354) (dec_false fact1355) (dec_true fact1359) (dec_false fact1360) (dec_false fact1361) (dec_false fact1362) (dec_false fact1363) (dec_true fact1364) (dec_true fact1365) (dec_true fact1366)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow956 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372913 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (ℕ → ℕ)), inferInstance, fact1367, realises956⟩
-- 00000000000101110000111: sum(nat-top-scott, sum(nat-two-tops-alexandrov, product(discrete-naturals, cantor-set)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness990 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) := ⟨fact1368, fact1369, fact1370, fact1371, fact1373, fact1375, fact1377, fact1378, fact1380, fact1382, fact1384, fact1386, fact1388, fact1390, fact1392, fact1394, fact1396, fact1397, fact1398, fact1400, fact1402, fact1404, fact1408⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises990 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))) = (fun i ↦ (7399424 : Nat).testBit i.val) :=
  Core.mk_realises 7399424 (dec_false fact1368) (dec_false fact1369) (dec_false fact1370) (dec_false fact1371) (dec_false fact1373) (dec_false fact1375) (dec_false fact1377) (dec_false fact1378) (dec_false fact1380) (dec_false fact1382) (dec_false fact1384) (dec_true fact1386) (dec_false fact1388) (dec_true fact1390) (dec_true fact1392) (dec_true fact1394) (dec_false fact1396) (dec_false fact1397) (dec_false fact1398) (dec_false fact1400) (dec_true fact1402) (dec_true fact1404) (dec_true fact1408)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow990 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7399424 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))), inferInstance, fact1410, realises990⟩
-- 10000000000101110000111: sum(nat-two-tops-alexandrov, product(discrete-naturals, cantor-set))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness991 : (TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))) := ⟨fact1411, fact1412, fact1413, fact1414, fact1372, fact1374, fact1376, fact1415, fact1379, fact1381, fact1383, fact1385, fact1387, fact1389, fact1391, fact1393, fact1395, fact1416, fact1417, fact1399, fact1401, fact1403, fact1407⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises991 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))) = (fun i ↦ (7399425 : Nat).testBit i.val) :=
  Core.mk_realises 7399425 (dec_true fact1411) (dec_false fact1412) (dec_false fact1413) (dec_false fact1414) (dec_false fact1372) (dec_false fact1374) (dec_false fact1376) (dec_false fact1415) (dec_false fact1379) (dec_false fact1381) (dec_false fact1383) (dec_true fact1385) (dec_false fact1387) (dec_true fact1389) (dec_true fact1391) (dec_true fact1393) (dec_false fact1395) (dec_false fact1416) (dec_false fact1417) (dec_false fact1399) (dec_true fact1401) (dec_true fact1403) (dec_true fact1407)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow991 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7399425 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))), inferInstance, fact1409, realises991⟩
-- 00001000000101110000111: closed-extension(sum(product(discrete-naturals, cantor-set), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness992 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1418, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440, fact1441⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises992 : Core.studyRow (TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7399440 : Nat).testBit i.val) :=
  Core.mk_realises 7399440 (dec_false fact1418) (dec_false fact1420) (dec_false fact1421) (dec_false fact1422) (dec_true fact1423) (dec_false fact1424) (dec_false fact1425) (dec_false fact1426) (dec_false fact1427) (dec_false fact1428) (dec_false fact1429) (dec_true fact1430) (dec_false fact1431) (dec_true fact1432) (dec_true fact1433) (dec_true fact1434) (dec_false fact1435) (dec_false fact1436) (dec_false fact1437) (dec_false fact1438) (dec_true fact1439) (dec_true fact1440) (dec_true fact1441)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow992 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7399440 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1442, realises992⟩
-- 10001000000101110000111: closed-extension(sum(cofinite-naturals, product(discrete-naturals, cantor-set)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness993 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) := ⟨fact1443, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises993 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))) = (fun i ↦ (7399441 : Nat).testBit i.val) :=
  Core.mk_realises 7399441 (dec_true fact1443) (dec_false fact1445) (dec_false fact1446) (dec_false fact1447) (dec_true fact1448) (dec_false fact1449) (dec_false fact1450) (dec_false fact1451) (dec_false fact1452) (dec_false fact1453) (dec_false fact1454) (dec_true fact1455) (dec_false fact1456) (dec_true fact1457) (dec_true fact1458) (dec_true fact1459) (dec_false fact1460) (dec_false fact1461) (dec_false fact1462) (dec_false fact1463) (dec_true fact1464) (dec_true fact1465) (dec_true fact1466)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow993 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7399441 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))), inferInstance, fact1467, realises993⟩
-- 00001110000101110000111: sum(nat-top-scott, product(discrete-naturals, cantor-set))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness994 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool)))) := ⟨fact1468, fact1469, fact1470, fact1471, fact1472, fact1474, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises994 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool))) = (fun i ↦ (7399536 : Nat).testBit i.val) :=
  Core.mk_realises 7399536 (dec_false fact1468) (dec_false fact1469) (dec_false fact1470) (dec_false fact1471) (dec_true fact1472) (dec_true fact1474) (dec_true fact1477) (dec_false fact1478) (dec_false fact1479) (dec_false fact1480) (dec_false fact1481) (dec_true fact1482) (dec_false fact1483) (dec_true fact1484) (dec_true fact1485) (dec_true fact1486) (dec_false fact1487) (dec_false fact1488) (dec_false fact1489) (dec_false fact1490) (dec_true fact1491) (dec_true fact1492) (dec_true fact1493)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow994 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7399536 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool))), inferInstance, fact1494, realises994⟩
-- 10001110000101110000111: closed-extension(product(discrete-naturals, cantor-set))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness995 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))) := ⟨fact597, fact600, fact602, fact604, fact606, fact1495, fact1496, fact610, fact612, fact614, fact616, fact618, fact620, fact622, fact624, fact626, fact628, fact630, fact634, fact636, fact638, fact640, fact1497⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises995 : Core.studyRow (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))) = (fun i ↦ (7399537 : Nat).testBit i.val) :=
  Core.mk_realises 7399537 (dec_true fact597) (dec_false fact600) (dec_false fact602) (dec_false fact604) (dec_true fact606) (dec_true fact1495) (dec_true fact1496) (dec_false fact610) (dec_false fact612) (dec_false fact614) (dec_false fact616) (dec_true fact618) (dec_false fact620) (dec_true fact622) (dec_true fact624) (dec_true fact626) (dec_false fact628) (dec_false fact630) (dec_false fact634) (dec_false fact636) (dec_true fact638) (dec_true fact640) (dec_true fact1497)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow995 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7399537 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))), inferInstance, fact643, realises995⟩
-- 10000000000111110000111: sum(cantor-set, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1002 : (TopologyByExample.TDSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (PrespectralSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1498, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517, fact1518, fact1519, fact1520⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1002 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7403521 : Nat).testBit i.val) :=
  Core.mk_realises 7403521 (dec_true fact1498) (dec_false fact1499) (dec_false fact1500) (dec_false fact1501) (dec_false fact1502) (dec_false fact1503) (dec_false fact1504) (dec_false fact1505) (dec_false fact1506) (dec_false fact1507) (dec_false fact1508) (dec_true fact1509) (dec_true fact1510) (dec_true fact1511) (dec_true fact1512) (dec_true fact1513) (dec_false fact1514) (dec_false fact1515) (dec_false fact1516) (dec_false fact1517) (dec_true fact1518) (dec_true fact1519) (dec_true fact1520)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1002 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7403521 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1521, realises1002⟩
-- 00001000000111110000111: closed-extension(sum(cantor-set, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1003 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1522, fact1524, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1003 : Core.studyRow (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7403536 : Nat).testBit i.val) :=
  Core.mk_realises 7403536 (dec_false fact1522) (dec_false fact1524) (dec_false fact1525) (dec_false fact1526) (dec_true fact1527) (dec_false fact1528) (dec_false fact1529) (dec_false fact1530) (dec_false fact1531) (dec_false fact1532) (dec_false fact1533) (dec_true fact1534) (dec_true fact1535) (dec_true fact1536) (dec_true fact1537) (dec_true fact1538) (dec_false fact1539) (dec_false fact1540) (dec_false fact1541) (dec_false fact1542) (dec_true fact1543) (dec_true fact1544) (dec_true fact1545)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1003 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7403536 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1546, realises1003⟩
-- 10001000000111110000111: closed-extension(sum(cantor-set, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1004 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1547, fact1548, fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1004 : Core.studyRow (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (7403537 : Nat).testBit i.val) :=
  Core.mk_realises 7403537 (dec_true fact1547) (dec_false fact1548) (dec_false fact1549) (dec_false fact1550) (dec_true fact1551) (dec_false fact1552) (dec_false fact1553) (dec_false fact1554) (dec_false fact1555) (dec_false fact1556) (dec_false fact1557) (dec_true fact1558) (dec_true fact1559) (dec_true fact1560) (dec_true fact1561) (dec_true fact1562) (dec_false fact1563) (dec_false fact1564) (dec_false fact1565) (dec_false fact1566) (dec_true fact1567) (dec_true fact1568) (dec_true fact1569)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1004 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7403537 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1570, realises1004⟩
-- 00001110000111110000111: sum(cantor-set, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1005 : (¬(TopologyByExample.TDSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (PrespectralSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1571, fact1572, fact1573, fact1574, fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591, fact1592, fact1593⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1005 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7403632 : Nat).testBit i.val) :=
  Core.mk_realises 7403632 (dec_false fact1571) (dec_false fact1572) (dec_false fact1573) (dec_false fact1574) (dec_true fact1575) (dec_true fact1576) (dec_true fact1577) (dec_false fact1578) (dec_false fact1579) (dec_false fact1580) (dec_false fact1581) (dec_true fact1582) (dec_true fact1583) (dec_true fact1584) (dec_true fact1585) (dec_true fact1586) (dec_false fact1587) (dec_false fact1588) (dec_false fact1589) (dec_false fact1590) (dec_true fact1591) (dec_true fact1592) (dec_true fact1593)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1005 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7403632 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1594, realises1005⟩
-- 10001110000111110000111: open-extension(cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1006 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (CompactSpace (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (ℕ → Bool)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (ℕ → Bool))) ∧ (BaireSpace (TopologyByExample.OpenExtension (ℕ → Bool))) := ⟨fact1595, fact1596, fact1597, fact1598, fact1599, fact1600, fact1601, fact1602, fact1603, fact1604, fact1605, fact1606, fact1607, fact1608, fact1609, fact1610, fact1611, fact1612, fact1613, fact1614, fact1615, fact1616, fact1617⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1006 : Core.studyRow (TopologyByExample.OpenExtension (ℕ → Bool)) = (fun i ↦ (7403633 : Nat).testBit i.val) :=
  Core.mk_realises 7403633 (dec_true fact1595) (dec_false fact1596) (dec_false fact1597) (dec_false fact1598) (dec_true fact1599) (dec_true fact1600) (dec_true fact1601) (dec_false fact1602) (dec_false fact1603) (dec_false fact1604) (dec_false fact1605) (dec_true fact1606) (dec_true fact1607) (dec_true fact1608) (dec_true fact1609) (dec_true fact1610) (dec_false fact1611) (dec_false fact1612) (dec_false fact1613) (dec_false fact1614) (dec_true fact1615) (dec_true fact1616) (dec_true fact1617)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1006 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7403633 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (ℕ → Bool)), inferInstance, fact1618, realises1006⟩
-- 11111110000000010100111: baire-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1012 : (TopologyByExample.TDSpace (ℕ → ℕ)) ∧ (T1Space (ℕ → ℕ)) ∧ (TopologyByExample.KCSpace (ℕ → ℕ)) ∧ (T2Space (ℕ → ℕ)) ∧ (TopologyByExample.DSpace (ℕ → ℕ)) ∧ (TopologyByExample.WellFilteredSpace (ℕ → ℕ)) ∧ (TopologyByExample.SoberSpace (ℕ → ℕ)) ∧ (¬(AlexandrovDiscrete (ℕ → ℕ))) ∧ (¬(TopologyByExample.ScottTopologySpace (ℕ → ℕ))) ∧ (¬(TopologyByExample.BSpace (ℕ → ℕ))) ∧ (¬(TopologyByExample.CSpace (ℕ → ℕ))) ∧ (¬(TopologyByExample.CoreCompactSpace (ℕ → ℕ))) ∧ (¬(CompactSpace (ℕ → ℕ))) ∧ (¬(LocallyCompactSpace (ℕ → ℕ))) ∧ (¬(PrespectralSpace (ℕ → ℕ))) ∧ (TopologyByExample.CoherentSpace (ℕ → ℕ)) ∧ (¬(TopologicalSpace.NoetherianSpace (ℕ → ℕ))) ∧ (ZeroDimensionalSpace (ℕ → ℕ)) ∧ (¬(Finite (ℕ → ℕ))) ∧ (¬(Countable (ℕ → ℕ))) ∧ (FirstCountableTopology (ℕ → ℕ)) ∧ (SecondCountableTopology (ℕ → ℕ)) ∧ (BaireSpace (ℕ → ℕ)) := ⟨fact1236, fact1619, fact1357, fact1356, fact1242, fact1244, fact1246, fact1252, fact1257, fact1259, fact1261, fact1263, fact1265, fact1267, fact1269, fact1358, fact1273, fact1620, fact1277, fact1280, fact1282, fact1284, fact1287⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1012 : Core.studyRow (ℕ → ℕ) = (fun i ↦ (7503999 : Nat).testBit i.val) :=
  Core.mk_realises 7503999 (dec_true fact1236) (dec_true fact1619) (dec_true fact1357) (dec_true fact1356) (dec_true fact1242) (dec_true fact1244) (dec_true fact1246) (dec_false fact1252) (dec_false fact1257) (dec_false fact1259) (dec_false fact1261) (dec_false fact1263) (dec_false fact1265) (dec_false fact1267) (dec_false fact1269) (dec_true fact1358) (dec_false fact1273) (dec_true fact1620) (dec_false fact1277) (dec_false fact1280) (dec_true fact1282) (dec_true fact1284) (dec_true fact1287)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1012 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7503999 : Nat).testBit i.val) :=
  ⟨(ℕ → ℕ), inferInstance, fact1289, realises1012⟩
-- 11111110000101110100111: product(discrete-naturals, cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1013 : (TopologyByExample.TDSpace ((ℕ) × (ℕ → Bool))) ∧ (T1Space ((ℕ) × (ℕ → Bool))) ∧ (TopologyByExample.KCSpace ((ℕ) × (ℕ → Bool))) ∧ (T2Space ((ℕ) × (ℕ → Bool))) ∧ (TopologyByExample.DSpace ((ℕ) × (ℕ → Bool))) ∧ (TopologyByExample.WellFilteredSpace ((ℕ) × (ℕ → Bool))) ∧ (TopologyByExample.SoberSpace ((ℕ) × (ℕ → Bool))) ∧ (¬(AlexandrovDiscrete ((ℕ) × (ℕ → Bool)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ) × (ℕ → Bool)))) ∧ (¬(TopologyByExample.BSpace ((ℕ) × (ℕ → Bool)))) ∧ (¬(TopologyByExample.CSpace ((ℕ) × (ℕ → Bool)))) ∧ (TopologyByExample.CoreCompactSpace ((ℕ) × (ℕ → Bool))) ∧ (¬(CompactSpace ((ℕ) × (ℕ → Bool)))) ∧ (LocallyCompactSpace ((ℕ) × (ℕ → Bool))) ∧ (PrespectralSpace ((ℕ) × (ℕ → Bool))) ∧ (TopologyByExample.CoherentSpace ((ℕ) × (ℕ → Bool))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ) × (ℕ → Bool)))) ∧ (ZeroDimensionalSpace ((ℕ) × (ℕ → Bool))) ∧ (¬(Finite ((ℕ) × (ℕ → Bool)))) ∧ (¬(Countable ((ℕ) × (ℕ → Bool)))) ∧ (FirstCountableTopology ((ℕ) × (ℕ → Bool))) ∧ (SecondCountableTopology ((ℕ) × (ℕ → Bool))) ∧ (BaireSpace ((ℕ) × (ℕ → Bool))) := ⟨fact561, fact646, fact536, fact535, fact576, fact1473, fact1476, fact568, fact512, fact516, fact520, fact523, fact526, fact529, fact532, fact537, fact540, fact1622, fact633, fact545, fact549, fact553, fact1406⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1013 : Core.studyRow ((ℕ) × (ℕ → Bool)) = (fun i ↦ (7530623 : Nat).testBit i.val) :=
  Core.mk_realises 7530623 (dec_true fact561) (dec_true fact646) (dec_true fact536) (dec_true fact535) (dec_true fact576) (dec_true fact1473) (dec_true fact1476) (dec_false fact568) (dec_false fact512) (dec_false fact516) (dec_false fact520) (dec_true fact523) (dec_false fact526) (dec_true fact529) (dec_true fact532) (dec_true fact537) (dec_false fact540) (dec_true fact1622) (dec_false fact633) (dec_false fact545) (dec_true fact549) (dec_true fact553) (dec_true fact1406)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1013 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7530623 : Nat).testBit i.val) :=
  ⟨((ℕ) × (ℕ → Bool)), inferInstance, fact558, realises1013⟩
-- 11111110000111110100111: cantor-set
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1014 : (TopologyByExample.TDSpace (ℕ → Bool)) ∧ (T1Space (ℕ → Bool)) ∧ (TopologyByExample.KCSpace (ℕ → Bool)) ∧ (T2Space (ℕ → Bool)) ∧ (TopologyByExample.DSpace (ℕ → Bool)) ∧ (TopologyByExample.WellFilteredSpace (ℕ → Bool)) ∧ (TopologyByExample.SoberSpace (ℕ → Bool)) ∧ (¬(AlexandrovDiscrete (ℕ → Bool))) ∧ (¬(TopologyByExample.ScottTopologySpace (ℕ → Bool))) ∧ (¬(TopologyByExample.BSpace (ℕ → Bool))) ∧ (¬(TopologyByExample.CSpace (ℕ → Bool))) ∧ (TopologyByExample.CoreCompactSpace (ℕ → Bool)) ∧ (CompactSpace (ℕ → Bool)) ∧ (LocallyCompactSpace (ℕ → Bool)) ∧ (PrespectralSpace (ℕ → Bool)) ∧ (TopologyByExample.CoherentSpace (ℕ → Bool)) ∧ (¬(TopologicalSpace.NoetherianSpace (ℕ → Bool))) ∧ (ZeroDimensionalSpace (ℕ → Bool)) ∧ (¬(Finite (ℕ → Bool))) ∧ (¬(Countable (ℕ → Bool))) ∧ (FirstCountableTopology (ℕ → Bool)) ∧ (SecondCountableTopology (ℕ → Bool)) ∧ (BaireSpace (ℕ → Bool)) := ⟨fact36, fact38, fact59, fact58, fact42, fact1405, fact1475, fact567, fact509, fact515, fact519, fact50, fact52, fact54, fact56, fact60, fact64, fact1621, fact632, fact68, fact548, fact552, fact790⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1014 : Core.studyRow (ℕ → Bool) = (fun i ↦ (7534719 : Nat).testBit i.val) :=
  Core.mk_realises 7534719 (dec_true fact36) (dec_true fact38) (dec_true fact59) (dec_true fact58) (dec_true fact42) (dec_true fact1405) (dec_true fact1475) (dec_false fact567) (dec_false fact509) (dec_false fact515) (dec_false fact519) (dec_true fact50) (dec_true fact52) (dec_true fact54) (dec_true fact56) (dec_true fact60) (dec_false fact64) (dec_true fact1621) (dec_false fact632) (dec_false fact68) (dec_true fact548) (dec_true fact552) (dec_true fact790)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1014 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7534719 : Nat).testBit i.val) :=
  ⟨(ℕ → Bool), inferInstance, fact73, realises1014⟩
-- 11001000000010000000110: sum(cofinite-point(arens-square), countable-power-cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1231 : (TopologyByExample.TDSpace ((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)))) ∧ (CompactSpace ((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ))) ∧ (SecondCountableTopology ((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ))) ∧ (¬(BaireSpace ((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)))) := ⟨fact1628, fact1629, fact1636, fact1638, fact1641, fact1642, fact1643, fact1652, fact1658, fact1663, fact1665, fact1669, fact1671, fact1672, fact1673, fact1678, fact1684, fact1688, fact1691, fact1692, fact1693, fact1696, fact1700⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1231 : Core.studyRow ((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)) = (fun i ↦ (3149843 : Nat).testBit i.val) :=
  Core.mk_realises 3149843 (dec_true fact1628) (dec_true fact1629) (dec_false fact1636) (dec_false fact1638) (dec_true fact1641) (dec_false fact1642) (dec_false fact1643) (dec_false fact1652) (dec_false fact1658) (dec_false fact1663) (dec_false fact1665) (dec_false fact1669) (dec_true fact1671) (dec_false fact1672) (dec_false fact1673) (dec_false fact1678) (dec_false fact1684) (dec_false fact1688) (dec_false fact1691) (dec_false fact1692) (dec_true fact1693) (dec_true fact1696) (dec_false fact1700)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1231 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3149843 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)), inferInstance, fact1701, realises1231⟩
-- 11001000000010000000100: sum(sum(cofinite-point(arens-square), countable-power-cofinite-naturals), helly-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1232 : (TopologyByExample.TDSpace (((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.Helly.Space))) ∧ (T1Space (((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.Helly.Space))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(T2Space (((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (TopologyByExample.DSpace (((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.Helly.Space))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (CompactSpace (((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.Helly.Space))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(PrespectralSpace (((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(Finite (((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(Countable (((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (FirstCountableTopology (((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.Helly.Space))) ∧ (¬(SecondCountableTopology (((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(BaireSpace (((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.Helly.Space)))) := ⟨fact1702, fact1703, fact1704, fact1705, fact1706, fact1707, fact1708, fact1709, fact1710, fact1711, fact1712, fact1713, fact1714, fact1715, fact1716, fact1717, fact1718, fact1719, fact1720, fact1721, fact1722, fact1723, fact1724⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1232 : Core.studyRow (((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.Helly.Space)) = (fun i ↦ (1052691 : Nat).testBit i.val) :=
  Core.mk_realises 1052691 (dec_true fact1702) (dec_true fact1703) (dec_false fact1704) (dec_false fact1705) (dec_true fact1706) (dec_false fact1707) (dec_false fact1708) (dec_false fact1709) (dec_false fact1710) (dec_false fact1711) (dec_false fact1712) (dec_false fact1713) (dec_true fact1714) (dec_false fact1715) (dec_false fact1716) (dec_false fact1717) (dec_false fact1718) (dec_false fact1719) (dec_false fact1720) (dec_false fact1721) (dec_true fact1722) (dec_false fact1723) (dec_false fact1724)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1232 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052691 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.CofinitePoint (TopologyByExample.ArensSquare)) ⊕ (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.Helly.Space)), inferInstance, fact1725, realises1232⟩
-- 11001000000111100000111: sum(alexandroff-duplicate(cofinite-naturals), cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1234 : (TopologyByExample.TDSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → Bool))) ∧ (T1Space ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → Bool)))) ∧ (¬(T2Space ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → Bool)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → Bool))) ∧ (CompactSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → Bool))) ∧ (LocallyCompactSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → Bool))) ∧ (PrespectralSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → Bool)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → Bool)))) ∧ (¬(Finite ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → Bool)))) ∧ (¬(Countable ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → Bool)))) ∧ (FirstCountableTopology ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → Bool))) ∧ (SecondCountableTopology ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → Bool))) ∧ (BaireSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → Bool))) := ⟨fact1726, fact1727, fact1728, fact1729, fact1730, fact1731, fact1732, fact1733, fact1734, fact1735, fact1736, fact1737, fact1738, fact1739, fact1740, fact1741, fact1742, fact1743, fact1744, fact1745, fact1746, fact1747, fact1748⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1234 : Core.studyRow ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → Bool)) = (fun i ↦ (7370771 : Nat).testBit i.val) :=
  Core.mk_realises 7370771 (dec_true fact1726) (dec_true fact1727) (dec_false fact1728) (dec_false fact1729) (dec_true fact1730) (dec_false fact1731) (dec_false fact1732) (dec_false fact1733) (dec_false fact1734) (dec_false fact1735) (dec_false fact1736) (dec_true fact1737) (dec_true fact1738) (dec_true fact1739) (dec_true fact1740) (dec_false fact1741) (dec_false fact1742) (dec_false fact1743) (dec_false fact1744) (dec_false fact1745) (dec_true fact1746) (dec_true fact1747) (dec_true fact1748)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1234 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7370771 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → Bool)), inferInstance, fact1749, realises1234⟩
-- 11001000000101100000111: sum(sum(alexandroff-duplicate(cofinite-naturals), cantor-set), discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1236 : (TopologyByExample.TDSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (T1Space (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(T2Space (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (TopologyByExample.DSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (¬(CompactSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (LocallyCompactSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (PrespectralSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(Finite (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(Countable (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (FirstCountableTopology (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (SecondCountableTopology (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (BaireSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → Bool)) ⊕ (ℕ))) := ⟨fact1750, fact1751, fact1752, fact1753, fact1754, fact1755, fact1756, fact1757, fact1758, fact1759, fact1760, fact1761, fact1762, fact1763, fact1764, fact1765, fact1766, fact1767, fact1768, fact1769, fact1770, fact1771, fact1772⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1236 : Core.studyRow (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → Bool)) ⊕ (ℕ)) = (fun i ↦ (7366675 : Nat).testBit i.val) :=
  Core.mk_realises 7366675 (dec_true fact1750) (dec_true fact1751) (dec_false fact1752) (dec_false fact1753) (dec_true fact1754) (dec_false fact1755) (dec_false fact1756) (dec_false fact1757) (dec_false fact1758) (dec_false fact1759) (dec_false fact1760) (dec_true fact1761) (dec_false fact1762) (dec_true fact1763) (dec_true fact1764) (dec_false fact1765) (dec_false fact1766) (dec_false fact1767) (dec_false fact1768) (dec_false fact1769) (dec_true fact1770) (dec_true fact1771) (dec_true fact1772)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1236 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366675 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → Bool)) ⊕ (ℕ)), inferInstance, fact1773, realises1236⟩
-- 11001000000000000000111: sum(alexandroff-duplicate(cofinite-naturals), baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1242 : (TopologyByExample.TDSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → ℕ))) ∧ (T1Space ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → ℕ)))) ∧ (¬(T2Space ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → ℕ)))) ∧ (¬(Finite ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → ℕ)))) ∧ (¬(Countable ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → ℕ))) ∧ (SecondCountableTopology ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → ℕ))) ∧ (BaireSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → ℕ))) := ⟨fact1774, fact1775, fact1776, fact1777, fact1778, fact1779, fact1780, fact1781, fact1782, fact1783, fact1784, fact1785, fact1786, fact1787, fact1788, fact1789, fact1790, fact1791, fact1792, fact1793, fact1794, fact1795, fact1796⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1242 : Core.studyRow ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → ℕ)) = (fun i ↦ (7340051 : Nat).testBit i.val) :=
  Core.mk_realises 7340051 (dec_true fact1774) (dec_true fact1775) (dec_false fact1776) (dec_false fact1777) (dec_true fact1778) (dec_false fact1779) (dec_false fact1780) (dec_false fact1781) (dec_false fact1782) (dec_false fact1783) (dec_false fact1784) (dec_false fact1785) (dec_false fact1786) (dec_false fact1787) (dec_false fact1788) (dec_false fact1789) (dec_false fact1790) (dec_false fact1791) (dec_false fact1792) (dec_false fact1793) (dec_true fact1794) (dec_true fact1795) (dec_true fact1796)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1242 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340051 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ → ℕ)), inferInstance, fact1797, realises1242⟩
-- 11001000000010000000111: sum(sum(alexandroff-duplicate(cofinite-naturals), cofinite-point(metric-fan)), cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1248 : (TopologyByExample.TDSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))) ⊕ (ℕ → Bool))) ∧ (T1Space (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))) ⊕ (ℕ → Bool)))) ∧ (¬(T2Space (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.DSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))) ⊕ (ℕ → Bool)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))) ⊕ (ℕ → Bool)))) ∧ (CompactSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))) ⊕ (ℕ → Bool))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))) ⊕ (ℕ → Bool)))) ∧ (¬(PrespectralSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))) ⊕ (ℕ → Bool)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))) ⊕ (ℕ → Bool)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))) ⊕ (ℕ → Bool)))) ∧ (¬(Finite (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))) ⊕ (ℕ → Bool)))) ∧ (¬(Countable (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))) ⊕ (ℕ → Bool)))) ∧ (FirstCountableTopology (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))) ⊕ (ℕ → Bool))) ∧ (SecondCountableTopology (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))) ⊕ (ℕ → Bool))) ∧ (BaireSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))) ⊕ (ℕ → Bool))) := ⟨fact1798, fact1799, fact1800, fact1801, fact1802, fact1803, fact1804, fact1805, fact1806, fact1807, fact1808, fact1809, fact1810, fact1811, fact1812, fact1813, fact1814, fact1815, fact1816, fact1817, fact1818, fact1819, fact1820⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1248 : Core.studyRow (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))) ⊕ (ℕ → Bool)) = (fun i ↦ (7344147 : Nat).testBit i.val) :=
  Core.mk_realises 7344147 (dec_true fact1798) (dec_true fact1799) (dec_false fact1800) (dec_false fact1801) (dec_true fact1802) (dec_false fact1803) (dec_false fact1804) (dec_false fact1805) (dec_false fact1806) (dec_false fact1807) (dec_false fact1808) (dec_false fact1809) (dec_true fact1810) (dec_false fact1811) (dec_false fact1812) (dec_false fact1813) (dec_false fact1814) (dec_false fact1815) (dec_false fact1816) (dec_false fact1817) (dec_true fact1818) (dec_true fact1819) (dec_true fact1820)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1248 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344147 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))) ⊕ (ℕ → Bool)), inferInstance, fact1821, realises1248⟩
-- 00001110100000010001000: branching-chains-scott
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1314 : (¬(TopologyByExample.TDSpace TopologyByExample.BranchingChains.Point)) ∧ (¬(T1Space TopologyByExample.BranchingChains.Point)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.BranchingChains.Point)) ∧ (¬(T2Space TopologyByExample.BranchingChains.Point)) ∧ (TopologyByExample.DSpace TopologyByExample.BranchingChains.Point) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.BranchingChains.Point) ∧ (TopologyByExample.SoberSpace TopologyByExample.BranchingChains.Point) ∧ (¬(AlexandrovDiscrete TopologyByExample.BranchingChains.Point)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.BranchingChains.Point) ∧ (¬(TopologyByExample.BSpace TopologyByExample.BranchingChains.Point)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.BranchingChains.Point)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.BranchingChains.Point)) ∧ (¬(CompactSpace TopologyByExample.BranchingChains.Point)) ∧ (¬(LocallyCompactSpace TopologyByExample.BranchingChains.Point)) ∧ (¬(PrespectralSpace TopologyByExample.BranchingChains.Point)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.BranchingChains.Point) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.BranchingChains.Point)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.BranchingChains.Point)) ∧ (¬(Finite TopologyByExample.BranchingChains.Point)) ∧ (Countable TopologyByExample.BranchingChains.Point) ∧ (¬(FirstCountableTopology TopologyByExample.BranchingChains.Point)) ∧ (¬(SecondCountableTopology TopologyByExample.BranchingChains.Point)) ∧ (¬(BaireSpace TopologyByExample.BranchingChains.Point)) := ⟨Shared00.fact19, fact1822, fact1824, fact1825, Shared00.fact13, Shared00.fact12, Shared00.fact10, Shared00.fact2, Shared00.fact15, Shared00.fact4, Shared00.fact3, Shared00.fact0, Shared00.fact7, Shared00.fact1, Shared00.fact8, Shared00.fact6, Shared00.fact17, fact1830, Shared00.fact14, Shared00.fact9, Shared00.fact16, Shared00.fact18, Shared00.fact5⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1314 : Core.studyRow (TopologyByExample.BranchingChains.Point) = (fun i ↦ (557424 : Nat).testBit i.val) :=
  Core.mk_realises 557424 (dec_false Shared00.fact19) (dec_false fact1822) (dec_false fact1824) (dec_false fact1825) (dec_true Shared00.fact13) (dec_true Shared00.fact12) (dec_true Shared00.fact10) (dec_false Shared00.fact2) (dec_true Shared00.fact15) (dec_false Shared00.fact4) (dec_false Shared00.fact3) (dec_false Shared00.fact0) (dec_false Shared00.fact7) (dec_false Shared00.fact1) (dec_false Shared00.fact8) (dec_true Shared00.fact6) (dec_false Shared00.fact17) (dec_false fact1830) (dec_false Shared00.fact14) (dec_true Shared00.fact9) (dec_false Shared00.fact16) (dec_false Shared00.fact18) (dec_false Shared00.fact5)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1314 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557424 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.BranchingChains.Point), inferInstance, Shared00.fact11, realises1314⟩
-- 00001100100000010001000: sum(branching-chains-scott, countable-scott-lattice)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1402 : (¬(TopologyByExample.TDSpace ((TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(T1Space ((TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(T2Space ((TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.CountableScottLattice.Space))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.CountableScottLattice.Space))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.CountableScottLattice.Space))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(CompactSpace ((TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(PrespectralSpace ((TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.CountableScottLattice.Space))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(Finite ((TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (Countable ((TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.CountableScottLattice.Space))) ∧ (¬(FirstCountableTopology ((TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(BaireSpace ((TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.CountableScottLattice.Space)))) := ⟨fact1831, fact1832, fact1833, fact1834, fact1835, fact1836, fact1837, fact1838, fact1839, fact1840, fact1841, fact1842, fact1843, fact1844, fact1845, fact1846, fact1847, fact1848, fact1849, fact1850, fact1851, fact1852, fact1853⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1402 : Core.studyRow ((TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.CountableScottLattice.Space)) = (fun i ↦ (557360 : Nat).testBit i.val) :=
  Core.mk_realises 557360 (dec_false fact1831) (dec_false fact1832) (dec_false fact1833) (dec_false fact1834) (dec_true fact1835) (dec_true fact1836) (dec_false fact1837) (dec_false fact1838) (dec_true fact1839) (dec_false fact1840) (dec_false fact1841) (dec_false fact1842) (dec_false fact1843) (dec_false fact1844) (dec_false fact1845) (dec_true fact1846) (dec_false fact1847) (dec_false fact1848) (dec_false fact1849) (dec_true fact1850) (dec_false fact1851) (dec_false fact1852) (dec_false fact1853)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1402 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557360 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.CountableScottLattice.Space)), inferInstance, fact1854, realises1402⟩
-- 00001110100000000001000: sum(branching-chains-scott, poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1407 : (¬(TopologyByExample.TDSpace ((TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T1Space ((TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(CompactSpace ((TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(PrespectralSpace ((TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Finite ((TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (Countable ((TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(FirstCountableTopology ((TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(BaireSpace ((TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact1855, fact1856, fact1857, fact1858, fact1859, fact1860, fact1861, fact1862, fact1863, fact1864, fact1865, fact1866, fact1867, fact1868, fact1869, fact1870, fact1871, fact1872, fact1873, fact1874, fact1875, fact1876, fact1877⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1407 : Core.studyRow ((TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (524656 : Nat).testBit i.val) :=
  Core.mk_realises 524656 (dec_false fact1855) (dec_false fact1856) (dec_false fact1857) (dec_false fact1858) (dec_true fact1859) (dec_true fact1860) (dec_true fact1861) (dec_false fact1862) (dec_true fact1863) (dec_false fact1864) (dec_false fact1865) (dec_false fact1866) (dec_false fact1867) (dec_false fact1868) (dec_false fact1869) (dec_false fact1870) (dec_false fact1871) (dec_false fact1872) (dec_false fact1873) (dec_true fact1874) (dec_false fact1875) (dec_false fact1876) (dec_false fact1877)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1407 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524656 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, fact1878, realises1407⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
