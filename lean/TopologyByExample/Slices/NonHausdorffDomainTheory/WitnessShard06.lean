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
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.FreeUltrafilterTopology
public import TopologyByExample.Spaces.KTopology
public import TopologyByExample.Spaces.KhalimskyLine
public import TopologyByExample.Spaces.KirchSpace
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.Telophase
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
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
import TopologyByExample.Theorems.FixedFree
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.KappaDowker.Basic
import TopologyByExample.Theorems.KappaDowker.Cardinals
import TopologyByExample.Theorems.KappaDowker.Normal
public import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
import TopologyByExample.Theorems.LocalProperties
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
import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RayExtensions
import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SeparationMore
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
Generated witness proof shard 06 for explicit study spaces.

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
private noncomputable abbrev sp0 := TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp1 := TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private noncomputable abbrev sp2 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private noncomputable abbrev sp3 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private noncomputable abbrev sp4 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp5 := (TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))
private noncomputable abbrev sp6 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp7 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))
private noncomputable abbrev sp8 := TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp9 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))
private noncomputable abbrev sp10 := TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp11 := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp12 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))
private noncomputable abbrev sp13 := (TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp14 := TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp15 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp16 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp17 := TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp18 := TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp19 := TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp20 := TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp21 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp22 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))
private noncomputable abbrev sp23 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))
private noncomputable abbrev sp24 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp25 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))
private noncomputable abbrev sp26 := (TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp27 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp28 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))
private noncomputable abbrev sp29 := (TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))
private noncomputable abbrev sp30 := (TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp31 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp32 := TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))
private noncomputable abbrev sp33 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp34 := TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp35 := TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))
private noncomputable abbrev sp36 := TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp37 := TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))
private noncomputable abbrev sp38 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp39 := (TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp40 := TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp41 := TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp42 := (TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp43 := (TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp44 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp45 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp46 := (TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp47 := (TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp48 := (TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp49 := TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp50 := TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp51 := TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp52 := (TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))
private noncomputable abbrev sp53 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp54 := TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp55 := TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp56 := TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp57 := TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp58 := (TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp59 := (TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)
private noncomputable abbrev sp60 := (TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp61 := (TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp62 := TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)
private noncomputable abbrev sp63 := (TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)
private noncomputable abbrev sp64 := (TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp65 := (TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)
private noncomputable abbrev sp66 := (TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp67 := (TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp68 := (TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp69 := TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)
private noncomputable abbrev sp70 := (TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)
private noncomputable abbrev sp71 := TopologyByExample.OpenExtension (TopologyByExample.KTopology)
private noncomputable abbrev sp72 := (TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp73 := (TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp74 := (ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)
private noncomputable abbrev sp75 := (ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)
private noncomputable abbrev sp76 := TopologyByExample.LineWithOrigins Bool
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition0 : Nonempty TopologyByExample.Telophase := by
  have h2 : Nonempty TopologyByExample.Telophase := inferInstance
  exact h2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1 : Nonempty TopologyByExample.JohnstoneDcpoSpace := by
  have h4 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  exact h4
private theorem fact2 : ¬(TopologyByExample.TDSpace (sp65)) :=
  have _h3 : Nonempty TopologyByExample.Telophase := condition0
  have _h5 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic17 _ _ _ Shared03.fact1525 («conditional_rule.product-t-d» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact3 : ¬(T1Space (sp65)) :=
  have _h8 : Nonempty TopologyByExample.Telophase := condition0
  have _h9 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic17 _ _ _ Shared01.fact600 («conditional_rule.product-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact4 : ¬(TopologyByExample.KCSpace (sp65)) :=
  have _h12 : Nonempty TopologyByExample.Telophase := condition0
  have _h13 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic76 _ _ _ Shared01.fact594 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact5 : ¬(T2Space (sp65)) :=
  have _h16 : Nonempty TopologyByExample.Telophase := condition0
  have _h17 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic17 _ _ _ Shared01.fact601 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact6 : TopologyByExample.DSpace (sp65) :=
  propLogic21 _ _ _ Shared03.fact777 Shared03.fact1516 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact7 : ¬(TopologyByExample.WellFilteredSpace (sp65)) :=
  have _h22 : Nonempty TopologyByExample.Telophase := condition0
  have _h23 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic24 _ _ _ _ _ Shared03.fact1521 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact8 : ¬(TopologyByExample.SoberSpace (sp65)) :=
  have _h26 : Nonempty TopologyByExample.Telophase := condition0
  have _h27 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic17 _ _ _ Shared03.fact1522 («conditional_rule.product-sober» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact9 : ¬(AlexandrovDiscrete (sp65)) :=
  have _h30 : Nonempty TopologyByExample.Telophase := condition0
  have _h31 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic17 _ _ _ Shared03.fact1473 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact10 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  have _h34 : Nonempty TopologyByExample.Telophase := condition0
  have _h35 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic79 _ _ _ _ _ Shared03.fact1722 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact11 : ¬(TopologyByExample.BSpace (sp65)) :=
  have _h38 : Nonempty TopologyByExample.Telophase := condition0
  have _h39 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic17 _ _ _ Shared03.fact1479 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact12 : ¬(TopologyByExample.CSpace (sp65)) :=
  have _h42 : Nonempty TopologyByExample.Telophase := condition0
  have _h43 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic17 _ _ _ Shared03.fact1478 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact13 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  have _h46 : Nonempty TopologyByExample.Telophase := condition0
  have _h47 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic17 _ _ _ Shared03.fact1492 («conditional_rule.product-core-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact14 : ¬(CompactSpace (sp65)) :=
  have _h50 : Nonempty TopologyByExample.Telophase := condition0
  have _h51 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic17 _ _ _ Shared03.fact1510 («conditional_rule.product-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact15 : ¬(LocallyCompactSpace (sp65)) :=
  have _h54 : Nonempty TopologyByExample.Telophase := condition0
  have _h55 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic76 _ _ _ Shared03.fact1493 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact16 : ¬(PrespectralSpace (sp65)) :=
  have _h58 : Nonempty TopologyByExample.Telophase := condition0
  have _h59 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic17 _ _ _ Shared03.fact1494 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact17 : ¬(TopologyByExample.CoherentSpace (sp65)) :=
  have _h62 : Nonempty TopologyByExample.Telophase := condition0
  have _h63 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic20 _ _ _ _ _ Shared03.fact1242 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact18 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  have _h66 : Nonempty TopologyByExample.Telophase := condition0
  have _h67 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic17 _ _ _ Shared03.fact1511 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact19 : ¬(ZeroDimensionalSpace (sp65)) :=
  have _h70 : Nonempty TopologyByExample.Telophase := condition0
  have _h71 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic17 _ _ _ Shared01.fact603 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact20 : ¬(Finite (sp65)) :=
  have _h74 : Nonempty TopologyByExample.Telophase := condition0
  have _h75 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic17 _ _ _ Shared03.fact1503 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact21 : ¬(Countable (sp65)) :=
  have _h78 : Nonempty TopologyByExample.Telophase := condition0
  have _h79 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic22 _ _ _ Shared03.fact772 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact22 : ¬(FirstCountableTopology (sp65)) :=
  have _h82 : Nonempty TopologyByExample.Telophase := condition0
  propLogic11 _ _ Shared03.fact1472 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact23 : ¬(SecondCountableTopology (sp65)) :=
  have _h85 : Nonempty TopologyByExample.Telophase := condition0
  propLogic11 _ _ Shared03.fact1477 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact24 : ¬(BaireSpace (sp65)) :=
  have _h88 : Nonempty TopologyByExample.Telophase := condition0
  have _h89 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic75 _ _ _ _ _ _ _ Shared01.fact585 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact25 : T0Space (sp65) :=
  propLogic21 _ _ _ Shared03.fact785 Shared03.fact1529 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact26 : TopologyByExample.TDSpace (sp13) :=
  propLogic83 _ _ _ Shared03.fact197 Shared03.fact759 («conditional_rule.sum-t-d» (X := (sp76)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact27 : ¬(T1Space (sp13)) :=
  propLogic32 _ _ _ Shared03.fact762 («conditional_rule.sum-t1» (X := (sp76)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact28 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic28 _ _ _ Shared01.fact626 («conditional_rule.sum-kc-space» (X := (sp76)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact29 : ¬(T2Space (sp13)) :=
  propLogic28 _ _ _ Shared01.fact631 («conditional_rule.sum-t2» (X := (sp76)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact30 : TopologyByExample.DSpace (sp13) :=
  propLogic83 _ _ _ Shared03.fact330 Shared03.fact746 («conditional_rule.sum-d-space» (X := (sp76)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact31 : TopologyByExample.WellFilteredSpace (sp13) :=
  propLogic83 _ _ _ Shared01.fact632 Shared03.fact763 («conditional_rule.sum-well-filtered» (X := (sp76)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact32 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic32 _ _ _ Shared03.fact757 («conditional_rule.sum-sober» (X := (sp76)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact33 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic28 _ _ _ Shared03.fact188 («conditional_rule.sum-alexandrov» (X := (sp76)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact34 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic28 _ _ _ Shared03.fact239 («conditional_rule.sum-scott» (X := (sp76)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact35 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic28 _ _ _ Shared03.fact187 («conditional_rule.sum-b-space» (X := (sp76)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact36 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic28 _ _ _ Shared03.fact198 («conditional_rule.sum-c-space» (X := (sp76)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact37 : ¬(TopologyByExample.CoreCompactSpace (sp13)) :=
  propLogic32 _ _ _ Shared03.fact743 («conditional_rule.sum-core-compact» (X := (sp76)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact38 : ¬(CompactSpace (sp13)) :=
  propLogic28 _ _ _ Shared03.fact206 («conditional_rule.sum-compact» (X := (sp76)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact39 : ¬(LocallyCompactSpace (sp13)) :=
  propLogic32 _ _ _ Shared03.fact751 («conditional_rule.sum-locally-compact» (X := (sp76)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact40 : ¬(PrespectralSpace (sp13)) :=
  propLogic28 _ _ _ Shared03.fact186 («conditional_rule.sum-compact-open-basis» (X := (sp76)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact41 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic28 _ _ _ Shared03.fact201 («conditional_rule.sum-coherent» (X := (sp76)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact42 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic28 _ _ _ Shared03.fact227 («conditional_rule.sum-noetherian» (X := (sp76)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact43 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic28 _ _ _ Shared01.fact633 («conditional_rule.sum-zero-dimensional» (X := (sp76)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact44 : ¬(Finite (sp13)) :=
  propLogic28 _ _ _ Shared03.fact228 («conditional_rule.sum-finite» (X := (sp76)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact45 : ¬(Countable (sp13)) :=
  propLogic28 _ _ _ Shared03.fact221 («conditional_rule.sum-countable» (X := (sp76)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact46 : ¬(FirstCountableTopology (sp13)) :=
  propLogic32 _ _ _ Shared03.fact750 («conditional_rule.sum-first-countable» (X := (sp76)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact47 : ¬(SecondCountableTopology (sp13)) :=
  propLogic32 _ _ _ Shared03.fact755 («conditional_rule.sum-second-countable» (X := (sp76)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact48 : ¬(BaireSpace (sp13)) :=
  propLogic32 _ _ _ Shared03.fact730 («conditional_rule.sum-baire» (X := (sp76)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact49 : T0Space (sp13) :=
  propLogic83 _ _ _ Shared03.fact255 Shared03.fact761 («conditional_rule.sum-t0» (X := (sp76)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact50 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic27 _ _ _ Shared01.fact1250 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact51 : ¬(T1Space (sp29)) :=
  propLogic27 _ _ _ Shared01.fact1253 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact52 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic27 _ _ _ Shared00.fact1190 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact53 : ¬(T2Space (sp29)) :=
  propLogic27 _ _ _ Shared00.fact1196 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact54 : ¬(TopologyByExample.DSpace (sp29)) :=
  propLogic27 _ _ _ Shared02.fact829 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact55 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic27 _ _ _ Shared02.fact856 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact56 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic27 _ _ _ Shared02.fact857 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact57 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic27 _ _ _ Shared00.fact1177 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact58 : TopologyByExample.ScottTopologySpace (sp61) :=
  propLogic83 _ _ _ Shared03.fact1515 Shared03.fact1651 («conditional_rule.sum-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact59 : TopologyByExample.ScottTopologySpace (sp29) :=
  propLogic31 _ _ _ Shared02.fact841 fact58 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact60 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic27 _ _ _ Shared00.fact1179 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact61 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic28 _ _ _ Shared03.fact1478 («conditional_rule.sum-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact62 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic29 _ _ _ fact61 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact63 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  propLogic28 _ _ _ Shared03.fact1492 («conditional_rule.sum-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact64 : ¬(TopologyByExample.CoreCompactSpace (sp29)) :=
  propLogic29 _ _ _ fact63 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact65 : ¬(CompactSpace (sp29)) :=
  propLogic27 _ _ _ Shared00.fact1183 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact66 : ¬(LocallyCompactSpace (sp61)) :=
  propLogic28 _ _ _ Shared03.fact1493 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact67 : ¬(LocallyCompactSpace (sp29)) :=
  propLogic29 _ _ _ fact66 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact68 : ¬(PrespectralSpace (sp29)) :=
  propLogic27 _ _ _ Shared00.fact1178 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact69 : ¬(TopologyByExample.CoherentSpace (sp61)) :=
  propLogic32 _ _ _ Shared03.fact387 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact70 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic29 _ _ _ fact69 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact71 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic27 _ _ _ Shared00.fact1191 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact72 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic27 _ _ _ Shared00.fact1197 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact73 : ¬(Finite (sp29)) :=
  propLogic27 _ _ _ Shared00.fact1187 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact74 : ¬(Countable (sp29)) :=
  propLogic27 _ _ _ Shared00.fact1176 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact75 : ¬(FirstCountableTopology (sp61)) :=
  propLogic28 _ _ _ Shared03.fact1472 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact76 : ¬(FirstCountableTopology (sp29)) :=
  propLogic29 _ _ _ fact75 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact77 : ¬(SecondCountableTopology (sp61)) :=
  propLogic28 _ _ _ Shared03.fact1477 («conditional_rule.sum-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact78 : ¬(SecondCountableTopology (sp29)) :=
  propLogic29 _ _ _ fact77 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact79 : ¬(BaireSpace (sp29)) :=
  propLogic27 _ _ _ Shared01.fact1237 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact80 : T0Space (sp61) :=
  propLogic83 _ _ _ Shared03.fact1529 Shared03.fact450 («conditional_rule.sum-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact81 : T0Space (sp29) :=
  propLogic31 _ _ _ Shared02.fact855 fact80 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact82 : ¬(TopologyByExample.TDSpace (sp40)) :=
  propLogic19 _ _ fact2 («conditional_rule.open-extension-t-d» (X := (sp65)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition83 : Nonempty (sp65) := by
  have h209 : Nonempty TopologyByExample.Telophase := condition0
  let : Nonempty TopologyByExample.Telophase := h209
  have h210 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h210
  have h208 : Nonempty (sp65) := inferInstance
  exact h208
private theorem fact84 : ¬(T1Space (sp40)) :=
  have _h211 : Nonempty (sp65) := condition83
  propLogic15 _ («conditional_rule.open-extension-not-t1» (X := (sp65)))
private theorem fact85 : ¬(TopologyByExample.KCSpace (sp40)) :=
  have _h214 : Nonempty (sp65) := condition83
  propLogic15 _ («conditional_rule.open-extension-not-kc-space» (X := (sp65)))
private theorem fact86 : ¬(T2Space (sp40)) :=
  have _h217 : Nonempty (sp65) := condition83
  propLogic15 _ («conditional_rule.open-extension-not-t2» (X := (sp65)))
private theorem fact87 : TopologyByExample.DSpace (sp40) :=
  propLogic6 _ _ fact6 («conditional_rule.open-extension-d-space» (X := (sp65)))
private theorem fact88 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic19 _ _ fact7 («conditional_rule.open-extension-well-filtered» (X := (sp65)))
private theorem fact89 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic19 _ _ fact8 («conditional_rule.open-extension-sober» (X := (sp65)))
private theorem fact90 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic19 _ _ fact9 («conditional_rule.open-extension-alexandrov» (X := (sp65)))
private theorem fact91 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic19 _ _ fact10 («conditional_rule.open-extension-scott» (X := (sp65)))
private theorem fact92 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic19 _ _ fact11 («conditional_rule.open-extension-b-space» (X := (sp65)))
private theorem fact93 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic19 _ _ fact12 («conditional_rule.open-extension-c-space» (X := (sp65)))
private theorem fact94 : ¬(TopologyByExample.CoreCompactSpace (sp40)) :=
  propLogic19 _ _ fact13 («conditional_rule.open-extension-core-compact» (X := (sp65)))
private theorem fact95 : CompactSpace (sp40) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp65)))
private theorem fact96 : ¬(LocallyCompactSpace (sp40)) :=
  propLogic19 _ _ fact15 («conditional_rule.open-extension-locally-compact» (X := (sp65)))
private theorem fact97 : ¬(PrespectralSpace (sp40)) :=
  propLogic19 _ _ fact16 («conditional_rule.open-extension-compact-open-basis» (X := (sp65)))
private theorem fact98 : ¬(TopologyByExample.CoherentSpace (sp40)) :=
  propLogic19 _ _ fact17 («conditional_rule.open-extension-coherent» (X := (sp65)))
private theorem fact99 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic19 _ _ fact18 («conditional_rule.open-extension-noetherian» (X := (sp65)))
private theorem fact100 : ¬(ZeroDimensionalSpace (sp40)) :=
  have _h246 : Nonempty (sp65) := condition83
  propLogic15 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp65)))
private theorem fact101 : ¬(Finite (sp40)) :=
  propLogic19 _ _ fact20 («conditional_rule.open-extension-finite» (X := (sp65)))
private theorem fact102 : ¬(Countable (sp40)) :=
  propLogic19 _ _ fact21 («conditional_rule.open-extension-countable» (X := (sp65)))
private theorem fact103 : ¬(FirstCountableTopology (sp40)) :=
  propLogic19 _ _ fact22 («conditional_rule.open-extension-first-countable» (X := (sp65)))
private theorem fact104 : ¬(SecondCountableTopology (sp40)) :=
  propLogic19 _ _ fact23 («conditional_rule.open-extension-second-countable» (X := (sp65)))
private theorem fact105 : ¬(BaireSpace (sp40)) :=
  propLogic19 _ _ fact24 («conditional_rule.open-extension-baire» (X := (sp65)))
private theorem fact106 : T0Space (sp40) :=
  propLogic6 _ _ fact25 («conditional_rule.open-extension-t0» (X := (sp65)))
private theorem fact107 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic19 _ _ fact50 («conditional_rule.open-extension-t-d» (X := (sp29)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition108 : Nonempty TopologyByExample.RealScottSpace := by
  have h264 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  exact h264
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition109 : Nonempty (sp29) := by
  have h265 : Nonempty TopologyByExample.RealScottSpace := condition108
  let : Nonempty TopologyByExample.RealScottSpace := h265
  have h263 : Nonempty (sp29) := inferInstance
  exact h263
private theorem fact110 : ¬(T1Space (sp7)) :=
  have _h266 : Nonempty (sp29) := condition109
  propLogic15 _ («conditional_rule.open-extension-not-t1» (X := (sp29)))
private theorem fact111 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have _h269 : Nonempty (sp29) := condition109
  propLogic15 _ («conditional_rule.open-extension-not-kc-space» (X := (sp29)))
private theorem fact112 : ¬(T2Space (sp7)) :=
  have _h272 : Nonempty (sp29) := condition109
  propLogic15 _ («conditional_rule.open-extension-not-t2» (X := (sp29)))
private theorem fact113 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic19 _ _ fact54 («conditional_rule.open-extension-d-space» (X := (sp29)))
private theorem fact114 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic19 _ _ fact55 («conditional_rule.open-extension-well-filtered» (X := (sp29)))
private theorem fact115 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic19 _ _ fact56 («conditional_rule.open-extension-sober» (X := (sp29)))
private theorem fact116 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic19 _ _ fact57 («conditional_rule.open-extension-alexandrov» (X := (sp29)))
private theorem fact117 : TopologyByExample.ScottTopologySpace (sp7) :=
  propLogic6 _ _ fact59 («conditional_rule.open-extension-scott» (X := (sp29)))
private theorem fact118 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic19 _ _ fact60 («conditional_rule.open-extension-b-space» (X := (sp29)))
private theorem fact119 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic19 _ _ fact62 («conditional_rule.open-extension-c-space» (X := (sp29)))
private theorem fact120 : ¬(TopologyByExample.CoreCompactSpace (sp7)) :=
  propLogic19 _ _ fact64 («conditional_rule.open-extension-core-compact» (X := (sp29)))
private theorem fact121 : CompactSpace (sp7) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp29)))
private theorem fact122 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic19 _ _ fact67 («conditional_rule.open-extension-locally-compact» (X := (sp29)))
private theorem fact123 : ¬(PrespectralSpace (sp7)) :=
  propLogic19 _ _ fact68 («conditional_rule.open-extension-compact-open-basis» (X := (sp29)))
private theorem fact124 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic19 _ _ fact70 («conditional_rule.open-extension-coherent» (X := (sp29)))
private theorem fact125 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic19 _ _ fact71 («conditional_rule.open-extension-noetherian» (X := (sp29)))
private theorem fact126 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h301 : Nonempty (sp29) := condition109
  propLogic15 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp29)))
private theorem fact127 : ¬(Finite (sp7)) :=
  propLogic19 _ _ fact73 («conditional_rule.open-extension-finite» (X := (sp29)))
private theorem fact128 : ¬(Countable (sp7)) :=
  propLogic19 _ _ fact74 («conditional_rule.open-extension-countable» (X := (sp29)))
private theorem fact129 : ¬(FirstCountableTopology (sp7)) :=
  propLogic19 _ _ fact76 («conditional_rule.open-extension-first-countable» (X := (sp29)))
private theorem fact130 : ¬(SecondCountableTopology (sp7)) :=
  propLogic19 _ _ fact78 («conditional_rule.open-extension-second-countable» (X := (sp29)))
private theorem fact131 : ¬(BaireSpace (sp7)) :=
  propLogic19 _ _ fact79 («conditional_rule.open-extension-baire» (X := (sp29)))
private theorem fact132 : T0Space (sp7) :=
  propLogic6 _ _ fact81 («conditional_rule.open-extension-t0» (X := (sp29)))
private theorem fact133 : TopologyByExample.TDSpace ((sp76) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic21 _ _ _ Shared03.fact197 Shared03.fact782 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp76)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact134 : T1Space ((sp76) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic21 _ _ _ Shared03.fact196 Shared03.fact14 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (sp76)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact135 : ¬(TopologyByExample.TDSpace (sp74)) :=
  propLogic17 _ _ _ Shared03.fact1525 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact136 : ¬(T1Space (sp74)) :=
  propLogic17 _ _ _ Shared01.fact600 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact137 : ¬(TopologyByExample.KCSpace (sp74)) :=
  propLogic17 _ _ _ Shared01.fact594 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact138 : ¬(T2Space (sp74)) :=
  propLogic17 _ _ _ Shared01.fact601 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact139 : TopologyByExample.DSpace (sp74) :=
  propLogic87 _ _ _ Shared03.fact1626 Shared03.fact1516 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact140 : ¬(TopologyByExample.WellFilteredSpace (sp74)) :=
  propLogic17 _ _ _ Shared03.fact1521 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact141 : ¬(TopologyByExample.SoberSpace (sp74)) :=
  propLogic17 _ _ _ Shared03.fact1522 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact142 : ¬(AlexandrovDiscrete (sp74)) :=
  propLogic17 _ _ _ Shared03.fact1473 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact143 : ¬(TopologyByExample.ScottTopologySpace (sp74)) :=
  propLogic22 _ _ _ Shared02.fact257 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact144 : ¬(TopologyByExample.BSpace (sp74)) :=
  propLogic17 _ _ _ Shared03.fact1479 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact145 : ¬(TopologyByExample.CSpace (sp74)) :=
  propLogic17 _ _ _ Shared03.fact1478 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact146 : ¬(TopologyByExample.CoreCompactSpace (sp74)) :=
  propLogic17 _ _ _ Shared03.fact1492 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact147 : ¬(CompactSpace (sp74)) :=
  propLogic17 _ _ _ Shared03.fact1510 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact148 : ¬(LocallyCompactSpace (sp74)) :=
  propLogic17 _ _ _ Shared03.fact1493 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact149 : ¬(PrespectralSpace (sp74)) :=
  propLogic17 _ _ _ Shared03.fact1494 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact150 : TopologyByExample.CoherentSpace (sp74) :=
  propLogic87 _ _ _ Shared00.fact766 Shared03.fact1489 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact151 : ¬(TopologicalSpace.NoetherianSpace (sp74)) :=
  propLogic17 _ _ _ Shared03.fact1511 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact152 : ¬(ZeroDimensionalSpace (sp74)) :=
  propLogic17 _ _ _ Shared01.fact603 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact153 : ¬(Finite (sp74)) :=
  propLogic17 _ _ _ Shared03.fact1503 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact154 : ¬(Countable (sp74)) :=
  propLogic22 _ _ _ Shared03.fact1620 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact155 : ¬(FirstCountableTopology (sp74)) :=
  propLogic17 _ _ _ Shared03.fact1472 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact156 : ¬(SecondCountableTopology (sp74)) :=
  propLogic17 _ _ _ Shared03.fact1477 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact157 : ¬(BaireSpace (sp74)) :=
  propLogic17 _ _ _ Shared01.fact585 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact158 : T0Space (sp74) :=
  propLogic87 _ _ _ Shared03.fact1643 Shared03.fact1529 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact159 : ¬(TopologyByExample.TDSpace (sp59)) :=
  propLogic17 _ _ _ Shared03.fact1525 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact160 : ¬(T1Space (sp59)) :=
  propLogic17 _ _ _ Shared01.fact600 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact161 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic17 _ _ _ Shared01.fact594 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact162 : ¬(T2Space (sp59)) :=
  propLogic17 _ _ _ Shared01.fact601 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact163 : ¬(TopologyByExample.DSpace (sp59)) :=
  propLogic22 _ _ _ Shared02.fact829 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact164 : ¬(TopologyByExample.WellFilteredSpace (sp59)) :=
  propLogic17 _ _ _ Shared03.fact1521 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact165 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  propLogic17 _ _ _ Shared03.fact1522 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact166 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic17 _ _ _ Shared03.fact1473 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact167 : TopologyByExample.ScottTopologySpace (sp59) :=
  propLogic87 _ _ _ Shared02.fact841 Shared03.fact1515 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact168 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic17 _ _ _ Shared03.fact1479 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact169 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic17 _ _ _ Shared03.fact1478 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact170 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  propLogic17 _ _ _ Shared03.fact1492 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact171 : ¬(CompactSpace (sp59)) :=
  propLogic17 _ _ _ Shared03.fact1510 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact172 : ¬(LocallyCompactSpace (sp59)) :=
  propLogic17 _ _ _ Shared03.fact1493 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact173 : ¬(PrespectralSpace (sp59)) :=
  propLogic17 _ _ _ Shared03.fact1494 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact174 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic87 _ _ _ Shared02.fact868 Shared03.fact1489 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact175 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic17 _ _ _ Shared03.fact1511 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact176 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic17 _ _ _ Shared01.fact603 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact177 : ¬(Finite (sp59)) :=
  propLogic17 _ _ _ Shared03.fact1503 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact178 : ¬(Countable (sp59)) :=
  propLogic22 _ _ _ Shared00.fact1176 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact179 : ¬(FirstCountableTopology (sp59)) :=
  propLogic17 _ _ _ Shared03.fact1472 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact180 : ¬(SecondCountableTopology (sp59)) :=
  propLogic17 _ _ _ Shared03.fact1477 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact181 : ¬(BaireSpace (sp59)) :=
  propLogic17 _ _ _ Shared01.fact585 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact182 : T0Space (sp59) :=
  propLogic87 _ _ _ Shared02.fact855 Shared03.fact1529 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact183 : ¬(TopologyByExample.TDSpace (sp55)) :=
  propLogic19 _ _ fact135 («conditional_rule.open-extension-t-d» (X := (sp74)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition184 : Nonempty ℝ := by
  have h420 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h420
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition185 : Nonempty (ℝ × ℝ) := by
  have h421 : Nonempty ℝ := condition184
  let : Nonempty ℝ := h421
  have h422 : Nonempty ℝ := condition184
  let : Nonempty ℝ := h422
  have h419 : Nonempty (ℝ × ℝ) := inferInstance
  exact h419
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition186 : Nonempty (sp74) := by
  have h423 : Nonempty (ℝ × ℝ) := condition185
  let : Nonempty (ℝ × ℝ) := h423
  have h418 : Nonempty (sp74) := inferInstance
  exact h418
private theorem fact187 : ¬(T1Space (sp55)) :=
  have _h424 : Nonempty (sp74) := condition186
  propLogic15 _ («conditional_rule.open-extension-not-t1» (X := (sp74)))
private theorem fact188 : ¬(TopologyByExample.KCSpace (sp55)) :=
  have _h427 : Nonempty (sp74) := condition186
  propLogic15 _ («conditional_rule.open-extension-not-kc-space» (X := (sp74)))
private theorem fact189 : ¬(T2Space (sp55)) :=
  have _h430 : Nonempty (sp74) := condition186
  propLogic15 _ («conditional_rule.open-extension-not-t2» (X := (sp74)))
private theorem fact190 : TopologyByExample.DSpace (sp55) :=
  propLogic6 _ _ fact139 («conditional_rule.open-extension-d-space» (X := (sp74)))
private theorem fact191 : ¬(TopologyByExample.WellFilteredSpace (sp55)) :=
  propLogic19 _ _ fact140 («conditional_rule.open-extension-well-filtered» (X := (sp74)))
private theorem fact192 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic19 _ _ fact141 («conditional_rule.open-extension-sober» (X := (sp74)))
private theorem fact193 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic19 _ _ fact142 («conditional_rule.open-extension-alexandrov» (X := (sp74)))
private theorem fact194 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic19 _ _ fact143 («conditional_rule.open-extension-scott» (X := (sp74)))
private theorem fact195 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic19 _ _ fact144 («conditional_rule.open-extension-b-space» (X := (sp74)))
private theorem fact196 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic19 _ _ fact145 («conditional_rule.open-extension-c-space» (X := (sp74)))
private theorem fact197 : ¬(TopologyByExample.CoreCompactSpace (sp55)) :=
  propLogic19 _ _ fact146 («conditional_rule.open-extension-core-compact» (X := (sp74)))
private theorem fact198 : CompactSpace (sp55) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp74)))
private theorem fact199 : ¬(LocallyCompactSpace (sp55)) :=
  propLogic19 _ _ fact148 («conditional_rule.open-extension-locally-compact» (X := (sp74)))
private theorem fact200 : ¬(PrespectralSpace (sp55)) :=
  propLogic19 _ _ fact149 («conditional_rule.open-extension-compact-open-basis» (X := (sp74)))
private theorem fact201 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic6 _ _ fact150 («conditional_rule.open-extension-coherent» (X := (sp74)))
private theorem fact202 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic19 _ _ fact151 («conditional_rule.open-extension-noetherian» (X := (sp74)))
private theorem fact203 : ¬(ZeroDimensionalSpace (sp55)) :=
  have _h459 : Nonempty (sp74) := condition186
  propLogic15 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp74)))
private theorem fact204 : ¬(Finite (sp55)) :=
  propLogic19 _ _ fact153 («conditional_rule.open-extension-finite» (X := (sp74)))
private theorem fact205 : ¬(Countable (sp55)) :=
  propLogic19 _ _ fact154 («conditional_rule.open-extension-countable» (X := (sp74)))
private theorem fact206 : ¬(FirstCountableTopology (sp55)) :=
  propLogic19 _ _ fact155 («conditional_rule.open-extension-first-countable» (X := (sp74)))
private theorem fact207 : ¬(SecondCountableTopology (sp55)) :=
  propLogic19 _ _ fact156 («conditional_rule.open-extension-second-countable» (X := (sp74)))
private theorem fact208 : ¬(BaireSpace (sp55)) :=
  propLogic19 _ _ fact157 («conditional_rule.open-extension-baire» (X := (sp74)))
private theorem fact209 : T0Space (sp55) :=
  propLogic6 _ _ fact158 («conditional_rule.open-extension-t0» (X := (sp74)))
private theorem fact210 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic19 _ _ fact159 («conditional_rule.open-extension-t-d» (X := (sp59)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition211 : Nonempty (sp59) := by
  have h477 : Nonempty TopologyByExample.RealScottSpace := condition108
  let : Nonempty TopologyByExample.RealScottSpace := h477
  have h476 : Nonempty (sp59) := inferInstance
  exact h476
private theorem fact212 : ¬(T1Space (sp33)) :=
  have _h478 : Nonempty (sp59) := condition211
  propLogic15 _ («conditional_rule.open-extension-not-t1» (X := (sp59)))
private theorem fact213 : ¬(TopologyByExample.KCSpace (sp33)) :=
  have _h481 : Nonempty (sp59) := condition211
  propLogic15 _ («conditional_rule.open-extension-not-kc-space» (X := (sp59)))
private theorem fact214 : ¬(T2Space (sp33)) :=
  have _h484 : Nonempty (sp59) := condition211
  propLogic15 _ («conditional_rule.open-extension-not-t2» (X := (sp59)))
private theorem fact215 : ¬(TopologyByExample.DSpace (sp33)) :=
  propLogic19 _ _ fact163 («conditional_rule.open-extension-d-space» (X := (sp59)))
private theorem fact216 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic19 _ _ fact164 («conditional_rule.open-extension-well-filtered» (X := (sp59)))
private theorem fact217 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic19 _ _ fact165 («conditional_rule.open-extension-sober» (X := (sp59)))
private theorem fact218 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic19 _ _ fact166 («conditional_rule.open-extension-alexandrov» (X := (sp59)))
private theorem fact219 : TopologyByExample.ScottTopologySpace (sp33) :=
  propLogic6 _ _ fact167 («conditional_rule.open-extension-scott» (X := (sp59)))
private theorem fact220 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic19 _ _ fact168 («conditional_rule.open-extension-b-space» (X := (sp59)))
private theorem fact221 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic19 _ _ fact169 («conditional_rule.open-extension-c-space» (X := (sp59)))
private theorem fact222 : ¬(TopologyByExample.CoreCompactSpace (sp33)) :=
  propLogic19 _ _ fact170 («conditional_rule.open-extension-core-compact» (X := (sp59)))
private theorem fact223 : CompactSpace (sp33) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp59)))
private theorem fact224 : ¬(LocallyCompactSpace (sp33)) :=
  propLogic19 _ _ fact172 («conditional_rule.open-extension-locally-compact» (X := (sp59)))
private theorem fact225 : ¬(PrespectralSpace (sp33)) :=
  propLogic19 _ _ fact173 («conditional_rule.open-extension-compact-open-basis» (X := (sp59)))
private theorem fact226 : TopologyByExample.CoherentSpace (sp33) :=
  propLogic6 _ _ fact174 («conditional_rule.open-extension-coherent» (X := (sp59)))
private theorem fact227 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic19 _ _ fact175 («conditional_rule.open-extension-noetherian» (X := (sp59)))
private theorem fact228 : ¬(ZeroDimensionalSpace (sp33)) :=
  have _h513 : Nonempty (sp59) := condition211
  propLogic15 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp59)))
private theorem fact229 : ¬(Finite (sp33)) :=
  propLogic19 _ _ fact177 («conditional_rule.open-extension-finite» (X := (sp59)))
private theorem fact230 : ¬(Countable (sp33)) :=
  propLogic19 _ _ fact178 («conditional_rule.open-extension-countable» (X := (sp59)))
private theorem fact231 : ¬(FirstCountableTopology (sp33)) :=
  propLogic19 _ _ fact179 («conditional_rule.open-extension-first-countable» (X := (sp59)))
private theorem fact232 : ¬(SecondCountableTopology (sp33)) :=
  propLogic19 _ _ fact180 («conditional_rule.open-extension-second-countable» (X := (sp59)))
private theorem fact233 : ¬(BaireSpace (sp33)) :=
  propLogic19 _ _ fact181 («conditional_rule.open-extension-baire» (X := (sp59)))
private theorem fact234 : T0Space (sp33) :=
  propLogic6 _ _ fact182 («conditional_rule.open-extension-t0» (X := (sp59)))
private theorem fact235 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic22 _ _ _ Shared03.fact1525 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact236 : ¬(T1Space (sp30)) :=
  propLogic22 _ _ _ Shared01.fact600 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact237 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic22 _ _ _ Shared01.fact594 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact238 : ¬(T2Space (sp30)) :=
  propLogic22 _ _ _ Shared01.fact601 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact239 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic17 _ _ _ Shared03.fact1650 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact240 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic22 _ _ _ Shared03.fact1521 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact241 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic22 _ _ _ Shared03.fact1522 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact242 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic22 _ _ _ Shared03.fact1473 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact243 : TopologyByExample.ScottTopologySpace (sp30) :=
  propLogic87 _ _ _ Shared03.fact1515 Shared03.fact1652 («conditional_rule.sum-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact244 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic22 _ _ _ Shared03.fact1479 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact245 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic22 _ _ _ Shared03.fact1478 («conditional_rule.sum-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact246 : ¬(TopologyByExample.CoreCompactSpace (sp30)) :=
  propLogic22 _ _ _ Shared03.fact1492 («conditional_rule.sum-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact247 : ¬(CompactSpace (sp30)) :=
  propLogic22 _ _ _ Shared03.fact1510 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact248 : ¬(LocallyCompactSpace (sp30)) :=
  propLogic22 _ _ _ Shared03.fact1493 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact249 : ¬(PrespectralSpace (sp30)) :=
  propLogic22 _ _ _ Shared03.fact1494 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact250 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic17 _ _ _ Shared03.fact1648 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact251 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic22 _ _ _ Shared03.fact1511 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact252 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic22 _ _ _ Shared01.fact603 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact253 : ¬(Finite (sp30)) :=
  propLogic22 _ _ _ Shared03.fact1503 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact254 : Countable (sp30) :=
  propLogic87 _ _ _ Shared03.fact1476 Shared03.fact1649 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact255 : ¬(FirstCountableTopology (sp30)) :=
  propLogic22 _ _ _ Shared03.fact1472 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact256 : ¬(SecondCountableTopology (sp30)) :=
  propLogic22 _ _ _ Shared03.fact1477 («conditional_rule.sum-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact257 : ¬(BaireSpace (sp30)) :=
  propLogic22 _ _ _ Shared01.fact585 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact258 : T0Space (sp30) :=
  propLogic87 _ _ _ Shared03.fact1529 Shared03.fact1653 («conditional_rule.sum-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact259 : ¬(TopologyByExample.TDSpace (sp61)) :=
  propLogic28 _ _ _ Shared03.fact1525 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact260 : ¬(T1Space (sp61)) :=
  propLogic28 _ _ _ Shared01.fact600 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact261 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic28 _ _ _ Shared01.fact594 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact262 : ¬(T2Space (sp61)) :=
  propLogic28 _ _ _ Shared01.fact601 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact263 : TopologyByExample.DSpace (sp61) :=
  propLogic83 _ _ _ Shared03.fact1516 Shared03.fact1147 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact264 : ¬(TopologyByExample.WellFilteredSpace (sp61)) :=
  propLogic28 _ _ _ Shared03.fact1521 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact265 : ¬(TopologyByExample.SoberSpace (sp61)) :=
  propLogic28 _ _ _ Shared03.fact1522 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact266 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic28 _ _ _ Shared03.fact1473 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact267 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic28 _ _ _ Shared03.fact1479 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact268 : ¬(CompactSpace (sp61)) :=
  propLogic28 _ _ _ Shared03.fact1510 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact269 : ¬(PrespectralSpace (sp61)) :=
  propLogic28 _ _ _ Shared03.fact1494 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact270 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic28 _ _ _ Shared03.fact1511 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact271 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic28 _ _ _ Shared01.fact603 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact272 : ¬(Finite (sp61)) :=
  propLogic28 _ _ _ Shared03.fact1503 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact273 : Countable (sp61) :=
  propLogic83 _ _ _ Shared03.fact1476 Shared03.fact408 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact274 : ¬(BaireSpace (sp61)) :=
  propLogic28 _ _ _ Shared01.fact585 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact275 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic19 _ _ fact235 («conditional_rule.open-extension-t-d» (X := (sp30)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition276 : Nonempty (sp30) := by
  have h611 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h611
  have h610 : Nonempty (sp30) := inferInstance
  exact h610
private theorem fact277 : ¬(T1Space (sp8)) :=
  have _h612 : Nonempty (sp30) := condition276
  propLogic15 _ («conditional_rule.open-extension-not-t1» (X := (sp30)))
private theorem fact278 : ¬(TopologyByExample.KCSpace (sp8)) :=
  have _h615 : Nonempty (sp30) := condition276
  propLogic15 _ («conditional_rule.open-extension-not-kc-space» (X := (sp30)))
private theorem fact279 : ¬(T2Space (sp8)) :=
  have _h618 : Nonempty (sp30) := condition276
  propLogic15 _ («conditional_rule.open-extension-not-t2» (X := (sp30)))
private theorem fact280 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic19 _ _ fact239 («conditional_rule.open-extension-d-space» (X := (sp30)))
private theorem fact281 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic19 _ _ fact240 («conditional_rule.open-extension-well-filtered» (X := (sp30)))
private theorem fact282 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic19 _ _ fact241 («conditional_rule.open-extension-sober» (X := (sp30)))
private theorem fact283 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic19 _ _ fact242 («conditional_rule.open-extension-alexandrov» (X := (sp30)))
private theorem fact284 : TopologyByExample.ScottTopologySpace (sp8) :=
  propLogic6 _ _ fact243 («conditional_rule.open-extension-scott» (X := (sp30)))
private theorem fact285 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic19 _ _ fact244 («conditional_rule.open-extension-b-space» (X := (sp30)))
private theorem fact286 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic19 _ _ fact245 («conditional_rule.open-extension-c-space» (X := (sp30)))
private theorem fact287 : ¬(TopologyByExample.CoreCompactSpace (sp8)) :=
  propLogic19 _ _ fact246 («conditional_rule.open-extension-core-compact» (X := (sp30)))
private theorem fact288 : CompactSpace (sp8) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp30)))
private theorem fact289 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic19 _ _ fact248 («conditional_rule.open-extension-locally-compact» (X := (sp30)))
private theorem fact290 : ¬(PrespectralSpace (sp8)) :=
  propLogic19 _ _ fact249 («conditional_rule.open-extension-compact-open-basis» (X := (sp30)))
private theorem fact291 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic19 _ _ fact250 («conditional_rule.open-extension-coherent» (X := (sp30)))
private theorem fact292 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic19 _ _ fact251 («conditional_rule.open-extension-noetherian» (X := (sp30)))
private theorem fact293 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h647 : Nonempty (sp30) := condition276
  propLogic15 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp30)))
private theorem fact294 : ¬(Finite (sp8)) :=
  propLogic19 _ _ fact253 («conditional_rule.open-extension-finite» (X := (sp30)))
private theorem fact295 : Countable (sp8) :=
  propLogic6 _ _ fact254 («conditional_rule.open-extension-countable» (X := (sp30)))
private theorem fact296 : ¬(FirstCountableTopology (sp8)) :=
  propLogic19 _ _ fact255 («conditional_rule.open-extension-first-countable» (X := (sp30)))
private theorem fact297 : ¬(SecondCountableTopology (sp8)) :=
  propLogic19 _ _ fact256 («conditional_rule.open-extension-second-countable» (X := (sp30)))
private theorem fact298 : ¬(BaireSpace (sp8)) :=
  propLogic19 _ _ fact257 («conditional_rule.open-extension-baire» (X := (sp30)))
private theorem fact299 : T0Space (sp8) :=
  propLogic6 _ _ fact258 («conditional_rule.open-extension-t0» (X := (sp30)))
private theorem fact300 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic19 _ _ fact259 («conditional_rule.open-extension-t-d» (X := (sp61)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition301 : Nonempty (sp61) := by
  have h665 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h665
  have h664 : Nonempty (sp61) := inferInstance
  exact h664
private theorem fact302 : ¬(T1Space (sp35)) :=
  have _h666 : Nonempty (sp61) := condition301
  propLogic15 _ («conditional_rule.open-extension-not-t1» (X := (sp61)))
private theorem fact303 : ¬(TopologyByExample.KCSpace (sp35)) :=
  have _h669 : Nonempty (sp61) := condition301
  propLogic15 _ («conditional_rule.open-extension-not-kc-space» (X := (sp61)))
private theorem fact304 : ¬(T2Space (sp35)) :=
  have _h672 : Nonempty (sp61) := condition301
  propLogic15 _ («conditional_rule.open-extension-not-t2» (X := (sp61)))
private theorem fact305 : TopologyByExample.DSpace (sp35) :=
  propLogic6 _ _ fact263 («conditional_rule.open-extension-d-space» (X := (sp61)))
private theorem fact306 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic19 _ _ fact264 («conditional_rule.open-extension-well-filtered» (X := (sp61)))
private theorem fact307 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic19 _ _ fact265 («conditional_rule.open-extension-sober» (X := (sp61)))
private theorem fact308 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic19 _ _ fact266 («conditional_rule.open-extension-alexandrov» (X := (sp61)))
private theorem fact309 : TopologyByExample.ScottTopologySpace (sp35) :=
  propLogic6 _ _ fact58 («conditional_rule.open-extension-scott» (X := (sp61)))
private theorem fact310 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic19 _ _ fact267 («conditional_rule.open-extension-b-space» (X := (sp61)))
private theorem fact311 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic19 _ _ fact61 («conditional_rule.open-extension-c-space» (X := (sp61)))
private theorem fact312 : ¬(TopologyByExample.CoreCompactSpace (sp35)) :=
  propLogic19 _ _ fact63 («conditional_rule.open-extension-core-compact» (X := (sp61)))
private theorem fact313 : CompactSpace (sp35) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp61)))
private theorem fact314 : ¬(LocallyCompactSpace (sp35)) :=
  propLogic19 _ _ fact66 («conditional_rule.open-extension-locally-compact» (X := (sp61)))
private theorem fact315 : ¬(PrespectralSpace (sp35)) :=
  propLogic19 _ _ fact269 («conditional_rule.open-extension-compact-open-basis» (X := (sp61)))
private theorem fact316 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic19 _ _ fact69 («conditional_rule.open-extension-coherent» (X := (sp61)))
private theorem fact317 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic19 _ _ fact270 («conditional_rule.open-extension-noetherian» (X := (sp61)))
private theorem fact318 : ¬(ZeroDimensionalSpace (sp35)) :=
  have _h701 : Nonempty (sp61) := condition301
  propLogic15 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp61)))
private theorem fact319 : ¬(Finite (sp35)) :=
  propLogic19 _ _ fact272 («conditional_rule.open-extension-finite» (X := (sp61)))
private theorem fact320 : Countable (sp35) :=
  propLogic6 _ _ fact273 («conditional_rule.open-extension-countable» (X := (sp61)))
private theorem fact321 : ¬(FirstCountableTopology (sp35)) :=
  propLogic19 _ _ fact75 («conditional_rule.open-extension-first-countable» (X := (sp61)))
private theorem fact322 : ¬(SecondCountableTopology (sp35)) :=
  propLogic19 _ _ fact77 («conditional_rule.open-extension-second-countable» (X := (sp61)))
private theorem fact323 : ¬(BaireSpace (sp35)) :=
  propLogic19 _ _ fact274 («conditional_rule.open-extension-baire» (X := (sp61)))
private theorem fact324 : T0Space (sp35) :=
  propLogic6 _ _ fact80 («conditional_rule.open-extension-t0» (X := (sp61)))
private theorem fact325 : ¬(TopologyByExample.TDSpace (sp75)) :=
  propLogic17 _ _ _ Shared03.fact1525 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact326 : ¬(T1Space (sp75)) :=
  propLogic17 _ _ _ Shared01.fact600 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact327 : ¬(TopologyByExample.KCSpace (sp75)) :=
  propLogic17 _ _ _ Shared01.fact594 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact328 : ¬(T2Space (sp75)) :=
  propLogic17 _ _ _ Shared01.fact601 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact329 : TopologyByExample.DSpace (sp75) :=
  propLogic87 _ _ _ Shared01.fact1338 Shared03.fact1516 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact330 : ¬(TopologyByExample.WellFilteredSpace (sp75)) :=
  propLogic17 _ _ _ Shared03.fact1521 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact331 : ¬(TopologyByExample.SoberSpace (sp75)) :=
  propLogic17 _ _ _ Shared03.fact1522 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact332 : ¬(AlexandrovDiscrete (sp75)) :=
  propLogic17 _ _ _ Shared03.fact1473 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact333 : ¬(TopologyByExample.ScottTopologySpace (sp75)) :=
  propLogic22 _ _ _ Shared01.fact1369 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact334 : ¬(TopologyByExample.BSpace (sp75)) :=
  propLogic17 _ _ _ Shared03.fact1479 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact335 : ¬(TopologyByExample.CSpace (sp75)) :=
  propLogic17 _ _ _ Shared03.fact1478 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact336 : ¬(TopologyByExample.CoreCompactSpace (sp75)) :=
  propLogic17 _ _ _ Shared03.fact1492 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact337 : ¬(CompactSpace (sp75)) :=
  propLogic17 _ _ _ Shared03.fact1510 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact338 : ¬(LocallyCompactSpace (sp75)) :=
  propLogic17 _ _ _ Shared03.fact1493 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact339 : ¬(PrespectralSpace (sp75)) :=
  propLogic17 _ _ _ Shared03.fact1494 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact340 : TopologyByExample.CoherentSpace (sp75) :=
  propLogic87 _ _ _ Shared01.fact1360 Shared03.fact1489 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact341 : ¬(TopologicalSpace.NoetherianSpace (sp75)) :=
  propLogic17 _ _ _ Shared03.fact1511 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact342 : ¬(ZeroDimensionalSpace (sp75)) :=
  propLogic17 _ _ _ Shared01.fact603 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact343 : ¬(Finite (sp75)) :=
  propLogic17 _ _ _ Shared03.fact1503 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact344 : Countable (sp75) :=
  propLogic87 _ _ _ Shared03.fact264 Shared03.fact1476 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact345 : ¬(FirstCountableTopology (sp75)) :=
  propLogic17 _ _ _ Shared03.fact1472 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact346 : ¬(SecondCountableTopology (sp75)) :=
  propLogic17 _ _ _ Shared03.fact1477 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact347 : ¬(BaireSpace (sp75)) :=
  propLogic17 _ _ _ Shared01.fact585 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact348 : T0Space (sp75) :=
  propLogic87 _ _ _ Shared02.fact731 Shared03.fact1529 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact349 : T2Space TopologyByExample.KirchSpace := inferInstance
private theorem fact350 : T1Space TopologyByExample.KirchSpace :=
  propLogic7 _ _ fact349 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KirchSpace)))
private theorem fact351 : TopologyByExample.TDSpace TopologyByExample.KirchSpace :=
  propLogic7 _ _ fact350 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.KirchSpace)))
private theorem fact352 : TopologyByExample.TDSpace (sp70) :=
  propLogic83 _ _ _ Shared03.fact151 fact351 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact353 : T1Space (sp70) :=
  propLogic83 _ _ _ Shared03.fact140 fact350 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact354 : TopologyByExample.KCSpace TopologyByExample.KirchSpace :=
  propLogic7 _ _ fact349 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.KirchSpace)))
private theorem fact355 : TopologyByExample.KCSpace (sp70) :=
  propLogic83 _ _ _ Shared03.fact134 fact354 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact356 : T2Space (sp70) :=
  propLogic83 _ _ _ Shared03.fact133 fact349 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact357 : TopologyByExample.DSpace TopologyByExample.KirchSpace :=
  propLogic7 _ _ fact350 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.KirchSpace)))
private theorem fact358 : TopologyByExample.DSpace (sp70) :=
  propLogic83 _ _ _ Shared03.fact148 fact357 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact359 : TopologyByExample.WellFilteredSpace TopologyByExample.KirchSpace :=
  propLogic5 _ _ fact354 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.KirchSpace)))
private theorem fact360 : TopologyByExample.WellFilteredSpace (sp70) :=
  propLogic83 _ _ _ Shared03.fact153 fact359 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact361 : TopologyByExample.SoberSpace TopologyByExample.KirchSpace :=
  propLogic7 _ _ fact349 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.KirchSpace)))
private theorem fact362 : TopologyByExample.SoberSpace (sp70) :=
  propLogic83 _ _ _ Shared03.fact146 fact361 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact363 : ¬(AlexandrovDiscrete (sp70)) :=
  propLogic28 _ _ _ Shared03.fact123 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact364 : ¬(TopologyByExample.ScottTopologySpace (sp70)) :=
  propLogic28 _ _ _ Shared03.fact152 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact365 : ¬(TopologyByExample.BSpace (sp70)) :=
  propLogic28 _ _ _ Shared03.fact127 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact366 : ¬(TopologyByExample.CSpace (sp70)) :=
  propLogic28 _ _ _ Shared03.fact126 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact367 : ¬(TopologyByExample.CoreCompactSpace (sp70)) :=
  propLogic28 _ _ _ Shared03.fact147 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact368 : ¬(CompactSpace (sp70)) :=
  propLogic28 _ _ _ Shared03.fact143 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact369 : ¬(LocallyCompactSpace (sp70)) :=
  propLogic28 _ _ _ Shared03.fact144 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact370 : ¬(PrespectralSpace (sp70)) :=
  propLogic28 _ _ _ Shared03.fact145 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact371 : TopologyByExample.CoherentSpace TopologyByExample.KirchSpace :=
  propLogic7 _ _ fact354 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.KirchSpace)))
private theorem fact372 : TopologyByExample.CoherentSpace (sp70) :=
  propLogic83 _ _ _ Shared03.fact135 fact371 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact373 : ¬(TopologicalSpace.NoetherianSpace (sp70)) :=
  propLogic28 _ _ _ Shared03.fact150 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact374 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_semiregularSpace
private theorem fact375 : ¬(RegularSpace TopologyByExample.KirchSpace) :=
  propLogic3 _ _ fact374 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.KirchSpace)))
private theorem fact376 : ¬(CompletelyRegularSpace TopologyByExample.KirchSpace) :=
  propLogic3 _ _ fact375 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact377 : ¬(ZeroDimensionalSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact376 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact378 : ¬(ZeroDimensionalSpace (sp70)) :=
  propLogic32 _ _ _ fact377 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact379 : ¬(Finite (sp70)) :=
  propLogic28 _ _ _ Shared03.fact149 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact380 : Countable TopologyByExample.KirchSpace := inferInstance
private theorem fact381 : Countable (sp70) :=
  propLogic83 _ _ _ Shared03.fact124 fact380 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact382 : ¬(FirstCountableTopology (sp70)) :=
  propLogic28 _ _ _ Shared03.fact122 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact383 : ¬(SecondCountableTopology (sp70)) :=
  propLogic28 _ _ _ Shared03.fact125 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact384 : TopologyByExample.LocallyCountableSpace TopologyByExample.KirchSpace :=
  propLogic5 _ _ fact380 (fun _ ↦ «conditional_rule.countable-implies-locally-countable» (X := (TopologyByExample.KirchSpace)))
private theorem fact385 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_hasIsolatedPoint
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition386 : Nonempty TopologyByExample.KirchSpace := by
  have h831 : Nonempty TopologyByExample.KirchSpace := inferInstance
  exact h831
private theorem fact387 : ¬(BaireSpace TopologyByExample.KirchSpace) :=
  have _h832 : Nonempty TopologyByExample.KirchSpace := condition386
  propLogic35 _ _ _ _ fact350 fact384 fact385 (fun _ _ _ ↦ «conditional_rule.baire-locally-countable-t1-implies-isolated-point» (X := (TopologyByExample.KirchSpace)))
private theorem fact388 : ¬(BaireSpace (sp70)) :=
  propLogic32 _ _ _ fact387 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact389 : T0Space TopologyByExample.KirchSpace :=
  propLogic7 _ _ fact350 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KirchSpace)))
private theorem fact390 : T0Space (sp70) :=
  propLogic83 _ _ _ Shared03.fact131 fact389 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact391 : ¬(TopologyByExample.TDSpace (sp60)) :=
  propLogic28 _ _ _ Shared03.fact1525 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact392 : ¬(T1Space (sp60)) :=
  propLogic28 _ _ _ Shared01.fact600 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact393 : ¬(TopologyByExample.KCSpace (sp60)) :=
  propLogic28 _ _ _ Shared01.fact594 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact394 : ¬(T2Space (sp60)) :=
  propLogic28 _ _ _ Shared01.fact601 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact395 : ¬(TopologyByExample.DSpace (sp60)) :=
  propLogic32 _ _ _ Shared03.fact224 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact396 : ¬(TopologyByExample.WellFilteredSpace (sp60)) :=
  propLogic28 _ _ _ Shared03.fact1521 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact397 : ¬(TopologyByExample.SoberSpace (sp60)) :=
  propLogic28 _ _ _ Shared03.fact1522 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact398 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic28 _ _ _ Shared03.fact1473 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact399 : TopologyByExample.ScottTopologySpace (sp60) :=
  propLogic83 _ _ _ Shared03.fact1515 Shared03.fact1348 («conditional_rule.sum-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact400 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic28 _ _ _ Shared03.fact1479 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact401 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic28 _ _ _ Shared03.fact1478 («conditional_rule.sum-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact402 : ¬(TopologyByExample.CoreCompactSpace (sp60)) :=
  propLogic28 _ _ _ Shared03.fact1492 («conditional_rule.sum-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact403 : ¬(CompactSpace (sp60)) :=
  propLogic28 _ _ _ Shared03.fact1510 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact404 : ¬(LocallyCompactSpace (sp60)) :=
  propLogic28 _ _ _ Shared03.fact1493 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact405 : ¬(PrespectralSpace (sp60)) :=
  propLogic28 _ _ _ Shared03.fact1494 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact406 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic83 _ _ _ Shared03.fact1489 Shared03.fact1421 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact407 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic28 _ _ _ Shared03.fact1511 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact408 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic28 _ _ _ Shared01.fact603 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact409 : ¬(Finite (sp60)) :=
  propLogic28 _ _ _ Shared03.fact1503 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact410 : Countable (sp60) :=
  propLogic83 _ _ _ Shared03.fact1476 Shared03.fact243 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact411 : ¬(FirstCountableTopology (sp60)) :=
  propLogic28 _ _ _ Shared03.fact1472 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact412 : ¬(SecondCountableTopology (sp60)) :=
  propLogic28 _ _ _ Shared03.fact1477 («conditional_rule.sum-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact413 : ¬(BaireSpace (sp60)) :=
  propLogic28 _ _ _ Shared01.fact585 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact414 : T0Space (sp60) :=
  propLogic83 _ _ _ Shared03.fact1529 Shared03.fact247 («conditional_rule.sum-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact415 : ¬(TopologyByExample.TDSpace (sp57)) :=
  propLogic19 _ _ fact325 («conditional_rule.open-extension-t-d» (X := (sp75)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition416 : Nonempty ℚ := by
  have h891 : Nonempty ℚ := inferInstance
  exact h891
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition417 : Nonempty (sp75) := by
  have h892 : Nonempty ℚ := condition416
  let : Nonempty ℚ := h892
  have h890 : Nonempty (sp75) := inferInstance
  exact h890
private theorem fact418 : ¬(T1Space (sp57)) :=
  have _h893 : Nonempty (sp75) := condition417
  propLogic15 _ («conditional_rule.open-extension-not-t1» (X := (sp75)))
private theorem fact419 : ¬(TopologyByExample.KCSpace (sp57)) :=
  have _h896 : Nonempty (sp75) := condition417
  propLogic15 _ («conditional_rule.open-extension-not-kc-space» (X := (sp75)))
private theorem fact420 : ¬(T2Space (sp57)) :=
  have _h899 : Nonempty (sp75) := condition417
  propLogic15 _ («conditional_rule.open-extension-not-t2» (X := (sp75)))
private theorem fact421 : TopologyByExample.DSpace (sp57) :=
  propLogic6 _ _ fact329 («conditional_rule.open-extension-d-space» (X := (sp75)))
private theorem fact422 : ¬(TopologyByExample.WellFilteredSpace (sp57)) :=
  propLogic19 _ _ fact330 («conditional_rule.open-extension-well-filtered» (X := (sp75)))
private theorem fact423 : ¬(TopologyByExample.SoberSpace (sp57)) :=
  propLogic19 _ _ fact331 («conditional_rule.open-extension-sober» (X := (sp75)))
private theorem fact424 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic19 _ _ fact332 («conditional_rule.open-extension-alexandrov» (X := (sp75)))
private theorem fact425 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic19 _ _ fact333 («conditional_rule.open-extension-scott» (X := (sp75)))
private theorem fact426 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic19 _ _ fact334 («conditional_rule.open-extension-b-space» (X := (sp75)))
private theorem fact427 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic19 _ _ fact335 («conditional_rule.open-extension-c-space» (X := (sp75)))
private theorem fact428 : ¬(TopologyByExample.CoreCompactSpace (sp57)) :=
  propLogic19 _ _ fact336 («conditional_rule.open-extension-core-compact» (X := (sp75)))
private theorem fact429 : CompactSpace (sp57) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp75)))
private theorem fact430 : ¬(LocallyCompactSpace (sp57)) :=
  propLogic19 _ _ fact338 («conditional_rule.open-extension-locally-compact» (X := (sp75)))
private theorem fact431 : ¬(PrespectralSpace (sp57)) :=
  propLogic19 _ _ fact339 («conditional_rule.open-extension-compact-open-basis» (X := (sp75)))
private theorem fact432 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic6 _ _ fact340 («conditional_rule.open-extension-coherent» (X := (sp75)))
private theorem fact433 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic19 _ _ fact341 («conditional_rule.open-extension-noetherian» (X := (sp75)))
private theorem fact434 : ¬(ZeroDimensionalSpace (sp57)) :=
  have _h928 : Nonempty (sp75) := condition417
  propLogic15 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp75)))
private theorem fact435 : ¬(Finite (sp57)) :=
  propLogic19 _ _ fact343 («conditional_rule.open-extension-finite» (X := (sp75)))
private theorem fact436 : Countable (sp57) :=
  propLogic6 _ _ fact344 («conditional_rule.open-extension-countable» (X := (sp75)))
private theorem fact437 : ¬(FirstCountableTopology (sp57)) :=
  propLogic19 _ _ fact345 («conditional_rule.open-extension-first-countable» (X := (sp75)))
private theorem fact438 : ¬(SecondCountableTopology (sp57)) :=
  propLogic19 _ _ fact346 («conditional_rule.open-extension-second-countable» (X := (sp75)))
private theorem fact439 : ¬(BaireSpace (sp57)) :=
  propLogic19 _ _ fact347 («conditional_rule.open-extension-baire» (X := (sp75)))
private theorem fact440 : T0Space (sp57) :=
  propLogic6 _ _ fact348 («conditional_rule.open-extension-t0» (X := (sp75)))
private theorem fact441 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic19 _ _ fact391 («conditional_rule.open-extension-t-d» (X := (sp60)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition442 : Nonempty (sp60) := by
  have h946 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h946
  have h945 : Nonempty (sp60) := inferInstance
  exact h945
private theorem fact443 : ¬(T1Space (sp34)) :=
  have _h947 : Nonempty (sp60) := condition442
  propLogic15 _ («conditional_rule.open-extension-not-t1» (X := (sp60)))
private theorem fact444 : ¬(TopologyByExample.KCSpace (sp34)) :=
  have _h950 : Nonempty (sp60) := condition442
  propLogic15 _ («conditional_rule.open-extension-not-kc-space» (X := (sp60)))
private theorem fact445 : ¬(T2Space (sp34)) :=
  have _h953 : Nonempty (sp60) := condition442
  propLogic15 _ («conditional_rule.open-extension-not-t2» (X := (sp60)))
private theorem fact446 : ¬(TopologyByExample.DSpace (sp34)) :=
  propLogic19 _ _ fact395 («conditional_rule.open-extension-d-space» (X := (sp60)))
private theorem fact447 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic19 _ _ fact396 («conditional_rule.open-extension-well-filtered» (X := (sp60)))
private theorem fact448 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic19 _ _ fact397 («conditional_rule.open-extension-sober» (X := (sp60)))
private theorem fact449 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic19 _ _ fact398 («conditional_rule.open-extension-alexandrov» (X := (sp60)))
private theorem fact450 : TopologyByExample.ScottTopologySpace (sp34) :=
  propLogic6 _ _ fact399 («conditional_rule.open-extension-scott» (X := (sp60)))
private theorem fact451 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic19 _ _ fact400 («conditional_rule.open-extension-b-space» (X := (sp60)))
private theorem fact452 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic19 _ _ fact401 («conditional_rule.open-extension-c-space» (X := (sp60)))
private theorem fact453 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic19 _ _ fact402 («conditional_rule.open-extension-core-compact» (X := (sp60)))
private theorem fact454 : CompactSpace (sp34) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp60)))
private theorem fact455 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic19 _ _ fact404 («conditional_rule.open-extension-locally-compact» (X := (sp60)))
private theorem fact456 : ¬(PrespectralSpace (sp34)) :=
  propLogic19 _ _ fact405 («conditional_rule.open-extension-compact-open-basis» (X := (sp60)))
private theorem fact457 : TopologyByExample.CoherentSpace (sp34) :=
  propLogic6 _ _ fact406 («conditional_rule.open-extension-coherent» (X := (sp60)))
private theorem fact458 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic19 _ _ fact407 («conditional_rule.open-extension-noetherian» (X := (sp60)))
private theorem fact459 : ¬(ZeroDimensionalSpace (sp34)) :=
  have _h982 : Nonempty (sp60) := condition442
  propLogic15 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp60)))
private theorem fact460 : ¬(Finite (sp34)) :=
  propLogic19 _ _ fact409 («conditional_rule.open-extension-finite» (X := (sp60)))
private theorem fact461 : Countable (sp34) :=
  propLogic6 _ _ fact410 («conditional_rule.open-extension-countable» (X := (sp60)))
private theorem fact462 : ¬(FirstCountableTopology (sp34)) :=
  propLogic19 _ _ fact411 («conditional_rule.open-extension-first-countable» (X := (sp60)))
private theorem fact463 : ¬(SecondCountableTopology (sp34)) :=
  propLogic19 _ _ fact412 («conditional_rule.open-extension-second-countable» (X := (sp60)))
private theorem fact464 : ¬(BaireSpace (sp34)) :=
  propLogic19 _ _ fact413 («conditional_rule.open-extension-baire» (X := (sp60)))
private theorem fact465 : T0Space (sp34) :=
  propLogic6 _ _ fact414 («conditional_rule.open-extension-t0» (X := (sp60)))
private theorem fact466 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic27 _ _ _ Shared01.fact626 («conditional_rule.sum-kc-space» (X := (sp76)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact467 : ¬(T2Space (sp39)) :=
  propLogic27 _ _ _ Shared01.fact631 («conditional_rule.sum-t2» (X := (sp76)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact468 : LocallyCompactSpace (sp39) :=
  propLogic31 _ _ _ Shared03.fact211 Shared03.fact954 («conditional_rule.sum-locally-compact» (X := (sp76)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact469 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic27 _ _ _ Shared01.fact633 («conditional_rule.sum-zero-dimensional» (X := (sp76)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact470 : ¬(BaireSpace (sp39)) :=
  propLogic29 _ _ _ Shared03.fact941 («conditional_rule.sum-baire» (X := (sp76)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact471 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic27 _ _ _ Shared03.fact359 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact472 : ¬(T1Space (sp4)) :=
  propLogic27 _ _ _ Shared03.fact957 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact473 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic27 _ _ _ Shared03.fact1402 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact474 : ¬(T2Space (sp4)) :=
  propLogic27 _ _ _ Shared03.fact1409 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact475 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic29 _ _ _ Shared01.fact991 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact476 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic29 _ _ _ fact475 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact477 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic29 _ _ _ Shared01.fact1005 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact478 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic29 _ _ _ fact477 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact479 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic29 _ _ _ Shared01.fact999 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact480 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic29 _ _ _ fact479 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact481 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic27 _ _ _ Shared03.fact843 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact482 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic29 _ _ _ Shared01.fact997 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact483 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic29 _ _ _ fact482 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact484 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic29 _ _ _ Shared01.fact981 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact485 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic29 _ _ _ fact484 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact486 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic29 _ _ _ Shared01.fact984 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact487 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic29 _ _ _ fact486 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact488 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic31 _ _ _ Shared03.fact1032 Shared01.fact989 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact489 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic31 _ _ _ Shared03.fact324 fact488 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact490 : ¬(CompactSpace (sp27)) :=
  propLogic27 _ _ _ Shared03.fact1026 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact491 : ¬(CompactSpace (sp4)) :=
  propLogic29 _ _ _ fact490 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact492 : LocallyCompactSpace (sp27) :=
  propLogic31 _ _ _ Shared03.fact1031 Shared01.fact995 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact493 : LocallyCompactSpace (sp4) :=
  propLogic31 _ _ _ Shared03.fact323 fact492 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact494 : PrespectralSpace (sp27) :=
  propLogic31 _ _ _ Shared03.fact1028 Shared01.fact988 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact495 : PrespectralSpace (sp4) :=
  propLogic31 _ _ _ Shared03.fact861 fact494 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact496 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic29 _ _ _ Shared01.fact985 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact497 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic29 _ _ _ fact496 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact498 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic27 _ _ _ Shared03.fact1050 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact499 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic29 _ _ _ fact498 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact500 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic27 _ _ _ Shared03.fact1413 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact501 : ¬(Finite (sp4)) :=
  propLogic27 _ _ _ Shared03.fact1401 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact502 : ¬(Countable (sp27)) :=
  propLogic29 _ _ _ Shared01.fact990 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact503 : ¬(Countable (sp4)) :=
  propLogic29 _ _ _ fact502 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact504 : FirstCountableTopology (sp27) :=
  propLogic31 _ _ _ Shared03.fact1041 Shared01.fact993 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact505 : FirstCountableTopology (sp4) :=
  propLogic31 _ _ _ Shared03.fact340 fact504 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact506 : SecondCountableTopology (sp27) :=
  propLogic31 _ _ _ Shared03.fact1053 Shared01.fact998 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact507 : SecondCountableTopology (sp4) :=
  propLogic31 _ _ _ Shared03.fact339 fact506 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact508 : ¬(BaireSpace (sp27)) :=
  propLogic29 _ _ _ Shared01.fact983 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact509 : ¬(BaireSpace (sp4)) :=
  propLogic29 _ _ _ fact508 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact510 : T0Space (sp27) :=
  propLogic31 _ _ _ Shared03.fact1056 Shared01.fact1001 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact511 : T0Space (sp4) :=
  propLogic31 _ _ _ Shared03.fact363 fact510 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact512 : TopologyByExample.TDSpace (sp27) :=
  propLogic31 _ _ _ Shared03.fact1059 Shared01.fact1000 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact513 : ¬(T1Space (sp27)) :=
  propLogic27 _ _ _ Shared03.fact1066 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact514 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic27 _ _ _ Shared03.fact1047 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact515 : ¬(T2Space (sp27)) :=
  propLogic27 _ _ _ Shared03.fact1071 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact516 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic29 _ _ _ Shared01.fact980 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact517 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic27 _ _ _ Shared03.fact1046 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact518 : ¬(Finite (sp27)) :=
  propLogic27 _ _ _ Shared03.fact1039 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact519 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic28 _ _ _ Shared03.fact360 («conditional_rule.sum-t-d» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp58)))
private theorem fact520 : ¬(T1Space (sp11)) :=
  propLogic28 _ _ _ Shared03.fact958 («conditional_rule.sum-t1» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp58)))
private theorem fact521 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic28 _ _ _ Shared03.fact953 («conditional_rule.sum-kc-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp58)))
private theorem fact522 : ¬(T2Space (sp11)) :=
  propLogic28 _ _ _ Shared03.fact959 («conditional_rule.sum-t2» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp58)))
private theorem fact523 : TopologyByExample.DSpace (sp58) :=
  propLogic21 _ _ _ Shared03.fact1037 Shared03.fact1107 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact524 : TopologyByExample.DSpace (sp11) :=
  propLogic83 _ _ _ Shared03.fact333 fact523 («conditional_rule.sum-d-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp58)))
private theorem fact525 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic28 _ _ _ Shared03.fact369 («conditional_rule.sum-well-filtered» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp58)))
private theorem fact526 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic28 _ _ _ Shared03.fact356 («conditional_rule.sum-sober» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp58)))
private theorem fact527 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic28 _ _ _ Shared03.fact934 («conditional_rule.sum-alexandrov» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp58)))
private theorem fact528 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic28 _ _ _ Shared03.fact956 («conditional_rule.sum-scott» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp58)))
private theorem fact529 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic28 _ _ _ Shared03.fact937 («conditional_rule.sum-b-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp58)))
private theorem fact530 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic28 _ _ _ Shared03.fact942 («conditional_rule.sum-c-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp58)))
private theorem fact531 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic21 _ _ _ Shared03.fact1032 Shared03.fact1103 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact532 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic83 _ _ _ Shared03.fact325 fact531 («conditional_rule.sum-core-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp58)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition533 : Nonempty TopologyByExample.KhalimskyLine := by
  have h1132 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  exact h1132
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition534 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h1134 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h1134
private theorem fact535 : ¬(CompactSpace (sp58)) :=
  have _h1133 : Nonempty TopologyByExample.KhalimskyLine := condition533
  have _h1135 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition534
  propLogic22 _ _ _ Shared03.fact1026 («conditional_rule.product-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact536 : ¬(CompactSpace (sp11)) :=
  propLogic32 _ _ _ fact535 («conditional_rule.sum-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp58)))
private theorem fact537 : LocallyCompactSpace (sp58) :=
  propLogic21 _ _ _ Shared03.fact1031 Shared03.fact1080 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact538 : LocallyCompactSpace (sp11) :=
  propLogic83 _ _ _ Shared03.fact954 fact537 («conditional_rule.sum-locally-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp58)))
private theorem fact539 : PrespectralSpace (sp58) :=
  propLogic21 _ _ _ Shared03.fact1028 Shared03.fact1079 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact540 : PrespectralSpace (sp11) :=
  propLogic83 _ _ _ Shared03.fact946 fact539 («conditional_rule.sum-compact-open-basis» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp58)))
private theorem fact541 : ¬(TopologyByExample.CoherentSpace (sp58)) :=
  have _h1148 : Nonempty TopologyByExample.KhalimskyLine := condition533
  have _h1149 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition534
  propLogic78 _ _ _ _ _ Shared03.fact1086 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact542 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic32 _ _ _ fact541 («conditional_rule.sum-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp58)))
private theorem fact543 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  have _h1154 : Nonempty TopologyByExample.KhalimskyLine := condition533
  have _h1155 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition534
  propLogic17 _ _ _ Shared03.fact1110 («conditional_rule.product-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact544 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic32 _ _ _ fact543 («conditional_rule.sum-noetherian» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp58)))
private theorem fact545 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic28 _ _ _ Shared03.fact961 («conditional_rule.sum-zero-dimensional» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp58)))
private theorem fact546 : ¬(Finite (sp11)) :=
  propLogic28 _ _ _ Shared03.fact951 («conditional_rule.sum-finite» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp58)))
private theorem fact547 : ¬(Countable (sp58)) :=
  have _h1164 : Nonempty TopologyByExample.KhalimskyLine := condition533
  have _h1165 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition534
  propLogic17 _ _ _ Shared02.fact930 («conditional_rule.product-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact548 : ¬(Countable (sp11)) :=
  propLogic32 _ _ _ fact547 («conditional_rule.sum-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp58)))
private theorem fact549 : FirstCountableTopology (sp58) :=
  propLogic21 _ _ _ Shared03.fact1041 Shared02.fact938 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact550 : FirstCountableTopology (sp11) :=
  propLogic83 _ _ _ Shared03.fact341 fact549 («conditional_rule.sum-first-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp58)))
private theorem fact551 : SecondCountableTopology (sp58) :=
  propLogic21 _ _ _ Shared03.fact1053 Shared02.fact937 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact552 : SecondCountableTopology (sp11) :=
  propLogic83 _ _ _ Shared03.fact350 fact551 («conditional_rule.sum-second-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp58)))
private theorem fact553 : ¬(BaireSpace (sp11)) :=
  propLogic28 _ _ _ Shared03.fact941 («conditional_rule.sum-baire» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp58)))
private theorem fact554 : T0Space (sp58) :=
  propLogic21 _ _ _ Shared03.fact1056 Shared03.fact1113 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact555 : T0Space (sp11) :=
  propLogic83 _ _ _ Shared03.fact364 fact554 («conditional_rule.sum-t0» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp58)))
private theorem fact556 : TopologyByExample.TDSpace (sp43) :=
  propLogic31 _ _ _ Shared03.fact1059 Shared02.fact981 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact557 : ¬(T1Space (sp43)) :=
  propLogic27 _ _ _ Shared03.fact1066 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact558 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic27 _ _ _ Shared03.fact1047 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact559 : ¬(T2Space (sp43)) :=
  propLogic27 _ _ _ Shared03.fact1071 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact560 : TopologyByExample.DSpace (sp43) :=
  propLogic31 _ _ _ Shared03.fact1037 Shared02.fact972 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact561 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic29 _ _ _ Shared02.fact985 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact562 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic29 _ _ _ Shared02.fact980 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact563 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic29 _ _ _ Shared02.fact963 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact564 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic29 _ _ _ Shared02.fact978 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact565 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic29 _ _ _ Shared02.fact964 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact566 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic29 _ _ _ Shared02.fact966 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact567 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic31 _ _ _ Shared03.fact1032 Shared02.fact970 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact568 : ¬(CompactSpace (sp43)) :=
  propLogic27 _ _ _ Shared03.fact1026 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact569 : LocallyCompactSpace (sp43) :=
  propLogic31 _ _ _ Shared03.fact1031 Shared02.fact976 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact570 : PrespectralSpace (sp43) :=
  propLogic31 _ _ _ Shared03.fact1028 Shared02.fact969 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact571 : ¬(TopologyByExample.CoherentSpace (sp43)) :=
  propLogic29 _ _ _ Shared02.fact967 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact572 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic27 _ _ _ Shared03.fact1050 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact573 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic27 _ _ _ Shared03.fact1046 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact574 : ¬(Finite (sp43)) :=
  propLogic27 _ _ _ Shared03.fact1039 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact575 : ¬(Countable (sp43)) :=
  propLogic29 _ _ _ Shared02.fact971 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact576 : FirstCountableTopology (sp43) :=
  propLogic31 _ _ _ Shared03.fact1041 Shared02.fact974 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact577 : SecondCountableTopology (sp43) :=
  propLogic31 _ _ _ Shared03.fact1053 Shared02.fact979 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact578 : ¬(BaireSpace (sp43)) :=
  propLogic29 _ _ _ Shared02.fact965 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact579 : T0Space (sp43) :=
  propLogic31 _ _ _ Shared03.fact1056 Shared02.fact982 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact580 : T2Space TopologyByExample.KTopology := TopologyByExample.KTopology.instT2Space
private theorem fact581 : T1Space TopologyByExample.KTopology :=
  propLogic7 _ _ fact580 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KTopology)))
private theorem fact582 : TopologyByExample.TDSpace TopologyByExample.KTopology :=
  propLogic7 _ _ fact581 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.KTopology)))
private theorem fact583 : TopologyByExample.TDSpace (sp68) :=
  propLogic83 _ _ _ fact582 Shared03.fact252 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact584 : ¬(T1Space (sp68)) :=
  propLogic32 _ _ _ Shared03.fact1007 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact585 : ¬(TopologyByExample.KCSpace (sp68)) :=
  propLogic32 _ _ _ Shared02.fact1111 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact586 : ¬(T2Space (sp68)) :=
  propLogic32 _ _ _ Shared02.fact1127 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact587 : ¬(TopologyByExample.DSpace (sp68)) :=
  propLogic32 _ _ _ Shared03.fact224 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact588 : ¬(TopologyByExample.WellFilteredSpace (sp68)) :=
  propLogic32 _ _ _ Shared03.fact248 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact589 : ¬(TopologyByExample.SoberSpace (sp68)) :=
  propLogic32 _ _ _ Shared03.fact249 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact590 : ¬(LocallyConnectedSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_locallyConnectedSpace
private theorem fact591 : ¬(LocallyPathConnectedSpace TopologyByExample.KTopology) :=
  propLogic1 _ _ fact590 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.KTopology)))
private theorem fact592 : ¬(AlexandrovDiscrete TopologyByExample.KTopology) :=
  propLogic3 _ _ fact591 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.KTopology)))
private theorem fact593 : ¬(AlexandrovDiscrete (sp68)) :=
  propLogic28 _ _ _ fact592 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact594 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.KTopology) :=
  propLogic8 _ _ _ fact582 fact592 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.KTopology)))
private theorem fact595 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  propLogic28 _ _ _ fact594 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact596 : ¬(RegularSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_regularSpace
private theorem fact597 : ¬(WeaklyLocallyCompactSpace TopologyByExample.KTopology) :=
  propLogic53 _ _ _ fact580 fact596 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.KTopology)))
private theorem fact598 : ¬(LocallyCompactSpace TopologyByExample.KTopology) :=
  propLogic3 _ _ fact597 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.KTopology)))
private theorem fact599 : ¬(TopologyByExample.CSpace TopologyByExample.KTopology) :=
  propLogic3 _ _ fact598 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.KTopology)))
private theorem fact600 : ¬(TopologyByExample.BSpace TopologyByExample.KTopology) :=
  propLogic3 _ _ fact599 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.KTopology)))
private theorem fact601 : ¬(TopologyByExample.BSpace (sp68)) :=
  propLogic28 _ _ _ fact600 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact602 : ¬(TopologyByExample.CSpace (sp68)) :=
  propLogic28 _ _ _ fact599 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact603 : TopologyByExample.SoberSpace TopologyByExample.KTopology :=
  propLogic7 _ _ fact580 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.KTopology)))
private theorem fact604 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.KTopology) :=
  propLogic26 _ _ _ fact603 fact598 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.KTopology)))
private theorem fact605 : ¬(TopologyByExample.CoreCompactSpace (sp68)) :=
  propLogic28 _ _ _ fact604 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact606 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_pseudocompactSpace
private theorem fact607 : ¬(CountablyCompactSpace TopologyByExample.KTopology) :=
  propLogic3 _ _ fact606 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.KTopology)))
private theorem fact608 : ¬(CompactSpace TopologyByExample.KTopology) :=
  propLogic3 _ _ fact607 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KTopology)))
private theorem fact609 : ¬(CompactSpace (sp68)) :=
  propLogic28 _ _ _ fact608 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact610 : ¬(LocallyCompactSpace (sp68)) :=
  propLogic28 _ _ _ fact598 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact611 : ¬(PrespectralSpace TopologyByExample.KTopology) :=
  propLogic3 _ _ fact598 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.KTopology)))
private theorem fact612 : ¬(PrespectralSpace (sp68)) :=
  propLogic28 _ _ _ fact611 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact613 : TopologyByExample.KCSpace TopologyByExample.KTopology :=
  propLogic7 _ _ fact580 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.KTopology)))
private theorem fact614 : TopologyByExample.CoherentSpace TopologyByExample.KTopology :=
  propLogic7 _ _ fact613 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.KTopology)))
private theorem fact615 : TopologyByExample.CoherentSpace (sp68) :=
  propLogic83 _ _ _ fact614 Shared03.fact1421 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact616 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.KTopology) :=
  propLogic1 _ _ fact608 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.KTopology)))
private theorem fact617 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  propLogic28 _ _ _ fact616 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact618 : ¬(CompletelyRegularSpace TopologyByExample.KTopology) :=
  propLogic3 _ _ fact596 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.KTopology)))
private theorem fact619 : ¬(ZeroDimensionalSpace TopologyByExample.KTopology) :=
  propLogic1 _ _ fact618 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.KTopology)))
private theorem fact620 : ¬(ZeroDimensionalSpace (sp68)) :=
  propLogic28 _ _ _ fact619 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact621 : PreconnectedSpace TopologyByExample.KTopology := TopologyByExample.KTopology.preconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact622 : ¬(∃ o : LinearOrder TopologyByExample.KTopology, @OrderTopology TopologyByExample.KTopology _ o.toPreorder) := by
  have h1307 : (∃ o : LinearOrder TopologyByExample.KTopology, @OrderTopology TopologyByExample.KTopology _ o.toPreorder) → (PreconnectedSpace TopologyByExample.KTopology) → (LocallyConnectedSpace TopologyByExample.KTopology) := by
    clear * -
    let X : Type _ := TopologyByExample.KTopology
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.KTopology := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.KTopology)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.KTopology)
  have h1306 : ¬(∃ o : LinearOrder TopologyByExample.KTopology, @OrderTopology TopologyByExample.KTopology _ o.toPreorder) := propLogic50 (PreconnectedSpace TopologyByExample.KTopology) (∃ o : LinearOrder TopologyByExample.KTopology, @OrderTopology TopologyByExample.KTopology _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.KTopology) fact621 fact590 h1307
  exact h1306
private theorem fact623 : ¬(Finite TopologyByExample.KTopology) :=
  propLogic46 _ _ _ fact581 fact622 (fun _ _ ↦ «conditional_rule.finite-t1-implies-linearly-orderable» (X := (TopologyByExample.KTopology)))
private theorem fact624 : ¬(Finite (sp68)) :=
  propLogic28 _ _ _ fact623 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact625 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_totallyPathDisconnectedSpace
private theorem fact626 : ¬(Countable TopologyByExample.KTopology) :=
  propLogic70 _ _ _ fact581 fact625 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.KTopology)))
private theorem fact627 : ¬(Countable (sp68)) :=
  propLogic28 _ _ _ fact626 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact628 : SecondCountableTopology TopologyByExample.KTopology := TopologyByExample.KTopology.instSecondCountableTopology
private theorem fact629 : FirstCountableTopology TopologyByExample.KTopology :=
  propLogic7 _ _ fact628 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.KTopology)))
private theorem fact630 : FirstCountableTopology (sp68) :=
  propLogic83 _ _ _ fact629 Shared03.fact232 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact631 : SecondCountableTopology (sp68) :=
  propLogic83 _ _ _ fact628 Shared03.fact244 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact632 : ¬(BaireSpace (sp68)) :=
  propLogic32 _ _ _ Shared03.fact973 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact633 : T0Space TopologyByExample.KTopology :=
  propLogic7 _ _ fact581 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KTopology)))
private theorem fact634 : T0Space (sp68) :=
  propLogic83 _ _ _ fact633 Shared03.fact247 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact635 : ¬(TopologyByExample.TDSpace (sp48)) :=
  propLogic29 _ _ _ Shared03.fact360 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact636 : ¬(T1Space (sp48)) :=
  propLogic29 _ _ _ Shared03.fact958 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact637 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic29 _ _ _ Shared03.fact953 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact638 : ¬(T2Space (sp48)) :=
  propLogic29 _ _ _ Shared03.fact959 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact639 : TopologyByExample.DSpace TopologyByExample.KTopology :=
  propLogic7 _ _ fact581 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.KTopology)))
private theorem fact640 : TopologyByExample.DSpace (sp48) :=
  propLogic31 _ _ _ fact639 Shared03.fact333 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact641 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic29 _ _ _ Shared03.fact369 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact642 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic29 _ _ _ Shared03.fact356 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact643 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic27 _ _ _ fact592 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact644 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic27 _ _ _ fact594 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact645 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic27 _ _ _ fact600 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact646 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic27 _ _ _ fact599 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact647 : ¬(TopologyByExample.CoreCompactSpace (sp48)) :=
  propLogic27 _ _ _ fact604 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact648 : ¬(CompactSpace (sp48)) :=
  propLogic27 _ _ _ fact608 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact649 : ¬(LocallyCompactSpace (sp48)) :=
  propLogic27 _ _ _ fact598 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact650 : ¬(PrespectralSpace (sp48)) :=
  propLogic27 _ _ _ fact611 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact651 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic31 _ _ _ fact614 Shared03.fact944 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact652 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic27 _ _ _ fact616 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact653 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic27 _ _ _ fact619 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact654 : ¬(Finite (sp48)) :=
  propLogic27 _ _ _ fact623 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact655 : ¬(Countable (sp48)) :=
  propLogic27 _ _ _ fact626 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact656 : FirstCountableTopology (sp48) :=
  propLogic31 _ _ _ fact629 Shared03.fact341 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact657 : SecondCountableTopology (sp48) :=
  propLogic31 _ _ _ fact628 Shared03.fact350 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact658 : ¬(BaireSpace (sp48)) :=
  propLogic29 _ _ _ Shared03.fact941 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact659 : T0Space (sp48) :=
  propLogic31 _ _ _ fact633 Shared03.fact364 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact660 : TopologyByExample.TDSpace (sp52) :=
  propLogic83 _ _ _ fact582 Shared02.fact789 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact661 : ¬(T1Space (sp52)) :=
  propLogic32 _ _ _ Shared02.fact791 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact662 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic32 _ _ _ Shared02.fact782 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact663 : ¬(T2Space (sp52)) :=
  propLogic32 _ _ _ Shared02.fact792 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact664 : TopologyByExample.DSpace (sp52) :=
  propLogic83 _ _ _ fact639 Shared02.fact776 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact665 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic32 _ _ _ Shared02.fact793 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact666 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic32 _ _ _ Shared02.fact787 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact667 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic28 _ _ _ fact592 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact668 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic28 _ _ _ fact594 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact669 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic28 _ _ _ fact600 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact670 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic28 _ _ _ fact599 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact671 : ¬(TopologyByExample.CoreCompactSpace (sp52)) :=
  propLogic28 _ _ _ fact604 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact672 : ¬(CompactSpace (sp52)) :=
  propLogic28 _ _ _ fact608 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact673 : ¬(LocallyCompactSpace (sp52)) :=
  propLogic28 _ _ _ fact598 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact674 : ¬(PrespectralSpace (sp52)) :=
  propLogic28 _ _ _ fact611 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact675 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic83 _ _ _ fact614 Shared02.fact772 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact676 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic28 _ _ _ fact616 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact677 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic28 _ _ _ fact619 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact678 : ¬(Finite (sp52)) :=
  propLogic28 _ _ _ fact623 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact679 : ¬(Countable (sp52)) :=
  propLogic28 _ _ _ fact626 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact680 : FirstCountableTopology (sp52) :=
  propLogic83 _ _ _ fact629 Shared02.fact781 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact681 : SecondCountableTopology (sp52) :=
  propLogic83 _ _ _ fact628 Shared02.fact786 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact682 : ¬(BaireSpace (sp52)) :=
  propLogic32 _ _ _ Shared02.fact769 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact683 : T0Space (sp52) :=
  propLogic83 _ _ _ fact633 Shared02.fact790 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact684 : TopologyByExample.TDSpace (sp73) :=
  propLogic87 _ _ _ fact582 Shared03.fact1639 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact685 : T1Space (sp73) :=
  propLogic87 _ _ _ fact581 Shared03.fact36 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact686 : ¬(TopologyByExample.KCSpace (sp73)) :=
  propLogic17 _ _ _ Shared03.fact952 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact687 : ¬(T2Space (sp73)) :=
  propLogic17 _ _ _ Shared03.fact38 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact688 : TopologyByExample.DSpace (sp73) :=
  propLogic87 _ _ _ fact639 Shared03.fact331 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact689 : ¬(TopologyByExample.WellFilteredSpace (sp73)) :=
  propLogic17 _ _ _ Shared03.fact44 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact690 : ¬(TopologyByExample.SoberSpace (sp73)) :=
  propLogic17 _ _ _ Shared03.fact353 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact691 : ¬(AlexandrovDiscrete (sp73)) :=
  propLogic17 _ _ _ Shared03.fact933 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact692 : ¬(TopologyByExample.ScottTopologySpace (sp73)) :=
  propLogic17 _ _ _ Shared03.fact955 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact693 : ¬(TopologyByExample.BSpace (sp73)) :=
  propLogic17 _ _ _ Shared03.fact936 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact694 : ¬(TopologyByExample.CSpace (sp73)) :=
  propLogic17 _ _ _ Shared03.fact935 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact695 : ¬(TopologyByExample.CoreCompactSpace (sp73)) :=
  propLogic22 _ _ _ fact604 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact696 : ¬(CompactSpace (sp73)) :=
  propLogic22 _ _ _ fact608 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact697 : ¬(LocallyCompactSpace (sp73)) :=
  propLogic22 _ _ _ fact598 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact698 : ¬(PrespectralSpace (sp73)) :=
  propLogic22 _ _ _ fact611 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact699 : TopologyByExample.CoherentSpace (sp73) :=
  propLogic87 _ _ _ fact614 Shared02.fact771 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact700 : ¬(TopologicalSpace.NoetherianSpace (sp73)) :=
  propLogic22 _ _ _ fact616 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact701 : ¬(ZeroDimensionalSpace (sp73)) :=
  propLogic17 _ _ _ Shared03.fact960 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact702 : ¬(Finite (sp73)) :=
  propLogic17 _ _ _ Shared03.fact950 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact703 : ¬(Countable (sp73)) :=
  propLogic22 _ _ _ fact626 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact704 : FirstCountableTopology (sp73) :=
  propLogic87 _ _ _ fact629 Shared03.fact51 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact705 : SecondCountableTopology (sp73) :=
  propLogic87 _ _ _ fact628 Shared03.fact50 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact706 : ¬(BaireSpace (sp73)) :=
  propLogic17 _ _ _ Shared03.fact940 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact707 : T0Space (sp73) :=
  propLogic87 _ _ _ fact633 Shared03.fact72 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact708 : TopologyByExample.TDSpace (sp45) :=
  propLogic6 _ _ fact583 («conditional_rule.open-extension-t-d» (X := (sp68)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition709 : Nonempty TopologyByExample.NatUpperSpace := by
  have h1476 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  exact h1476
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition710 : Nonempty (sp68) := by
  have h1477 : Nonempty TopologyByExample.NatUpperSpace := condition709
  let : Nonempty TopologyByExample.NatUpperSpace := h1477
  have h1475 : Nonempty (sp68) := inferInstance
  exact h1475
private theorem fact711 : ¬(T1Space (sp45)) :=
  have _h1478 : Nonempty (sp68) := condition710
  propLogic15 _ («conditional_rule.open-extension-not-t1» (X := (sp68)))
private theorem fact712 : ¬(TopologyByExample.KCSpace (sp45)) :=
  have _h1481 : Nonempty (sp68) := condition710
  propLogic15 _ («conditional_rule.open-extension-not-kc-space» (X := (sp68)))
private theorem fact713 : ¬(T2Space (sp45)) :=
  have _h1484 : Nonempty (sp68) := condition710
  propLogic15 _ («conditional_rule.open-extension-not-t2» (X := (sp68)))
private theorem fact714 : ¬(TopologyByExample.DSpace (sp45)) :=
  propLogic19 _ _ fact587 («conditional_rule.open-extension-d-space» (X := (sp68)))
private theorem fact715 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic19 _ _ fact588 («conditional_rule.open-extension-well-filtered» (X := (sp68)))
private theorem fact716 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic19 _ _ fact589 («conditional_rule.open-extension-sober» (X := (sp68)))
private theorem fact717 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic19 _ _ fact593 («conditional_rule.open-extension-alexandrov» (X := (sp68)))
private theorem fact718 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic19 _ _ fact595 («conditional_rule.open-extension-scott» (X := (sp68)))
private theorem fact719 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic19 _ _ fact601 («conditional_rule.open-extension-b-space» (X := (sp68)))
private theorem fact720 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic19 _ _ fact602 («conditional_rule.open-extension-c-space» (X := (sp68)))
private theorem fact721 : ¬(TopologyByExample.CoreCompactSpace (sp45)) :=
  propLogic19 _ _ fact605 («conditional_rule.open-extension-core-compact» (X := (sp68)))
private theorem fact722 : CompactSpace (sp45) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp68)))
private theorem fact723 : ¬(LocallyCompactSpace (sp45)) :=
  propLogic19 _ _ fact610 («conditional_rule.open-extension-locally-compact» (X := (sp68)))
private theorem fact724 : ¬(PrespectralSpace (sp45)) :=
  propLogic19 _ _ fact612 («conditional_rule.open-extension-compact-open-basis» (X := (sp68)))
private theorem fact725 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic6 _ _ fact615 («conditional_rule.open-extension-coherent» (X := (sp68)))
private theorem fact726 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic19 _ _ fact617 («conditional_rule.open-extension-noetherian» (X := (sp68)))
private theorem fact727 : ¬(ZeroDimensionalSpace (sp45)) :=
  have _h1513 : Nonempty (sp68) := condition710
  propLogic15 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp68)))
private theorem fact728 : ¬(Finite (sp45)) :=
  propLogic19 _ _ fact624 («conditional_rule.open-extension-finite» (X := (sp68)))
private theorem fact729 : ¬(Countable (sp45)) :=
  propLogic19 _ _ fact627 («conditional_rule.open-extension-countable» (X := (sp68)))
private theorem fact730 : FirstCountableTopology (sp45) :=
  propLogic6 _ _ fact630 («conditional_rule.open-extension-first-countable» (X := (sp68)))
private theorem fact731 : SecondCountableTopology (sp45) :=
  propLogic6 _ _ fact631 («conditional_rule.open-extension-second-countable» (X := (sp68)))
private theorem fact732 : ¬(BaireSpace (sp45)) :=
  propLogic19 _ _ fact632 («conditional_rule.open-extension-baire» (X := (sp68)))
private theorem fact733 : T0Space (sp45) :=
  propLogic6 _ _ fact634 («conditional_rule.open-extension-t0» (X := (sp68)))
private theorem fact734 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic19 _ _ fact635 («conditional_rule.open-extension-t-d» (X := (sp48)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition735 : Nonempty (CofiniteTopology ℕ) := by
  have h1533 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1533
  have h1532 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1533
    exact (inferInstance))
  exact h1532
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition736 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h1535 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h1535
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition737 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := by
  have h1534 : Nonempty (CofiniteTopology ℕ) := condition735
  let : Nonempty (CofiniteTopology ℕ) := h1534
  have h1536 : Nonempty TopologyByExample.NatTopScottSpace := condition736
  let : Nonempty TopologyByExample.NatTopScottSpace := h1536
  have h1531 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h1531
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition738 : Nonempty (sp48) := by
  have h1537 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := condition737
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h1537
  have h1530 : Nonempty (sp48) := inferInstance
  exact h1530
private theorem fact739 : ¬(T1Space (sp21)) :=
  have _h1538 : Nonempty (sp48) := condition738
  propLogic15 _ («conditional_rule.open-extension-not-t1» (X := (sp48)))
private theorem fact740 : ¬(TopologyByExample.KCSpace (sp21)) :=
  have _h1541 : Nonempty (sp48) := condition738
  propLogic15 _ («conditional_rule.open-extension-not-kc-space» (X := (sp48)))
private theorem fact741 : ¬(T2Space (sp21)) :=
  have _h1544 : Nonempty (sp48) := condition738
  propLogic15 _ («conditional_rule.open-extension-not-t2» (X := (sp48)))
private theorem fact742 : TopologyByExample.DSpace (sp21) :=
  propLogic6 _ _ fact640 («conditional_rule.open-extension-d-space» (X := (sp48)))
private theorem fact743 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic19 _ _ fact641 («conditional_rule.open-extension-well-filtered» (X := (sp48)))
private theorem fact744 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic19 _ _ fact642 («conditional_rule.open-extension-sober» (X := (sp48)))
private theorem fact745 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic19 _ _ fact643 («conditional_rule.open-extension-alexandrov» (X := (sp48)))
private theorem fact746 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic19 _ _ fact644 («conditional_rule.open-extension-scott» (X := (sp48)))
private theorem fact747 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic19 _ _ fact645 («conditional_rule.open-extension-b-space» (X := (sp48)))
private theorem fact748 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic19 _ _ fact646 («conditional_rule.open-extension-c-space» (X := (sp48)))
private theorem fact749 : ¬(TopologyByExample.CoreCompactSpace (sp21)) :=
  propLogic19 _ _ fact647 («conditional_rule.open-extension-core-compact» (X := (sp48)))
private theorem fact750 : CompactSpace (sp21) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp48)))
private theorem fact751 : ¬(LocallyCompactSpace (sp21)) :=
  propLogic19 _ _ fact649 («conditional_rule.open-extension-locally-compact» (X := (sp48)))
private theorem fact752 : ¬(PrespectralSpace (sp21)) :=
  propLogic19 _ _ fact650 («conditional_rule.open-extension-compact-open-basis» (X := (sp48)))
private theorem fact753 : TopologyByExample.CoherentSpace (sp21) :=
  propLogic6 _ _ fact651 («conditional_rule.open-extension-coherent» (X := (sp48)))
private theorem fact754 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic19 _ _ fact652 («conditional_rule.open-extension-noetherian» (X := (sp48)))
private theorem fact755 : ¬(ZeroDimensionalSpace (sp21)) :=
  have _h1573 : Nonempty (sp48) := condition738
  propLogic15 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp48)))
private theorem fact756 : ¬(Finite (sp21)) :=
  propLogic19 _ _ fact654 («conditional_rule.open-extension-finite» (X := (sp48)))
private theorem fact757 : ¬(Countable (sp21)) :=
  propLogic19 _ _ fact655 («conditional_rule.open-extension-countable» (X := (sp48)))
private theorem fact758 : FirstCountableTopology (sp21) :=
  propLogic6 _ _ fact656 («conditional_rule.open-extension-first-countable» (X := (sp48)))
private theorem fact759 : SecondCountableTopology (sp21) :=
  propLogic6 _ _ fact657 («conditional_rule.open-extension-second-countable» (X := (sp48)))
private theorem fact760 : ¬(BaireSpace (sp21)) :=
  propLogic19 _ _ fact658 («conditional_rule.open-extension-baire» (X := (sp48)))
private theorem fact761 : T0Space (sp21) :=
  propLogic6 _ _ fact659 («conditional_rule.open-extension-t0» (X := (sp48)))
private theorem fact762 : TopologyByExample.TDSpace (sp53) :=
  propLogic6 _ _ fact684 («conditional_rule.open-extension-t-d» (X := (sp73)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition763 : Nonempty (sp73) := by
  have h1591 : Nonempty (CofiniteTopology ℕ) := condition735
  let : Nonempty (CofiniteTopology ℕ) := h1591
  have h1590 : Nonempty (sp73) := inferInstance
  exact h1590
private theorem fact764 : ¬(T1Space (sp53)) :=
  have _h1592 : Nonempty (sp73) := condition763
  propLogic15 _ («conditional_rule.open-extension-not-t1» (X := (sp73)))
private theorem fact765 : ¬(TopologyByExample.KCSpace (sp53)) :=
  have _h1595 : Nonempty (sp73) := condition763
  propLogic15 _ («conditional_rule.open-extension-not-kc-space» (X := (sp73)))
private theorem fact766 : ¬(T2Space (sp53)) :=
  have _h1598 : Nonempty (sp73) := condition763
  propLogic15 _ («conditional_rule.open-extension-not-t2» (X := (sp73)))
private theorem fact767 : TopologyByExample.DSpace (sp53) :=
  propLogic6 _ _ fact688 («conditional_rule.open-extension-d-space» (X := (sp73)))
private theorem fact768 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic19 _ _ fact689 («conditional_rule.open-extension-well-filtered» (X := (sp73)))
private theorem fact769 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic19 _ _ fact690 («conditional_rule.open-extension-sober» (X := (sp73)))
private theorem fact770 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic19 _ _ fact691 («conditional_rule.open-extension-alexandrov» (X := (sp73)))
private theorem fact771 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic19 _ _ fact692 («conditional_rule.open-extension-scott» (X := (sp73)))
private theorem fact772 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic19 _ _ fact693 («conditional_rule.open-extension-b-space» (X := (sp73)))
private theorem fact773 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic19 _ _ fact694 («conditional_rule.open-extension-c-space» (X := (sp73)))
private theorem fact774 : ¬(TopologyByExample.CoreCompactSpace (sp53)) :=
  propLogic19 _ _ fact695 («conditional_rule.open-extension-core-compact» (X := (sp73)))
private theorem fact775 : CompactSpace (sp53) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp73)))
private theorem fact776 : ¬(LocallyCompactSpace (sp53)) :=
  propLogic19 _ _ fact697 («conditional_rule.open-extension-locally-compact» (X := (sp73)))
private theorem fact777 : ¬(PrespectralSpace (sp53)) :=
  propLogic19 _ _ fact698 («conditional_rule.open-extension-compact-open-basis» (X := (sp73)))
private theorem fact778 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic6 _ _ fact699 («conditional_rule.open-extension-coherent» (X := (sp73)))
private theorem fact779 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic19 _ _ fact700 («conditional_rule.open-extension-noetherian» (X := (sp73)))
private theorem fact780 : ¬(ZeroDimensionalSpace (sp53)) :=
  have _h1627 : Nonempty (sp73) := condition763
  propLogic15 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp73)))
private theorem fact781 : ¬(Finite (sp53)) :=
  propLogic19 _ _ fact702 («conditional_rule.open-extension-finite» (X := (sp73)))
private theorem fact782 : ¬(Countable (sp53)) :=
  propLogic19 _ _ fact703 («conditional_rule.open-extension-countable» (X := (sp73)))
private theorem fact783 : FirstCountableTopology (sp53) :=
  propLogic6 _ _ fact704 («conditional_rule.open-extension-first-countable» (X := (sp73)))
private theorem fact784 : SecondCountableTopology (sp53) :=
  propLogic6 _ _ fact705 («conditional_rule.open-extension-second-countable» (X := (sp73)))
private theorem fact785 : ¬(BaireSpace (sp53)) :=
  propLogic19 _ _ fact706 («conditional_rule.open-extension-baire» (X := (sp73)))
private theorem fact786 : T0Space (sp53) :=
  propLogic6 _ _ fact707 («conditional_rule.open-extension-t0» (X := (sp73)))
private theorem fact787 : PreconnectedSpace TopologyByExample.KirchSpace := inferInstance
private theorem fact788 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.KirchSpace) := TopologyByExample.ArithProgSpace.not_fixedPointProperty
private theorem fact789 : ¬(Subsingleton TopologyByExample.KirchSpace) :=
  have _h1644 : Nonempty TopologyByExample.KirchSpace := condition386
  propLogic1 _ _ fact788 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.KirchSpace)))
private theorem fact790 : ¬(DiscreteTopology TopologyByExample.KirchSpace) :=
  propLogic50 _ _ _ fact787 fact789 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
private theorem fact791 : ¬(AlexandrovDiscrete TopologyByExample.KirchSpace) :=
  propLogic46 _ _ _ fact350 fact790 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.KirchSpace)))
private theorem fact792 : FirstCountableTopology TopologyByExample.KirchSpace := inferInstance
private theorem fact793 : ¬(WeaklyLocallyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic53 _ _ _ fact349 fact375 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact794 : ¬(LocallyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic3 _ _ fact793 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact795 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.KirchSpace) :=
  propLogic54 _ _ _ _ fact380 fact792 fact794 (fun _ _ _ ↦ «conditional_rule.countable-first-countable-scott-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact796 : ¬(TopologyByExample.CSpace TopologyByExample.KirchSpace) :=
  propLogic3 _ _ fact794 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact797 : ¬(TopologyByExample.BSpace TopologyByExample.KirchSpace) :=
  propLogic3 _ _ fact796 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.KirchSpace)))
private theorem fact798 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.KirchSpace) :=
  propLogic26 _ _ _ fact361 fact794 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact799 : ¬(CountablyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic146 _ _ _ _ fact792 fact349 fact375 (fun _ _ _ ↦ «conditional_rule.first-countable-t2-countably-compact-implies-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact800 : ¬(CompactSpace TopologyByExample.KirchSpace) :=
  propLogic3 _ _ fact799 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact801 : ¬(PrespectralSpace TopologyByExample.KirchSpace) :=
  propLogic3 _ _ fact794 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact802 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact800 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact803 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.KirchSpace) :=
  propLogic123 _ _ _ fact385 fact789 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X := (TopologyByExample.KirchSpace)) (h2 := h2))
private theorem fact804 : ¬(Finite TopologyByExample.KirchSpace) :=
  propLogic46 _ _ _ fact389 fact803 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (TopologyByExample.KirchSpace)))
private theorem fact805 : SecondCountableTopology TopologyByExample.KirchSpace :=
  propLogic4 _ _ _ fact380 fact792 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.KirchSpace)))
private theorem fact806 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic27 _ _ _ Shared03.fact359 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact807 : ¬(T1Space (sp16)) :=
  propLogic27 _ _ _ Shared03.fact957 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact808 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic27 _ _ _ Shared03.fact1402 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact809 : ¬(T2Space (sp16)) :=
  propLogic27 _ _ _ Shared03.fact1409 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact810 : ¬(TopologyByExample.DSpace (sp47)) :=
  propLogic29 _ _ _ Shared02.fact1006 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact811 : ¬(TopologyByExample.DSpace (sp16)) :=
  propLogic29 _ _ _ fact810 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact812 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic29 _ _ _ Shared02.fact1018 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact813 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic29 _ _ _ fact812 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact814 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic29 _ _ _ Shared02.fact1013 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact815 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic29 _ _ _ fact814 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact816 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic27 _ _ _ Shared03.fact843 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact817 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic29 _ _ _ Shared02.fact1010 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact818 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic29 _ _ _ fact817 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact819 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic29 _ _ _ Shared02.fact989 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact820 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic29 _ _ _ fact819 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact821 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic29 _ _ _ Shared02.fact991 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact822 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic29 _ _ _ fact821 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact823 : TopologyByExample.CoreCompactSpace (sp47) :=
  propLogic31 _ _ _ Shared03.fact1032 Shared02.fact1002 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact824 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic31 _ _ _ Shared03.fact324 fact823 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact825 : ¬(CompactSpace (sp47)) :=
  propLogic27 _ _ _ Shared03.fact1026 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact826 : ¬(CompactSpace (sp16)) :=
  propLogic29 _ _ _ fact825 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact827 : LocallyCompactSpace (sp47) :=
  propLogic31 _ _ _ Shared03.fact1031 Shared02.fact1009 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact828 : LocallyCompactSpace (sp16) :=
  propLogic31 _ _ _ Shared03.fact323 fact827 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact829 : PrespectralSpace (sp47) :=
  propLogic31 _ _ _ Shared03.fact1028 Shared02.fact998 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact830 : PrespectralSpace (sp16) :=
  propLogic31 _ _ _ Shared03.fact861 fact829 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact831 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic31 _ _ _ Shared03.fact1360 Shared02.fact994 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact832 : TopologyByExample.CoherentSpace (sp16) :=
  propLogic31 _ _ _ Shared03.fact1396 fact831 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact833 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic27 _ _ _ Shared03.fact1050 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact834 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic29 _ _ _ fact833 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact835 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic27 _ _ _ Shared03.fact1413 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact836 : ¬(Finite (sp16)) :=
  propLogic27 _ _ _ Shared03.fact1401 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact837 : Countable (sp47) :=
  propLogic31 _ _ _ Shared03.fact1034 Shared02.fact1004 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact838 : Countable (sp16) :=
  propLogic31 _ _ _ Shared03.fact338 fact837 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact839 : FirstCountableTopology (sp47) :=
  propLogic31 _ _ _ Shared03.fact1041 Shared02.fact1008 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact840 : FirstCountableTopology (sp16) :=
  propLogic31 _ _ _ Shared03.fact340 fact839 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact841 : SecondCountableTopology (sp47) :=
  propLogic31 _ _ _ Shared03.fact1053 Shared02.fact1012 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact842 : SecondCountableTopology (sp16) :=
  propLogic31 _ _ _ Shared03.fact339 fact841 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact843 : ¬(BaireSpace (sp47)) :=
  propLogic29 _ _ _ Shared02.fact990 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact844 : ¬(BaireSpace (sp16)) :=
  propLogic29 _ _ _ fact843 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact845 : T0Space (sp47) :=
  propLogic31 _ _ _ Shared03.fact1056 Shared02.fact1017 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact846 : T0Space (sp16) :=
  propLogic31 _ _ _ Shared03.fact363 fact845 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact847 : TopologyByExample.TDSpace (sp47) :=
  propLogic31 _ _ _ Shared03.fact1059 Shared02.fact1016 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact848 : ¬(T1Space (sp47)) :=
  propLogic27 _ _ _ Shared03.fact1066 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact849 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic27 _ _ _ Shared03.fact1047 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact850 : ¬(T2Space (sp47)) :=
  propLogic27 _ _ _ Shared03.fact1071 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact851 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic29 _ _ _ Shared02.fact988 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact852 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic27 _ _ _ Shared03.fact1046 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact853 : ¬(Finite (sp47)) :=
  propLogic27 _ _ _ Shared03.fact1039 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact854 : ¬(TopologyByExample.TDSpace (sp46)) :=
  propLogic29 _ _ _ Shared03.fact360 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact855 : ¬(T1Space (sp46)) :=
  propLogic27 _ _ _ Shared03.fact1066 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact856 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic27 _ _ _ Shared03.fact1047 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact857 : ¬(T2Space (sp46)) :=
  propLogic27 _ _ _ Shared03.fact1071 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact858 : TopologyByExample.DSpace (sp46) :=
  propLogic31 _ _ _ Shared03.fact1037 Shared03.fact333 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact859 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic29 _ _ _ Shared03.fact369 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact860 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic29 _ _ _ Shared03.fact356 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact861 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic29 _ _ _ Shared03.fact934 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact862 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic29 _ _ _ Shared03.fact956 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact863 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic29 _ _ _ Shared03.fact937 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact864 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic29 _ _ _ Shared03.fact942 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact865 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic31 _ _ _ Shared03.fact1032 Shared03.fact325 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact866 : ¬(CompactSpace (sp46)) :=
  propLogic27 _ _ _ Shared03.fact1026 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact867 : LocallyCompactSpace (sp46) :=
  propLogic31 _ _ _ Shared03.fact1031 Shared03.fact954 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact868 : PrespectralSpace (sp46) :=
  propLogic31 _ _ _ Shared03.fact1028 Shared03.fact946 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact869 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic31 _ _ _ Shared03.fact1360 Shared03.fact944 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact870 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic27 _ _ _ Shared03.fact1050 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact871 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic27 _ _ _ Shared03.fact1046 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact872 : ¬(Finite (sp46)) :=
  propLogic27 _ _ _ Shared03.fact1039 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact873 : Countable (sp46) :=
  propLogic31 _ _ _ Shared03.fact1034 Shared03.fact947 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact874 : FirstCountableTopology (sp46) :=
  propLogic31 _ _ _ Shared03.fact1041 Shared03.fact341 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact875 : SecondCountableTopology (sp46) :=
  propLogic31 _ _ _ Shared03.fact1053 Shared03.fact350 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact876 : ¬(BaireSpace (sp46)) :=
  propLogic29 _ _ _ Shared03.fact941 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact877 : T0Space (sp46) :=
  propLogic31 _ _ _ Shared03.fact1056 Shared03.fact364 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact878 : TopologyByExample.TDSpace (sp72) :=
  propLogic87 _ _ _ Shared03.fact1059 Shared03.fact1639 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact879 : ¬(T1Space (sp72)) :=
  propLogic22 _ _ _ Shared03.fact1066 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact880 : ¬(TopologyByExample.KCSpace (sp72)) :=
  propLogic17 _ _ _ Shared03.fact952 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact881 : ¬(T2Space (sp72)) :=
  propLogic17 _ _ _ Shared03.fact38 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact882 : TopologyByExample.DSpace (sp72) :=
  propLogic87 _ _ _ Shared03.fact1037 Shared03.fact331 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact883 : ¬(TopologyByExample.WellFilteredSpace (sp72)) :=
  propLogic17 _ _ _ Shared03.fact44 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact884 : ¬(TopologyByExample.SoberSpace (sp72)) :=
  propLogic17 _ _ _ Shared03.fact353 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact885 : ¬(AlexandrovDiscrete (sp72)) :=
  propLogic17 _ _ _ Shared03.fact933 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact886 : ¬(TopologyByExample.ScottTopologySpace (sp72)) :=
  propLogic17 _ _ _ Shared03.fact955 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact887 : ¬(TopologyByExample.BSpace (sp72)) :=
  propLogic17 _ _ _ Shared03.fact936 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact888 : ¬(TopologyByExample.CSpace (sp72)) :=
  propLogic17 _ _ _ Shared03.fact935 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact889 : TopologyByExample.CoreCompactSpace (sp72) :=
  propLogic87 _ _ _ Shared03.fact1032 Shared03.fact60 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact890 : ¬(CompactSpace (sp72)) :=
  propLogic22 _ _ _ Shared03.fact1026 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact891 : LocallyCompactSpace (sp72) :=
  propLogic87 _ _ _ Shared03.fact1031 Shared03.fact59 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact892 : PrespectralSpace (sp72) :=
  propLogic87 _ _ _ Shared03.fact1028 Shared03.fact57 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact893 : TopologyByExample.CoherentSpace (sp72) :=
  propLogic87 _ _ _ Shared03.fact1360 Shared02.fact771 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact894 : ¬(TopologicalSpace.NoetherianSpace (sp72)) :=
  propLogic22 _ _ _ Shared03.fact1050 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact895 : ¬(ZeroDimensionalSpace (sp72)) :=
  propLogic17 _ _ _ Shared03.fact960 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact896 : ¬(Finite (sp72)) :=
  propLogic17 _ _ _ Shared03.fact950 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact897 : Countable (sp72) :=
  propLogic87 _ _ _ Shared03.fact1034 Shared03.fact62 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact898 : FirstCountableTopology (sp72) :=
  propLogic87 _ _ _ Shared03.fact1041 Shared03.fact51 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact899 : SecondCountableTopology (sp72) :=
  propLogic87 _ _ _ Shared03.fact1053 Shared03.fact50 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact900 : ¬(BaireSpace (sp72)) :=
  propLogic17 _ _ _ Shared03.fact940 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact901 : T0Space (sp72) :=
  propLogic87 _ _ _ Shared03.fact1056 Shared03.fact72 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact902 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic27 _ _ _ Shared03.fact359 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact903 : ¬(T1Space (sp31)) :=
  propLogic27 _ _ _ Shared03.fact957 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact904 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic27 _ _ _ Shared03.fact1402 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact905 : ¬(T2Space (sp31)) :=
  propLogic27 _ _ _ Shared03.fact1409 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact906 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic29 _ _ _ Shared03.fact1341 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact907 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic29 _ _ _ Shared03.fact1355 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact908 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic29 _ _ _ Shared03.fact1351 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact909 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic27 _ _ _ Shared03.fact843 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact910 : TopologyByExample.ScottTopologySpace (sp31) :=
  propLogic31 _ _ _ Shared03.fact1431 Shared03.fact1349 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact911 : TopologyByExample.BSpace (sp66) :=
  propLogic83 _ _ _ Shared03.fact1020 Shared03.fact1416 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact912 : TopologyByExample.BSpace (sp31) :=
  propLogic31 _ _ _ Shared03.fact321 fact911 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact913 : TopologyByExample.CSpace (sp66) :=
  propLogic83 _ _ _ Shared03.fact1021 Shared03.fact1419 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact914 : TopologyByExample.CSpace (sp31) :=
  propLogic31 _ _ _ Shared03.fact322 fact913 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact915 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic31 _ _ _ Shared03.fact324 Shared03.fact1340 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact916 : ¬(CompactSpace (sp31)) :=
  propLogic29 _ _ _ Shared03.fact1338 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact917 : LocallyCompactSpace (sp31) :=
  propLogic31 _ _ _ Shared03.fact323 Shared03.fact1345 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact918 : PrespectralSpace (sp31) :=
  propLogic31 _ _ _ Shared03.fact861 Shared03.fact1339 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact919 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic83 _ _ _ Shared03.fact1360 Shared03.fact1421 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact920 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic31 _ _ _ Shared03.fact1396 fact919 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact921 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic29 _ _ _ Shared03.fact1346 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact922 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic27 _ _ _ Shared03.fact1413 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact923 : ¬(Finite (sp31)) :=
  propLogic27 _ _ _ Shared03.fact1401 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact924 : Countable (sp66) :=
  propLogic83 _ _ _ Shared03.fact1034 Shared03.fact243 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact925 : Countable (sp31) :=
  propLogic31 _ _ _ Shared03.fact338 fact924 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact926 : FirstCountableTopology (sp31) :=
  propLogic31 _ _ _ Shared03.fact340 Shared03.fact1343 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact927 : SecondCountableTopology (sp31) :=
  propLogic31 _ _ _ Shared03.fact339 Shared03.fact1350 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact928 : ¬(BaireSpace (sp31)) :=
  propLogic29 _ _ _ Shared03.fact1337 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact929 : T0Space (sp31) :=
  propLogic31 _ _ _ Shared03.fact363 Shared03.fact1352 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact930 : TopologyByExample.TDSpace (sp66) :=
  propLogic83 _ _ _ Shared03.fact1059 Shared03.fact252 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact931 : AlexandrovDiscrete (sp66) :=
  propLogic83 _ _ _ Shared03.fact1019 Shared03.fact213 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact932 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic19 _ _ fact854 («conditional_rule.open-extension-t-d» (X := (sp46)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition933 : Nonempty (sp46) := by
  have h1930 : Nonempty TopologyByExample.KhalimskyLine := condition533
  let : Nonempty TopologyByExample.KhalimskyLine := h1930
  have h1929 : Nonempty (sp46) := inferInstance
  exact h1929
private theorem fact934 : ¬(T1Space (sp18)) :=
  have _h1931 : Nonempty (sp46) := condition933
  propLogic15 _ («conditional_rule.open-extension-not-t1» (X := (sp46)))
private theorem fact935 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have _h1934 : Nonempty (sp46) := condition933
  propLogic15 _ («conditional_rule.open-extension-not-kc-space» (X := (sp46)))
private theorem fact936 : ¬(T2Space (sp18)) :=
  have _h1937 : Nonempty (sp46) := condition933
  propLogic15 _ («conditional_rule.open-extension-not-t2» (X := (sp46)))
private theorem fact937 : TopologyByExample.DSpace (sp18) :=
  propLogic6 _ _ fact858 («conditional_rule.open-extension-d-space» (X := (sp46)))
private theorem fact938 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic19 _ _ fact859 («conditional_rule.open-extension-well-filtered» (X := (sp46)))
private theorem fact939 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic19 _ _ fact860 («conditional_rule.open-extension-sober» (X := (sp46)))
private theorem fact940 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic19 _ _ fact861 («conditional_rule.open-extension-alexandrov» (X := (sp46)))
private theorem fact941 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic19 _ _ fact862 («conditional_rule.open-extension-scott» (X := (sp46)))
private theorem fact942 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic19 _ _ fact863 («conditional_rule.open-extension-b-space» (X := (sp46)))
private theorem fact943 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic19 _ _ fact864 («conditional_rule.open-extension-c-space» (X := (sp46)))
private theorem fact944 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic6 _ _ fact865 («conditional_rule.open-extension-core-compact» (X := (sp46)))
private theorem fact945 : CompactSpace (sp18) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp46)))
private theorem fact946 : LocallyCompactSpace (sp18) :=
  propLogic6 _ _ fact867 («conditional_rule.open-extension-locally-compact» (X := (sp46)))
private theorem fact947 : PrespectralSpace (sp18) :=
  propLogic6 _ _ fact868 («conditional_rule.open-extension-compact-open-basis» (X := (sp46)))
private theorem fact948 : TopologyByExample.CoherentSpace (sp18) :=
  propLogic6 _ _ fact869 («conditional_rule.open-extension-coherent» (X := (sp46)))
private theorem fact949 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic19 _ _ fact870 («conditional_rule.open-extension-noetherian» (X := (sp46)))
private theorem fact950 : ¬(ZeroDimensionalSpace (sp18)) :=
  have _h1966 : Nonempty (sp46) := condition933
  propLogic15 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp46)))
private theorem fact951 : ¬(Finite (sp18)) :=
  propLogic19 _ _ fact872 («conditional_rule.open-extension-finite» (X := (sp46)))
private theorem fact952 : Countable (sp18) :=
  propLogic6 _ _ fact873 («conditional_rule.open-extension-countable» (X := (sp46)))
private theorem fact953 : FirstCountableTopology (sp18) :=
  propLogic6 _ _ fact874 («conditional_rule.open-extension-first-countable» (X := (sp46)))
private theorem fact954 : SecondCountableTopology (sp18) :=
  propLogic6 _ _ fact875 («conditional_rule.open-extension-second-countable» (X := (sp46)))
private theorem fact955 : ¬(BaireSpace (sp18)) :=
  propLogic19 _ _ fact876 («conditional_rule.open-extension-baire» (X := (sp46)))
private theorem fact956 : T0Space (sp18) :=
  propLogic6 _ _ fact877 («conditional_rule.open-extension-t0» (X := (sp46)))
private theorem fact957 : TopologyByExample.TDSpace (sp50) :=
  propLogic6 _ _ fact878 («conditional_rule.open-extension-t-d» (X := (sp72)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition958 : Nonempty (sp72) := by
  have h1984 : Nonempty TopologyByExample.KhalimskyLine := condition533
  let : Nonempty TopologyByExample.KhalimskyLine := h1984
  have h1983 : Nonempty (sp72) := inferInstance
  exact h1983
private theorem fact959 : ¬(T1Space (sp50)) :=
  have _h1985 : Nonempty (sp72) := condition958
  propLogic15 _ («conditional_rule.open-extension-not-t1» (X := (sp72)))
private theorem fact960 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have _h1988 : Nonempty (sp72) := condition958
  propLogic15 _ («conditional_rule.open-extension-not-kc-space» (X := (sp72)))
private theorem fact961 : ¬(T2Space (sp50)) :=
  have _h1991 : Nonempty (sp72) := condition958
  propLogic15 _ («conditional_rule.open-extension-not-t2» (X := (sp72)))
private theorem fact962 : TopologyByExample.DSpace (sp50) :=
  propLogic6 _ _ fact882 («conditional_rule.open-extension-d-space» (X := (sp72)))
private theorem fact963 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic19 _ _ fact883 («conditional_rule.open-extension-well-filtered» (X := (sp72)))
private theorem fact964 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic19 _ _ fact884 («conditional_rule.open-extension-sober» (X := (sp72)))
private theorem fact965 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic19 _ _ fact885 («conditional_rule.open-extension-alexandrov» (X := (sp72)))
private theorem fact966 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic19 _ _ fact886 («conditional_rule.open-extension-scott» (X := (sp72)))
private theorem fact967 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic19 _ _ fact887 («conditional_rule.open-extension-b-space» (X := (sp72)))
private theorem fact968 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic19 _ _ fact888 («conditional_rule.open-extension-c-space» (X := (sp72)))
private theorem fact969 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic6 _ _ fact889 («conditional_rule.open-extension-core-compact» (X := (sp72)))
private theorem fact970 : CompactSpace (sp50) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp72)))
private theorem fact971 : LocallyCompactSpace (sp50) :=
  propLogic6 _ _ fact891 («conditional_rule.open-extension-locally-compact» (X := (sp72)))
private theorem fact972 : PrespectralSpace (sp50) :=
  propLogic6 _ _ fact892 («conditional_rule.open-extension-compact-open-basis» (X := (sp72)))
private theorem fact973 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic6 _ _ fact893 («conditional_rule.open-extension-coherent» (X := (sp72)))
private theorem fact974 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic19 _ _ fact894 («conditional_rule.open-extension-noetherian» (X := (sp72)))
private theorem fact975 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h2020 : Nonempty (sp72) := condition958
  propLogic15 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp72)))
private theorem fact976 : ¬(Finite (sp50)) :=
  propLogic19 _ _ fact896 («conditional_rule.open-extension-finite» (X := (sp72)))
private theorem fact977 : Countable (sp50) :=
  propLogic6 _ _ fact897 («conditional_rule.open-extension-countable» (X := (sp72)))
private theorem fact978 : FirstCountableTopology (sp50) :=
  propLogic6 _ _ fact898 («conditional_rule.open-extension-first-countable» (X := (sp72)))
private theorem fact979 : SecondCountableTopology (sp50) :=
  propLogic6 _ _ fact899 («conditional_rule.open-extension-second-countable» (X := (sp72)))
private theorem fact980 : ¬(BaireSpace (sp50)) :=
  propLogic19 _ _ fact900 («conditional_rule.open-extension-baire» (X := (sp72)))
private theorem fact981 : T0Space (sp50) :=
  propLogic6 _ _ fact901 («conditional_rule.open-extension-t0» (X := (sp72)))
private theorem fact982 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic19 _ _ fact902 («conditional_rule.open-extension-t-d» (X := (sp31)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition983 : Nonempty (sp31) := by
  have h2038 : Nonempty TopologyByExample.NatTopScottSpace := condition736
  let : Nonempty TopologyByExample.NatTopScottSpace := h2038
  have h2037 : Nonempty (sp31) := inferInstance
  exact h2037
private theorem fact984 : ¬(T1Space (sp10)) :=
  have _h2039 : Nonempty (sp31) := condition983
  propLogic15 _ («conditional_rule.open-extension-not-t1» (X := (sp31)))
private theorem fact985 : ¬(TopologyByExample.KCSpace (sp10)) :=
  have _h2042 : Nonempty (sp31) := condition983
  propLogic15 _ («conditional_rule.open-extension-not-kc-space» (X := (sp31)))
private theorem fact986 : ¬(T2Space (sp10)) :=
  have _h2045 : Nonempty (sp31) := condition983
  propLogic15 _ («conditional_rule.open-extension-not-t2» (X := (sp31)))
private theorem fact987 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic19 _ _ fact906 («conditional_rule.open-extension-d-space» (X := (sp31)))
private theorem fact988 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic19 _ _ fact907 («conditional_rule.open-extension-well-filtered» (X := (sp31)))
private theorem fact989 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic19 _ _ fact908 («conditional_rule.open-extension-sober» (X := (sp31)))
private theorem fact990 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic19 _ _ fact909 («conditional_rule.open-extension-alexandrov» (X := (sp31)))
private theorem fact991 : TopologyByExample.ScottTopologySpace (sp10) :=
  propLogic6 _ _ fact910 («conditional_rule.open-extension-scott» (X := (sp31)))
private theorem fact992 : TopologyByExample.BSpace (sp10) :=
  propLogic6 _ _ fact912 («conditional_rule.open-extension-b-space» (X := (sp31)))
private theorem fact993 : TopologyByExample.CSpace (sp10) :=
  propLogic6 _ _ fact914 («conditional_rule.open-extension-c-space» (X := (sp31)))
private theorem fact994 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic6 _ _ fact915 («conditional_rule.open-extension-core-compact» (X := (sp31)))
private theorem fact995 : CompactSpace (sp10) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp31)))
private theorem fact996 : LocallyCompactSpace (sp10) :=
  propLogic6 _ _ fact917 («conditional_rule.open-extension-locally-compact» (X := (sp31)))
private theorem fact997 : PrespectralSpace (sp10) :=
  propLogic6 _ _ fact918 («conditional_rule.open-extension-compact-open-basis» (X := (sp31)))
private theorem fact998 : TopologyByExample.CoherentSpace (sp10) :=
  propLogic6 _ _ fact920 («conditional_rule.open-extension-coherent» (X := (sp31)))
private theorem fact999 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic19 _ _ fact921 («conditional_rule.open-extension-noetherian» (X := (sp31)))
private theorem fact1000 : ¬(ZeroDimensionalSpace (sp10)) :=
  have _h2074 : Nonempty (sp31) := condition983
  propLogic15 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp31)))
private theorem fact1001 : ¬(Finite (sp10)) :=
  propLogic19 _ _ fact923 («conditional_rule.open-extension-finite» (X := (sp31)))
private theorem fact1002 : Countable (sp10) :=
  propLogic6 _ _ fact925 («conditional_rule.open-extension-countable» (X := (sp31)))
private theorem fact1003 : FirstCountableTopology (sp10) :=
  propLogic6 _ _ fact926 («conditional_rule.open-extension-first-countable» (X := (sp31)))
private theorem fact1004 : SecondCountableTopology (sp10) :=
  propLogic6 _ _ fact927 («conditional_rule.open-extension-second-countable» (X := (sp31)))
private theorem fact1005 : ¬(BaireSpace (sp10)) :=
  propLogic19 _ _ fact928 («conditional_rule.open-extension-baire» (X := (sp31)))
private theorem fact1006 : T0Space (sp10) :=
  propLogic6 _ _ fact929 («conditional_rule.open-extension-t0» (X := (sp31)))
private theorem fact1007 : TopologyByExample.TDSpace (sp41) :=
  propLogic6 _ _ fact930 («conditional_rule.open-extension-t-d» (X := (sp66)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1008 : Nonempty (sp66) := by
  have h2092 : Nonempty TopologyByExample.KhalimskyLine := condition533
  let : Nonempty TopologyByExample.KhalimskyLine := h2092
  have h2091 : Nonempty (sp66) := inferInstance
  exact h2091
private theorem fact1009 : ¬(T1Space (sp41)) :=
  have _h2093 : Nonempty (sp66) := condition1008
  propLogic15 _ («conditional_rule.open-extension-not-t1» (X := (sp66)))
private theorem fact1010 : ¬(TopologyByExample.KCSpace (sp41)) :=
  have _h2096 : Nonempty (sp66) := condition1008
  propLogic15 _ («conditional_rule.open-extension-not-kc-space» (X := (sp66)))
private theorem fact1011 : ¬(T2Space (sp41)) :=
  have _h2099 : Nonempty (sp66) := condition1008
  propLogic15 _ («conditional_rule.open-extension-not-t2» (X := (sp66)))
private theorem fact1012 : ¬(TopologyByExample.DSpace (sp41)) :=
  propLogic19 _ _ Shared03.fact1341 («conditional_rule.open-extension-d-space» (X := (sp66)))
private theorem fact1013 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic19 _ _ Shared03.fact1355 («conditional_rule.open-extension-well-filtered» (X := (sp66)))
private theorem fact1014 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic19 _ _ Shared03.fact1351 («conditional_rule.open-extension-sober» (X := (sp66)))
private theorem fact1015 : AlexandrovDiscrete (sp41) :=
  propLogic6 _ _ fact931 («conditional_rule.open-extension-alexandrov» (X := (sp66)))
private theorem fact1016 : TopologyByExample.ScottTopologySpace (sp41) :=
  propLogic6 _ _ Shared03.fact1349 («conditional_rule.open-extension-scott» (X := (sp66)))
private theorem fact1017 : TopologyByExample.BSpace (sp41) :=
  propLogic6 _ _ fact911 («conditional_rule.open-extension-b-space» (X := (sp66)))
private theorem fact1018 : TopologyByExample.CSpace (sp41) :=
  propLogic6 _ _ fact913 («conditional_rule.open-extension-c-space» (X := (sp66)))
private theorem fact1019 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic6 _ _ Shared03.fact1340 («conditional_rule.open-extension-core-compact» (X := (sp66)))
private theorem fact1020 : CompactSpace (sp41) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp66)))
private theorem fact1021 : LocallyCompactSpace (sp41) :=
  propLogic6 _ _ Shared03.fact1345 («conditional_rule.open-extension-locally-compact» (X := (sp66)))
private theorem fact1022 : PrespectralSpace (sp41) :=
  propLogic6 _ _ Shared03.fact1339 («conditional_rule.open-extension-compact-open-basis» (X := (sp66)))
private theorem fact1023 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic6 _ _ fact919 («conditional_rule.open-extension-coherent» (X := (sp66)))
private theorem fact1024 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic19 _ _ Shared03.fact1346 («conditional_rule.open-extension-noetherian» (X := (sp66)))
private theorem fact1025 : ¬(ZeroDimensionalSpace (sp41)) :=
  have _h2128 : Nonempty (sp66) := condition1008
  propLogic15 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact1026 : ¬(Finite (sp41)) :=
  propLogic19 _ _ Shared03.fact1342 («conditional_rule.open-extension-finite» (X := (sp66)))
private theorem fact1027 : Countable (sp41) :=
  propLogic6 _ _ fact924 («conditional_rule.open-extension-countable» (X := (sp66)))
private theorem fact1028 : FirstCountableTopology (sp41) :=
  propLogic6 _ _ Shared03.fact1343 («conditional_rule.open-extension-first-countable» (X := (sp66)))
private theorem fact1029 : SecondCountableTopology (sp41) :=
  propLogic6 _ _ Shared03.fact1350 («conditional_rule.open-extension-second-countable» (X := (sp66)))
private theorem fact1030 : ¬(BaireSpace (sp41)) :=
  propLogic19 _ _ Shared03.fact1337 («conditional_rule.open-extension-baire» (X := (sp66)))
private theorem fact1031 : T0Space (sp41) :=
  propLogic6 _ _ Shared03.fact1352 («conditional_rule.open-extension-t0» (X := (sp66)))
private theorem fact1032 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic19 _ _ fact2 («conditional_rule.closed-extension-t-d» (X := (sp65)))
private theorem fact1033 : ¬(T1Space (sp36)) :=
  have _h2145 : Nonempty (sp65) := condition83
  propLogic15 _ («conditional_rule.closed-extension-not-t1» (X := (sp65)))
private theorem fact1034 : ¬(TopologyByExample.KCSpace (sp36)) :=
  have _h2148 : Nonempty (sp65) := condition83
  propLogic15 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp65)))
private theorem fact1035 : ¬(T2Space (sp36)) :=
  have _h2151 : Nonempty (sp65) := condition83
  propLogic15 _ («conditional_rule.closed-extension-not-t2» (X := (sp65)))
private theorem fact1036 : TopologyByExample.DSpace (sp36) :=
  propLogic6 _ _ fact6 («conditional_rule.closed-extension-d-space» (X := (sp65)))
private theorem fact1037 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic19 _ _ fact7 («conditional_rule.closed-extension-well-filtered» (X := (sp65)))
private theorem fact1038 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic19 _ _ fact8 («conditional_rule.closed-extension-sober» (X := (sp65)))
private theorem fact1039 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic18 _ _ fact9 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp65)))
private theorem fact1040 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic25 _ _ _ fact10 («conditional_rule.closed-extension-scott» (X := (sp65)))
private theorem fact1041 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic19 _ _ fact11 («conditional_rule.closed-extension-b-space» (X := (sp65)))
private theorem fact1042 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic19 _ _ fact12 («conditional_rule.closed-extension-c-space» (X := (sp65)))
private theorem fact1043 : ¬(TopologyByExample.CoreCompactSpace (sp36)) :=
  propLogic19 _ _ fact13 («conditional_rule.closed-extension-core-compact» (X := (sp65)))
private theorem fact1044 : ¬(CompactSpace (sp36)) :=
  propLogic19 _ _ fact14 («conditional_rule.closed-extension-compact» (X := (sp65)))
private theorem fact1045 : ¬(LocallyCompactSpace (sp36)) :=
  propLogic19 _ _ fact15 («conditional_rule.closed-extension-locally-compact» (X := (sp65)))
private theorem fact1046 : ¬(PrespectralSpace (sp36)) :=
  propLogic19 _ _ fact16 («conditional_rule.closed-extension-compact-open-basis» (X := (sp65)))
private theorem fact1047 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  propLogic19 _ _ fact17 («conditional_rule.closed-extension-coherent» (X := (sp65)))
private theorem fact1048 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic19 _ _ fact18 («conditional_rule.closed-extension-noetherian» (X := (sp65)))
private theorem fact1049 : ¬(ZeroDimensionalSpace (sp36)) :=
  have _h2180 : Nonempty (sp65) := condition83
  propLogic15 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp65)))
private theorem fact1050 : ¬(Finite (sp36)) :=
  propLogic19 _ _ fact20 («conditional_rule.closed-extension-finite» (X := (sp65)))
private theorem fact1051 : ¬(Countable (sp36)) :=
  propLogic19 _ _ fact21 («conditional_rule.closed-extension-countable» (X := (sp65)))
private theorem fact1052 : ¬(FirstCountableTopology (sp36)) :=
  propLogic19 _ _ fact22 («conditional_rule.closed-extension-first-countable» (X := (sp65)))
private theorem fact1053 : ¬(SecondCountableTopology (sp36)) :=
  propLogic19 _ _ fact23 («conditional_rule.closed-extension-second-countable» (X := (sp65)))
private theorem fact1054 : BaireSpace (sp36) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp65)))
private theorem fact1055 : T0Space (sp36) :=
  propLogic6 _ _ fact25 («conditional_rule.closed-extension-t0» (X := (sp65)))
private theorem fact1056 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic12 _ _ fact82 («conditional_rule.closed-extension-t-d» (X := (sp40)))
private theorem fact1057 : ¬(T1Space (sp12)) :=
  propLogic1 _ _ fact1056 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp12)))
private theorem fact1058 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic12 _ _ fact98 («conditional_rule.closed-extension-coherent» (X := (sp40)))
private theorem fact1059 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic1 _ _ fact1058 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp12)))
private theorem fact1060 : TopologyByExample.PathPreconnectedSpace (sp12) :=
  propLogic13 _ («conditional_rule.closed-extension-path-connected» (X := (sp40)))
private theorem fact1061 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp40)) :=
  have _h2207 : Nonempty (sp65) := condition83
  propLogic15 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp65)))
private theorem fact1062 : ¬(TopologyByExample.ArcConnectedSpace (sp12)) :=
  propLogic11 _ _ fact1061 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp40)))
private theorem fact1063 : ¬(T2Space (sp12)) :=
  propLogic43 _ _ _ fact1060 fact1062 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp12)))
private theorem fact1064 : TopologyByExample.DSpace (sp12) :=
  propLogic14 _ _ fact87 («conditional_rule.closed-extension-d-space» (X := (sp40)))
private theorem fact1065 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic12 _ _ fact88 («conditional_rule.closed-extension-well-filtered» (X := (sp40)))
private theorem fact1066 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic12 _ _ fact89 («conditional_rule.closed-extension-sober» (X := (sp40)))
private theorem fact1067 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic11 _ _ fact90 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp40)))
private theorem fact1068 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic95 _ _ _ fact91 («conditional_rule.closed-extension-scott» (X := (sp40)))
private theorem fact1069 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic12 _ _ fact92 («conditional_rule.closed-extension-b-space» (X := (sp40)))
private theorem fact1070 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic12 _ _ fact93 («conditional_rule.closed-extension-c-space» (X := (sp40)))
private theorem fact1071 : ¬(TopologyByExample.CoreCompactSpace (sp12)) :=
  propLogic12 _ _ fact94 («conditional_rule.closed-extension-core-compact» (X := (sp40)))
private theorem fact1072 : CompactSpace (sp12) :=
  propLogic14 _ _ fact95 («conditional_rule.closed-extension-compact» (X := (sp40)))
private theorem fact1073 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic12 _ _ fact96 («conditional_rule.closed-extension-locally-compact» (X := (sp40)))
private theorem fact1074 : ¬(PrespectralSpace (sp12)) :=
  propLogic12 _ _ fact97 («conditional_rule.closed-extension-compact-open-basis» (X := (sp40)))
private theorem fact1075 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic12 _ _ fact99 («conditional_rule.closed-extension-noetherian» (X := (sp40)))
private theorem fact1076 : LocallyPathConnectedSpace (sp12) :=
  propLogic13 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp40)))
private theorem fact1077 : LocallyConnectedSpace (sp12) :=
  propLogic7 _ _ fact1076 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp12)))
private theorem fact1078 : CountablyCompactSpace (sp40) :=
  propLogic13 _ («conditional_rule.open-extension-countably-compact» (X := (sp65)))
private theorem fact1079 : CountablyCompactSpace (sp12) :=
  propLogic14 _ _ fact1078 («conditional_rule.closed-extension-countably-compact» (X := (sp40)))
private theorem fact1080 : ¬(FirstCountableTopology (sp12)) :=
  propLogic12 _ _ fact103 («conditional_rule.closed-extension-first-countable» (X := (sp40)))
private theorem fact1081 : ¬(PerfectlyNormalSpace (sp12)) :=
  propLogic47 _ _ _ fact1079 fact1080 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp12)))
private theorem fact1082 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic47 _ _ _ fact1077 fact1081 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp12)))
private theorem fact1083 : ¬(Finite (sp12)) :=
  propLogic12 _ _ fact101 («conditional_rule.closed-extension-finite» (X := (sp40)))
private theorem fact1084 : ¬(Countable (sp12)) :=
  propLogic12 _ _ fact102 («conditional_rule.closed-extension-countable» (X := (sp40)))
private theorem fact1085 : ¬(SecondCountableTopology (sp12)) :=
  propLogic12 _ _ fact104 («conditional_rule.closed-extension-second-countable» (X := (sp40)))
private theorem fact1086 : BaireSpace (sp12) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp40)))
private theorem fact1087 : T0Space (sp12) :=
  propLogic14 _ _ fact106 («conditional_rule.closed-extension-t0» (X := (sp40)))
private theorem fact1088 : ¬(TopologyByExample.TDSpace (sp54)) :=
  propLogic19 _ _ fact135 («conditional_rule.closed-extension-t-d» (X := (sp74)))
private theorem fact1089 : ¬(T1Space (sp54)) :=
  have _h2262 : Nonempty (sp74) := condition186
  propLogic15 _ («conditional_rule.closed-extension-not-t1» (X := (sp74)))
private theorem fact1090 : ¬(TopologyByExample.KCSpace (sp54)) :=
  have _h2265 : Nonempty (sp74) := condition186
  propLogic15 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp74)))
private theorem fact1091 : ¬(T2Space (sp54)) :=
  have _h2268 : Nonempty (sp74) := condition186
  propLogic15 _ («conditional_rule.closed-extension-not-t2» (X := (sp74)))
private theorem fact1092 : TopologyByExample.DSpace (sp54) :=
  propLogic6 _ _ fact139 («conditional_rule.closed-extension-d-space» (X := (sp74)))
private theorem fact1093 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic19 _ _ fact140 («conditional_rule.closed-extension-well-filtered» (X := (sp74)))
private theorem fact1094 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic19 _ _ fact141 («conditional_rule.closed-extension-sober» (X := (sp74)))
private theorem fact1095 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic18 _ _ fact142 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp74)))
private theorem fact1096 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic25 _ _ _ fact143 («conditional_rule.closed-extension-scott» (X := (sp74)))
private theorem fact1097 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic19 _ _ fact144 («conditional_rule.closed-extension-b-space» (X := (sp74)))
private theorem fact1098 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic19 _ _ fact145 («conditional_rule.closed-extension-c-space» (X := (sp74)))
private theorem fact1099 : ¬(TopologyByExample.CoreCompactSpace (sp54)) :=
  propLogic19 _ _ fact146 («conditional_rule.closed-extension-core-compact» (X := (sp74)))
private theorem fact1100 : ¬(CompactSpace (sp54)) :=
  propLogic19 _ _ fact147 («conditional_rule.closed-extension-compact» (X := (sp74)))
private theorem fact1101 : ¬(LocallyCompactSpace (sp54)) :=
  propLogic19 _ _ fact148 («conditional_rule.closed-extension-locally-compact» (X := (sp74)))
private theorem fact1102 : ¬(PrespectralSpace (sp54)) :=
  propLogic19 _ _ fact149 («conditional_rule.closed-extension-compact-open-basis» (X := (sp74)))
private theorem fact1103 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic6 _ _ fact150 («conditional_rule.closed-extension-coherent» (X := (sp74)))
private theorem fact1104 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic19 _ _ fact151 («conditional_rule.closed-extension-noetherian» (X := (sp74)))
private theorem fact1105 : ¬(ZeroDimensionalSpace (sp54)) :=
  have _h2297 : Nonempty (sp74) := condition186
  propLogic15 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp74)))
private theorem fact1106 : ¬(Finite (sp54)) :=
  propLogic19 _ _ fact153 («conditional_rule.closed-extension-finite» (X := (sp74)))
private theorem fact1107 : ¬(Countable (sp54)) :=
  propLogic19 _ _ fact154 («conditional_rule.closed-extension-countable» (X := (sp74)))
private theorem fact1108 : ¬(FirstCountableTopology (sp54)) :=
  propLogic19 _ _ fact155 («conditional_rule.closed-extension-first-countable» (X := (sp74)))
private theorem fact1109 : ¬(SecondCountableTopology (sp54)) :=
  propLogic19 _ _ fact156 («conditional_rule.closed-extension-second-countable» (X := (sp74)))
private theorem fact1110 : BaireSpace (sp54) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp74)))
private theorem fact1111 : T0Space (sp54) :=
  propLogic6 _ _ fact158 («conditional_rule.closed-extension-t0» (X := (sp74)))
private theorem fact1112 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic12 _ _ fact183 («conditional_rule.closed-extension-t-d» (X := (sp55)))
private theorem fact1113 : ¬(T1Space (sp25)) :=
  propLogic1 _ _ fact1112 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp25)))
private theorem fact1114 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic12 _ _ fact191 («conditional_rule.closed-extension-well-filtered» (X := (sp55)))
private theorem fact1115 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic3 _ _ fact1114 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp25)))
private theorem fact1116 : TopologyByExample.PathPreconnectedSpace (sp25) :=
  propLogic13 _ («conditional_rule.closed-extension-path-connected» (X := (sp55)))
private theorem fact1117 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp55)) :=
  have _h2324 : Nonempty (sp74) := condition186
  propLogic15 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp74)))
private theorem fact1118 : ¬(TopologyByExample.ArcConnectedSpace (sp25)) :=
  propLogic11 _ _ fact1117 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp55)))
private theorem fact1119 : ¬(T2Space (sp25)) :=
  propLogic43 _ _ _ fact1116 fact1118 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp25)))
private theorem fact1120 : TopologyByExample.DSpace (sp25) :=
  propLogic14 _ _ fact190 («conditional_rule.closed-extension-d-space» (X := (sp55)))
private theorem fact1121 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic12 _ _ fact192 («conditional_rule.closed-extension-sober» (X := (sp55)))
private theorem fact1122 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic11 _ _ fact193 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp55)))
private theorem fact1123 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic95 _ _ _ fact194 («conditional_rule.closed-extension-scott» (X := (sp55)))
private theorem fact1124 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic12 _ _ fact195 («conditional_rule.closed-extension-b-space» (X := (sp55)))
private theorem fact1125 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic12 _ _ fact196 («conditional_rule.closed-extension-c-space» (X := (sp55)))
private theorem fact1126 : ¬(TopologyByExample.CoreCompactSpace (sp25)) :=
  propLogic12 _ _ fact197 («conditional_rule.closed-extension-core-compact» (X := (sp55)))
private theorem fact1127 : CompactSpace (sp25) :=
  propLogic14 _ _ fact198 («conditional_rule.closed-extension-compact» (X := (sp55)))
private theorem fact1128 : ¬(LocallyCompactSpace (sp25)) :=
  propLogic12 _ _ fact199 («conditional_rule.closed-extension-locally-compact» (X := (sp55)))
private theorem fact1129 : ¬(PrespectralSpace (sp25)) :=
  propLogic12 _ _ fact200 («conditional_rule.closed-extension-compact-open-basis» (X := (sp55)))
private theorem fact1130 : TopologyByExample.CoherentSpace (sp25) :=
  propLogic14 _ _ fact201 («conditional_rule.closed-extension-coherent» (X := (sp55)))
private theorem fact1131 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic12 _ _ fact202 («conditional_rule.closed-extension-noetherian» (X := (sp55)))
private theorem fact1132 : LocallyPathConnectedSpace (sp25) :=
  propLogic13 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp55)))
private theorem fact1133 : LocallyConnectedSpace (sp25) :=
  propLogic7 _ _ fact1132 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp25)))
private theorem fact1134 : CountablyCompactSpace (sp55) :=
  propLogic13 _ («conditional_rule.open-extension-countably-compact» (X := (sp74)))
private theorem fact1135 : CountablyCompactSpace (sp25) :=
  propLogic14 _ _ fact1134 («conditional_rule.closed-extension-countably-compact» (X := (sp55)))
private theorem fact1136 : ¬(FirstCountableTopology (sp25)) :=
  propLogic12 _ _ fact206 («conditional_rule.closed-extension-first-countable» (X := (sp55)))
private theorem fact1137 : ¬(PerfectlyNormalSpace (sp25)) :=
  propLogic47 _ _ _ fact1135 fact1136 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp25)))
private theorem fact1138 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic47 _ _ _ fact1133 fact1137 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp25)))
private theorem fact1139 : ¬(Finite (sp25)) :=
  propLogic12 _ _ fact204 («conditional_rule.closed-extension-finite» (X := (sp55)))
private theorem fact1140 : ¬(Countable (sp25)) :=
  propLogic12 _ _ fact205 («conditional_rule.closed-extension-countable» (X := (sp55)))
private theorem fact1141 : ¬(SecondCountableTopology (sp25)) :=
  propLogic12 _ _ fact207 («conditional_rule.closed-extension-second-countable» (X := (sp55)))
private theorem fact1142 : BaireSpace (sp25) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp55)))
private theorem fact1143 : T0Space (sp25) :=
  propLogic14 _ _ fact209 («conditional_rule.closed-extension-t0» (X := (sp55)))
private theorem fact1144 : ¬(T1Space (sp5)) :=
  propLogic27 _ _ _ Shared03.fact1174 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))
private theorem fact1145 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic27 _ _ _ Shared03.fact1155 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))
private theorem fact1146 : ¬(T2Space (sp5)) :=
  propLogic27 _ _ _ Shared03.fact1176 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))
private theorem fact1147 : ¬(CompactSpace (sp5)) :=
  propLogic29 _ _ _ Shared01.fact1505 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))
private theorem fact1148 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic27 _ _ _ Shared03.fact1184 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))
private theorem fact1149 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic19 _ _ fact259 («conditional_rule.closed-extension-t-d» (X := (sp61)))
private theorem fact1150 : ¬(T1Space (sp32)) :=
  have _h2389 : Nonempty (sp61) := condition301
  propLogic15 _ («conditional_rule.closed-extension-not-t1» (X := (sp61)))
private theorem fact1151 : ¬(TopologyByExample.KCSpace (sp32)) :=
  have _h2392 : Nonempty (sp61) := condition301
  propLogic15 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp61)))
private theorem fact1152 : ¬(T2Space (sp32)) :=
  have _h2395 : Nonempty (sp61) := condition301
  propLogic15 _ («conditional_rule.closed-extension-not-t2» (X := (sp61)))
private theorem fact1153 : TopologyByExample.DSpace (sp32) :=
  propLogic6 _ _ fact263 («conditional_rule.closed-extension-d-space» (X := (sp61)))
private theorem fact1154 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic19 _ _ fact264 («conditional_rule.closed-extension-well-filtered» (X := (sp61)))
private theorem fact1155 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic19 _ _ fact265 («conditional_rule.closed-extension-sober» (X := (sp61)))
private theorem fact1156 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic18 _ _ fact266 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp61)))
private theorem fact1157 : TopologyByExample.ScottTopologySpace (sp32) :=
  propLogic142 _ _ _ fact58 fact263 («conditional_rule.closed-extension-scott» (X := (sp61)))
private theorem fact1158 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic19 _ _ fact267 («conditional_rule.closed-extension-b-space» (X := (sp61)))
private theorem fact1159 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic19 _ _ fact61 («conditional_rule.closed-extension-c-space» (X := (sp61)))
private theorem fact1160 : ¬(TopologyByExample.CoreCompactSpace (sp32)) :=
  propLogic19 _ _ fact63 («conditional_rule.closed-extension-core-compact» (X := (sp61)))
private theorem fact1161 : ¬(CompactSpace (sp32)) :=
  propLogic19 _ _ fact268 («conditional_rule.closed-extension-compact» (X := (sp61)))
private theorem fact1162 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic19 _ _ fact66 («conditional_rule.closed-extension-locally-compact» (X := (sp61)))
private theorem fact1163 : ¬(PrespectralSpace (sp32)) :=
  propLogic19 _ _ fact269 («conditional_rule.closed-extension-compact-open-basis» (X := (sp61)))
private theorem fact1164 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic19 _ _ fact69 («conditional_rule.closed-extension-coherent» (X := (sp61)))
private theorem fact1165 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic19 _ _ fact270 («conditional_rule.closed-extension-noetherian» (X := (sp61)))
private theorem fact1166 : ¬(ZeroDimensionalSpace (sp32)) :=
  have _h2424 : Nonempty (sp61) := condition301
  propLogic15 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp61)))
private theorem fact1167 : ¬(Finite (sp32)) :=
  propLogic19 _ _ fact272 («conditional_rule.closed-extension-finite» (X := (sp61)))
private theorem fact1168 : Countable (sp32) :=
  propLogic6 _ _ fact273 («conditional_rule.closed-extension-countable» (X := (sp61)))
private theorem fact1169 : ¬(FirstCountableTopology (sp32)) :=
  propLogic19 _ _ fact75 («conditional_rule.closed-extension-first-countable» (X := (sp61)))
private theorem fact1170 : ¬(SecondCountableTopology (sp32)) :=
  propLogic19 _ _ fact77 («conditional_rule.closed-extension-second-countable» (X := (sp61)))
private theorem fact1171 : BaireSpace (sp32) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp61)))
private theorem fact1172 : T0Space (sp32) :=
  propLogic6 _ _ fact80 («conditional_rule.closed-extension-t0» (X := (sp61)))
private theorem fact1173 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic12 _ _ fact300 («conditional_rule.closed-extension-t-d» (X := (sp35)))
private theorem fact1174 : ¬(T1Space (sp9)) :=
  propLogic1 _ _ fact1173 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp9)))
private theorem fact1175 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic12 _ _ fact316 («conditional_rule.closed-extension-coherent» (X := (sp35)))
private theorem fact1176 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic1 _ _ fact1175 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp9)))
private theorem fact1177 : TopologyByExample.PathPreconnectedSpace (sp9) :=
  propLogic13 _ («conditional_rule.closed-extension-path-connected» (X := (sp35)))
private theorem fact1178 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp35)) :=
  have _h2451 : Nonempty (sp61) := condition301
  propLogic15 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp61)))
private theorem fact1179 : ¬(TopologyByExample.ArcConnectedSpace (sp9)) :=
  propLogic11 _ _ fact1178 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp35)))
private theorem fact1180 : ¬(T2Space (sp9)) :=
  propLogic43 _ _ _ fact1177 fact1179 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp9)))
private theorem fact1181 : TopologyByExample.DSpace (sp9) :=
  propLogic14 _ _ fact305 («conditional_rule.closed-extension-d-space» (X := (sp35)))
private theorem fact1182 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic12 _ _ fact306 («conditional_rule.closed-extension-well-filtered» (X := (sp35)))
private theorem fact1183 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic12 _ _ fact307 («conditional_rule.closed-extension-sober» (X := (sp35)))
private theorem fact1184 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic11 _ _ fact308 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp35)))
private theorem fact1185 : TopologyByExample.ScottTopologySpace (sp9) :=
  propLogic16 _ _ _ fact309 fact305 («conditional_rule.closed-extension-scott» (X := (sp35)))
private theorem fact1186 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic12 _ _ fact310 («conditional_rule.closed-extension-b-space» (X := (sp35)))
private theorem fact1187 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic12 _ _ fact311 («conditional_rule.closed-extension-c-space» (X := (sp35)))
private theorem fact1188 : ¬(TopologyByExample.CoreCompactSpace (sp9)) :=
  propLogic12 _ _ fact312 («conditional_rule.closed-extension-core-compact» (X := (sp35)))
private theorem fact1189 : CompactSpace (sp9) :=
  propLogic14 _ _ fact313 («conditional_rule.closed-extension-compact» (X := (sp35)))
private theorem fact1190 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic12 _ _ fact314 («conditional_rule.closed-extension-locally-compact» (X := (sp35)))
private theorem fact1191 : ¬(PrespectralSpace (sp9)) :=
  propLogic12 _ _ fact315 («conditional_rule.closed-extension-compact-open-basis» (X := (sp35)))
private theorem fact1192 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic12 _ _ fact317 («conditional_rule.closed-extension-noetherian» (X := (sp35)))
private theorem fact1193 : LocallyPathConnectedSpace (sp9) :=
  propLogic13 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp35)))
private theorem fact1194 : LocallyConnectedSpace (sp9) :=
  propLogic7 _ _ fact1193 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp9)))
private theorem fact1195 : CountablyCompactSpace (sp35) :=
  propLogic13 _ («conditional_rule.open-extension-countably-compact» (X := (sp61)))
private theorem fact1196 : CountablyCompactSpace (sp9) :=
  propLogic14 _ _ fact1195 («conditional_rule.closed-extension-countably-compact» (X := (sp35)))
private theorem fact1197 : ¬(FirstCountableTopology (sp9)) :=
  propLogic12 _ _ fact321 («conditional_rule.closed-extension-first-countable» (X := (sp35)))
private theorem fact1198 : ¬(PerfectlyNormalSpace (sp9)) :=
  propLogic47 _ _ _ fact1196 fact1197 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp9)))
private theorem fact1199 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic47 _ _ _ fact1194 fact1198 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp9)))
private theorem fact1200 : ¬(Finite (sp9)) :=
  propLogic12 _ _ fact319 («conditional_rule.closed-extension-finite» (X := (sp35)))
private theorem fact1201 : Countable (sp9) :=
  propLogic14 _ _ fact320 («conditional_rule.closed-extension-countable» (X := (sp35)))
private theorem fact1202 : ¬(SecondCountableTopology (sp9)) :=
  propLogic12 _ _ fact322 («conditional_rule.closed-extension-second-countable» (X := (sp35)))
private theorem fact1203 : BaireSpace (sp9) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp35)))
private theorem fact1204 : T0Space (sp9) :=
  propLogic14 _ _ fact324 («conditional_rule.closed-extension-t0» (X := (sp35)))
private theorem fact1205 : ¬(TopologyByExample.TDSpace (sp56)) :=
  propLogic19 _ _ fact325 («conditional_rule.closed-extension-t-d» (X := (sp75)))
private theorem fact1206 : ¬(T1Space (sp56)) :=
  have _h2506 : Nonempty (sp75) := condition417
  propLogic15 _ («conditional_rule.closed-extension-not-t1» (X := (sp75)))
private theorem fact1207 : ¬(TopologyByExample.KCSpace (sp56)) :=
  have _h2509 : Nonempty (sp75) := condition417
  propLogic15 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp75)))
private theorem fact1208 : ¬(T2Space (sp56)) :=
  have _h2512 : Nonempty (sp75) := condition417
  propLogic15 _ («conditional_rule.closed-extension-not-t2» (X := (sp75)))
private theorem fact1209 : TopologyByExample.DSpace (sp56) :=
  propLogic6 _ _ fact329 («conditional_rule.closed-extension-d-space» (X := (sp75)))
private theorem fact1210 : ¬(TopologyByExample.WellFilteredSpace (sp56)) :=
  propLogic19 _ _ fact330 («conditional_rule.closed-extension-well-filtered» (X := (sp75)))
private theorem fact1211 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  propLogic19 _ _ fact331 («conditional_rule.closed-extension-sober» (X := (sp75)))
private theorem fact1212 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic18 _ _ fact332 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp75)))
private theorem fact1213 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic25 _ _ _ fact333 («conditional_rule.closed-extension-scott» (X := (sp75)))
private theorem fact1214 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic19 _ _ fact334 («conditional_rule.closed-extension-b-space» (X := (sp75)))
private theorem fact1215 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic19 _ _ fact335 («conditional_rule.closed-extension-c-space» (X := (sp75)))
private theorem fact1216 : ¬(TopologyByExample.CoreCompactSpace (sp56)) :=
  propLogic19 _ _ fact336 («conditional_rule.closed-extension-core-compact» (X := (sp75)))
private theorem fact1217 : ¬(CompactSpace (sp56)) :=
  propLogic19 _ _ fact337 («conditional_rule.closed-extension-compact» (X := (sp75)))
private theorem fact1218 : ¬(LocallyCompactSpace (sp56)) :=
  propLogic19 _ _ fact338 («conditional_rule.closed-extension-locally-compact» (X := (sp75)))
private theorem fact1219 : ¬(PrespectralSpace (sp56)) :=
  propLogic19 _ _ fact339 («conditional_rule.closed-extension-compact-open-basis» (X := (sp75)))
private theorem fact1220 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic6 _ _ fact340 («conditional_rule.closed-extension-coherent» (X := (sp75)))
private theorem fact1221 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic19 _ _ fact341 («conditional_rule.closed-extension-noetherian» (X := (sp75)))
private theorem fact1222 : ¬(ZeroDimensionalSpace (sp56)) :=
  have _h2541 : Nonempty (sp75) := condition417
  propLogic15 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp75)))
private theorem fact1223 : ¬(Finite (sp56)) :=
  propLogic19 _ _ fact343 («conditional_rule.closed-extension-finite» (X := (sp75)))
private theorem fact1224 : Countable (sp56) :=
  propLogic6 _ _ fact344 («conditional_rule.closed-extension-countable» (X := (sp75)))
private theorem fact1225 : ¬(FirstCountableTopology (sp56)) :=
  propLogic19 _ _ fact345 («conditional_rule.closed-extension-first-countable» (X := (sp75)))
private theorem fact1226 : ¬(SecondCountableTopology (sp56)) :=
  propLogic19 _ _ fact346 («conditional_rule.closed-extension-second-countable» (X := (sp75)))
private theorem fact1227 : BaireSpace (sp56) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp75)))
private theorem fact1228 : T0Space (sp56) :=
  propLogic6 _ _ fact348 («conditional_rule.closed-extension-t0» (X := (sp75)))
private theorem fact1229 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic12 _ _ fact415 («conditional_rule.closed-extension-t-d» (X := (sp57)))
private theorem fact1230 : ¬(T1Space (sp28)) :=
  propLogic1 _ _ fact1229 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp28)))
private theorem fact1231 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic12 _ _ fact422 («conditional_rule.closed-extension-well-filtered» (X := (sp57)))
private theorem fact1232 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic3 _ _ fact1231 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp28)))
private theorem fact1233 : TopologyByExample.PathPreconnectedSpace (sp28) :=
  propLogic13 _ («conditional_rule.closed-extension-path-connected» (X := (sp57)))
private theorem fact1234 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp57)) :=
  have _h2568 : Nonempty (sp75) := condition417
  propLogic15 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp75)))
private theorem fact1235 : ¬(TopologyByExample.ArcConnectedSpace (sp28)) :=
  propLogic11 _ _ fact1234 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp57)))
private theorem fact1236 : ¬(T2Space (sp28)) :=
  propLogic43 _ _ _ fact1233 fact1235 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp28)))
private theorem fact1237 : TopologyByExample.DSpace (sp28) :=
  propLogic14 _ _ fact421 («conditional_rule.closed-extension-d-space» (X := (sp57)))
private theorem fact1238 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic12 _ _ fact423 («conditional_rule.closed-extension-sober» (X := (sp57)))
private theorem fact1239 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic11 _ _ fact424 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp57)))
private theorem fact1240 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic95 _ _ _ fact425 («conditional_rule.closed-extension-scott» (X := (sp57)))
private theorem fact1241 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic12 _ _ fact426 («conditional_rule.closed-extension-b-space» (X := (sp57)))
private theorem fact1242 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic12 _ _ fact427 («conditional_rule.closed-extension-c-space» (X := (sp57)))
private theorem fact1243 : ¬(TopologyByExample.CoreCompactSpace (sp28)) :=
  propLogic12 _ _ fact428 («conditional_rule.closed-extension-core-compact» (X := (sp57)))
private theorem fact1244 : CompactSpace (sp28) :=
  propLogic14 _ _ fact429 («conditional_rule.closed-extension-compact» (X := (sp57)))
private theorem fact1245 : ¬(LocallyCompactSpace (sp28)) :=
  propLogic12 _ _ fact430 («conditional_rule.closed-extension-locally-compact» (X := (sp57)))
private theorem fact1246 : ¬(PrespectralSpace (sp28)) :=
  propLogic12 _ _ fact431 («conditional_rule.closed-extension-compact-open-basis» (X := (sp57)))
private theorem fact1247 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic14 _ _ fact432 («conditional_rule.closed-extension-coherent» (X := (sp57)))
private theorem fact1248 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic12 _ _ fact433 («conditional_rule.closed-extension-noetherian» (X := (sp57)))
private theorem fact1249 : LocallyPathConnectedSpace (sp28) :=
  propLogic13 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp57)))
private theorem fact1250 : LocallyConnectedSpace (sp28) :=
  propLogic7 _ _ fact1249 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp28)))
private theorem fact1251 : CountablyCompactSpace (sp57) :=
  propLogic13 _ («conditional_rule.open-extension-countably-compact» (X := (sp75)))
private theorem fact1252 : CountablyCompactSpace (sp28) :=
  propLogic14 _ _ fact1251 («conditional_rule.closed-extension-countably-compact» (X := (sp57)))
private theorem fact1253 : ¬(FirstCountableTopology (sp28)) :=
  propLogic12 _ _ fact437 («conditional_rule.closed-extension-first-countable» (X := (sp57)))
private theorem fact1254 : ¬(PerfectlyNormalSpace (sp28)) :=
  propLogic47 _ _ _ fact1252 fact1253 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp28)))
private theorem fact1255 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic47 _ _ _ fact1250 fact1254 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp28)))
private theorem fact1256 : ¬(Finite (sp28)) :=
  propLogic12 _ _ fact435 («conditional_rule.closed-extension-finite» (X := (sp57)))
private theorem fact1257 : Countable (sp28) :=
  propLogic14 _ _ fact436 («conditional_rule.closed-extension-countable» (X := (sp57)))
private theorem fact1258 : ¬(SecondCountableTopology (sp28)) :=
  propLogic12 _ _ fact438 («conditional_rule.closed-extension-second-countable» (X := (sp57)))
private theorem fact1259 : BaireSpace (sp28) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp57)))
private theorem fact1260 : T0Space (sp28) :=
  propLogic14 _ _ fact440 («conditional_rule.closed-extension-t0» (X := (sp57)))
private theorem fact1261 : TopologyByExample.TDSpace (sp26) :=
  propLogic87 _ _ _ fact582 Shared00.fact1120 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1262 : ¬(T1Space (sp26)) :=
  propLogic17 _ _ _ Shared00.fact1123 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1263 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic17 _ _ _ Shared00.fact1111 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1264 : ¬(T2Space (sp26)) :=
  propLogic17 _ _ _ Shared00.fact1125 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1265 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic17 _ _ _ Shared00.fact1106 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1266 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic17 _ _ _ Shared00.fact1126 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1267 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic17 _ _ _ Shared00.fact1118 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1268 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic22 _ _ _ fact592 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1269 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic22 _ _ _ fact594 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1270 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic22 _ _ _ fact600 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1271 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic22 _ _ _ fact599 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1272 : ¬(TopologyByExample.CoreCompactSpace (sp26)) :=
  propLogic22 _ _ _ fact604 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1273 : ¬(CompactSpace (sp26)) :=
  propLogic22 _ _ _ fact608 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1274 : ¬(LocallyCompactSpace (sp26)) :=
  propLogic22 _ _ _ fact598 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1275 : ¬(PrespectralSpace (sp26)) :=
  propLogic22 _ _ _ fact611 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1276 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic17 _ _ _ Shared00.fact1104 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1277 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic22 _ _ _ fact616 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1278 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic22 _ _ _ fact619 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1279 : ¬(Finite (sp26)) :=
  propLogic22 _ _ _ fact623 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1280 : ¬(Countable (sp26)) :=
  propLogic22 _ _ _ fact626 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1281 : FirstCountableTopology (sp26) :=
  propLogic87 _ _ _ fact629 Shared00.fact1109 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1282 : SecondCountableTopology (sp26) :=
  propLogic87 _ _ _ fact628 Shared00.fact1114 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1283 : BaireSpace TopologyByExample.KTopology := TopologyByExample.KTopology.baireSpace
private theorem fact1284 : BaireSpace (sp26) :=
  propLogic87 _ _ _ fact1283 Shared00.fact1103 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1285 : T0Space (sp26) :=
  propLogic87 _ _ _ fact633 Shared00.fact1121 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1286 : ¬(TopologyByExample.TDSpace (sp42)) :=
  propLogic17 _ _ _ Shared01.fact1278 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1287 : ¬(T1Space (sp42)) :=
  propLogic17 _ _ _ Shared01.fact1281 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1288 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic17 _ _ _ Shared01.fact1271 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1289 : ¬(T2Space (sp42)) :=
  propLogic17 _ _ _ Shared01.fact1283 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1290 : TopologyByExample.DSpace (sp42) :=
  propLogic87 _ _ _ fact639 Shared01.fact1267 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1291 : TopologyByExample.WellFilteredSpace TopologyByExample.KTopology :=
  propLogic5 _ _ fact613 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.KTopology)))
private theorem fact1292 : TopologyByExample.WellFilteredSpace (sp42) :=
  propLogic87 _ _ _ fact1291 Shared01.fact1285 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1293 : TopologyByExample.SoberSpace (sp42) :=
  propLogic87 _ _ _ fact603 Shared01.fact1277 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1294 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic22 _ _ _ fact592 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1295 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic22 _ _ _ fact594 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1296 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic22 _ _ _ fact600 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1297 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic22 _ _ _ fact599 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1298 : ¬(TopologyByExample.CoreCompactSpace (sp42)) :=
  propLogic22 _ _ _ fact604 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1299 : ¬(CompactSpace (sp42)) :=
  propLogic22 _ _ _ fact608 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1300 : ¬(LocallyCompactSpace (sp42)) :=
  propLogic22 _ _ _ fact598 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1301 : ¬(PrespectralSpace (sp42)) :=
  propLogic22 _ _ _ fact611 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1302 : ¬(TopologyByExample.CoherentSpace (sp42)) :=
  propLogic17 _ _ _ Shared01.fact1262 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1303 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic22 _ _ _ fact616 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1304 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic22 _ _ _ fact619 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1305 : ¬(Finite (sp42)) :=
  propLogic22 _ _ _ fact623 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1306 : ¬(Countable (sp42)) :=
  propLogic22 _ _ _ fact626 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1307 : FirstCountableTopology (sp42) :=
  propLogic87 _ _ _ fact629 Shared01.fact1269 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1308 : SecondCountableTopology (sp42) :=
  propLogic87 _ _ _ fact628 Shared01.fact1275 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1309 : BaireSpace (sp42) :=
  propLogic87 _ _ _ fact1283 Shared01.fact1260 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1310 : T0Space (sp42) :=
  propLogic87 _ _ _ fact633 Shared01.fact1279 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1311 : TopologyByExample.TDSpace (sp6) :=
  propLogic6 _ _ fact1261 («conditional_rule.open-extension-t-d» (X := (sp26)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1312 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := by
  have h2723 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := inferInstance
  exact h2723
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1313 : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := by
  have h2724 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1312
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h2724
  have h2725 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition534
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2725
  have h2722 : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := inferInstance
  exact h2722
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1314 : Nonempty (sp26) := by
  have h2726 : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := condition1313
  let : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := h2726
  have h2721 : Nonempty (sp26) := inferInstance
  exact h2721
private theorem fact1315 : ¬(T1Space (sp6)) :=
  have _h2727 : Nonempty (sp26) := condition1314
  propLogic15 _ («conditional_rule.open-extension-not-t1» (X := (sp26)))
private theorem fact1316 : ¬(TopologyByExample.KCSpace (sp6)) :=
  have _h2730 : Nonempty (sp26) := condition1314
  propLogic15 _ («conditional_rule.open-extension-not-kc-space» (X := (sp26)))
private theorem fact1317 : ¬(T2Space (sp6)) :=
  have _h2733 : Nonempty (sp26) := condition1314
  propLogic15 _ («conditional_rule.open-extension-not-t2» (X := (sp26)))
private theorem fact1318 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic19 _ _ fact1265 («conditional_rule.open-extension-d-space» (X := (sp26)))
private theorem fact1319 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic19 _ _ fact1266 («conditional_rule.open-extension-well-filtered» (X := (sp26)))
private theorem fact1320 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic19 _ _ fact1267 («conditional_rule.open-extension-sober» (X := (sp26)))
private theorem fact1321 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic19 _ _ fact1268 («conditional_rule.open-extension-alexandrov» (X := (sp26)))
private theorem fact1322 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic19 _ _ fact1269 («conditional_rule.open-extension-scott» (X := (sp26)))
private theorem fact1323 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic19 _ _ fact1270 («conditional_rule.open-extension-b-space» (X := (sp26)))
private theorem fact1324 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic19 _ _ fact1271 («conditional_rule.open-extension-c-space» (X := (sp26)))
private theorem fact1325 : ¬(TopologyByExample.CoreCompactSpace (sp6)) :=
  propLogic19 _ _ fact1272 («conditional_rule.open-extension-core-compact» (X := (sp26)))
private theorem fact1326 : CompactSpace (sp6) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp26)))
private theorem fact1327 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic19 _ _ fact1274 («conditional_rule.open-extension-locally-compact» (X := (sp26)))
private theorem fact1328 : ¬(PrespectralSpace (sp6)) :=
  propLogic19 _ _ fact1275 («conditional_rule.open-extension-compact-open-basis» (X := (sp26)))
private theorem fact1329 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic19 _ _ fact1276 («conditional_rule.open-extension-coherent» (X := (sp26)))
private theorem fact1330 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic19 _ _ fact1277 («conditional_rule.open-extension-noetherian» (X := (sp26)))
private theorem fact1331 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h2762 : Nonempty (sp26) := condition1314
  propLogic15 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp26)))
private theorem fact1332 : ¬(Finite (sp6)) :=
  propLogic19 _ _ fact1279 («conditional_rule.open-extension-finite» (X := (sp26)))
private theorem fact1333 : ¬(Countable (sp6)) :=
  propLogic19 _ _ fact1280 («conditional_rule.open-extension-countable» (X := (sp26)))
private theorem fact1334 : FirstCountableTopology (sp6) :=
  propLogic6 _ _ fact1281 («conditional_rule.open-extension-first-countable» (X := (sp26)))
private theorem fact1335 : SecondCountableTopology (sp6) :=
  propLogic6 _ _ fact1282 («conditional_rule.open-extension-second-countable» (X := (sp26)))
private theorem fact1336 : BaireSpace (sp6) :=
  propLogic6 _ _ fact1284 («conditional_rule.open-extension-baire» (X := (sp26)))
private theorem fact1337 : T0Space (sp6) :=
  propLogic6 _ _ fact1285 («conditional_rule.open-extension-t0» (X := (sp26)))
private theorem fact1338 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic19 _ _ fact1286 («conditional_rule.open-extension-t-d» (X := (sp42)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1339 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := by
  have h2781 : Nonempty TopologyByExample.Telophase := condition0
  let : Nonempty TopologyByExample.Telophase := h2781
  have h2782 : Nonempty TopologyByExample.NatTopScottSpace := condition736
  let : Nonempty TopologyByExample.NatTopScottSpace := h2782
  have h2780 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h2780
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1340 : Nonempty (sp42) := by
  have h2783 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := condition1339
  let : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := h2783
  have h2779 : Nonempty (sp42) := inferInstance
  exact h2779
private theorem fact1341 : ¬(T1Space (sp15)) :=
  have _h2784 : Nonempty (sp42) := condition1340
  propLogic15 _ («conditional_rule.open-extension-not-t1» (X := (sp42)))
private theorem fact1342 : ¬(TopologyByExample.KCSpace (sp15)) :=
  have _h2787 : Nonempty (sp42) := condition1340
  propLogic15 _ («conditional_rule.open-extension-not-kc-space» (X := (sp42)))
private theorem fact1343 : ¬(T2Space (sp15)) :=
  have _h2790 : Nonempty (sp42) := condition1340
  propLogic15 _ («conditional_rule.open-extension-not-t2» (X := (sp42)))
private theorem fact1344 : TopologyByExample.DSpace (sp15) :=
  propLogic6 _ _ fact1290 («conditional_rule.open-extension-d-space» (X := (sp42)))
private theorem fact1345 : TopologyByExample.WellFilteredSpace (sp15) :=
  propLogic6 _ _ fact1292 («conditional_rule.open-extension-well-filtered» (X := (sp42)))
private theorem fact1346 : TopologyByExample.SoberSpace (sp15) :=
  propLogic6 _ _ fact1293 («conditional_rule.open-extension-sober» (X := (sp42)))
private theorem fact1347 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic19 _ _ fact1294 («conditional_rule.open-extension-alexandrov» (X := (sp42)))
private theorem fact1348 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic19 _ _ fact1295 («conditional_rule.open-extension-scott» (X := (sp42)))
private theorem fact1349 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic19 _ _ fact1296 («conditional_rule.open-extension-b-space» (X := (sp42)))
private theorem fact1350 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic19 _ _ fact1297 («conditional_rule.open-extension-c-space» (X := (sp42)))
private theorem fact1351 : ¬(TopologyByExample.CoreCompactSpace (sp15)) :=
  propLogic19 _ _ fact1298 («conditional_rule.open-extension-core-compact» (X := (sp42)))
private theorem fact1352 : CompactSpace (sp15) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp42)))
private theorem fact1353 : ¬(LocallyCompactSpace (sp15)) :=
  propLogic19 _ _ fact1300 («conditional_rule.open-extension-locally-compact» (X := (sp42)))
private theorem fact1354 : ¬(PrespectralSpace (sp15)) :=
  propLogic19 _ _ fact1301 («conditional_rule.open-extension-compact-open-basis» (X := (sp42)))
private theorem fact1355 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic19 _ _ fact1302 («conditional_rule.open-extension-coherent» (X := (sp42)))
private theorem fact1356 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic19 _ _ fact1303 («conditional_rule.open-extension-noetherian» (X := (sp42)))
private theorem fact1357 : ¬(ZeroDimensionalSpace (sp15)) :=
  have _h2819 : Nonempty (sp42) := condition1340
  propLogic15 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp42)))
private theorem fact1358 : ¬(Finite (sp15)) :=
  propLogic19 _ _ fact1305 («conditional_rule.open-extension-finite» (X := (sp42)))
private theorem fact1359 : ¬(Countable (sp15)) :=
  propLogic19 _ _ fact1306 («conditional_rule.open-extension-countable» (X := (sp42)))
private theorem fact1360 : FirstCountableTopology (sp15) :=
  propLogic6 _ _ fact1307 («conditional_rule.open-extension-first-countable» (X := (sp42)))
private theorem fact1361 : SecondCountableTopology (sp15) :=
  propLogic6 _ _ fact1308 («conditional_rule.open-extension-second-countable» (X := (sp42)))
private theorem fact1362 : BaireSpace (sp15) :=
  propLogic6 _ _ fact1309 («conditional_rule.open-extension-baire» (X := (sp42)))
private theorem fact1363 : T0Space (sp15) :=
  propLogic6 _ _ fact1310 («conditional_rule.open-extension-t0» (X := (sp42)))
private theorem fact1364 : LocallyCompactSpace (TopologyByExample.ClosedExtension (sp39)) :=
  propLogic6 _ _ fact468 («conditional_rule.closed-extension-locally-compact» (X := (sp39)))
private theorem fact1365 : TopologyByExample.TDSpace (sp62) :=
  propLogic14 _ _ Shared03.fact197 («conditional_rule.closed-extension-t-d» (X := (sp76)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1366 : Nonempty (sp76) := by
  have h2839 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h2839
  have h2840 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h2839
    exact (inferInstance))
  let : Nonempty Bool := h2840
  have h2838 : Nonempty (sp76) := (by
    let I := Bool
    let h_nontrivial := h2839
    let h_nonempty := h2840
    exact (inferInstance))
  exact h2838
private theorem fact1367 : ¬(T1Space (sp62)) :=
  have _h2841 : Nonempty (sp76) := condition1366
  propLogic15 _ («conditional_rule.closed-extension-not-t1» (X := (sp76)))
private theorem fact1368 : ¬(TopologyByExample.KCSpace (sp62)) :=
  have _h2844 : Nonempty (sp76) := condition1366
  propLogic15 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp76)))
private theorem fact1369 : ¬(T2Space (sp62)) :=
  have _h2847 : Nonempty (sp76) := condition1366
  propLogic15 _ («conditional_rule.closed-extension-not-t2» (X := (sp76)))
private theorem fact1370 : TopologyByExample.DSpace (sp62) :=
  propLogic14 _ _ Shared03.fact330 («conditional_rule.closed-extension-d-space» (X := (sp76)))
private theorem fact1371 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic14 _ _ Shared01.fact632 («conditional_rule.closed-extension-well-filtered» (X := (sp76)))
private theorem fact1372 : TopologyByExample.SoberSpace (sp62) :=
  propLogic14 _ _ Shared01.fact629 («conditional_rule.closed-extension-sober» (X := (sp76)))
private theorem fact1373 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic11 _ _ Shared03.fact188 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp76)))
private theorem fact1374 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic95 _ _ _ Shared03.fact239 («conditional_rule.closed-extension-scott» (X := (sp76)))
private theorem fact1375 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic12 _ _ Shared03.fact187 («conditional_rule.closed-extension-b-space» (X := (sp76)))
private theorem fact1376 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic12 _ _ Shared03.fact198 («conditional_rule.closed-extension-c-space» (X := (sp76)))
private theorem fact1377 : TopologyByExample.CoreCompactSpace (sp62) :=
  propLogic14 _ _ Shared03.fact212 («conditional_rule.closed-extension-core-compact» (X := (sp76)))
private theorem fact1378 : ¬(CompactSpace (sp62)) :=
  propLogic12 _ _ Shared03.fact206 («conditional_rule.closed-extension-compact» (X := (sp76)))
private theorem fact1379 : LocallyCompactSpace (sp62) :=
  propLogic14 _ _ Shared03.fact211 («conditional_rule.closed-extension-locally-compact» (X := (sp76)))
private theorem fact1380 : ¬(PrespectralSpace (sp62)) :=
  propLogic12 _ _ Shared03.fact186 («conditional_rule.closed-extension-compact-open-basis» (X := (sp76)))
private theorem fact1381 : ¬(TopologyByExample.CoherentSpace (sp62)) :=
  propLogic12 _ _ Shared03.fact201 («conditional_rule.closed-extension-coherent» (X := (sp76)))
private theorem fact1382 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic12 _ _ Shared03.fact227 («conditional_rule.closed-extension-noetherian» (X := (sp76)))
private theorem fact1383 : ¬(ZeroDimensionalSpace (sp62)) :=
  have _h2876 : Nonempty (sp76) := condition1366
  propLogic15 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp76)))
private theorem fact1384 : ¬(Finite (sp62)) :=
  propLogic12 _ _ Shared03.fact228 («conditional_rule.closed-extension-finite» (X := (sp76)))
private theorem fact1385 : ¬(Countable (sp62)) :=
  propLogic12 _ _ Shared03.fact221 («conditional_rule.closed-extension-countable» (X := (sp76)))
private theorem fact1386 : FirstCountableTopology (sp62) :=
  propLogic14 _ _ Shared03.fact231 («conditional_rule.closed-extension-first-countable» (X := (sp76)))
private theorem fact1387 : SecondCountableTopology (sp62) :=
  propLogic14 _ _ Shared03.fact242 («conditional_rule.closed-extension-second-countable» (X := (sp76)))
private theorem fact1388 : BaireSpace (sp62) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp76)))
private theorem fact1389 : T0Space (sp62) :=
  propLogic14 _ _ Shared03.fact255 («conditional_rule.closed-extension-t0» (X := (sp76)))
private theorem fact1390 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic19 _ _ fact519 («conditional_rule.closed-extension-t-d» (X := (sp11)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1391 : Nonempty (sp11) := by
  have h2894 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := condition737
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h2894
  have h2893 : Nonempty (sp11) := inferInstance
  exact h2893
private theorem fact1392 : ¬(T1Space (sp0)) :=
  have _h2895 : Nonempty (sp11) := condition1391
  propLogic15 _ («conditional_rule.closed-extension-not-t1» (X := (sp11)))
private theorem fact1393 : ¬(TopologyByExample.KCSpace (sp0)) :=
  have _h2898 : Nonempty (sp11) := condition1391
  propLogic15 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp11)))
private theorem fact1394 : ¬(T2Space (sp0)) :=
  have _h2901 : Nonempty (sp11) := condition1391
  propLogic15 _ («conditional_rule.closed-extension-not-t2» (X := (sp11)))
private theorem fact1395 : TopologyByExample.DSpace (sp0) :=
  propLogic6 _ _ fact524 («conditional_rule.closed-extension-d-space» (X := (sp11)))
private theorem fact1396 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic19 _ _ fact525 («conditional_rule.closed-extension-well-filtered» (X := (sp11)))
private theorem fact1397 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic19 _ _ fact526 («conditional_rule.closed-extension-sober» (X := (sp11)))
private theorem fact1398 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic18 _ _ fact527 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp11)))
private theorem fact1399 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic25 _ _ _ fact528 («conditional_rule.closed-extension-scott» (X := (sp11)))
private theorem fact1400 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic19 _ _ fact529 («conditional_rule.closed-extension-b-space» (X := (sp11)))
private theorem fact1401 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic19 _ _ fact530 («conditional_rule.closed-extension-c-space» (X := (sp11)))
private theorem fact1402 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic6 _ _ fact532 («conditional_rule.closed-extension-core-compact» (X := (sp11)))
private theorem fact1403 : ¬(CompactSpace (sp0)) :=
  propLogic19 _ _ fact536 («conditional_rule.closed-extension-compact» (X := (sp11)))
private theorem fact1404 : LocallyCompactSpace (sp0) :=
  propLogic6 _ _ fact538 («conditional_rule.closed-extension-locally-compact» (X := (sp11)))
private theorem fact1405 : PrespectralSpace (sp0) :=
  propLogic6 _ _ fact540 («conditional_rule.closed-extension-compact-open-basis» (X := (sp11)))
private theorem fact1406 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic19 _ _ fact542 («conditional_rule.closed-extension-coherent» (X := (sp11)))
private theorem fact1407 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic19 _ _ fact544 («conditional_rule.closed-extension-noetherian» (X := (sp11)))
private theorem fact1408 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h2930 : Nonempty (sp11) := condition1391
  propLogic15 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp11)))
private theorem fact1409 : ¬(Finite (sp0)) :=
  propLogic19 _ _ fact546 («conditional_rule.closed-extension-finite» (X := (sp11)))
private theorem fact1410 : ¬(Countable (sp0)) :=
  propLogic19 _ _ fact548 («conditional_rule.closed-extension-countable» (X := (sp11)))
private theorem fact1411 : FirstCountableTopology (sp0) :=
  propLogic6 _ _ fact550 («conditional_rule.closed-extension-first-countable» (X := (sp11)))
private theorem fact1412 : SecondCountableTopology (sp0) :=
  propLogic6 _ _ fact552 («conditional_rule.closed-extension-second-countable» (X := (sp11)))
private theorem fact1413 : BaireSpace (sp0) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp11)))
private theorem fact1414 : T0Space (sp0) :=
  propLogic6 _ _ fact555 («conditional_rule.closed-extension-t0» (X := (sp11)))
private theorem fact1415 : TopologyByExample.TDSpace (sp14) :=
  propLogic6 _ _ fact556 («conditional_rule.closed-extension-t-d» (X := (sp43)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1416 : Nonempty (sp43) := by
  have h2948 : Nonempty TopologyByExample.KhalimskyLine := condition533
  let : Nonempty TopologyByExample.KhalimskyLine := h2948
  have h2947 : Nonempty (sp43) := inferInstance
  exact h2947
private theorem fact1417 : ¬(T1Space (sp14)) :=
  have _h2949 : Nonempty (sp43) := condition1416
  propLogic15 _ («conditional_rule.closed-extension-not-t1» (X := (sp43)))
private theorem fact1418 : ¬(TopologyByExample.KCSpace (sp14)) :=
  have _h2952 : Nonempty (sp43) := condition1416
  propLogic15 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp43)))
private theorem fact1419 : ¬(T2Space (sp14)) :=
  have _h2955 : Nonempty (sp43) := condition1416
  propLogic15 _ («conditional_rule.closed-extension-not-t2» (X := (sp43)))
private theorem fact1420 : TopologyByExample.DSpace (sp14) :=
  propLogic6 _ _ fact560 («conditional_rule.closed-extension-d-space» (X := (sp43)))
private theorem fact1421 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic19 _ _ fact561 («conditional_rule.closed-extension-well-filtered» (X := (sp43)))
private theorem fact1422 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic19 _ _ fact562 («conditional_rule.closed-extension-sober» (X := (sp43)))
private theorem fact1423 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic18 _ _ fact563 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp43)))
private theorem fact1424 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic25 _ _ _ fact564 («conditional_rule.closed-extension-scott» (X := (sp43)))
private theorem fact1425 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic19 _ _ fact565 («conditional_rule.closed-extension-b-space» (X := (sp43)))
private theorem fact1426 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic19 _ _ fact566 («conditional_rule.closed-extension-c-space» (X := (sp43)))
private theorem fact1427 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic6 _ _ fact567 («conditional_rule.closed-extension-core-compact» (X := (sp43)))
private theorem fact1428 : ¬(CompactSpace (sp14)) :=
  propLogic19 _ _ fact568 («conditional_rule.closed-extension-compact» (X := (sp43)))
private theorem fact1429 : LocallyCompactSpace (sp14) :=
  propLogic6 _ _ fact569 («conditional_rule.closed-extension-locally-compact» (X := (sp43)))
private theorem fact1430 : PrespectralSpace (sp14) :=
  propLogic6 _ _ fact570 («conditional_rule.closed-extension-compact-open-basis» (X := (sp43)))
private theorem fact1431 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic19 _ _ fact571 («conditional_rule.closed-extension-coherent» (X := (sp43)))
private theorem fact1432 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic19 _ _ fact572 («conditional_rule.closed-extension-noetherian» (X := (sp43)))
private theorem fact1433 : ¬(ZeroDimensionalSpace (sp14)) :=
  have _h2984 : Nonempty (sp43) := condition1416
  propLogic15 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp43)))
private theorem fact1434 : ¬(Finite (sp14)) :=
  propLogic19 _ _ fact574 («conditional_rule.closed-extension-finite» (X := (sp43)))
private theorem fact1435 : ¬(Countable (sp14)) :=
  propLogic19 _ _ fact575 («conditional_rule.closed-extension-countable» (X := (sp43)))
private theorem fact1436 : FirstCountableTopology (sp14) :=
  propLogic6 _ _ fact576 («conditional_rule.closed-extension-first-countable» (X := (sp43)))
private theorem fact1437 : SecondCountableTopology (sp14) :=
  propLogic6 _ _ fact577 («conditional_rule.closed-extension-second-countable» (X := (sp43)))
private theorem fact1438 : BaireSpace (sp14) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp43)))
private theorem fact1439 : T0Space (sp14) :=
  propLogic6 _ _ fact579 («conditional_rule.closed-extension-t0» (X := (sp43)))
private theorem fact1440 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic27 _ _ _ Shared03.fact359 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact1441 : ¬(T1Space (sp24)) :=
  propLogic27 _ _ _ Shared03.fact957 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact1442 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic27 _ _ _ Shared03.fact1402 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact1443 : ¬(T2Space (sp24)) :=
  propLogic27 _ _ _ Shared03.fact1409 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact1444 : TopologyByExample.DSpace (sp24) :=
  propLogic31 _ _ _ Shared03.fact332 fact523 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact1445 : TopologyByExample.WellFilteredSpace (sp58) :=
  propLogic21 _ _ _ Shared03.fact1073 Shared03.fact1082 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1446 : TopologyByExample.WellFilteredSpace (sp24) :=
  propLogic31 _ _ _ Shared03.fact851 fact1445 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact1447 : TopologyByExample.SoberSpace (sp58) :=
  propLogic21 _ _ _ Shared03.fact1057 Shared03.fact1081 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1448 : TopologyByExample.SoberSpace (sp24) :=
  propLogic31 _ _ _ Shared03.fact850 fact1447 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact1449 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic27 _ _ _ Shared03.fact843 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact1450 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  have _h3020 : Nonempty TopologyByExample.KhalimskyLine := condition533
  have _h3021 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition534
  propLogic24 _ _ _ _ _ Shared02.fact945 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1451 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic29 _ _ _ fact1450 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact1452 : ¬(TopologyByExample.BSpace (sp58)) :=
  have _h3026 : Nonempty TopologyByExample.KhalimskyLine := condition533
  have _h3027 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition534
  propLogic17 _ _ _ Shared02.fact912 («conditional_rule.product-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1453 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic29 _ _ _ fact1452 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact1454 : ¬(TopologyByExample.CSpace (sp58)) :=
  have _h3032 : Nonempty TopologyByExample.KhalimskyLine := condition533
  have _h3033 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition534
  propLogic17 _ _ _ Shared02.fact911 («conditional_rule.product-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1455 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic29 _ _ _ fact1454 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact1456 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic31 _ _ _ Shared03.fact324 fact531 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact1457 : ¬(CompactSpace (sp24)) :=
  propLogic29 _ _ _ fact535 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact1458 : LocallyCompactSpace (sp24) :=
  propLogic31 _ _ _ Shared03.fact323 fact537 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact1459 : PrespectralSpace (sp24) :=
  propLogic31 _ _ _ Shared03.fact861 fact539 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact1460 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic29 _ _ _ fact541 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact1461 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic29 _ _ _ fact543 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact1462 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic27 _ _ _ Shared03.fact1413 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact1463 : ¬(Finite (sp24)) :=
  propLogic27 _ _ _ Shared03.fact1401 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact1464 : ¬(Countable (sp24)) :=
  propLogic29 _ _ _ fact547 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact1465 : FirstCountableTopology (sp24) :=
  propLogic31 _ _ _ Shared03.fact340 fact549 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact1466 : SecondCountableTopology (sp24) :=
  propLogic31 _ _ _ Shared03.fact339 fact551 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact1467 : BaireSpace (sp58) :=
  have _h3060 : Nonempty TopologyByExample.KhalimskyLine := condition533
  have _h3061 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition534
  propLogic77 _ _ _ _ _ _ _ Shared03.fact1016 Shared03.fact1080 Shared03.fact1082 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1468 : BaireSpace (sp24) :=
  propLogic31 _ _ _ Shared03.fact1394 fact1467 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact1469 : T0Space (sp24) :=
  propLogic31 _ _ _ Shared03.fact363 fact554 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact1470 : TopologyByExample.TDSpace (sp58) :=
  propLogic21 _ _ _ Shared03.fact1059 Shared02.fact271 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1471 : ¬(T1Space (sp58)) :=
  have _h3069 : Nonempty TopologyByExample.KhalimskyLine := condition533
  have _h3070 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition534
  propLogic22 _ _ _ Shared03.fact1066 («conditional_rule.product-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1472 : ¬(TopologyByExample.KCSpace (sp58)) :=
  have _h3073 : Nonempty TopologyByExample.KhalimskyLine := condition533
  have _h3074 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition534
  propLogic76 _ _ _ Shared02.fact940 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1473 : ¬(T2Space (sp58)) :=
  have _h3077 : Nonempty TopologyByExample.KhalimskyLine := condition533
  have _h3078 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition534
  propLogic17 _ _ _ Shared02.fact959 («conditional_rule.product-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1474 : ¬(AlexandrovDiscrete (sp58)) :=
  have _h3081 : Nonempty TopologyByExample.KhalimskyLine := condition533
  have _h3082 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition534
  propLogic17 _ _ _ Shared02.fact908 («conditional_rule.product-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1475 : ¬(ZeroDimensionalSpace (sp58)) :=
  have _h3085 : Nonempty TopologyByExample.KhalimskyLine := condition533
  have _h3086 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition534
  propLogic17 _ _ _ Shared02.fact906 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1476 : ¬(Finite (sp58)) :=
  have _h3089 : Nonempty TopologyByExample.KhalimskyLine := condition533
  have _h3090 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition534
  propLogic17 _ _ _ Shared02.fact934 («conditional_rule.product-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1477 : TopologyByExample.TDSpace (sp64) :=
  propLogic83 _ _ _ fact582 Shared03.fact647 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1478 : ¬(T1Space (sp64)) :=
  propLogic32 _ _ _ Shared03.fact648 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1479 : ¬(TopologyByExample.KCSpace (sp64)) :=
  propLogic32 _ _ _ Shared03.fact641 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1480 : ¬(T2Space (sp64)) :=
  propLogic32 _ _ _ Shared03.fact649 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1481 : ¬(TopologyByExample.DSpace (sp64)) :=
  propLogic32 _ _ _ Shared03.fact638 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1482 : ¬(TopologyByExample.WellFilteredSpace (sp64)) :=
  propLogic32 _ _ _ Shared03.fact645 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1483 : ¬(TopologyByExample.SoberSpace (sp64)) :=
  propLogic32 _ _ _ Shared03.fact646 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1484 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic28 _ _ _ fact592 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1485 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic28 _ _ _ fact594 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1486 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic28 _ _ _ fact600 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1487 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic28 _ _ _ fact599 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1488 : ¬(TopologyByExample.CoreCompactSpace (sp64)) :=
  propLogic28 _ _ _ fact604 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1489 : ¬(CompactSpace (sp64)) :=
  propLogic28 _ _ _ fact608 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1490 : ¬(LocallyCompactSpace (sp64)) :=
  propLogic28 _ _ _ fact598 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1491 : ¬(PrespectralSpace (sp64)) :=
  propLogic28 _ _ _ fact611 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1492 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic83 _ _ _ fact614 Shared03.fact632 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1493 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic28 _ _ _ fact616 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1494 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic28 _ _ _ fact619 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1495 : ¬(Finite (sp64)) :=
  propLogic28 _ _ _ fact623 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1496 : ¬(Countable (sp64)) :=
  propLogic28 _ _ _ fact626 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1497 : FirstCountableTopology (sp64) :=
  propLogic83 _ _ _ fact629 Shared03.fact640 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1498 : SecondCountableTopology (sp64) :=
  propLogic83 _ _ _ fact628 Shared03.fact643 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1499 : BaireSpace (sp64) :=
  propLogic83 _ _ _ fact1283 Shared03.fact629 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1500 : T0Space (sp64) :=
  propLogic83 _ _ _ fact633 Shared03.fact644 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1501 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic19 _ _ fact635 («conditional_rule.closed-extension-t-d» (X := (sp48)))
private theorem fact1502 : ¬(T1Space (sp20)) :=
  have _h3143 : Nonempty (sp48) := condition738
  propLogic15 _ («conditional_rule.closed-extension-not-t1» (X := (sp48)))
private theorem fact1503 : ¬(TopologyByExample.KCSpace (sp20)) :=
  have _h3146 : Nonempty (sp48) := condition738
  propLogic15 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp48)))
private theorem fact1504 : ¬(T2Space (sp20)) :=
  have _h3149 : Nonempty (sp48) := condition738
  propLogic15 _ («conditional_rule.closed-extension-not-t2» (X := (sp48)))
private theorem fact1505 : TopologyByExample.DSpace (sp20) :=
  propLogic6 _ _ fact640 («conditional_rule.closed-extension-d-space» (X := (sp48)))
private theorem fact1506 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic19 _ _ fact641 («conditional_rule.closed-extension-well-filtered» (X := (sp48)))
private theorem fact1507 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic19 _ _ fact642 («conditional_rule.closed-extension-sober» (X := (sp48)))
private theorem fact1508 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic18 _ _ fact643 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp48)))
private theorem fact1509 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic25 _ _ _ fact644 («conditional_rule.closed-extension-scott» (X := (sp48)))
private theorem fact1510 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic19 _ _ fact645 («conditional_rule.closed-extension-b-space» (X := (sp48)))
private theorem fact1511 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic19 _ _ fact646 («conditional_rule.closed-extension-c-space» (X := (sp48)))
private theorem fact1512 : ¬(TopologyByExample.CoreCompactSpace (sp20)) :=
  propLogic19 _ _ fact647 («conditional_rule.closed-extension-core-compact» (X := (sp48)))
private theorem fact1513 : ¬(CompactSpace (sp20)) :=
  propLogic19 _ _ fact648 («conditional_rule.closed-extension-compact» (X := (sp48)))
private theorem fact1514 : ¬(LocallyCompactSpace (sp20)) :=
  propLogic19 _ _ fact649 («conditional_rule.closed-extension-locally-compact» (X := (sp48)))
private theorem fact1515 : ¬(PrespectralSpace (sp20)) :=
  propLogic19 _ _ fact650 («conditional_rule.closed-extension-compact-open-basis» (X := (sp48)))
private theorem fact1516 : TopologyByExample.CoherentSpace (sp20) :=
  propLogic6 _ _ fact651 («conditional_rule.closed-extension-coherent» (X := (sp48)))
private theorem fact1517 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic19 _ _ fact652 («conditional_rule.closed-extension-noetherian» (X := (sp48)))
private theorem fact1518 : ¬(ZeroDimensionalSpace (sp20)) :=
  have _h3178 : Nonempty (sp48) := condition738
  propLogic15 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp48)))
private theorem fact1519 : ¬(Finite (sp20)) :=
  propLogic19 _ _ fact654 («conditional_rule.closed-extension-finite» (X := (sp48)))
private theorem fact1520 : ¬(Countable (sp20)) :=
  propLogic19 _ _ fact655 («conditional_rule.closed-extension-countable» (X := (sp48)))
private theorem fact1521 : FirstCountableTopology (sp20) :=
  propLogic6 _ _ fact656 («conditional_rule.closed-extension-first-countable» (X := (sp48)))
private theorem fact1522 : SecondCountableTopology (sp20) :=
  propLogic6 _ _ fact657 («conditional_rule.closed-extension-second-countable» (X := (sp48)))
private theorem fact1523 : BaireSpace (sp20) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp48)))
private theorem fact1524 : T0Space (sp20) :=
  propLogic6 _ _ fact659 («conditional_rule.closed-extension-t0» (X := (sp48)))
private theorem fact1525 : TopologyByExample.TDSpace (sp51) :=
  propLogic6 _ _ fact684 («conditional_rule.closed-extension-t-d» (X := (sp73)))
private theorem fact1526 : ¬(T1Space (sp51)) :=
  have _h3195 : Nonempty (sp73) := condition763
  propLogic15 _ («conditional_rule.closed-extension-not-t1» (X := (sp73)))
private theorem fact1527 : ¬(TopologyByExample.KCSpace (sp51)) :=
  have _h3198 : Nonempty (sp73) := condition763
  propLogic15 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp73)))
private theorem fact1528 : ¬(T2Space (sp51)) :=
  have _h3201 : Nonempty (sp73) := condition763
  propLogic15 _ («conditional_rule.closed-extension-not-t2» (X := (sp73)))
private theorem fact1529 : TopologyByExample.DSpace (sp51) :=
  propLogic6 _ _ fact688 («conditional_rule.closed-extension-d-space» (X := (sp73)))
private theorem fact1530 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  propLogic19 _ _ fact689 («conditional_rule.closed-extension-well-filtered» (X := (sp73)))
private theorem fact1531 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic19 _ _ fact690 («conditional_rule.closed-extension-sober» (X := (sp73)))
private theorem fact1532 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic18 _ _ fact691 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp73)))
private theorem fact1533 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic25 _ _ _ fact692 («conditional_rule.closed-extension-scott» (X := (sp73)))
private theorem fact1534 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic19 _ _ fact693 («conditional_rule.closed-extension-b-space» (X := (sp73)))
private theorem fact1535 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic19 _ _ fact694 («conditional_rule.closed-extension-c-space» (X := (sp73)))
private theorem fact1536 : ¬(TopologyByExample.CoreCompactSpace (sp51)) :=
  propLogic19 _ _ fact695 («conditional_rule.closed-extension-core-compact» (X := (sp73)))
private theorem fact1537 : ¬(CompactSpace (sp51)) :=
  propLogic19 _ _ fact696 («conditional_rule.closed-extension-compact» (X := (sp73)))
private theorem fact1538 : ¬(LocallyCompactSpace (sp51)) :=
  propLogic19 _ _ fact697 («conditional_rule.closed-extension-locally-compact» (X := (sp73)))
private theorem fact1539 : ¬(PrespectralSpace (sp51)) :=
  propLogic19 _ _ fact698 («conditional_rule.closed-extension-compact-open-basis» (X := (sp73)))
private theorem fact1540 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic6 _ _ fact699 («conditional_rule.closed-extension-coherent» (X := (sp73)))
private theorem fact1541 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic19 _ _ fact700 («conditional_rule.closed-extension-noetherian» (X := (sp73)))
private theorem fact1542 : ¬(ZeroDimensionalSpace (sp51)) :=
  have _h3230 : Nonempty (sp73) := condition763
  propLogic15 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp73)))
private theorem fact1543 : ¬(Finite (sp51)) :=
  propLogic19 _ _ fact702 («conditional_rule.closed-extension-finite» (X := (sp73)))
private theorem fact1544 : ¬(Countable (sp51)) :=
  propLogic19 _ _ fact703 («conditional_rule.closed-extension-countable» (X := (sp73)))
private theorem fact1545 : FirstCountableTopology (sp51) :=
  propLogic6 _ _ fact704 («conditional_rule.closed-extension-first-countable» (X := (sp73)))
private theorem fact1546 : SecondCountableTopology (sp51) :=
  propLogic6 _ _ fact705 («conditional_rule.closed-extension-second-countable» (X := (sp73)))
private theorem fact1547 : BaireSpace (sp51) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp73)))
private theorem fact1548 : T0Space (sp51) :=
  propLogic6 _ _ fact707 («conditional_rule.closed-extension-t0» (X := (sp73)))
private theorem fact1549 : ¬(TopologyByExample.TDSpace (sp67)) :=
  propLogic32 _ _ _ Shared03.fact359 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1550 : ¬(T1Space (sp67)) :=
  propLogic32 _ _ _ Shared03.fact957 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1551 : ¬(TopologyByExample.KCSpace (sp67)) :=
  propLogic32 _ _ _ Shared03.fact1402 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1552 : ¬(T2Space (sp67)) :=
  propLogic32 _ _ _ Shared03.fact1409 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1553 : TopologyByExample.DSpace (sp67) :=
  propLogic83 _ _ _ fact639 Shared03.fact332 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1554 : TopologyByExample.WellFilteredSpace (sp67) :=
  propLogic83 _ _ _ fact1291 Shared03.fact851 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1555 : TopologyByExample.SoberSpace (sp67) :=
  propLogic83 _ _ _ fact603 Shared03.fact850 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1556 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic28 _ _ _ fact592 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1557 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic28 _ _ _ fact594 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1558 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic28 _ _ _ fact600 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1559 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic28 _ _ _ fact599 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1560 : ¬(TopologyByExample.CoreCompactSpace (sp67)) :=
  propLogic28 _ _ _ fact604 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1561 : ¬(CompactSpace (sp67)) :=
  propLogic28 _ _ _ fact608 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1562 : ¬(LocallyCompactSpace (sp67)) :=
  propLogic28 _ _ _ fact598 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1563 : ¬(PrespectralSpace (sp67)) :=
  propLogic28 _ _ _ fact611 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1564 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic83 _ _ _ fact614 Shared03.fact1396 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1565 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic28 _ _ _ fact616 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1566 : ¬(ZeroDimensionalSpace (sp67)) :=
  propLogic28 _ _ _ fact619 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1567 : ¬(Finite (sp67)) :=
  propLogic28 _ _ _ fact623 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1568 : ¬(Countable (sp67)) :=
  propLogic28 _ _ _ fact626 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1569 : FirstCountableTopology (sp67) :=
  propLogic83 _ _ _ fact629 Shared03.fact340 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1570 : SecondCountableTopology (sp67) :=
  propLogic83 _ _ _ fact628 Shared03.fact339 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1571 : BaireSpace (sp67) :=
  propLogic83 _ _ _ fact1283 Shared03.fact1394 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1572 : T0Space (sp67) :=
  propLogic83 _ _ _ fact633 Shared03.fact363 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1573 : TopologyByExample.TDSpace (sp38) :=
  propLogic6 _ _ fact1477 («conditional_rule.open-extension-t-d» (X := (sp64)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1574 : Nonempty (sp64) := by
  have h3296 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1312
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h3296
  have h3295 : Nonempty (sp64) := inferInstance
  exact h3295
private theorem fact1575 : ¬(T1Space (sp38)) :=
  have _h3297 : Nonempty (sp64) := condition1574
  propLogic15 _ («conditional_rule.open-extension-not-t1» (X := (sp64)))
private theorem fact1576 : ¬(TopologyByExample.KCSpace (sp38)) :=
  have _h3300 : Nonempty (sp64) := condition1574
  propLogic15 _ («conditional_rule.open-extension-not-kc-space» (X := (sp64)))
private theorem fact1577 : ¬(T2Space (sp38)) :=
  have _h3303 : Nonempty (sp64) := condition1574
  propLogic15 _ («conditional_rule.open-extension-not-t2» (X := (sp64)))
private theorem fact1578 : ¬(TopologyByExample.DSpace (sp38)) :=
  propLogic19 _ _ fact1481 («conditional_rule.open-extension-d-space» (X := (sp64)))
private theorem fact1579 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic19 _ _ fact1482 («conditional_rule.open-extension-well-filtered» (X := (sp64)))
private theorem fact1580 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic19 _ _ fact1483 («conditional_rule.open-extension-sober» (X := (sp64)))
private theorem fact1581 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic19 _ _ fact1484 («conditional_rule.open-extension-alexandrov» (X := (sp64)))
private theorem fact1582 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic19 _ _ fact1485 («conditional_rule.open-extension-scott» (X := (sp64)))
private theorem fact1583 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic19 _ _ fact1486 («conditional_rule.open-extension-b-space» (X := (sp64)))
private theorem fact1584 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic19 _ _ fact1487 («conditional_rule.open-extension-c-space» (X := (sp64)))
private theorem fact1585 : ¬(TopologyByExample.CoreCompactSpace (sp38)) :=
  propLogic19 _ _ fact1488 («conditional_rule.open-extension-core-compact» (X := (sp64)))
private theorem fact1586 : CompactSpace (sp38) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp64)))
private theorem fact1587 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic19 _ _ fact1490 («conditional_rule.open-extension-locally-compact» (X := (sp64)))
private theorem fact1588 : ¬(PrespectralSpace (sp38)) :=
  propLogic19 _ _ fact1491 («conditional_rule.open-extension-compact-open-basis» (X := (sp64)))
private theorem fact1589 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic6 _ _ fact1492 («conditional_rule.open-extension-coherent» (X := (sp64)))
private theorem fact1590 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic19 _ _ fact1493 («conditional_rule.open-extension-noetherian» (X := (sp64)))
private theorem fact1591 : ¬(ZeroDimensionalSpace (sp38)) :=
  have _h3332 : Nonempty (sp64) := condition1574
  propLogic15 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp64)))
private theorem fact1592 : ¬(Finite (sp38)) :=
  propLogic19 _ _ fact1495 («conditional_rule.open-extension-finite» (X := (sp64)))
private theorem fact1593 : ¬(Countable (sp38)) :=
  propLogic19 _ _ fact1496 («conditional_rule.open-extension-countable» (X := (sp64)))
private theorem fact1594 : FirstCountableTopology (sp38) :=
  propLogic6 _ _ fact1497 («conditional_rule.open-extension-first-countable» (X := (sp64)))
private theorem fact1595 : SecondCountableTopology (sp38) :=
  propLogic6 _ _ fact1498 («conditional_rule.open-extension-second-countable» (X := (sp64)))
private theorem fact1596 : BaireSpace (sp38) :=
  propLogic6 _ _ fact1499 («conditional_rule.open-extension-baire» (X := (sp64)))
private theorem fact1597 : T0Space (sp38) :=
  propLogic6 _ _ fact1500 («conditional_rule.open-extension-t0» (X := (sp64)))
private theorem fact1598 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic12 _ _ fact734 («conditional_rule.closed-extension-t-d» (X := (sp21)))
private theorem fact1599 : ¬(T1Space (sp3)) :=
  propLogic1 _ _ fact1598 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp3)))
private theorem fact1600 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic12 _ _ fact743 («conditional_rule.closed-extension-well-filtered» (X := (sp21)))
private theorem fact1601 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic3 _ _ fact1600 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp3)))
private theorem fact1602 : TopologyByExample.PathPreconnectedSpace (sp3) :=
  propLogic13 _ («conditional_rule.closed-extension-path-connected» (X := (sp21)))
private theorem fact1603 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp21)) :=
  have _h3359 : Nonempty (sp48) := condition738
  propLogic15 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp48)))
private theorem fact1604 : ¬(TopologyByExample.ArcConnectedSpace (sp3)) :=
  propLogic11 _ _ fact1603 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp21)))
private theorem fact1605 : ¬(T2Space (sp3)) :=
  propLogic43 _ _ _ fact1602 fact1604 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp3)))
private theorem fact1606 : TopologyByExample.DSpace (sp3) :=
  propLogic14 _ _ fact742 («conditional_rule.closed-extension-d-space» (X := (sp21)))
private theorem fact1607 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic12 _ _ fact744 («conditional_rule.closed-extension-sober» (X := (sp21)))
private theorem fact1608 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic11 _ _ fact745 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp21)))
private theorem fact1609 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic95 _ _ _ fact746 («conditional_rule.closed-extension-scott» (X := (sp21)))
private theorem fact1610 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic12 _ _ fact747 («conditional_rule.closed-extension-b-space» (X := (sp21)))
private theorem fact1611 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic12 _ _ fact748 («conditional_rule.closed-extension-c-space» (X := (sp21)))
private theorem fact1612 : ¬(TopologyByExample.CoreCompactSpace (sp3)) :=
  propLogic12 _ _ fact749 («conditional_rule.closed-extension-core-compact» (X := (sp21)))
private theorem fact1613 : CompactSpace (sp3) :=
  propLogic14 _ _ fact750 («conditional_rule.closed-extension-compact» (X := (sp21)))
private theorem fact1614 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic12 _ _ fact751 («conditional_rule.closed-extension-locally-compact» (X := (sp21)))
private theorem fact1615 : ¬(PrespectralSpace (sp3)) :=
  propLogic12 _ _ fact752 («conditional_rule.closed-extension-compact-open-basis» (X := (sp21)))
private theorem fact1616 : TopologyByExample.CoherentSpace (sp3) :=
  propLogic14 _ _ fact753 («conditional_rule.closed-extension-coherent» (X := (sp21)))
private theorem fact1617 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic12 _ _ fact754 («conditional_rule.closed-extension-noetherian» (X := (sp21)))
private theorem fact1618 : PreconnectedSpace (sp3) :=
  propLogic7 _ _ fact1602 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp3)))
private theorem fact1619 : ¬(IndiscreteTopology (sp3)) :=
  propLogic3 _ _ fact1617 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp3)))
private theorem fact1620 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic47 _ _ _ fact1618 fact1619 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp3)))
private theorem fact1621 : ¬(Finite (sp3)) :=
  propLogic12 _ _ fact756 («conditional_rule.closed-extension-finite» (X := (sp21)))
private theorem fact1622 : ¬(Countable (sp3)) :=
  propLogic12 _ _ fact757 («conditional_rule.closed-extension-countable» (X := (sp21)))
private theorem fact1623 : FirstCountableTopology (sp3) :=
  propLogic14 _ _ fact758 («conditional_rule.closed-extension-first-countable» (X := (sp21)))
private theorem fact1624 : SecondCountableTopology (sp3) :=
  propLogic14 _ _ fact759 («conditional_rule.closed-extension-second-countable» (X := (sp21)))
private theorem fact1625 : BaireSpace (sp3) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp21)))
private theorem fact1626 : T0Space (sp3) :=
  propLogic14 _ _ fact761 («conditional_rule.closed-extension-t0» (X := (sp21)))
private theorem fact1627 : TopologyByExample.TDSpace (sp23) :=
  propLogic14 _ _ fact762 («conditional_rule.closed-extension-t-d» (X := (sp53)))
private theorem fact1628 : TopologyByExample.PathPreconnectedSpace (sp23) :=
  propLogic13 _ («conditional_rule.closed-extension-path-connected» (X := (sp53)))
private theorem fact1629 : PreconnectedSpace (sp23) :=
  propLogic7 _ _ fact1628 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp23)))
private theorem fact1630 : TopologyByExample.HasIsolatedPoint (sp23) :=
  propLogic13 _ («conditional_rule.closed-extension-isolated-point» (X := (sp53)))
private theorem fact1631 : PreconnectedSpace (sp53) :=
  propLogic13 _ («conditional_rule.open-extension-connected» (X := (sp73)))
private theorem fact1632 : ¬(TotallyDisconnectedSpace (sp73)) :=
  propLogic17 _ _ _ Shared03.fact101 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact1633 : ¬(TopologyByExample.HasDispersionPoint (sp53)) :=
  propLogic138 _ _ fact1632 («conditional_rule.open-extension-dispersion-point» (X := (sp73)))
private theorem fact1634 : ¬(CompletelyNormalSpace (sp73)) :=
  propLogic17 _ _ _ Shared01.fact503 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact1635 : ¬(CompletelyNormalSpace (sp53)) :=
  propLogic19 _ _ fact1634 («conditional_rule.open-extension-completely-normal» (X := (sp73)))
private theorem fact1636 : ¬(TopologyByExample.BiconnectedSpace (sp53)) :=
  propLogic140 _ _ _ _ fact764 fact1633 fact1635 (fun h1 _ h3 ↦ «conditional_rule.not-t1-biconnected-not-dispersion-implies-completely-normal» (X := (sp53)) (h1 := h1) (h3 := h3))
private theorem fact1637 : ¬(TopologyByExample.BiconnectedSpace (sp23)) :=
  propLogic141 _ _ _ fact1631 fact1636 («conditional_rule.closed-extension-biconnected-reflection» (X := (sp53)))
private theorem fact1638 : ¬(Subsingleton (sp23)) :=
  propLogic1 _ _ fact1637 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (sp23)))
private theorem fact1639 : ¬(T1Space (sp23)) :=
  propLogic66 _ _ _ _ fact1629 fact1630 fact1638 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp23)))
private theorem fact1640 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic12 _ _ fact768 («conditional_rule.closed-extension-well-filtered» (X := (sp53)))
private theorem fact1641 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic3 _ _ fact1640 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp23)))
private theorem fact1642 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp53)) :=
  have _h3438 : Nonempty (sp73) := condition763
  propLogic15 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp73)))
private theorem fact1643 : ¬(TopologyByExample.ArcConnectedSpace (sp23)) :=
  propLogic11 _ _ fact1642 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp53)))
private theorem fact1644 : ¬(T2Space (sp23)) :=
  propLogic43 _ _ _ fact1628 fact1643 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp23)))
private theorem fact1645 : TopologyByExample.DSpace (sp23) :=
  propLogic14 _ _ fact767 («conditional_rule.closed-extension-d-space» (X := (sp53)))
private theorem fact1646 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic12 _ _ fact769 («conditional_rule.closed-extension-sober» (X := (sp53)))
private theorem fact1647 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic11 _ _ fact770 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp53)))
private theorem fact1648 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic95 _ _ _ fact771 («conditional_rule.closed-extension-scott» (X := (sp53)))
private theorem fact1649 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic12 _ _ fact772 («conditional_rule.closed-extension-b-space» (X := (sp53)))
private theorem fact1650 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic12 _ _ fact773 («conditional_rule.closed-extension-c-space» (X := (sp53)))
private theorem fact1651 : ¬(TopologyByExample.CoreCompactSpace (sp23)) :=
  propLogic12 _ _ fact774 («conditional_rule.closed-extension-core-compact» (X := (sp53)))
private theorem fact1652 : CompactSpace (sp23) :=
  propLogic14 _ _ fact775 («conditional_rule.closed-extension-compact» (X := (sp53)))
private theorem fact1653 : ¬(LocallyCompactSpace (sp23)) :=
  propLogic12 _ _ fact776 («conditional_rule.closed-extension-locally-compact» (X := (sp53)))
private theorem fact1654 : ¬(PrespectralSpace (sp23)) :=
  propLogic12 _ _ fact777 («conditional_rule.closed-extension-compact-open-basis» (X := (sp53)))
private theorem fact1655 : TopologyByExample.CoherentSpace (sp23) :=
  propLogic14 _ _ fact778 («conditional_rule.closed-extension-coherent» (X := (sp53)))
private theorem fact1656 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic12 _ _ fact779 («conditional_rule.closed-extension-noetherian» (X := (sp53)))
private theorem fact1657 : ¬(IndiscreteTopology (sp23)) :=
  propLogic3 _ _ fact1656 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp23)))
private theorem fact1658 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic47 _ _ _ fact1629 fact1657 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp23)))
private theorem fact1659 : ¬(Finite (sp23)) :=
  propLogic12 _ _ fact781 («conditional_rule.closed-extension-finite» (X := (sp53)))
private theorem fact1660 : ¬(Countable (sp23)) :=
  propLogic12 _ _ fact782 («conditional_rule.closed-extension-countable» (X := (sp53)))
private theorem fact1661 : FirstCountableTopology (sp23) :=
  propLogic14 _ _ fact783 («conditional_rule.closed-extension-first-countable» (X := (sp53)))
private theorem fact1662 : SecondCountableTopology (sp23) :=
  propLogic14 _ _ fact784 («conditional_rule.closed-extension-second-countable» (X := (sp53)))
private theorem fact1663 : BaireSpace (sp23) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp53)))
private theorem fact1664 : T0Space (sp23) :=
  propLogic14 _ _ fact786 («conditional_rule.closed-extension-t0» (X := (sp53)))
private theorem fact1665 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic19 _ _ fact1549 («conditional_rule.open-extension-t-d» (X := (sp67)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1666 : Nonempty (sp67) := by
  have h3486 : Nonempty TopologyByExample.NatTopScottSpace := condition736
  let : Nonempty TopologyByExample.NatTopScottSpace := h3486
  have h3485 : Nonempty (sp67) := inferInstance
  exact h3485
private theorem fact1667 : ¬(T1Space (sp44)) :=
  have _h3487 : Nonempty (sp67) := condition1666
  propLogic15 _ («conditional_rule.open-extension-not-t1» (X := (sp67)))
private theorem fact1668 : ¬(TopologyByExample.KCSpace (sp44)) :=
  have _h3490 : Nonempty (sp67) := condition1666
  propLogic15 _ («conditional_rule.open-extension-not-kc-space» (X := (sp67)))
private theorem fact1669 : ¬(T2Space (sp44)) :=
  have _h3493 : Nonempty (sp67) := condition1666
  propLogic15 _ («conditional_rule.open-extension-not-t2» (X := (sp67)))
private theorem fact1670 : TopologyByExample.DSpace (sp44) :=
  propLogic6 _ _ fact1553 («conditional_rule.open-extension-d-space» (X := (sp67)))
private theorem fact1671 : TopologyByExample.WellFilteredSpace (sp44) :=
  propLogic6 _ _ fact1554 («conditional_rule.open-extension-well-filtered» (X := (sp67)))
private theorem fact1672 : TopologyByExample.SoberSpace (sp44) :=
  propLogic6 _ _ fact1555 («conditional_rule.open-extension-sober» (X := (sp67)))
private theorem fact1673 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic19 _ _ fact1556 («conditional_rule.open-extension-alexandrov» (X := (sp67)))
private theorem fact1674 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic19 _ _ fact1557 («conditional_rule.open-extension-scott» (X := (sp67)))
private theorem fact1675 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic19 _ _ fact1558 («conditional_rule.open-extension-b-space» (X := (sp67)))
private theorem fact1676 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic19 _ _ fact1559 («conditional_rule.open-extension-c-space» (X := (sp67)))
private theorem fact1677 : ¬(TopologyByExample.CoreCompactSpace (sp44)) :=
  propLogic19 _ _ fact1560 («conditional_rule.open-extension-core-compact» (X := (sp67)))
private theorem fact1678 : CompactSpace (sp44) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp67)))
private theorem fact1679 : ¬(LocallyCompactSpace (sp44)) :=
  propLogic19 _ _ fact1562 («conditional_rule.open-extension-locally-compact» (X := (sp67)))
private theorem fact1680 : ¬(PrespectralSpace (sp44)) :=
  propLogic19 _ _ fact1563 («conditional_rule.open-extension-compact-open-basis» (X := (sp67)))
private theorem fact1681 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic6 _ _ fact1564 («conditional_rule.open-extension-coherent» (X := (sp67)))
private theorem fact1682 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic19 _ _ fact1565 («conditional_rule.open-extension-noetherian» (X := (sp67)))
private theorem fact1683 : ¬(ZeroDimensionalSpace (sp44)) :=
  have _h3522 : Nonempty (sp67) := condition1666
  propLogic15 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp67)))
private theorem fact1684 : ¬(Finite (sp44)) :=
  propLogic19 _ _ fact1567 («conditional_rule.open-extension-finite» (X := (sp67)))
private theorem fact1685 : ¬(Countable (sp44)) :=
  propLogic19 _ _ fact1568 («conditional_rule.open-extension-countable» (X := (sp67)))
private theorem fact1686 : FirstCountableTopology (sp44) :=
  propLogic6 _ _ fact1569 («conditional_rule.open-extension-first-countable» (X := (sp67)))
private theorem fact1687 : SecondCountableTopology (sp44) :=
  propLogic6 _ _ fact1570 («conditional_rule.open-extension-second-countable» (X := (sp67)))
private theorem fact1688 : BaireSpace (sp44) :=
  propLogic6 _ _ fact1571 («conditional_rule.open-extension-baire» (X := (sp67)))
private theorem fact1689 : T0Space (sp44) :=
  propLogic6 _ _ fact1572 («conditional_rule.open-extension-t0» (X := (sp67)))
private theorem fact1690 : TopologyByExample.TDSpace (sp71) :=
  propLogic6 _ _ fact582 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.KTopology)))
private theorem fact1691 : NormalSpace (sp71) :=
  propLogic13 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.KTopology)))
private theorem fact1692 : TopologyByExample.PseudonormalSpace (sp71) :=
  propLogic5 _ _ fact1691 (fun _ ↦ «conditional_rule.normal-implies-pseudonormal» (X := (sp71)))
private theorem fact1693 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_semiregularSpace
private theorem fact1694 : ¬(TopologyByExample.SemiregularSpace (sp71)) :=
  propLogic18 _ _ fact1693 («conditional_rule.open-extension-semiregular-subspace» (X := (TopologyByExample.KTopology)))
private theorem fact1695 : ¬(RegularSpace (sp71)) :=
  propLogic3 _ _ fact1694 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (sp71)))
private theorem fact1696 : ¬(T1Space (sp71)) :=
  propLogic38 _ _ _ fact1692 fact1695 (fun _ _ ↦ «conditional_rule.t1-pseudonormal-implies-regular» (X := (sp71)))
private theorem fact1697 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp71)) :=
  propLogic1 _ _ fact1696 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (sp71)))
private theorem fact1698 : ¬(TopologyByExample.KCSpace (sp71)) :=
  propLogic3 _ _ fact1697 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp71)))
private theorem fact1699 : WeaklyLocallyCompactSpace (sp71) :=
  propLogic13 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.KTopology)))
private theorem fact1700 : ¬(T2Space (sp71)) :=
  propLogic48 _ _ _ fact1699 fact1695 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (sp71)))
private theorem fact1701 : TopologyByExample.DSpace (sp71) :=
  propLogic6 _ _ fact639 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.KTopology)))
private theorem fact1702 : TopologyByExample.WellFilteredSpace (sp71) :=
  propLogic6 _ _ fact1291 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.KTopology)))
private theorem fact1703 : TopologyByExample.SoberSpace (sp71) :=
  propLogic6 _ _ fact603 («conditional_rule.open-extension-sober» (X := (TopologyByExample.KTopology)))
private theorem fact1704 : ¬(AlexandrovDiscrete (sp71)) :=
  propLogic19 _ _ fact592 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.KTopology)))
private theorem fact1705 : ¬(TopologyByExample.ScottTopologySpace (sp71)) :=
  propLogic19 _ _ fact594 («conditional_rule.open-extension-scott» (X := (TopologyByExample.KTopology)))
private theorem fact1706 : ¬(TopologyByExample.BSpace (sp71)) :=
  propLogic19 _ _ fact600 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.KTopology)))
private theorem fact1707 : ¬(TopologyByExample.CSpace (sp71)) :=
  propLogic19 _ _ fact599 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.KTopology)))
private theorem fact1708 : ¬(TopologyByExample.CoreCompactSpace (sp71)) :=
  propLogic19 _ _ fact604 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.KTopology)))
private theorem fact1709 : CompactSpace (sp71) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.KTopology)))
private theorem fact1710 : ¬(LocallyCompactSpace (sp71)) :=
  propLogic19 _ _ fact598 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.KTopology)))
private theorem fact1711 : ¬(PrespectralSpace (sp71)) :=
  propLogic19 _ _ fact611 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.KTopology)))
private theorem fact1712 : TopologyByExample.CoherentSpace (sp71) :=
  propLogic6 _ _ fact614 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.KTopology)))
private theorem fact1713 : ¬(TopologicalSpace.NoetherianSpace (sp71)) :=
  propLogic19 _ _ fact616 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.KTopology)))
private theorem fact1714 : PreconnectedSpace (sp71) :=
  propLogic13 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.KTopology)))
private theorem fact1715 : ¬(LocallyPathConnectedSpace (sp71)) :=
  propLogic19 _ _ fact591 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.KTopology)))
private theorem fact1716 : ¬(IndiscreteTopology (sp71)) :=
  propLogic3 _ _ fact1715 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (sp71)))
private theorem fact1717 : ¬(ZeroDimensionalSpace (sp71)) :=
  propLogic47 _ _ _ fact1714 fact1716 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp71)))
private theorem fact1718 : ¬(Finite (sp71)) :=
  propLogic19 _ _ fact623 («conditional_rule.open-extension-finite» (X := (TopologyByExample.KTopology)))
private theorem fact1719 : ¬(Countable (sp71)) :=
  propLogic19 _ _ fact626 («conditional_rule.open-extension-countable» (X := (TopologyByExample.KTopology)))
private theorem fact1720 : FirstCountableTopology (sp71) :=
  propLogic6 _ _ fact629 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.KTopology)))
private theorem fact1721 : SecondCountableTopology (sp71) :=
  propLogic6 _ _ fact628 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.KTopology)))
private theorem fact1722 : BaireSpace (sp71) :=
  propLogic6 _ _ fact1283 («conditional_rule.open-extension-baire» (X := (TopologyByExample.KTopology)))
private theorem fact1723 : T0Space (sp71) :=
  propLogic6 _ _ fact633 («conditional_rule.open-extension-t0» (X := (TopologyByExample.KTopology)))
private theorem fact1724 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic19 _ _ fact806 («conditional_rule.closed-extension-t-d» (X := (sp16)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1725 : Nonempty (sp16) := by
  have h3606 : Nonempty TopologyByExample.NatTopScottSpace := condition736
  let : Nonempty TopologyByExample.NatTopScottSpace := h3606
  have h3605 : Nonempty (sp16) := inferInstance
  exact h3605
private theorem fact1726 : ¬(T1Space (sp1)) :=
  have _h3607 : Nonempty (sp16) := condition1725
  propLogic15 _ («conditional_rule.closed-extension-not-t1» (X := (sp16)))
private theorem fact1727 : ¬(TopologyByExample.KCSpace (sp1)) :=
  have _h3610 : Nonempty (sp16) := condition1725
  propLogic15 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp16)))
private theorem fact1728 : ¬(T2Space (sp1)) :=
  have _h3613 : Nonempty (sp16) := condition1725
  propLogic15 _ («conditional_rule.closed-extension-not-t2» (X := (sp16)))
private theorem fact1729 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic19 _ _ fact811 («conditional_rule.closed-extension-d-space» (X := (sp16)))
private theorem fact1730 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic19 _ _ fact813 («conditional_rule.closed-extension-well-filtered» (X := (sp16)))
private theorem fact1731 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic19 _ _ fact815 («conditional_rule.closed-extension-sober» (X := (sp16)))
private theorem fact1732 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic18 _ _ fact816 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp16)))
private theorem fact1733 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic25 _ _ _ fact818 («conditional_rule.closed-extension-scott» (X := (sp16)))
private theorem fact1734 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic19 _ _ fact820 («conditional_rule.closed-extension-b-space» (X := (sp16)))
private theorem fact1735 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic19 _ _ fact822 («conditional_rule.closed-extension-c-space» (X := (sp16)))
private theorem fact1736 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic6 _ _ fact824 («conditional_rule.closed-extension-core-compact» (X := (sp16)))
private theorem fact1737 : ¬(CompactSpace (sp1)) :=
  propLogic19 _ _ fact826 («conditional_rule.closed-extension-compact» (X := (sp16)))
private theorem fact1738 : LocallyCompactSpace (sp1) :=
  propLogic6 _ _ fact828 («conditional_rule.closed-extension-locally-compact» (X := (sp16)))
private theorem fact1739 : PrespectralSpace (sp1) :=
  propLogic6 _ _ fact830 («conditional_rule.closed-extension-compact-open-basis» (X := (sp16)))
private theorem fact1740 : TopologyByExample.CoherentSpace (sp1) :=
  propLogic6 _ _ fact832 («conditional_rule.closed-extension-coherent» (X := (sp16)))
private theorem fact1741 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic19 _ _ fact834 («conditional_rule.closed-extension-noetherian» (X := (sp16)))
private theorem fact1742 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h3642 : Nonempty (sp16) := condition1725
  propLogic15 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp16)))
private theorem fact1743 : ¬(Finite (sp1)) :=
  propLogic19 _ _ fact836 («conditional_rule.closed-extension-finite» (X := (sp16)))
private theorem fact1744 : Countable (sp1) :=
  propLogic6 _ _ fact838 («conditional_rule.closed-extension-countable» (X := (sp16)))
private theorem fact1745 : FirstCountableTopology (sp1) :=
  propLogic6 _ _ fact840 («conditional_rule.closed-extension-first-countable» (X := (sp16)))
private theorem fact1746 : SecondCountableTopology (sp1) :=
  propLogic6 _ _ fact842 («conditional_rule.closed-extension-second-countable» (X := (sp16)))
private theorem fact1747 : BaireSpace (sp1) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp16)))
private theorem fact1748 : T0Space (sp1) :=
  propLogic6 _ _ fact846 («conditional_rule.closed-extension-t0» (X := (sp16)))
private theorem fact1749 : TopologyByExample.TDSpace (sp19) :=
  propLogic6 _ _ fact847 («conditional_rule.closed-extension-t-d» (X := (sp47)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1750 : Nonempty (sp47) := by
  have h3660 : Nonempty TopologyByExample.KhalimskyLine := condition533
  let : Nonempty TopologyByExample.KhalimskyLine := h3660
  have h3659 : Nonempty (sp47) := inferInstance
  exact h3659
private theorem fact1751 : ¬(T1Space (sp19)) :=
  have _h3661 : Nonempty (sp47) := condition1750
  propLogic15 _ («conditional_rule.closed-extension-not-t1» (X := (sp47)))
private theorem fact1752 : ¬(TopologyByExample.KCSpace (sp19)) :=
  have _h3664 : Nonempty (sp47) := condition1750
  propLogic15 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp47)))
private theorem fact1753 : ¬(T2Space (sp19)) :=
  have _h3667 : Nonempty (sp47) := condition1750
  propLogic15 _ («conditional_rule.closed-extension-not-t2» (X := (sp47)))
private theorem fact1754 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic19 _ _ fact810 («conditional_rule.closed-extension-d-space» (X := (sp47)))
private theorem fact1755 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic19 _ _ fact812 («conditional_rule.closed-extension-well-filtered» (X := (sp47)))
private theorem fact1756 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic19 _ _ fact814 («conditional_rule.closed-extension-sober» (X := (sp47)))
private theorem fact1757 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic18 _ _ fact851 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp47)))
private theorem fact1758 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic25 _ _ _ fact817 («conditional_rule.closed-extension-scott» (X := (sp47)))
private theorem fact1759 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic19 _ _ fact819 («conditional_rule.closed-extension-b-space» (X := (sp47)))
private theorem fact1760 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic19 _ _ fact821 («conditional_rule.closed-extension-c-space» (X := (sp47)))
private theorem fact1761 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic6 _ _ fact823 («conditional_rule.closed-extension-core-compact» (X := (sp47)))
private theorem fact1762 : ¬(CompactSpace (sp19)) :=
  propLogic19 _ _ fact825 («conditional_rule.closed-extension-compact» (X := (sp47)))
private theorem fact1763 : LocallyCompactSpace (sp19) :=
  propLogic6 _ _ fact827 («conditional_rule.closed-extension-locally-compact» (X := (sp47)))
private theorem fact1764 : PrespectralSpace (sp19) :=
  propLogic6 _ _ fact829 («conditional_rule.closed-extension-compact-open-basis» (X := (sp47)))
private theorem fact1765 : TopologyByExample.CoherentSpace (sp19) :=
  propLogic6 _ _ fact831 («conditional_rule.closed-extension-coherent» (X := (sp47)))
private theorem fact1766 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic19 _ _ fact833 («conditional_rule.closed-extension-noetherian» (X := (sp47)))
private theorem fact1767 : ¬(ZeroDimensionalSpace (sp19)) :=
  have _h3696 : Nonempty (sp47) := condition1750
  propLogic15 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp47)))
private theorem fact1768 : ¬(Finite (sp19)) :=
  propLogic19 _ _ fact853 («conditional_rule.closed-extension-finite» (X := (sp47)))
private theorem fact1769 : Countable (sp19) :=
  propLogic6 _ _ fact837 («conditional_rule.closed-extension-countable» (X := (sp47)))
private theorem fact1770 : FirstCountableTopology (sp19) :=
  propLogic6 _ _ fact839 («conditional_rule.closed-extension-first-countable» (X := (sp47)))
private theorem fact1771 : SecondCountableTopology (sp19) :=
  propLogic6 _ _ fact841 («conditional_rule.closed-extension-second-countable» (X := (sp47)))
private theorem fact1772 : BaireSpace (sp19) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp47)))
private theorem fact1773 : T0Space (sp19) :=
  propLogic6 _ _ fact845 («conditional_rule.closed-extension-t0» (X := (sp47)))
private theorem fact1774 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic19 _ _ fact854 («conditional_rule.closed-extension-t-d» (X := (sp46)))
private theorem fact1775 : ¬(T1Space (sp17)) :=
  have _h3713 : Nonempty (sp46) := condition933
  propLogic15 _ («conditional_rule.closed-extension-not-t1» (X := (sp46)))
private theorem fact1776 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have _h3716 : Nonempty (sp46) := condition933
  propLogic15 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp46)))
private theorem fact1777 : ¬(T2Space (sp17)) :=
  have _h3719 : Nonempty (sp46) := condition933
  propLogic15 _ («conditional_rule.closed-extension-not-t2» (X := (sp46)))
private theorem fact1778 : TopologyByExample.DSpace (sp17) :=
  propLogic6 _ _ fact858 («conditional_rule.closed-extension-d-space» (X := (sp46)))
private theorem fact1779 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic19 _ _ fact859 («conditional_rule.closed-extension-well-filtered» (X := (sp46)))
private theorem fact1780 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic19 _ _ fact860 («conditional_rule.closed-extension-sober» (X := (sp46)))
private theorem fact1781 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic18 _ _ fact861 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp46)))
private theorem fact1782 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic25 _ _ _ fact862 («conditional_rule.closed-extension-scott» (X := (sp46)))
private theorem fact1783 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic19 _ _ fact863 («conditional_rule.closed-extension-b-space» (X := (sp46)))
private theorem fact1784 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic19 _ _ fact864 («conditional_rule.closed-extension-c-space» (X := (sp46)))
private theorem fact1785 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic6 _ _ fact865 («conditional_rule.closed-extension-core-compact» (X := (sp46)))
private theorem fact1786 : ¬(CompactSpace (sp17)) :=
  propLogic19 _ _ fact866 («conditional_rule.closed-extension-compact» (X := (sp46)))
private theorem fact1787 : LocallyCompactSpace (sp17) :=
  propLogic6 _ _ fact867 («conditional_rule.closed-extension-locally-compact» (X := (sp46)))
private theorem fact1788 : PrespectralSpace (sp17) :=
  propLogic6 _ _ fact868 («conditional_rule.closed-extension-compact-open-basis» (X := (sp46)))
private theorem fact1789 : TopologyByExample.CoherentSpace (sp17) :=
  propLogic6 _ _ fact869 («conditional_rule.closed-extension-coherent» (X := (sp46)))
private theorem fact1790 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic19 _ _ fact870 («conditional_rule.closed-extension-noetherian» (X := (sp46)))
private theorem fact1791 : ¬(ZeroDimensionalSpace (sp17)) :=
  have _h3748 : Nonempty (sp46) := condition933
  propLogic15 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp46)))
private theorem fact1792 : ¬(Finite (sp17)) :=
  propLogic19 _ _ fact872 («conditional_rule.closed-extension-finite» (X := (sp46)))
private theorem fact1793 : Countable (sp17) :=
  propLogic6 _ _ fact873 («conditional_rule.closed-extension-countable» (X := (sp46)))
private theorem fact1794 : FirstCountableTopology (sp17) :=
  propLogic6 _ _ fact874 («conditional_rule.closed-extension-first-countable» (X := (sp46)))
private theorem fact1795 : SecondCountableTopology (sp17) :=
  propLogic6 _ _ fact875 («conditional_rule.closed-extension-second-countable» (X := (sp46)))
private theorem fact1796 : BaireSpace (sp17) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp46)))
private theorem fact1797 : T0Space (sp17) :=
  propLogic6 _ _ fact877 («conditional_rule.closed-extension-t0» (X := (sp46)))
private theorem fact1798 : TopologyByExample.TDSpace (sp49) :=
  propLogic6 _ _ fact878 («conditional_rule.closed-extension-t-d» (X := (sp72)))
private theorem fact1799 : ¬(T1Space (sp49)) :=
  have _h3765 : Nonempty (sp72) := condition958
  propLogic15 _ («conditional_rule.closed-extension-not-t1» (X := (sp72)))
private theorem fact1800 : ¬(TopologyByExample.KCSpace (sp49)) :=
  have _h3768 : Nonempty (sp72) := condition958
  propLogic15 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp72)))
private theorem fact1801 : ¬(T2Space (sp49)) :=
  have _h3771 : Nonempty (sp72) := condition958
  propLogic15 _ («conditional_rule.closed-extension-not-t2» (X := (sp72)))
private theorem fact1802 : TopologyByExample.DSpace (sp49) :=
  propLogic6 _ _ fact882 («conditional_rule.closed-extension-d-space» (X := (sp72)))
private theorem fact1803 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic19 _ _ fact883 («conditional_rule.closed-extension-well-filtered» (X := (sp72)))
private theorem fact1804 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic19 _ _ fact884 («conditional_rule.closed-extension-sober» (X := (sp72)))
private theorem fact1805 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic18 _ _ fact885 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp72)))
private theorem fact1806 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic25 _ _ _ fact886 («conditional_rule.closed-extension-scott» (X := (sp72)))
private theorem fact1807 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic19 _ _ fact887 («conditional_rule.closed-extension-b-space» (X := (sp72)))
private theorem fact1808 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic19 _ _ fact888 («conditional_rule.closed-extension-c-space» (X := (sp72)))
private theorem fact1809 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic6 _ _ fact889 («conditional_rule.closed-extension-core-compact» (X := (sp72)))
private theorem fact1810 : ¬(CompactSpace (sp49)) :=
  propLogic19 _ _ fact890 («conditional_rule.closed-extension-compact» (X := (sp72)))
private theorem fact1811 : LocallyCompactSpace (sp49) :=
  propLogic6 _ _ fact891 («conditional_rule.closed-extension-locally-compact» (X := (sp72)))
private theorem fact1812 : PrespectralSpace (sp49) :=
  propLogic6 _ _ fact892 («conditional_rule.closed-extension-compact-open-basis» (X := (sp72)))
private theorem fact1813 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic6 _ _ fact893 («conditional_rule.closed-extension-coherent» (X := (sp72)))
private theorem fact1814 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic19 _ _ fact894 («conditional_rule.closed-extension-noetherian» (X := (sp72)))
private theorem fact1815 : ¬(ZeroDimensionalSpace (sp49)) :=
  have _h3800 : Nonempty (sp72) := condition958
  propLogic15 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp72)))
private theorem fact1816 : ¬(Finite (sp49)) :=
  propLogic19 _ _ fact896 («conditional_rule.closed-extension-finite» (X := (sp72)))
private theorem fact1817 : Countable (sp49) :=
  propLogic6 _ _ fact897 («conditional_rule.closed-extension-countable» (X := (sp72)))
private theorem fact1818 : FirstCountableTopology (sp49) :=
  propLogic6 _ _ fact898 («conditional_rule.closed-extension-first-countable» (X := (sp72)))
private theorem fact1819 : SecondCountableTopology (sp49) :=
  propLogic6 _ _ fact899 («conditional_rule.closed-extension-second-countable» (X := (sp72)))
private theorem fact1820 : BaireSpace (sp49) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp72)))
private theorem fact1821 : T0Space (sp49) :=
  propLogic6 _ _ fact901 («conditional_rule.closed-extension-t0» (X := (sp72)))
private theorem fact1822 : TopologyByExample.DSpace (sp63) :=
  propLogic87 _ _ _ Shared03.fact332 Shared03.fact1037 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1823 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic87 _ _ _ Shared03.fact851 Shared03.fact1073 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1824 : TopologyByExample.SoberSpace (sp63) :=
  propLogic87 _ _ _ Shared03.fact850 Shared03.fact1057 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1825 : TopologyByExample.ScottTopologySpace (sp63) :=
  propLogic87 _ _ _ Shared03.fact1431 Shared03.fact1347 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1826 : BaireSpace (sp63) :=
  propLogic87 _ _ _ Shared03.fact1394 Shared03.fact1016 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1827 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic12 _ _ fact932 («conditional_rule.closed-extension-t-d» (X := (sp18)))
private theorem fact1828 : ¬(T1Space (sp2)) :=
  propLogic1 _ _ fact1827 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp2)))
private theorem fact1829 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic12 _ _ fact938 («conditional_rule.closed-extension-well-filtered» (X := (sp18)))
private theorem fact1830 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic3 _ _ fact1829 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp2)))
private theorem fact1831 : TopologyByExample.PathPreconnectedSpace (sp2) :=
  propLogic13 _ («conditional_rule.closed-extension-path-connected» (X := (sp18)))
private theorem fact1832 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp18)) :=
  have _h3837 : Nonempty (sp46) := condition933
  propLogic15 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp46)))
private theorem fact1833 : ¬(TopologyByExample.ArcConnectedSpace (sp2)) :=
  propLogic11 _ _ fact1832 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp18)))
private theorem fact1834 : ¬(T2Space (sp2)) :=
  propLogic43 _ _ _ fact1831 fact1833 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp2)))
private theorem fact1835 : TopologyByExample.DSpace (sp2) :=
  propLogic14 _ _ fact937 («conditional_rule.closed-extension-d-space» (X := (sp18)))
private theorem fact1836 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic12 _ _ fact939 («conditional_rule.closed-extension-sober» (X := (sp18)))
private theorem fact1837 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic11 _ _ fact940 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp18)))
private theorem fact1838 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic95 _ _ _ fact941 («conditional_rule.closed-extension-scott» (X := (sp18)))
private theorem fact1839 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic12 _ _ fact942 («conditional_rule.closed-extension-b-space» (X := (sp18)))
private theorem fact1840 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic12 _ _ fact943 («conditional_rule.closed-extension-c-space» (X := (sp18)))
private theorem fact1841 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic14 _ _ fact944 («conditional_rule.closed-extension-core-compact» (X := (sp18)))
private theorem fact1842 : CompactSpace (sp2) :=
  propLogic14 _ _ fact945 («conditional_rule.closed-extension-compact» (X := (sp18)))
private theorem fact1843 : LocallyCompactSpace (sp2) :=
  propLogic14 _ _ fact946 («conditional_rule.closed-extension-locally-compact» (X := (sp18)))
private theorem fact1844 : PrespectralSpace (sp2) :=
  propLogic14 _ _ fact947 («conditional_rule.closed-extension-compact-open-basis» (X := (sp18)))
private theorem fact1845 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic14 _ _ fact948 («conditional_rule.closed-extension-coherent» (X := (sp18)))
private theorem fact1846 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic12 _ _ fact949 («conditional_rule.closed-extension-noetherian» (X := (sp18)))
private theorem fact1847 : PreconnectedSpace (sp2) :=
  propLogic7 _ _ fact1831 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp2)))
private theorem fact1848 : ¬(IndiscreteTopology (sp2)) :=
  propLogic3 _ _ fact1846 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp2)))
private theorem fact1849 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic47 _ _ _ fact1847 fact1848 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp2)))
private theorem fact1850 : ¬(Finite (sp2)) :=
  propLogic12 _ _ fact951 («conditional_rule.closed-extension-finite» (X := (sp18)))
private theorem fact1851 : Countable (sp2) :=
  propLogic14 _ _ fact952 («conditional_rule.closed-extension-countable» (X := (sp18)))
private theorem fact1852 : FirstCountableTopology (sp2) :=
  propLogic14 _ _ fact953 («conditional_rule.closed-extension-first-countable» (X := (sp18)))
private theorem fact1853 : SecondCountableTopology (sp2) :=
  propLogic14 _ _ fact954 («conditional_rule.closed-extension-second-countable» (X := (sp18)))
private theorem fact1854 : BaireSpace (sp2) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp18)))
private theorem fact1855 : T0Space (sp2) :=
  propLogic14 _ _ fact956 («conditional_rule.closed-extension-t0» (X := (sp18)))
private theorem fact1856 : TopologyByExample.TDSpace (sp22) :=
  propLogic14 _ _ fact957 («conditional_rule.closed-extension-t-d» (X := (sp50)))
private theorem fact1857 : TopologyByExample.PathPreconnectedSpace (sp22) :=
  propLogic13 _ («conditional_rule.closed-extension-path-connected» (X := (sp50)))
private theorem fact1858 : PreconnectedSpace (sp22) :=
  propLogic7 _ _ fact1857 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp22)))
private theorem fact1859 : TopologyByExample.HasIsolatedPoint (sp22) :=
  propLogic13 _ («conditional_rule.closed-extension-isolated-point» (X := (sp50)))
private theorem fact1860 : PreconnectedSpace (sp50) :=
  propLogic13 _ («conditional_rule.open-extension-connected» (X := (sp72)))
private theorem fact1861 : ¬(TotallyDisconnectedSpace (sp72)) :=
  propLogic17 _ _ _ Shared03.fact101 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact1862 : ¬(TopologyByExample.HasDispersionPoint (sp50)) :=
  propLogic138 _ _ fact1861 («conditional_rule.open-extension-dispersion-point» (X := (sp72)))
private theorem fact1863 : ¬(CompletelyNormalSpace (sp72)) :=
  propLogic17 _ _ _ Shared01.fact503 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact1864 : ¬(CompletelyNormalSpace (sp50)) :=
  propLogic19 _ _ fact1863 («conditional_rule.open-extension-completely-normal» (X := (sp72)))
private theorem fact1865 : ¬(TopologyByExample.BiconnectedSpace (sp50)) :=
  propLogic140 _ _ _ _ fact959 fact1862 fact1864 (fun h1 _ h3 ↦ «conditional_rule.not-t1-biconnected-not-dispersion-implies-completely-normal» (X := (sp50)) (h1 := h1) (h3 := h3))
private theorem fact1866 : ¬(TopologyByExample.BiconnectedSpace (sp22)) :=
  propLogic141 _ _ _ fact1860 fact1865 («conditional_rule.closed-extension-biconnected-reflection» (X := (sp50)))
private theorem fact1867 : ¬(Subsingleton (sp22)) :=
  propLogic1 _ _ fact1866 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (sp22)))
private theorem fact1868 : ¬(T1Space (sp22)) :=
  propLogic66 _ _ _ _ fact1858 fact1859 fact1867 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp22)))
private theorem fact1869 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic12 _ _ fact963 («conditional_rule.closed-extension-well-filtered» (X := (sp50)))
private theorem fact1870 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic3 _ _ fact1869 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp22)))
private theorem fact1871 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp50)) :=
  have _h3916 : Nonempty (sp72) := condition958
  propLogic15 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp72)))
private theorem fact1872 : ¬(TopologyByExample.ArcConnectedSpace (sp22)) :=
  propLogic11 _ _ fact1871 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp50)))
private theorem fact1873 : ¬(T2Space (sp22)) :=
  propLogic43 _ _ _ fact1857 fact1872 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp22)))
private theorem fact1874 : TopologyByExample.DSpace (sp22) :=
  propLogic14 _ _ fact962 («conditional_rule.closed-extension-d-space» (X := (sp50)))
private theorem fact1875 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic12 _ _ fact964 («conditional_rule.closed-extension-sober» (X := (sp50)))
private theorem fact1876 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic11 _ _ fact965 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp50)))
private theorem fact1877 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic95 _ _ _ fact966 («conditional_rule.closed-extension-scott» (X := (sp50)))
private theorem fact1878 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic12 _ _ fact967 («conditional_rule.closed-extension-b-space» (X := (sp50)))
private theorem fact1879 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic12 _ _ fact968 («conditional_rule.closed-extension-c-space» (X := (sp50)))
private theorem fact1880 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic14 _ _ fact969 («conditional_rule.closed-extension-core-compact» (X := (sp50)))
private theorem fact1881 : CompactSpace (sp22) :=
  propLogic14 _ _ fact970 («conditional_rule.closed-extension-compact» (X := (sp50)))
private theorem fact1882 : LocallyCompactSpace (sp22) :=
  propLogic14 _ _ fact971 («conditional_rule.closed-extension-locally-compact» (X := (sp50)))
private theorem fact1883 : PrespectralSpace (sp22) :=
  propLogic14 _ _ fact972 («conditional_rule.closed-extension-compact-open-basis» (X := (sp50)))
private theorem fact1884 : TopologyByExample.CoherentSpace (sp22) :=
  propLogic14 _ _ fact973 («conditional_rule.closed-extension-coherent» (X := (sp50)))
private theorem fact1885 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic12 _ _ fact974 («conditional_rule.closed-extension-noetherian» (X := (sp50)))
private theorem fact1886 : ¬(IndiscreteTopology (sp22)) :=
  propLogic3 _ _ fact1885 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp22)))
private theorem fact1887 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic47 _ _ _ fact1858 fact1886 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp22)))
private theorem fact1888 : ¬(Finite (sp22)) :=
  propLogic12 _ _ fact976 («conditional_rule.closed-extension-finite» (X := (sp50)))
private theorem fact1889 : Countable (sp22) :=
  propLogic14 _ _ fact977 («conditional_rule.closed-extension-countable» (X := (sp50)))
private theorem fact1890 : FirstCountableTopology (sp22) :=
  propLogic14 _ _ fact978 («conditional_rule.closed-extension-first-countable» (X := (sp50)))
private theorem fact1891 : SecondCountableTopology (sp22) :=
  propLogic14 _ _ fact979 («conditional_rule.closed-extension-second-countable» (X := (sp50)))
private theorem fact1892 : BaireSpace (sp22) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp50)))
private theorem fact1893 : T0Space (sp22) :=
  propLogic14 _ _ fact981 («conditional_rule.closed-extension-t0» (X := (sp50)))
private theorem fact1894 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic19 _ _ Shared02.fact1466 («conditional_rule.open-extension-t-d» (X := (sp63)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1895 : Nonempty (sp63) := by
  have h3964 : Nonempty TopologyByExample.NatTopScottSpace := condition736
  let : Nonempty TopologyByExample.NatTopScottSpace := h3964
  have h3963 : Nonempty (sp63) := inferInstance
  exact h3963
private theorem fact1896 : ¬(T1Space (sp37)) :=
  have _h3965 : Nonempty (sp63) := condition1895
  propLogic15 _ («conditional_rule.open-extension-not-t1» (X := (sp63)))
private theorem fact1897 : ¬(TopologyByExample.KCSpace (sp37)) :=
  have _h3968 : Nonempty (sp63) := condition1895
  propLogic15 _ («conditional_rule.open-extension-not-kc-space» (X := (sp63)))
private theorem fact1898 : ¬(T2Space (sp37)) :=
  have _h3971 : Nonempty (sp63) := condition1895
  propLogic15 _ («conditional_rule.open-extension-not-t2» (X := (sp63)))
private theorem fact1899 : TopologyByExample.DSpace (sp37) :=
  propLogic6 _ _ fact1822 («conditional_rule.open-extension-d-space» (X := (sp63)))
private theorem fact1900 : TopologyByExample.WellFilteredSpace (sp37) :=
  propLogic6 _ _ fact1823 («conditional_rule.open-extension-well-filtered» (X := (sp63)))
private theorem fact1901 : TopologyByExample.SoberSpace (sp37) :=
  propLogic6 _ _ fact1824 («conditional_rule.open-extension-sober» (X := (sp63)))
private theorem fact1902 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic19 _ _ Shared02.fact1452 («conditional_rule.open-extension-alexandrov» (X := (sp63)))
private theorem fact1903 : TopologyByExample.ScottTopologySpace (sp37) :=
  propLogic6 _ _ fact1825 («conditional_rule.open-extension-scott» (X := (sp63)))
private theorem fact1904 : TopologyByExample.BSpace (sp37) :=
  propLogic6 _ _ Shared02.fact1453 («conditional_rule.open-extension-b-space» (X := (sp63)))
private theorem fact1905 : TopologyByExample.CSpace (sp37) :=
  propLogic6 _ _ Shared02.fact1454 («conditional_rule.open-extension-c-space» (X := (sp63)))
private theorem fact1906 : TopologyByExample.CoreCompactSpace (sp37) :=
  propLogic6 _ _ Shared02.fact1458 («conditional_rule.open-extension-core-compact» (X := (sp63)))
private theorem fact1907 : CompactSpace (sp37) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp63)))
private theorem fact1908 : LocallyCompactSpace (sp37) :=
  propLogic6 _ _ Shared02.fact1463 («conditional_rule.open-extension-locally-compact» (X := (sp63)))
private theorem fact1909 : PrespectralSpace (sp37) :=
  propLogic6 _ _ Shared02.fact1457 («conditional_rule.open-extension-compact-open-basis» (X := (sp63)))
private theorem fact1910 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic6 _ _ Shared02.fact1455 («conditional_rule.open-extension-coherent» (X := (sp63)))
private theorem fact1911 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic19 _ _ Shared02.fact1464 («conditional_rule.open-extension-noetherian» (X := (sp63)))
private theorem fact1912 : ¬(ZeroDimensionalSpace (sp37)) :=
  have _h4000 : Nonempty (sp63) := condition1895
  propLogic15 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp63)))
private theorem fact1913 : ¬(Finite (sp37)) :=
  propLogic19 _ _ Shared02.fact1460 («conditional_rule.open-extension-finite» (X := (sp63)))
private theorem fact1914 : Countable (sp37) :=
  propLogic6 _ _ Shared02.fact1459 («conditional_rule.open-extension-countable» (X := (sp63)))
private theorem fact1915 : FirstCountableTopology (sp37) :=
  propLogic6 _ _ Shared02.fact1461 («conditional_rule.open-extension-first-countable» (X := (sp63)))
private theorem fact1916 : SecondCountableTopology (sp37) :=
  propLogic6 _ _ Shared02.fact1465 («conditional_rule.open-extension-second-countable» (X := (sp63)))
private theorem fact1917 : BaireSpace (sp37) :=
  propLogic6 _ _ fact1826 («conditional_rule.open-extension-baire» (X := (sp63)))
private theorem fact1918 : T0Space (sp37) :=
  propLogic6 _ _ Shared02.fact1467 («conditional_rule.open-extension-t0» (X := (sp63)))
private theorem fact1919 : TopologyByExample.TDSpace (sp69) :=
  propLogic6 _ _ Shared03.fact1059 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1920 : ¬(T1Space (sp69)) :=
  have _h4017 : Nonempty TopologyByExample.KhalimskyLine := condition533
  propLogic15 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1921 : ¬(TopologyByExample.KCSpace (sp69)) :=
  have _h4020 : Nonempty TopologyByExample.KhalimskyLine := condition533
  propLogic15 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1922 : ¬(T2Space (sp69)) :=
  have _h4023 : Nonempty TopologyByExample.KhalimskyLine := condition533
  propLogic15 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1923 : TopologyByExample.DSpace (sp69) :=
  propLogic6 _ _ Shared03.fact1037 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1924 : TopologyByExample.WellFilteredSpace (sp69) :=
  propLogic6 _ _ Shared03.fact1073 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1925 : TopologyByExample.SoberSpace (sp69) :=
  propLogic6 _ _ Shared03.fact1057 («conditional_rule.open-extension-sober» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1926 : AlexandrovDiscrete (sp69) :=
  propLogic6 _ _ Shared03.fact1019 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1927 : TopologyByExample.ScottTopologySpace (sp69) :=
  propLogic6 _ _ Shared03.fact1347 («conditional_rule.open-extension-scott» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1928 : TopologyByExample.BSpace (sp69) :=
  propLogic6 _ _ Shared03.fact1020 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1929 : TopologyByExample.CSpace (sp69) :=
  propLogic6 _ _ Shared03.fact1021 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1930 : TopologyByExample.CoreCompactSpace (sp69) :=
  propLogic6 _ _ Shared03.fact1032 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1931 : CompactSpace (sp69) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1932 : LocallyCompactSpace (sp69) :=
  propLogic6 _ _ Shared03.fact1031 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1933 : PrespectralSpace (sp69) :=
  propLogic6 _ _ Shared03.fact1028 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1934 : TopologyByExample.CoherentSpace (sp69) :=
  propLogic6 _ _ Shared03.fact1360 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1935 : ¬(TopologicalSpace.NoetherianSpace (sp69)) :=
  propLogic19 _ _ Shared03.fact1050 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1936 : ¬(ZeroDimensionalSpace (sp69)) :=
  have _h4052 : Nonempty TopologyByExample.KhalimskyLine := condition533
  propLogic15 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1937 : ¬(Finite (sp69)) :=
  propLogic19 _ _ Shared03.fact1039 («conditional_rule.open-extension-finite» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1938 : Countable (sp69) :=
  propLogic6 _ _ Shared03.fact1034 («conditional_rule.open-extension-countable» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1939 : FirstCountableTopology (sp69) :=
  propLogic6 _ _ Shared03.fact1041 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1940 : SecondCountableTopology (sp69) :=
  propLogic6 _ _ Shared03.fact1053 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1941 : BaireSpace (sp69) :=
  propLogic6 _ _ Shared03.fact1016 («conditional_rule.open-extension-baire» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1942 : T0Space (sp69) :=
  propLogic6 _ _ Shared03.fact1056 («conditional_rule.open-extension-t0» (X := (TopologyByExample.KhalimskyLine)))
-- 00001000000000000000000: product(telophase, johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness2 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact2, fact3, fact4, fact5, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22, fact23, fact24⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises2 : Core.studyRow ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (16 : Nat).testBit i.val) :=
  Core.mk_realises 16 (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_true fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact14) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_false fact22) (dec_false fact23) (dec_false fact24)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow2 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (16 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, fact25, realises2⟩
-- 10001100000000000000000: sum(line-two-origins, open-extension(free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness6 : (TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact26, fact27, fact28, fact29, fact30, fact31, fact32, fact33, fact34, fact35, fact36, fact37, fact38, fact39, fact40, fact41, fact42, fact43, fact44, fact45, fact46, fact47, fact48⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises6 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (49 : Nat).testBit i.val) :=
  Core.mk_realises 49 (dec_true fact26) (dec_false fact27) (dec_false fact28) (dec_false fact29) (dec_true fact30) (dec_true fact31) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_false fact39) (dec_false fact40) (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_false fact44) (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_false fact48)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow6 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (49 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact49, realises6⟩
-- 00000000100000000000000: sum(real-scott, sum(johnstone-dcpo, poset-two-zeros))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness11 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) := ⟨fact50, fact51, fact52, fact53, fact54, fact55, fact56, fact57, fact59, fact60, fact62, fact64, fact65, fact67, fact68, fact70, fact71, fact72, fact73, fact74, fact76, fact78, fact79⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises11 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))) = (fun i ↦ (256 : Nat).testBit i.val) :=
  Core.mk_realises 256 (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_true fact59) (dec_false fact60) (dec_false fact62) (dec_false fact64) (dec_false fact65) (dec_false fact67) (dec_false fact68) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_false fact74) (dec_false fact76) (dec_false fact78) (dec_false fact79)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow11 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (256 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))), inferInstance, fact81, realises11⟩
-- 00001000000010000000000: open-extension(product(telophase, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness16 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact82, fact84, fact85, fact86, fact87, fact88, fact89, fact90, fact91, fact92, fact93, fact94, fact95, fact96, fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact104, fact105⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises16 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4112 : Nat).testBit i.val) :=
  Core.mk_realises 4112 (dec_false fact82) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_true fact87) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_true fact95) (dec_false fact96) (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false fact104) (dec_false fact105)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow16 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4112 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact106, realises16⟩
-- 00000000100010000000000: open-extension(sum(real-scott, sum(johnstone-dcpo, poset-two-zeros)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness24 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) := ⟨fact107, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118, fact119, fact120, fact121, fact122, fact123, fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact131⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises24 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) = (fun i ↦ (4352 : Nat).testBit i.val) :=
  Core.mk_realises 4352 (dec_false fact107) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_true fact117) (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_true fact121) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow24 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4352 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))), inferInstance, fact132, realises24⟩
-- 11001000000101000000000: product(line-two-origins, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness31 : (TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact133, fact134, Shared00.fact1095, Shared00.fact1097, Shared01.fact1669, Shared01.fact1687, Shared01.fact1681, Shared01.fact1653, Shared01.fact1677, Shared01.fact1655, Shared01.fact1657, Shared01.fact1665, Shared01.fact1661, Shared00.fact1096, Shared01.fact1663, Shared01.fact1659, Shared01.fact1675, Shared00.fact1098, Shared01.fact1671, Shared01.fact1667, Shared01.fact1673, Shared01.fact1679, Shared00.fact1094⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises31 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (10259 : Nat).testBit i.val) :=
  Core.mk_realises 10259 (dec_true fact133) (dec_true fact134) (dec_false Shared00.fact1095) (dec_false Shared00.fact1097) (dec_true Shared01.fact1669) (dec_false Shared01.fact1687) (dec_false Shared01.fact1681) (dec_false Shared01.fact1653) (dec_false Shared01.fact1677) (dec_false Shared01.fact1655) (dec_false Shared01.fact1657) (dec_true Shared01.fact1665) (dec_false Shared01.fact1661) (dec_true Shared00.fact1096) (dec_false Shared01.fact1663) (dec_false Shared01.fact1659) (dec_false Shared01.fact1675) (dec_false Shared00.fact1098) (dec_false Shared01.fact1671) (dec_false Shared01.fact1667) (dec_false Shared01.fact1673) (dec_false Shared01.fact1679) (dec_false Shared00.fact1094)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow31 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10259 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, Shared01.fact1684, realises31⟩
-- 00001000000000010000000: sum(plane, johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness61 : (¬(TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises61 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (32784 : Nat).testBit i.val) :=
  Core.mk_realises 32784 (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_true fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_true fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow61 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32784 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, fact158, realises61⟩
-- 00000000100000010000000: sum(real-scott, johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness73 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises73 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (33024 : Nat).testBit i.val) :=
  Core.mk_realises 33024 (dec_false fact159) (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_true fact167) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_true fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow73 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (33024 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, fact182, realises73⟩
-- 00001000000010010000000: open-extension(sum(plane, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness78 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact183, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises78 : Core.studyRow (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (36880 : Nat).testBit i.val) :=
  Core.mk_realises 36880 (dec_false fact183) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_true fact190) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_true fact198) (dec_false fact199) (dec_false fact200) (dec_true fact201) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow78 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36880 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact209, realises78⟩
-- 00000000100010010000000: open-extension(sum(real-scott, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness87 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact210, fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises87 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (37120 : Nat).testBit i.val) :=
  Core.mk_realises 37120 (dec_false fact210) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_true fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_true fact223) (dec_false fact224) (dec_false fact225) (dec_true fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow87 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (37120 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact234, realises87⟩
-- 00000000100000000001000: sum(johnstone-dcpo, sum(poset-two-zeros, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness142 : (¬(TopologyByExample.TDSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises142 : Core.studyRow ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (524544 : Nat).testBit i.val) :=
  Core.mk_realises 524544 (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_true fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_true fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow142 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524544 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact258, realises142⟩
-- 00001000100000000001000: sum(johnstone-dcpo, poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness143 : (¬(TopologyByExample.TDSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T1Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(CompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(PrespectralSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Finite ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (Countable ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(FirstCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(BaireSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact58, fact267, fact61, fact63, fact268, fact66, fact269, fact69, fact270, fact271, fact272, fact273, fact75, fact77, fact274⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises143 : Core.studyRow ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (524560 : Nat).testBit i.val) :=
  Core.mk_realises 524560 (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_true fact263) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_true fact58) (dec_false fact267) (dec_false fact61) (dec_false fact63) (dec_false fact268) (dec_false fact66) (dec_false fact269) (dec_false fact69) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_true fact273) (dec_false fact75) (dec_false fact77) (dec_false fact274)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow143 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524560 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, fact80, realises143⟩
-- 00000000100010000001000: open-extension(sum(johnstone-dcpo, sum(poset-two-zeros, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness154 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) := ⟨fact275, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises154 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (528640 : Nat).testBit i.val) :=
  Core.mk_realises 528640 (dec_false fact275) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_true fact284) (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_true fact288) (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_true fact295) (dec_false fact296) (dec_false fact297) (dec_false fact298)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow154 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528640 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))), inferInstance, fact299, realises154⟩
-- 00001000100010000001000: open-extension(sum(johnstone-dcpo, poset-two-zeros))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness155 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) := ⟨fact300, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises155 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))) = (fun i ↦ (528656 : Nat).testBit i.val) :=
  Core.mk_realises 528656 (dec_false fact300) (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_true fact305) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_true fact309) (dec_false fact310) (dec_false fact311) (dec_false fact312) (dec_true fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_true fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow155 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528656 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))), inferInstance, fact324, realises155⟩
-- 00001000000000010001000: sum(rationals, johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness168 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises168 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (557072 : Nat).testBit i.val) :=
  Core.mk_realises 557072 (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_true fact329) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_false fact334) (dec_false fact335) (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_true fact340) (dec_false fact341) (dec_false fact342) (dec_false fact343) (dec_true fact344) (dec_false fact345) (dec_false fact346) (dec_false fact347)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow168 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557072 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, fact348, realises168⟩
-- 11111110000000010001000: sum(arens-space, kirch-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness179 : (TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (T1Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (T2Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (Countable ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) := ⟨fact352, fact353, fact355, fact356, fact358, fact360, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact372, fact373, fact378, fact379, fact381, fact382, fact383, fact388⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises179 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)) = (fun i ↦ (557183 : Nat).testBit i.val) :=
  Core.mk_realises 557183 (dec_true fact352) (dec_true fact353) (dec_true fact355) (dec_true fact356) (dec_true fact358) (dec_true fact360) (dec_true fact362) (dec_false fact363) (dec_false fact364) (dec_false fact365) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_false fact370) (dec_true fact372) (dec_false fact373) (dec_false fact378) (dec_false fact379) (dec_true fact381) (dec_false fact382) (dec_false fact383) (dec_false fact388)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow179 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557183 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)), inferInstance, fact390, realises179⟩
-- 00000000100000010001000: sum(johnstone-dcpo, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness180 : (¬(TopologyByExample.TDSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact413⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises180 : Core.studyRow ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (557312 : Nat).testBit i.val) :=
  Core.mk_realises 557312 (dec_false fact391) (dec_false fact392) (dec_false fact393) (dec_false fact394) (dec_false fact395) (dec_false fact396) (dec_false fact397) (dec_false fact398) (dec_true fact399) (dec_false fact400) (dec_false fact401) (dec_false fact402) (dec_false fact403) (dec_false fact404) (dec_false fact405) (dec_true fact406) (dec_false fact407) (dec_false fact408) (dec_false fact409) (dec_true fact410) (dec_false fact411) (dec_false fact412) (dec_false fact413)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow180 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557312 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact414, realises180⟩
-- 00001000000010010001000: open-extension(sum(rationals, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness184 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact415, fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact438, fact439⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises184 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (561168 : Nat).testBit i.val) :=
  Core.mk_realises 561168 (dec_false fact415) (dec_false fact418) (dec_false fact419) (dec_false fact420) (dec_true fact421) (dec_false fact422) (dec_false fact423) (dec_false fact424) (dec_false fact425) (dec_false fact426) (dec_false fact427) (dec_false fact428) (dec_true fact429) (dec_false fact430) (dec_false fact431) (dec_true fact432) (dec_false fact433) (dec_false fact434) (dec_false fact435) (dec_true fact436) (dec_false fact437) (dec_false fact438) (dec_false fact439)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow184 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561168 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact440, realises184⟩
-- 00000000100010010001000: open-extension(sum(johnstone-dcpo, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness193 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact441, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact451, fact452, fact453, fact454, fact455, fact456, fact457, fact458, fact459, fact460, fact461, fact462, fact463, fact464⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises193 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (561408 : Nat).testBit i.val) :=
  Core.mk_realises 561408 (dec_false fact441) (dec_false fact443) (dec_false fact444) (dec_false fact445) (dec_false fact446) (dec_false fact447) (dec_false fact448) (dec_false fact449) (dec_true fact450) (dec_false fact451) (dec_false fact452) (dec_false fact453) (dec_true fact454) (dec_false fact455) (dec_false fact456) (dec_true fact457) (dec_false fact458) (dec_false fact459) (dec_false fact460) (dec_true fact461) (dec_false fact462) (dec_false fact463) (dec_false fact464)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow193 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561408 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact465, realises193⟩
-- 00001000000101000000110: sum(line-two-origins, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness341 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨Shared03.fact361, Shared01.fact1467, fact466, fact467, Shared03.fact334, Shared03.fact370, Shared03.fact357, Shared03.fact308, Shared03.fact348, Shared03.fact310, Shared03.fact313, Shared03.fact326, Shared03.fact317, fact468, Shared03.fact319, Shared03.fact315, Shared03.fact346, fact469, Shared03.fact336, Shared03.fact328, Shared03.fact342, Shared03.fact351, fact470⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises341 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3155984 : Nat).testBit i.val) :=
  Core.mk_realises 3155984 (dec_false Shared03.fact361) (dec_false Shared01.fact1467) (dec_false fact466) (dec_false fact467) (dec_true Shared03.fact334) (dec_false Shared03.fact370) (dec_false Shared03.fact357) (dec_false Shared03.fact308) (dec_false Shared03.fact348) (dec_false Shared03.fact310) (dec_false Shared03.fact313) (dec_true Shared03.fact326) (dec_false Shared03.fact317) (dec_true fact468) (dec_false Shared03.fact319) (dec_false Shared03.fact315) (dec_false Shared03.fact346) (dec_false fact469) (dec_false Shared03.fact336) (dec_false Shared03.fact328) (dec_true Shared03.fact342) (dec_true Shared03.fact351) (dec_false fact470)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow341 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155984 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, Shared03.fact365, realises341⟩
-- 00000000000101100000110: sum(nat-top-scott, sum(khalimsky-line, product(cantor-two-origins, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness355 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact471, fact472, fact473, fact474, fact476, fact478, fact480, fact481, fact483, fact485, fact487, fact489, fact491, fact493, fact495, fact497, fact499, fact500, fact501, fact503, fact505, fact507, fact509⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises355 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3172352 : Nat).testBit i.val) :=
  Core.mk_realises 3172352 (dec_false fact471) (dec_false fact472) (dec_false fact473) (dec_false fact474) (dec_false fact476) (dec_false fact478) (dec_false fact480) (dec_false fact481) (dec_false fact483) (dec_false fact485) (dec_false fact487) (dec_true fact489) (dec_false fact491) (dec_true fact493) (dec_true fact495) (dec_false fact497) (dec_false fact499) (dec_false fact500) (dec_false fact501) (dec_false fact503) (dec_true fact505) (dec_true fact507) (dec_false fact509)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow355 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172352 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact511, realises355⟩
-- 10000000000101100000110: sum(khalimsky-line, product(cantor-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness356 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) := ⟨fact512, fact513, fact514, fact515, fact475, fact477, fact479, fact516, fact482, fact484, fact486, fact488, fact490, fact492, fact494, fact496, fact498, fact517, fact518, fact502, fact504, fact506, fact508⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises356 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3172353 : Nat).testBit i.val) :=
  Core.mk_realises 3172353 (dec_true fact512) (dec_false fact513) (dec_false fact514) (dec_false fact515) (dec_false fact475) (dec_false fact477) (dec_false fact479) (dec_false fact516) (dec_false fact482) (dec_false fact484) (dec_false fact486) (dec_true fact488) (dec_false fact490) (dec_true fact492) (dec_true fact494) (dec_false fact496) (dec_false fact498) (dec_false fact517) (dec_false fact518) (dec_false fact502) (dec_true fact504) (dec_true fact506) (dec_false fact508)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow356 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172353 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))), inferInstance, fact510, realises356⟩
-- 00001000000101100000110: sum(product(cofinite-naturals, nat-top-scott), product(khalimsky-line, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness357 : (¬(TopologyByExample.TDSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact519, fact520, fact521, fact522, fact524, fact525, fact526, fact527, fact528, fact529, fact530, fact532, fact536, fact538, fact540, fact542, fact544, fact545, fact546, fact548, fact550, fact552, fact553⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises357 : Core.studyRow (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3172368 : Nat).testBit i.val) :=
  Core.mk_realises 3172368 (dec_false fact519) (dec_false fact520) (dec_false fact521) (dec_false fact522) (dec_true fact524) (dec_false fact525) (dec_false fact526) (dec_false fact527) (dec_false fact528) (dec_false fact529) (dec_false fact530) (dec_true fact532) (dec_false fact536) (dec_true fact538) (dec_true fact540) (dec_false fact542) (dec_false fact544) (dec_false fact545) (dec_false fact546) (dec_false fact548) (dec_true fact550) (dec_true fact552) (dec_false fact553)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow357 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172368 : Nat).testBit i.val) :=
  ⟨(((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact555, realises357⟩
-- 10001000000101100000110: sum(khalimsky-line, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness358 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact556, fact557, fact558, fact559, fact560, fact561, fact562, fact563, fact564, fact565, fact566, fact567, fact568, fact569, fact570, fact571, fact572, fact573, fact574, fact575, fact576, fact577, fact578⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises358 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3172369 : Nat).testBit i.val) :=
  Core.mk_realises 3172369 (dec_true fact556) (dec_false fact557) (dec_false fact558) (dec_false fact559) (dec_true fact560) (dec_false fact561) (dec_false fact562) (dec_false fact563) (dec_false fact564) (dec_false fact565) (dec_false fact566) (dec_true fact567) (dec_false fact568) (dec_true fact569) (dec_true fact570) (dec_false fact571) (dec_false fact572) (dec_false fact573) (dec_false fact574) (dec_false fact575) (dec_true fact576) (dec_true fact577) (dec_false fact578)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow358 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172369 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact579, realises358⟩
-- 10000000000000010000110: sum(k-topology, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness372 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact583, fact584, fact585, fact586, fact587, fact588, fact589, fact593, fact595, fact601, fact602, fact605, fact609, fact610, fact612, fact615, fact617, fact620, fact624, fact627, fact630, fact631, fact632⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises372 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3178497 : Nat).testBit i.val) :=
  Core.mk_realises 3178497 (dec_true fact583) (dec_false fact584) (dec_false fact585) (dec_false fact586) (dec_false fact587) (dec_false fact588) (dec_false fact589) (dec_false fact593) (dec_false fact595) (dec_false fact601) (dec_false fact602) (dec_false fact605) (dec_false fact609) (dec_false fact610) (dec_false fact612) (dec_true fact615) (dec_false fact617) (dec_false fact620) (dec_false fact624) (dec_false fact627) (dec_true fact630) (dec_true fact631) (dec_false fact632)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow372 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178497 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact634, realises372⟩
-- 00001000000000010000110: sum(k-topology, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness373 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact635, fact636, fact637, fact638, fact640, fact641, fact642, fact643, fact644, fact645, fact646, fact647, fact648, fact649, fact650, fact651, fact652, fact653, fact654, fact655, fact656, fact657, fact658⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises373 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3178512 : Nat).testBit i.val) :=
  Core.mk_realises 3178512 (dec_false fact635) (dec_false fact636) (dec_false fact637) (dec_false fact638) (dec_true fact640) (dec_false fact641) (dec_false fact642) (dec_false fact643) (dec_false fact644) (dec_false fact645) (dec_false fact646) (dec_false fact647) (dec_false fact648) (dec_false fact649) (dec_false fact650) (dec_true fact651) (dec_false fact652) (dec_false fact653) (dec_false fact654) (dec_false fact655) (dec_true fact656) (dec_true fact657) (dec_false fact658)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow373 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178512 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact659, realises373⟩
-- 10001000000000010000110: sum(k-topology, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness374 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact660, fact661, fact662, fact663, fact664, fact665, fact666, fact667, fact668, fact669, fact670, fact671, fact672, fact673, fact674, fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises374 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (3178513 : Nat).testBit i.val) :=
  Core.mk_realises 3178513 (dec_true fact660) (dec_false fact661) (dec_false fact662) (dec_false fact663) (dec_true fact664) (dec_false fact665) (dec_false fact666) (dec_false fact667) (dec_false fact668) (dec_false fact669) (dec_false fact670) (dec_false fact671) (dec_false fact672) (dec_false fact673) (dec_false fact674) (dec_true fact675) (dec_false fact676) (dec_false fact677) (dec_false fact678) (dec_false fact679) (dec_true fact680) (dec_true fact681) (dec_false fact682)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow374 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178513 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact683, realises374⟩
-- 11001000000000010000110: sum(k-topology, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness375 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) := ⟨fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact693, fact694, fact695, fact696, fact697, fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact705, fact706⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises375 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3178515 : Nat).testBit i.val) :=
  Core.mk_realises 3178515 (dec_true fact684) (dec_true fact685) (dec_false fact686) (dec_false fact687) (dec_true fact688) (dec_false fact689) (dec_false fact690) (dec_false fact691) (dec_false fact692) (dec_false fact693) (dec_false fact694) (dec_false fact695) (dec_false fact696) (dec_false fact697) (dec_false fact698) (dec_true fact699) (dec_false fact700) (dec_false fact701) (dec_false fact702) (dec_false fact703) (dec_true fact704) (dec_true fact705) (dec_false fact706)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow375 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178515 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)), inferInstance, fact707, realises375⟩
-- 10000000000010010000110: open-extension(sum(k-topology, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness381 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact708, fact711, fact712, fact713, fact714, fact715, fact716, fact717, fact718, fact719, fact720, fact721, fact722, fact723, fact724, fact725, fact726, fact727, fact728, fact729, fact730, fact731, fact732⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises381 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3182593 : Nat).testBit i.val) :=
  Core.mk_realises 3182593 (dec_true fact708) (dec_false fact711) (dec_false fact712) (dec_false fact713) (dec_false fact714) (dec_false fact715) (dec_false fact716) (dec_false fact717) (dec_false fact718) (dec_false fact719) (dec_false fact720) (dec_false fact721) (dec_true fact722) (dec_false fact723) (dec_false fact724) (dec_true fact725) (dec_false fact726) (dec_false fact727) (dec_false fact728) (dec_false fact729) (dec_true fact730) (dec_true fact731) (dec_false fact732)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow381 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182593 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact733, realises381⟩
-- 00001000000010010000110: open-extension(sum(k-topology, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness382 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact734, fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact746, fact747, fact748, fact749, fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises382 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3182608 : Nat).testBit i.val) :=
  Core.mk_realises 3182608 (dec_false fact734) (dec_false fact739) (dec_false fact740) (dec_false fact741) (dec_true fact742) (dec_false fact743) (dec_false fact744) (dec_false fact745) (dec_false fact746) (dec_false fact747) (dec_false fact748) (dec_false fact749) (dec_true fact750) (dec_false fact751) (dec_false fact752) (dec_true fact753) (dec_false fact754) (dec_false fact755) (dec_false fact756) (dec_false fact757) (dec_true fact758) (dec_true fact759) (dec_false fact760)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow382 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182608 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact761, realises382⟩
-- 10001000000010010000110: open-extension(sum(k-topology, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness383 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) := ⟨fact762, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises383 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (3182609 : Nat).testBit i.val) :=
  Core.mk_realises 3182609 (dec_true fact762) (dec_false fact764) (dec_false fact765) (dec_false fact766) (dec_true fact767) (dec_false fact768) (dec_false fact769) (dec_false fact770) (dec_false fact771) (dec_false fact772) (dec_false fact773) (dec_false fact774) (dec_true fact775) (dec_false fact776) (dec_false fact777) (dec_true fact778) (dec_false fact779) (dec_false fact780) (dec_false fact781) (dec_false fact782) (dec_true fact783) (dec_true fact784) (dec_false fact785)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow383 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182609 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))), inferInstance, fact786, realises383⟩
-- 11111110000000010001110: kirch-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness461 : (TopologyByExample.TDSpace TopologyByExample.KirchSpace) ∧ (T1Space TopologyByExample.KirchSpace) ∧ (TopologyByExample.KCSpace TopologyByExample.KirchSpace) ∧ (T2Space TopologyByExample.KirchSpace) ∧ (TopologyByExample.DSpace TopologyByExample.KirchSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.KirchSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.KirchSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.KirchSpace)) ∧ (¬(CompactSpace TopologyByExample.KirchSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.KirchSpace)) ∧ (¬(PrespectralSpace TopologyByExample.KirchSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.KirchSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.KirchSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.KirchSpace)) ∧ (¬(Finite TopologyByExample.KirchSpace)) ∧ (Countable TopologyByExample.KirchSpace) ∧ (FirstCountableTopology TopologyByExample.KirchSpace) ∧ (SecondCountableTopology TopologyByExample.KirchSpace) ∧ (¬(BaireSpace TopologyByExample.KirchSpace)) := ⟨fact351, fact350, fact354, fact349, fact357, fact359, fact361, fact791, fact795, fact797, fact796, fact798, fact800, fact794, fact801, fact371, fact802, fact377, fact804, fact380, fact792, fact805, fact387⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises461 : Core.studyRow (TopologyByExample.KirchSpace) = (fun i ↦ (3702911 : Nat).testBit i.val) :=
  Core.mk_realises 3702911 (dec_true fact351) (dec_true fact350) (dec_true fact354) (dec_true fact349) (dec_true fact357) (dec_true fact359) (dec_true fact361) (dec_false fact791) (dec_false fact795) (dec_false fact797) (dec_false fact796) (dec_false fact798) (dec_false fact800) (dec_false fact794) (dec_false fact801) (dec_true fact371) (dec_false fact802) (dec_false fact377) (dec_false fact804) (dec_true fact380) (dec_true fact792) (dec_true fact805) (dec_false fact387)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow461 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702911 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.KirchSpace), inferInstance, fact389, realises461⟩
-- 00000000000101110001110: sum(nat-top-scott, sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness468 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact806, fact807, fact808, fact809, fact811, fact813, fact815, fact816, fact818, fact820, fact822, fact824, fact826, fact828, fact830, fact832, fact834, fact835, fact836, fact838, fact840, fact842, fact844⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises468 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3729408 : Nat).testBit i.val) :=
  Core.mk_realises 3729408 (dec_false fact806) (dec_false fact807) (dec_false fact808) (dec_false fact809) (dec_false fact811) (dec_false fact813) (dec_false fact815) (dec_false fact816) (dec_false fact818) (dec_false fact820) (dec_false fact822) (dec_true fact824) (dec_false fact826) (dec_true fact828) (dec_true fact830) (dec_true fact832) (dec_false fact834) (dec_false fact835) (dec_false fact836) (dec_true fact838) (dec_true fact840) (dec_true fact842) (dec_false fact844)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow468 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729408 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact846, realises468⟩
-- 10000000000101110001110: sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness469 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact847, fact848, fact849, fact850, fact810, fact812, fact814, fact851, fact817, fact819, fact821, fact823, fact825, fact827, fact829, fact831, fact833, fact852, fact853, fact837, fact839, fact841, fact843⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises469 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3729409 : Nat).testBit i.val) :=
  Core.mk_realises 3729409 (dec_true fact847) (dec_false fact848) (dec_false fact849) (dec_false fact850) (dec_false fact810) (dec_false fact812) (dec_false fact814) (dec_false fact851) (dec_false fact817) (dec_false fact819) (dec_false fact821) (dec_true fact823) (dec_false fact825) (dec_true fact827) (dec_true fact829) (dec_true fact831) (dec_false fact833) (dec_false fact852) (dec_false fact853) (dec_true fact837) (dec_true fact839) (dec_true fact841) (dec_false fact843)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow469 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729409 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact845, realises469⟩
-- 00001000000101110001110: sum(khalimsky-line, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness470 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact854, fact855, fact856, fact857, fact858, fact859, fact860, fact861, fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact875, fact876⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises470 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3729424 : Nat).testBit i.val) :=
  Core.mk_realises 3729424 (dec_false fact854) (dec_false fact855) (dec_false fact856) (dec_false fact857) (dec_true fact858) (dec_false fact859) (dec_false fact860) (dec_false fact861) (dec_false fact862) (dec_false fact863) (dec_false fact864) (dec_true fact865) (dec_false fact866) (dec_true fact867) (dec_true fact868) (dec_true fact869) (dec_false fact870) (dec_false fact871) (dec_false fact872) (dec_true fact873) (dec_true fact874) (dec_true fact875) (dec_false fact876)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow470 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729424 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact877, realises470⟩
-- 10001000000101110001110: sum(khalimsky-line, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness471 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) := ⟨fact878, fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises471 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3729425 : Nat).testBit i.val) :=
  Core.mk_realises 3729425 (dec_true fact878) (dec_false fact879) (dec_false fact880) (dec_false fact881) (dec_true fact882) (dec_false fact883) (dec_false fact884) (dec_false fact885) (dec_false fact886) (dec_false fact887) (dec_false fact888) (dec_true fact889) (dec_false fact890) (dec_true fact891) (dec_true fact892) (dec_true fact893) (dec_false fact894) (dec_false fact895) (dec_false fact896) (dec_true fact897) (dec_true fact898) (dec_true fact899) (dec_false fact900)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow471 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729425 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)), inferInstance, fact901, realises471⟩
-- 00000000111101110001110: sum(nat-top-scott, sum(khalimsky-line, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness476 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact902, fact903, fact904, fact905, fact906, fact907, fact908, fact909, fact910, fact912, fact914, fact915, fact916, fact917, fact918, fact920, fact921, fact922, fact923, fact925, fact926, fact927, fact928⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises476 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3731200 : Nat).testBit i.val) :=
  Core.mk_realises 3731200 (dec_false fact902) (dec_false fact903) (dec_false fact904) (dec_false fact905) (dec_false fact906) (dec_false fact907) (dec_false fact908) (dec_false fact909) (dec_true fact910) (dec_true fact912) (dec_true fact914) (dec_true fact915) (dec_false fact916) (dec_true fact917) (dec_true fact918) (dec_true fact920) (dec_false fact921) (dec_false fact922) (dec_false fact923) (dec_true fact925) (dec_true fact926) (dec_true fact927) (dec_false fact928)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow476 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3731200 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact929, realises476⟩
-- 10000001111101110001110: sum(khalimsky-line, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness477 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact930, Shared03.fact1353, Shared03.fact1344, Shared03.fact1354, Shared03.fact1341, Shared03.fact1355, Shared03.fact1351, fact931, Shared03.fact1349, fact911, fact913, Shared03.fact1340, Shared03.fact1338, Shared03.fact1345, Shared03.fact1339, fact919, Shared03.fact1346, Shared03.fact1356, Shared03.fact1342, fact924, Shared03.fact1343, Shared03.fact1350, Shared03.fact1337⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises477 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3731329 : Nat).testBit i.val) :=
  Core.mk_realises 3731329 (dec_true fact930) (dec_false Shared03.fact1353) (dec_false Shared03.fact1344) (dec_false Shared03.fact1354) (dec_false Shared03.fact1341) (dec_false Shared03.fact1355) (dec_false Shared03.fact1351) (dec_true fact931) (dec_true Shared03.fact1349) (dec_true fact911) (dec_true fact913) (dec_true Shared03.fact1340) (dec_false Shared03.fact1338) (dec_true Shared03.fact1345) (dec_true Shared03.fact1339) (dec_true fact919) (dec_false Shared03.fact1346) (dec_false Shared03.fact1356) (dec_false Shared03.fact1342) (dec_true fact924) (dec_true Shared03.fact1343) (dec_true Shared03.fact1350) (dec_false Shared03.fact1337)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow477 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3731329 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, Shared03.fact1352, realises477⟩
-- 00001000000111110001110: open-extension(sum(khalimsky-line, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness480 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact932, fact934, fact935, fact936, fact937, fact938, fact939, fact940, fact941, fact942, fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises480 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3733520 : Nat).testBit i.val) :=
  Core.mk_realises 3733520 (dec_false fact932) (dec_false fact934) (dec_false fact935) (dec_false fact936) (dec_true fact937) (dec_false fact938) (dec_false fact939) (dec_false fact940) (dec_false fact941) (dec_false fact942) (dec_false fact943) (dec_true fact944) (dec_true fact945) (dec_true fact946) (dec_true fact947) (dec_true fact948) (dec_false fact949) (dec_false fact950) (dec_false fact951) (dec_true fact952) (dec_true fact953) (dec_true fact954) (dec_false fact955)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow480 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3733520 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact956, realises480⟩
-- 10001000000111110001110: open-extension(sum(khalimsky-line, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness481 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) := ⟨fact957, fact959, fact960, fact961, fact962, fact963, fact964, fact965, fact966, fact967, fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises481 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (3733521 : Nat).testBit i.val) :=
  Core.mk_realises 3733521 (dec_true fact957) (dec_false fact959) (dec_false fact960) (dec_false fact961) (dec_true fact962) (dec_false fact963) (dec_false fact964) (dec_false fact965) (dec_false fact966) (dec_false fact967) (dec_false fact968) (dec_true fact969) (dec_true fact970) (dec_true fact971) (dec_true fact972) (dec_true fact973) (dec_false fact974) (dec_false fact975) (dec_false fact976) (dec_true fact977) (dec_true fact978) (dec_true fact979) (dec_false fact980)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow481 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3733521 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))), inferInstance, fact981, realises481⟩
-- 00000000111111110001110: open-extension(sum(nat-top-scott, sum(khalimsky-line, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness486 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) := ⟨fact982, fact984, fact985, fact986, fact987, fact988, fact989, fact990, fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises486 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3735296 : Nat).testBit i.val) :=
  Core.mk_realises 3735296 (dec_false fact982) (dec_false fact984) (dec_false fact985) (dec_false fact986) (dec_false fact987) (dec_false fact988) (dec_false fact989) (dec_false fact990) (dec_true fact991) (dec_true fact992) (dec_true fact993) (dec_true fact994) (dec_true fact995) (dec_true fact996) (dec_true fact997) (dec_true fact998) (dec_false fact999) (dec_false fact1000) (dec_false fact1001) (dec_true fact1002) (dec_true fact1003) (dec_true fact1004) (dec_false fact1005)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow486 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3735296 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))), inferInstance, fact1006, realises486⟩
-- 10000001111111110001110: open-extension(sum(khalimsky-line, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness487 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact1007, fact1009, fact1010, fact1011, fact1012, fact1013, fact1014, fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises487 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3735425 : Nat).testBit i.val) :=
  Core.mk_realises 3735425 (dec_true fact1007) (dec_false fact1009) (dec_false fact1010) (dec_false fact1011) (dec_false fact1012) (dec_false fact1013) (dec_false fact1014) (dec_true fact1015) (dec_true fact1016) (dec_true fact1017) (dec_true fact1018) (dec_true fact1019) (dec_true fact1020) (dec_true fact1021) (dec_true fact1022) (dec_true fact1023) (dec_false fact1024) (dec_false fact1025) (dec_false fact1026) (dec_true fact1027) (dec_true fact1028) (dec_true fact1029) (dec_false fact1030)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow487 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3735425 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact1031, realises487⟩
-- 00001000000000000000001: closed-extension(product(telophase, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness501 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises501 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4194320 : Nat).testBit i.val) :=
  Core.mk_realises 4194320 (dec_false fact1032) (dec_false fact1033) (dec_false fact1034) (dec_false fact1035) (dec_true fact1036) (dec_false fact1037) (dec_false fact1038) (dec_false fact1039) (dec_false fact1040) (dec_false fact1041) (dec_false fact1042) (dec_false fact1043) (dec_false fact1044) (dec_false fact1045) (dec_false fact1046) (dec_false fact1047) (dec_false fact1048) (dec_false fact1049) (dec_false fact1050) (dec_false fact1051) (dec_false fact1052) (dec_false fact1053) (dec_true fact1054)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow501 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194320 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact1055, realises501⟩
-- 00001000000010000000001: closed-extension(open-extension(product(telophase, johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness515 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1056, fact1057, fact1059, fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1058, fact1075, fact1082, fact1083, fact1084, fact1080, fact1085, fact1086⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises515 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4198416 : Nat).testBit i.val) :=
  Core.mk_realises 4198416 (dec_false fact1056) (dec_false fact1057) (dec_false fact1059) (dec_false fact1063) (dec_true fact1064) (dec_false fact1065) (dec_false fact1066) (dec_false fact1067) (dec_false fact1068) (dec_false fact1069) (dec_false fact1070) (dec_false fact1071) (dec_true fact1072) (dec_false fact1073) (dec_false fact1074) (dec_false fact1058) (dec_false fact1075) (dec_false fact1082) (dec_false fact1083) (dec_false fact1084) (dec_false fact1080) (dec_false fact1085) (dec_true fact1086)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow515 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198416 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1087, realises515⟩
-- 00001000000000010000001: closed-extension(sum(plane, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness580 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109, fact1110⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises580 : Core.studyRow (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4227088 : Nat).testBit i.val) :=
  Core.mk_realises 4227088 (dec_false fact1088) (dec_false fact1089) (dec_false fact1090) (dec_false fact1091) (dec_true fact1092) (dec_false fact1093) (dec_false fact1094) (dec_false fact1095) (dec_false fact1096) (dec_false fact1097) (dec_false fact1098) (dec_false fact1099) (dec_false fact1100) (dec_false fact1101) (dec_false fact1102) (dec_true fact1103) (dec_false fact1104) (dec_false fact1105) (dec_false fact1106) (dec_false fact1107) (dec_false fact1108) (dec_false fact1109) (dec_true fact1110)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow580 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227088 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact1111, realises580⟩
-- 00001000000010010000001: closed-extension(open-extension(sum(plane, johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness597 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1112, fact1113, fact1115, fact1119, fact1120, fact1114, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1138, fact1139, fact1140, fact1136, fact1141, fact1142⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises597 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4231184 : Nat).testBit i.val) :=
  Core.mk_realises 4231184 (dec_false fact1112) (dec_false fact1113) (dec_false fact1115) (dec_false fact1119) (dec_true fact1120) (dec_false fact1114) (dec_false fact1121) (dec_false fact1122) (dec_false fact1123) (dec_false fact1124) (dec_false fact1125) (dec_false fact1126) (dec_true fact1127) (dec_false fact1128) (dec_false fact1129) (dec_true fact1130) (dec_false fact1131) (dec_false fact1138) (dec_false fact1139) (dec_false fact1140) (dec_false fact1136) (dec_false fact1141) (dec_true fact1142)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow597 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231184 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1143, realises597⟩
-- 00000000100000000001001: sum(poset-two-zeros, sum(nat-two-tops-alexandrov, closed-extension(johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness682 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨Shared00.fact1626, fact1144, fact1145, fact1146, Shared00.fact1612, Shared00.fact1630, Shared00.fact1624, Shared00.fact1597, Shared00.fact1620, Shared00.fact1599, Shared00.fact1603, Shared00.fact1608, fact1147, Shared00.fact1617, Shared00.fact1606, Shared00.fact1604, Shared00.fact1618, fact1148, Shared00.fact1613, Shared00.fact1610, Shared00.fact1615, Shared00.fact1622, Shared00.fact1601⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises682 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4718848 : Nat).testBit i.val) :=
  Core.mk_realises 4718848 (dec_false Shared00.fact1626) (dec_false fact1144) (dec_false fact1145) (dec_false fact1146) (dec_false Shared00.fact1612) (dec_false Shared00.fact1630) (dec_false Shared00.fact1624) (dec_false Shared00.fact1597) (dec_true Shared00.fact1620) (dec_false Shared00.fact1599) (dec_false Shared00.fact1603) (dec_false Shared00.fact1608) (dec_false fact1147) (dec_false Shared00.fact1617) (dec_false Shared00.fact1606) (dec_false Shared00.fact1604) (dec_false Shared00.fact1618) (dec_false fact1148) (dec_false Shared00.fact1613) (dec_true Shared00.fact1610) (dec_false Shared00.fact1615) (dec_false Shared00.fact1622) (dec_true Shared00.fact1601)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow682 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718848 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, Shared00.fact1628, realises682⟩
-- 00001000100000000001001: closed-extension(sum(johnstone-dcpo, poset-two-zeros))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness683 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169, fact1170, fact1171⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises683 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))) = (fun i ↦ (4718864 : Nat).testBit i.val) :=
  Core.mk_realises 4718864 (dec_false fact1149) (dec_false fact1150) (dec_false fact1151) (dec_false fact1152) (dec_true fact1153) (dec_false fact1154) (dec_false fact1155) (dec_false fact1156) (dec_true fact1157) (dec_false fact1158) (dec_false fact1159) (dec_false fact1160) (dec_false fact1161) (dec_false fact1162) (dec_false fact1163) (dec_false fact1164) (dec_false fact1165) (dec_false fact1166) (dec_false fact1167) (dec_true fact1168) (dec_false fact1169) (dec_false fact1170) (dec_true fact1171)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow683 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718864 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))), inferInstance, fact1172, realises683⟩
-- 00001000100010000001001: closed-extension(open-extension(sum(johnstone-dcpo, poset-two-zeros)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness694 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) := ⟨fact1173, fact1174, fact1176, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1175, fact1192, fact1199, fact1200, fact1201, fact1197, fact1202, fact1203⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises694 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) = (fun i ↦ (4722960 : Nat).testBit i.val) :=
  Core.mk_realises 4722960 (dec_false fact1173) (dec_false fact1174) (dec_false fact1176) (dec_false fact1180) (dec_true fact1181) (dec_false fact1182) (dec_false fact1183) (dec_false fact1184) (dec_true fact1185) (dec_false fact1186) (dec_false fact1187) (dec_false fact1188) (dec_true fact1189) (dec_false fact1190) (dec_false fact1191) (dec_false fact1175) (dec_false fact1192) (dec_false fact1199) (dec_false fact1200) (dec_true fact1201) (dec_false fact1197) (dec_false fact1202) (dec_true fact1203)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow694 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722960 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))), inferInstance, fact1204, realises694⟩
-- 00001000000000010001001: closed-extension(sum(rationals, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness705 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises705 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4751376 : Nat).testBit i.val) :=
  Core.mk_realises 4751376 (dec_false fact1205) (dec_false fact1206) (dec_false fact1207) (dec_false fact1208) (dec_true fact1209) (dec_false fact1210) (dec_false fact1211) (dec_false fact1212) (dec_false fact1213) (dec_false fact1214) (dec_false fact1215) (dec_false fact1216) (dec_false fact1217) (dec_false fact1218) (dec_false fact1219) (dec_true fact1220) (dec_false fact1221) (dec_false fact1222) (dec_false fact1223) (dec_true fact1224) (dec_false fact1225) (dec_false fact1226) (dec_true fact1227)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow705 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751376 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact1228, realises705⟩
-- 00001000000010010001001: closed-extension(open-extension(sum(rationals, johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness718 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1229, fact1230, fact1232, fact1236, fact1237, fact1231, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1255, fact1256, fact1257, fact1253, fact1258, fact1259⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises718 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4755472 : Nat).testBit i.val) :=
  Core.mk_realises 4755472 (dec_false fact1229) (dec_false fact1230) (dec_false fact1232) (dec_false fact1236) (dec_true fact1237) (dec_false fact1231) (dec_false fact1238) (dec_false fact1239) (dec_false fact1240) (dec_false fact1241) (dec_false fact1242) (dec_false fact1243) (dec_true fact1244) (dec_false fact1245) (dec_false fact1246) (dec_true fact1247) (dec_false fact1248) (dec_false fact1255) (dec_false fact1256) (dec_true fact1257) (dec_false fact1253) (dec_false fact1258) (dec_true fact1259)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow718 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755472 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1260, realises718⟩
-- 10000000000000000000111: sum(k-topology, product(nat-two-tops-alexandrov, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness889 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1284⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises889 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7340033 : Nat).testBit i.val) :=
  Core.mk_realises 7340033 (dec_true fact1261) (dec_false fact1262) (dec_false fact1263) (dec_false fact1264) (dec_false fact1265) (dec_false fact1266) (dec_false fact1267) (dec_false fact1268) (dec_false fact1269) (dec_false fact1270) (dec_false fact1271) (dec_false fact1272) (dec_false fact1273) (dec_false fact1274) (dec_false fact1275) (dec_false fact1276) (dec_false fact1277) (dec_false fact1278) (dec_false fact1279) (dec_false fact1280) (dec_true fact1281) (dec_true fact1282) (dec_true fact1284)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow889 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340033 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1285, realises889⟩
-- 00001110000000000000111: sum(k-topology, product(telophase, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness892 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1286, fact1287, fact1288, fact1289, fact1290, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307, fact1308, fact1309⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises892 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7340144 : Nat).testBit i.val) :=
  Core.mk_realises 7340144 (dec_false fact1286) (dec_false fact1287) (dec_false fact1288) (dec_false fact1289) (dec_true fact1290) (dec_true fact1292) (dec_true fact1293) (dec_false fact1294) (dec_false fact1295) (dec_false fact1296) (dec_false fact1297) (dec_false fact1298) (dec_false fact1299) (dec_false fact1300) (dec_false fact1301) (dec_false fact1302) (dec_false fact1303) (dec_false fact1304) (dec_false fact1305) (dec_false fact1306) (dec_true fact1307) (dec_true fact1308) (dec_true fact1309)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow892 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340144 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1310, realises892⟩
-- 10000000000010000000111: open-extension(sum(k-topology, product(nat-two-tops-alexandrov, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness897 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1311, fact1315, fact1316, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331, fact1332, fact1333, fact1334, fact1335, fact1336⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises897 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7344129 : Nat).testBit i.val) :=
  Core.mk_realises 7344129 (dec_true fact1311) (dec_false fact1315) (dec_false fact1316) (dec_false fact1317) (dec_false fact1318) (dec_false fact1319) (dec_false fact1320) (dec_false fact1321) (dec_false fact1322) (dec_false fact1323) (dec_false fact1324) (dec_false fact1325) (dec_true fact1326) (dec_false fact1327) (dec_false fact1328) (dec_false fact1329) (dec_false fact1330) (dec_false fact1331) (dec_false fact1332) (dec_false fact1333) (dec_true fact1334) (dec_true fact1335) (dec_true fact1336)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow897 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344129 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1337, realises897⟩
-- 00001110000010000000111: open-extension(sum(k-topology, product(telophase, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness900 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1338, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357, fact1358, fact1359, fact1360, fact1361, fact1362⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises900 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7344240 : Nat).testBit i.val) :=
  Core.mk_realises 7344240 (dec_false fact1338) (dec_false fact1341) (dec_false fact1342) (dec_false fact1343) (dec_true fact1344) (dec_true fact1345) (dec_true fact1346) (dec_false fact1347) (dec_false fact1348) (dec_false fact1349) (dec_false fact1350) (dec_false fact1351) (dec_true fact1352) (dec_false fact1353) (dec_false fact1354) (dec_false fact1355) (dec_false fact1356) (dec_false fact1357) (dec_false fact1358) (dec_false fact1359) (dec_true fact1360) (dec_true fact1361) (dec_true fact1362)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow900 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344240 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1363, realises900⟩
-- 00001000000101000000111: closed-extension(sum(line-two-origins, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness905 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨Shared03.fact362, Shared03.fact367, Shared03.fact345, Shared03.fact368, Shared03.fact335, Shared03.fact371, Shared03.fact358, Shared03.fact309, Shared03.fact349, Shared03.fact311, Shared03.fact314, Shared03.fact327, Shared03.fact318, fact1364, Shared03.fact320, Shared03.fact316, Shared03.fact347, Shared03.fact372, Shared03.fact337, Shared03.fact329, Shared03.fact343, Shared03.fact352, Shared03.fact312⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises905 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7350288 : Nat).testBit i.val) :=
  Core.mk_realises 7350288 (dec_false Shared03.fact362) (dec_false Shared03.fact367) (dec_false Shared03.fact345) (dec_false Shared03.fact368) (dec_true Shared03.fact335) (dec_false Shared03.fact371) (dec_false Shared03.fact358) (dec_false Shared03.fact309) (dec_false Shared03.fact349) (dec_false Shared03.fact311) (dec_false Shared03.fact314) (dec_true Shared03.fact327) (dec_false Shared03.fact318) (dec_true fact1364) (dec_false Shared03.fact320) (dec_false Shared03.fact316) (dec_false Shared03.fact347) (dec_false Shared03.fact372) (dec_false Shared03.fact337) (dec_false Shared03.fact329) (dec_true Shared03.fact343) (dec_true Shared03.fact352) (dec_true Shared03.fact312)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow905 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350288 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, Shared03.fact366, realises905⟩
-- 10001110000101000000111: closed-extension(line-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness908 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) := ⟨fact1365, fact1367, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386, fact1387, fact1388⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises908 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)) = (fun i ↦ (7350385 : Nat).testBit i.val) :=
  Core.mk_realises 7350385 (dec_true fact1365) (dec_false fact1367) (dec_false fact1368) (dec_false fact1369) (dec_true fact1370) (dec_true fact1371) (dec_true fact1372) (dec_false fact1373) (dec_false fact1374) (dec_false fact1375) (dec_false fact1376) (dec_true fact1377) (dec_false fact1378) (dec_true fact1379) (dec_false fact1380) (dec_false fact1381) (dec_false fact1382) (dec_false fact1383) (dec_false fact1384) (dec_false fact1385) (dec_true fact1386) (dec_true fact1387) (dec_true fact1388)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow908 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350385 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)), inferInstance, fact1389, realises908⟩
-- 11001110000101000000111: line-two-origins
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness909 : (TopologyByExample.TDSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (T1Space (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(T2Space (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.DSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (TopologyByExample.SoberSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(AlexandrovDiscrete (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(CompactSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (LocallyCompactSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(PrespectralSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(Finite (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(Countable (TopologyByExample.LineWithOrigins Bool))) ∧ (FirstCountableTopology (TopologyByExample.LineWithOrigins Bool)) ∧ (SecondCountableTopology (TopologyByExample.LineWithOrigins Bool)) ∧ (BaireSpace (TopologyByExample.LineWithOrigins Bool)) := ⟨Shared03.fact197, Shared03.fact196, Shared01.fact626, Shared01.fact631, Shared03.fact330, Shared01.fact632, Shared01.fact629, Shared03.fact188, Shared03.fact239, Shared03.fact187, Shared03.fact198, Shared03.fact212, Shared03.fact206, Shared03.fact211, Shared03.fact186, Shared03.fact201, Shared03.fact227, Shared01.fact633, Shared03.fact228, Shared03.fact221, Shared03.fact231, Shared03.fact242, Shared01.fact608⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises909 : Core.studyRow (TopologyByExample.LineWithOrigins Bool) = (fun i ↦ (7350387 : Nat).testBit i.val) :=
  Core.mk_realises 7350387 (dec_true Shared03.fact197) (dec_true Shared03.fact196) (dec_false Shared01.fact626) (dec_false Shared01.fact631) (dec_true Shared03.fact330) (dec_true Shared01.fact632) (dec_true Shared01.fact629) (dec_false Shared03.fact188) (dec_false Shared03.fact239) (dec_false Shared03.fact187) (dec_false Shared03.fact198) (dec_true Shared03.fact212) (dec_false Shared03.fact206) (dec_true Shared03.fact211) (dec_false Shared03.fact186) (dec_false Shared03.fact201) (dec_false Shared03.fact227) (dec_false Shared01.fact633) (dec_false Shared03.fact228) (dec_false Shared03.fact221) (dec_true Shared03.fact231) (dec_true Shared03.fact242) (dec_true Shared01.fact608)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow909 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350387 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.LineWithOrigins Bool), inferInstance, Shared03.fact255, realises909⟩
-- 00001000000101100000111: closed-extension(sum(product(cofinite-naturals, nat-top-scott), product(khalimsky-line, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness929 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1390, fact1392, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises929 : Core.studyRow (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7366672 : Nat).testBit i.val) :=
  Core.mk_realises 7366672 (dec_false fact1390) (dec_false fact1392) (dec_false fact1393) (dec_false fact1394) (dec_true fact1395) (dec_false fact1396) (dec_false fact1397) (dec_false fact1398) (dec_false fact1399) (dec_false fact1400) (dec_false fact1401) (dec_true fact1402) (dec_false fact1403) (dec_true fact1404) (dec_true fact1405) (dec_false fact1406) (dec_false fact1407) (dec_false fact1408) (dec_false fact1409) (dec_false fact1410) (dec_true fact1411) (dec_true fact1412) (dec_true fact1413)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow929 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366672 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1414, realises929⟩
-- 10001000000101100000111: closed-extension(sum(khalimsky-line, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness930 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1415, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises930 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7366673 : Nat).testBit i.val) :=
  Core.mk_realises 7366673 (dec_true fact1415) (dec_false fact1417) (dec_false fact1418) (dec_false fact1419) (dec_true fact1420) (dec_false fact1421) (dec_false fact1422) (dec_false fact1423) (dec_false fact1424) (dec_false fact1425) (dec_false fact1426) (dec_true fact1427) (dec_false fact1428) (dec_true fact1429) (dec_true fact1430) (dec_false fact1431) (dec_false fact1432) (dec_false fact1433) (dec_false fact1434) (dec_false fact1435) (dec_true fact1436) (dec_true fact1437) (dec_true fact1438)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow930 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366673 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1439, realises930⟩
-- 00001110000101100000111: sum(nat-top-scott, product(khalimsky-line, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness931 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1440, fact1441, fact1442, fact1443, fact1444, fact1446, fact1448, fact1449, fact1451, fact1453, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1468⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises931 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7366768 : Nat).testBit i.val) :=
  Core.mk_realises 7366768 (dec_false fact1440) (dec_false fact1441) (dec_false fact1442) (dec_false fact1443) (dec_true fact1444) (dec_true fact1446) (dec_true fact1448) (dec_false fact1449) (dec_false fact1451) (dec_false fact1453) (dec_false fact1455) (dec_true fact1456) (dec_false fact1457) (dec_true fact1458) (dec_true fact1459) (dec_false fact1460) (dec_false fact1461) (dec_false fact1462) (dec_false fact1463) (dec_false fact1464) (dec_true fact1465) (dec_true fact1466) (dec_true fact1468)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow931 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366768 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1469, realises931⟩
-- 10001110000101100000111: product(khalimsky-line, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness932 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1470, fact1471, fact1472, fact1473, fact523, fact1445, fact1447, fact1474, fact1450, fact1452, fact1454, fact531, fact535, fact537, fact539, fact541, fact543, fact1475, fact1476, fact547, fact549, fact551, fact1467⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises932 : Core.studyRow ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (7366769 : Nat).testBit i.val) :=
  Core.mk_realises 7366769 (dec_true fact1470) (dec_false fact1471) (dec_false fact1472) (dec_false fact1473) (dec_true fact523) (dec_true fact1445) (dec_true fact1447) (dec_false fact1474) (dec_false fact1450) (dec_false fact1452) (dec_false fact1454) (dec_true fact531) (dec_false fact535) (dec_true fact537) (dec_true fact539) (dec_false fact541) (dec_false fact543) (dec_false fact1475) (dec_false fact1476) (dec_false fact547) (dec_true fact549) (dec_true fact551) (dec_true fact1467)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow932 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366769 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact554, realises932⟩
-- 10000000000000010000111: sum(k-topology, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness952 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493, fact1494, fact1495, fact1496, fact1497, fact1498, fact1499⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises952 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7372801 : Nat).testBit i.val) :=
  Core.mk_realises 7372801 (dec_true fact1477) (dec_false fact1478) (dec_false fact1479) (dec_false fact1480) (dec_false fact1481) (dec_false fact1482) (dec_false fact1483) (dec_false fact1484) (dec_false fact1485) (dec_false fact1486) (dec_false fact1487) (dec_false fact1488) (dec_false fact1489) (dec_false fact1490) (dec_false fact1491) (dec_true fact1492) (dec_false fact1493) (dec_false fact1494) (dec_false fact1495) (dec_false fact1496) (dec_true fact1497) (dec_true fact1498) (dec_true fact1499)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow952 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372801 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1500, realises952⟩
-- 00001000000000010000111: closed-extension(sum(k-topology, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness953 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517, fact1518, fact1519, fact1520, fact1521, fact1522, fact1523⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises953 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7372816 : Nat).testBit i.val) :=
  Core.mk_realises 7372816 (dec_false fact1501) (dec_false fact1502) (dec_false fact1503) (dec_false fact1504) (dec_true fact1505) (dec_false fact1506) (dec_false fact1507) (dec_false fact1508) (dec_false fact1509) (dec_false fact1510) (dec_false fact1511) (dec_false fact1512) (dec_false fact1513) (dec_false fact1514) (dec_false fact1515) (dec_true fact1516) (dec_false fact1517) (dec_false fact1518) (dec_false fact1519) (dec_false fact1520) (dec_true fact1521) (dec_true fact1522) (dec_true fact1523)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow953 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372816 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1524, realises953⟩
-- 10001000000000010000111: closed-extension(sum(k-topology, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness954 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546, fact1547⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises954 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (7372817 : Nat).testBit i.val) :=
  Core.mk_realises 7372817 (dec_true fact1525) (dec_false fact1526) (dec_false fact1527) (dec_false fact1528) (dec_true fact1529) (dec_false fact1530) (dec_false fact1531) (dec_false fact1532) (dec_false fact1533) (dec_false fact1534) (dec_false fact1535) (dec_false fact1536) (dec_false fact1537) (dec_false fact1538) (dec_false fact1539) (dec_true fact1540) (dec_false fact1541) (dec_false fact1542) (dec_false fact1543) (dec_false fact1544) (dec_true fact1545) (dec_true fact1546) (dec_true fact1547)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow954 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372817 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1548, realises954⟩
-- 00001110000000010000111: sum(k-topology, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness955 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570, fact1571⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises955 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7372912 : Nat).testBit i.val) :=
  Core.mk_realises 7372912 (dec_false fact1549) (dec_false fact1550) (dec_false fact1551) (dec_false fact1552) (dec_true fact1553) (dec_true fact1554) (dec_true fact1555) (dec_false fact1556) (dec_false fact1557) (dec_false fact1558) (dec_false fact1559) (dec_false fact1560) (dec_false fact1561) (dec_false fact1562) (dec_false fact1563) (dec_true fact1564) (dec_false fact1565) (dec_false fact1566) (dec_false fact1567) (dec_false fact1568) (dec_true fact1569) (dec_true fact1570) (dec_true fact1571)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow955 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372912 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1572, realises955⟩
-- 11111110000000010000111: k-topology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness957 : (TopologyByExample.TDSpace TopologyByExample.KTopology) ∧ (T1Space TopologyByExample.KTopology) ∧ (TopologyByExample.KCSpace TopologyByExample.KTopology) ∧ (T2Space TopologyByExample.KTopology) ∧ (TopologyByExample.DSpace TopologyByExample.KTopology) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.KTopology) ∧ (TopologyByExample.SoberSpace TopologyByExample.KTopology) ∧ (¬(AlexandrovDiscrete TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.KTopology)) ∧ (¬(CompactSpace TopologyByExample.KTopology)) ∧ (¬(LocallyCompactSpace TopologyByExample.KTopology)) ∧ (¬(PrespectralSpace TopologyByExample.KTopology)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.KTopology) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.KTopology)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.KTopology)) ∧ (¬(Finite TopologyByExample.KTopology)) ∧ (¬(Countable TopologyByExample.KTopology)) ∧ (FirstCountableTopology TopologyByExample.KTopology) ∧ (SecondCountableTopology TopologyByExample.KTopology) ∧ (BaireSpace TopologyByExample.KTopology) := ⟨fact582, fact581, fact613, fact580, fact639, fact1291, fact603, fact592, fact594, fact600, fact599, fact604, fact608, fact598, fact611, fact614, fact616, fact619, fact623, fact626, fact629, fact628, fact1283⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises957 : Core.studyRow (TopologyByExample.KTopology) = (fun i ↦ (7372927 : Nat).testBit i.val) :=
  Core.mk_realises 7372927 (dec_true fact582) (dec_true fact581) (dec_true fact613) (dec_true fact580) (dec_true fact639) (dec_true fact1291) (dec_true fact603) (dec_false fact592) (dec_false fact594) (dec_false fact600) (dec_false fact599) (dec_false fact604) (dec_false fact608) (dec_false fact598) (dec_false fact611) (dec_true fact614) (dec_false fact616) (dec_false fact619) (dec_false fact623) (dec_false fact626) (dec_true fact629) (dec_true fact628) (dec_true fact1283)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow957 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372927 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.KTopology), inferInstance, fact633, realises957⟩
-- 10000000000010010000111: open-extension(sum(k-topology, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness960 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1573, fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591, fact1592, fact1593, fact1594, fact1595, fact1596⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises960 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7376897 : Nat).testBit i.val) :=
  Core.mk_realises 7376897 (dec_true fact1573) (dec_false fact1575) (dec_false fact1576) (dec_false fact1577) (dec_false fact1578) (dec_false fact1579) (dec_false fact1580) (dec_false fact1581) (dec_false fact1582) (dec_false fact1583) (dec_false fact1584) (dec_false fact1585) (dec_true fact1586) (dec_false fact1587) (dec_false fact1588) (dec_true fact1589) (dec_false fact1590) (dec_false fact1591) (dec_false fact1592) (dec_false fact1593) (dec_true fact1594) (dec_true fact1595) (dec_true fact1596)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow960 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376897 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1597, realises960⟩
-- 00001000000010010000111: closed-extension(open-extension(sum(k-topology, product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness961 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1598, fact1599, fact1601, fact1605, fact1606, fact1600, fact1607, fact1608, fact1609, fact1610, fact1611, fact1612, fact1613, fact1614, fact1615, fact1616, fact1617, fact1620, fact1621, fact1622, fact1623, fact1624, fact1625⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises961 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7376912 : Nat).testBit i.val) :=
  Core.mk_realises 7376912 (dec_false fact1598) (dec_false fact1599) (dec_false fact1601) (dec_false fact1605) (dec_true fact1606) (dec_false fact1600) (dec_false fact1607) (dec_false fact1608) (dec_false fact1609) (dec_false fact1610) (dec_false fact1611) (dec_false fact1612) (dec_true fact1613) (dec_false fact1614) (dec_false fact1615) (dec_true fact1616) (dec_false fact1617) (dec_false fact1620) (dec_false fact1621) (dec_false fact1622) (dec_true fact1623) (dec_true fact1624) (dec_true fact1625)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow961 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376912 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1626, realises961⟩
-- 10001000000010010000111: closed-extension(open-extension(sum(k-topology, cofinite-naturals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness962 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) := ⟨fact1627, fact1639, fact1641, fact1644, fact1645, fact1640, fact1646, fact1647, fact1648, fact1649, fact1650, fact1651, fact1652, fact1653, fact1654, fact1655, fact1656, fact1658, fact1659, fact1660, fact1661, fact1662, fact1663⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises962 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) = (fun i ↦ (7376913 : Nat).testBit i.val) :=
  Core.mk_realises 7376913 (dec_true fact1627) (dec_false fact1639) (dec_false fact1641) (dec_false fact1644) (dec_true fact1645) (dec_false fact1640) (dec_false fact1646) (dec_false fact1647) (dec_false fact1648) (dec_false fact1649) (dec_false fact1650) (dec_false fact1651) (dec_true fact1652) (dec_false fact1653) (dec_false fact1654) (dec_true fact1655) (dec_false fact1656) (dec_false fact1658) (dec_false fact1659) (dec_false fact1660) (dec_true fact1661) (dec_true fact1662) (dec_true fact1663)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow962 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376913 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))), inferInstance, fact1664, realises962⟩
-- 00001110000010010000111: open-extension(sum(k-topology, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness963 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) := ⟨fact1665, fact1667, fact1668, fact1669, fact1670, fact1671, fact1672, fact1673, fact1674, fact1675, fact1676, fact1677, fact1678, fact1679, fact1680, fact1681, fact1682, fact1683, fact1684, fact1685, fact1686, fact1687, fact1688⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises963 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7377008 : Nat).testBit i.val) :=
  Core.mk_realises 7377008 (dec_false fact1665) (dec_false fact1667) (dec_false fact1668) (dec_false fact1669) (dec_true fact1670) (dec_true fact1671) (dec_true fact1672) (dec_false fact1673) (dec_false fact1674) (dec_false fact1675) (dec_false fact1676) (dec_false fact1677) (dec_true fact1678) (dec_false fact1679) (dec_false fact1680) (dec_true fact1681) (dec_false fact1682) (dec_false fact1683) (dec_false fact1684) (dec_false fact1685) (dec_true fact1686) (dec_true fact1687) (dec_true fact1688)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow963 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7377008 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))), inferInstance, fact1689, realises963⟩
-- 10001110000010010000111: open-extension(k-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness964 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) := ⟨fact1690, fact1696, fact1698, fact1700, fact1701, fact1702, fact1703, fact1704, fact1705, fact1706, fact1707, fact1708, fact1709, fact1710, fact1711, fact1712, fact1713, fact1717, fact1718, fact1719, fact1720, fact1721, fact1722⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises964 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.KTopology)) = (fun i ↦ (7377009 : Nat).testBit i.val) :=
  Core.mk_realises 7377009 (dec_true fact1690) (dec_false fact1696) (dec_false fact1698) (dec_false fact1700) (dec_true fact1701) (dec_true fact1702) (dec_true fact1703) (dec_false fact1704) (dec_false fact1705) (dec_false fact1706) (dec_false fact1707) (dec_false fact1708) (dec_true fact1709) (dec_false fact1710) (dec_false fact1711) (dec_true fact1712) (dec_false fact1713) (dec_false fact1717) (dec_false fact1718) (dec_false fact1719) (dec_true fact1720) (dec_true fact1721) (dec_true fact1722)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow964 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7377009 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.KTopology)), inferInstance, fact1723, realises964⟩
-- 00000000000101110001111: closed-extension(sum(nat-top-scott, sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1071 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact1724, fact1726, fact1727, fact1728, fact1729, fact1730, fact1731, fact1732, fact1733, fact1734, fact1735, fact1736, fact1737, fact1738, fact1739, fact1740, fact1741, fact1742, fact1743, fact1744, fact1745, fact1746, fact1747⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1071 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) = (fun i ↦ (7923712 : Nat).testBit i.val) :=
  Core.mk_realises 7923712 (dec_false fact1724) (dec_false fact1726) (dec_false fact1727) (dec_false fact1728) (dec_false fact1729) (dec_false fact1730) (dec_false fact1731) (dec_false fact1732) (dec_false fact1733) (dec_false fact1734) (dec_false fact1735) (dec_true fact1736) (dec_false fact1737) (dec_true fact1738) (dec_true fact1739) (dec_true fact1740) (dec_false fact1741) (dec_false fact1742) (dec_false fact1743) (dec_true fact1744) (dec_true fact1745) (dec_true fact1746) (dec_true fact1747)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1071 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))), inferInstance, fact1748, realises1071⟩
-- 10000000000101110001111: closed-extension(sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1072 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1749, fact1751, fact1752, fact1753, fact1754, fact1755, fact1756, fact1757, fact1758, fact1759, fact1760, fact1761, fact1762, fact1763, fact1764, fact1765, fact1766, fact1767, fact1768, fact1769, fact1770, fact1771, fact1772⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1072 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (7923713 : Nat).testBit i.val) :=
  Core.mk_realises 7923713 (dec_true fact1749) (dec_false fact1751) (dec_false fact1752) (dec_false fact1753) (dec_false fact1754) (dec_false fact1755) (dec_false fact1756) (dec_false fact1757) (dec_false fact1758) (dec_false fact1759) (dec_false fact1760) (dec_true fact1761) (dec_false fact1762) (dec_true fact1763) (dec_true fact1764) (dec_true fact1765) (dec_false fact1766) (dec_false fact1767) (dec_false fact1768) (dec_true fact1769) (dec_true fact1770) (dec_true fact1771) (dec_true fact1772)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1072 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923713 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1773, realises1072⟩
-- 00001000000101110001111: closed-extension(sum(khalimsky-line, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1073 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1774, fact1775, fact1776, fact1777, fact1778, fact1779, fact1780, fact1781, fact1782, fact1783, fact1784, fact1785, fact1786, fact1787, fact1788, fact1789, fact1790, fact1791, fact1792, fact1793, fact1794, fact1795, fact1796⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1073 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7923728 : Nat).testBit i.val) :=
  Core.mk_realises 7923728 (dec_false fact1774) (dec_false fact1775) (dec_false fact1776) (dec_false fact1777) (dec_true fact1778) (dec_false fact1779) (dec_false fact1780) (dec_false fact1781) (dec_false fact1782) (dec_false fact1783) (dec_false fact1784) (dec_true fact1785) (dec_false fact1786) (dec_true fact1787) (dec_true fact1788) (dec_true fact1789) (dec_false fact1790) (dec_false fact1791) (dec_false fact1792) (dec_true fact1793) (dec_true fact1794) (dec_true fact1795) (dec_true fact1796)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1073 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923728 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1797, realises1073⟩
-- 10001000000101110001111: closed-extension(sum(khalimsky-line, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1074 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1798, fact1799, fact1800, fact1801, fact1802, fact1803, fact1804, fact1805, fact1806, fact1807, fact1808, fact1809, fact1810, fact1811, fact1812, fact1813, fact1814, fact1815, fact1816, fact1817, fact1818, fact1819, fact1820⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1074 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (7923729 : Nat).testBit i.val) :=
  Core.mk_realises 7923729 (dec_true fact1798) (dec_false fact1799) (dec_false fact1800) (dec_false fact1801) (dec_true fact1802) (dec_false fact1803) (dec_false fact1804) (dec_false fact1805) (dec_false fact1806) (dec_false fact1807) (dec_false fact1808) (dec_true fact1809) (dec_false fact1810) (dec_true fact1811) (dec_true fact1812) (dec_true fact1813) (dec_false fact1814) (dec_false fact1815) (dec_false fact1816) (dec_true fact1817) (dec_true fact1818) (dec_true fact1819) (dec_true fact1820)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1074 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923729 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1821, realises1074⟩
-- 00001110111101110001111: sum(nat-top-scott, khalimsky-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1082 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) := ⟨Shared02.fact1466, Shared02.fact1468, Shared02.fact1462, Shared02.fact1469, fact1822, fact1823, fact1824, Shared02.fact1452, fact1825, Shared02.fact1453, Shared02.fact1454, Shared02.fact1458, Shared02.fact1456, Shared02.fact1463, Shared02.fact1457, Shared02.fact1455, Shared02.fact1464, Shared02.fact1470, Shared02.fact1460, Shared02.fact1459, Shared02.fact1461, Shared02.fact1465, fact1826⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1082 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) = (fun i ↦ (7925616 : Nat).testBit i.val) :=
  Core.mk_realises 7925616 (dec_false Shared02.fact1466) (dec_false Shared02.fact1468) (dec_false Shared02.fact1462) (dec_false Shared02.fact1469) (dec_true fact1822) (dec_true fact1823) (dec_true fact1824) (dec_false Shared02.fact1452) (dec_true fact1825) (dec_true Shared02.fact1453) (dec_true Shared02.fact1454) (dec_true Shared02.fact1458) (dec_false Shared02.fact1456) (dec_true Shared02.fact1463) (dec_true Shared02.fact1457) (dec_true Shared02.fact1455) (dec_false Shared02.fact1464) (dec_false Shared02.fact1470) (dec_false Shared02.fact1460) (dec_true Shared02.fact1459) (dec_true Shared02.fact1461) (dec_true Shared02.fact1465) (dec_true fact1826)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1082 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7925616 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)), inferInstance, Shared02.fact1467, realises1082⟩
-- 10001111111101110001111: khalimsky-line
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1084 : (TopologyByExample.TDSpace TopologyByExample.KhalimskyLine) ∧ (¬(T1Space TopologyByExample.KhalimskyLine)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.KhalimskyLine)) ∧ (¬(T2Space TopologyByExample.KhalimskyLine)) ∧ (TopologyByExample.DSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.SoberSpace TopologyByExample.KhalimskyLine) ∧ (AlexandrovDiscrete TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.BSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.KhalimskyLine) ∧ (¬(CompactSpace TopologyByExample.KhalimskyLine)) ∧ (LocallyCompactSpace TopologyByExample.KhalimskyLine) ∧ (PrespectralSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CoherentSpace TopologyByExample.KhalimskyLine) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.KhalimskyLine)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.KhalimskyLine)) ∧ (¬(Finite TopologyByExample.KhalimskyLine)) ∧ (Countable TopologyByExample.KhalimskyLine) ∧ (FirstCountableTopology TopologyByExample.KhalimskyLine) ∧ (SecondCountableTopology TopologyByExample.KhalimskyLine) ∧ (BaireSpace TopologyByExample.KhalimskyLine) := ⟨Shared03.fact1059, Shared03.fact1066, Shared03.fact1047, Shared03.fact1071, Shared03.fact1037, Shared03.fact1073, Shared03.fact1057, Shared03.fact1019, Shared03.fact1347, Shared03.fact1020, Shared03.fact1021, Shared03.fact1032, Shared03.fact1026, Shared03.fact1031, Shared03.fact1028, Shared03.fact1360, Shared03.fact1050, Shared03.fact1046, Shared03.fact1039, Shared03.fact1034, Shared03.fact1041, Shared03.fact1053, Shared03.fact1016⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1084 : Core.studyRow (TopologyByExample.KhalimskyLine) = (fun i ↦ (7925745 : Nat).testBit i.val) :=
  Core.mk_realises 7925745 (dec_true Shared03.fact1059) (dec_false Shared03.fact1066) (dec_false Shared03.fact1047) (dec_false Shared03.fact1071) (dec_true Shared03.fact1037) (dec_true Shared03.fact1073) (dec_true Shared03.fact1057) (dec_true Shared03.fact1019) (dec_true Shared03.fact1347) (dec_true Shared03.fact1020) (dec_true Shared03.fact1021) (dec_true Shared03.fact1032) (dec_false Shared03.fact1026) (dec_true Shared03.fact1031) (dec_true Shared03.fact1028) (dec_true Shared03.fact1360) (dec_false Shared03.fact1050) (dec_false Shared03.fact1046) (dec_false Shared03.fact1039) (dec_true Shared03.fact1034) (dec_true Shared03.fact1041) (dec_true Shared03.fact1053) (dec_true Shared03.fact1016)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1084 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7925745 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.KhalimskyLine), inferInstance, Shared03.fact1056, realises1084⟩
-- 00001000000111110001111: closed-extension(open-extension(sum(khalimsky-line, product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1087 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1827, fact1828, fact1830, fact1834, fact1835, fact1829, fact1836, fact1837, fact1838, fact1839, fact1840, fact1841, fact1842, fact1843, fact1844, fact1845, fact1846, fact1849, fact1850, fact1851, fact1852, fact1853, fact1854⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1087 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7927824 : Nat).testBit i.val) :=
  Core.mk_realises 7927824 (dec_false fact1827) (dec_false fact1828) (dec_false fact1830) (dec_false fact1834) (dec_true fact1835) (dec_false fact1829) (dec_false fact1836) (dec_false fact1837) (dec_false fact1838) (dec_false fact1839) (dec_false fact1840) (dec_true fact1841) (dec_true fact1842) (dec_true fact1843) (dec_true fact1844) (dec_true fact1845) (dec_false fact1846) (dec_false fact1849) (dec_false fact1850) (dec_true fact1851) (dec_true fact1852) (dec_true fact1853) (dec_true fact1854)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1087 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927824 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1855, realises1087⟩
-- 10001000000111110001111: closed-extension(open-extension(sum(khalimsky-line, cofinite-naturals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1088 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) := ⟨fact1856, fact1868, fact1870, fact1873, fact1874, fact1869, fact1875, fact1876, fact1877, fact1878, fact1879, fact1880, fact1881, fact1882, fact1883, fact1884, fact1885, fact1887, fact1888, fact1889, fact1890, fact1891, fact1892⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1088 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) = (fun i ↦ (7927825 : Nat).testBit i.val) :=
  Core.mk_realises 7927825 (dec_true fact1856) (dec_false fact1868) (dec_false fact1870) (dec_false fact1873) (dec_true fact1874) (dec_false fact1869) (dec_false fact1875) (dec_false fact1876) (dec_false fact1877) (dec_false fact1878) (dec_false fact1879) (dec_true fact1880) (dec_true fact1881) (dec_true fact1882) (dec_true fact1883) (dec_true fact1884) (dec_false fact1885) (dec_false fact1887) (dec_false fact1888) (dec_true fact1889) (dec_true fact1890) (dec_true fact1891) (dec_true fact1892)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1088 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927825 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))), inferInstance, fact1893, realises1088⟩
-- 00001110111111110001111: open-extension(sum(nat-top-scott, khalimsky-line))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1096 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) := ⟨fact1894, fact1896, fact1897, fact1898, fact1899, fact1900, fact1901, fact1902, fact1903, fact1904, fact1905, fact1906, fact1907, fact1908, fact1909, fact1910, fact1911, fact1912, fact1913, fact1914, fact1915, fact1916, fact1917⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1096 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) = (fun i ↦ (7929712 : Nat).testBit i.val) :=
  Core.mk_realises 7929712 (dec_false fact1894) (dec_false fact1896) (dec_false fact1897) (dec_false fact1898) (dec_true fact1899) (dec_true fact1900) (dec_true fact1901) (dec_false fact1902) (dec_true fact1903) (dec_true fact1904) (dec_true fact1905) (dec_true fact1906) (dec_true fact1907) (dec_true fact1908) (dec_true fact1909) (dec_true fact1910) (dec_false fact1911) (dec_false fact1912) (dec_false fact1913) (dec_true fact1914) (dec_true fact1915) (dec_true fact1916) (dec_true fact1917)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1096 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7929712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))), inferInstance, fact1918, realises1096⟩
-- 10001111111111110001111: open-extension(khalimsky-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1098 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) := ⟨fact1919, fact1920, fact1921, fact1922, fact1923, fact1924, fact1925, fact1926, fact1927, fact1928, fact1929, fact1930, fact1931, fact1932, fact1933, fact1934, fact1935, fact1936, fact1937, fact1938, fact1939, fact1940, fact1941⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1098 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)) = (fun i ↦ (7929841 : Nat).testBit i.val) :=
  Core.mk_realises 7929841 (dec_true fact1919) (dec_false fact1920) (dec_false fact1921) (dec_false fact1922) (dec_true fact1923) (dec_true fact1924) (dec_true fact1925) (dec_true fact1926) (dec_true fact1927) (dec_true fact1928) (dec_true fact1929) (dec_true fact1930) (dec_true fact1931) (dec_true fact1932) (dec_true fact1933) (dec_true fact1934) (dec_false fact1935) (dec_false fact1936) (dec_false fact1937) (dec_true fact1938) (dec_true fact1939) (dec_true fact1940) (dec_true fact1941)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1098 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7929841 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)), inferInstance, fact1942, realises1098⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
