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
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.FreeUltrafilterTopology
public import TopologyByExample.Spaces.KTopology
public import TopologyByExample.Spaces.KhalimskyLine
public import TopologyByExample.Spaces.KirchSpace
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.PosetTwoZeros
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
private noncomputable abbrev sp3 := TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))
private noncomputable abbrev sp4 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private noncomputable abbrev sp5 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp6 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp7 := TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp8 := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp9 := TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp10 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))
private noncomputable abbrev sp11 := (TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp12 := TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp13 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp14 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp15 := TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp16 := TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp17 := TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp18 := TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp19 := (TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp20 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp21 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))
private noncomputable abbrev sp22 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))
private noncomputable abbrev sp23 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp24 := (TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp25 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp26 := (TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))
private noncomputable abbrev sp27 := TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp28 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp29 := TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp30 := TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))
private noncomputable abbrev sp31 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp32 := (TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp33 := TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp34 := TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp35 := (TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp36 := (TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp37 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp38 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp39 := (TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp40 := (TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp41 := (TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp42 := TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp43 := (TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp44 := TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp45 := TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp46 := (TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))
private noncomputable abbrev sp47 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp48 := (TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp49 := (TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp50 := (TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp51 := (TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp52 := TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)
private noncomputable abbrev sp53 := (TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)
private noncomputable abbrev sp54 := TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)
private noncomputable abbrev sp55 := (TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp56 := (TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)
private noncomputable abbrev sp57 := (TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp58 := (TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp59 := (TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp60 := TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)
private noncomputable abbrev sp61 := (TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)
private noncomputable abbrev sp62 := TopologyByExample.OpenExtension (TopologyByExample.KTopology)
private noncomputable abbrev sp63 := (TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp64 := (TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp65 := OnePoint TopologyByExample.OpenLongRay
private noncomputable abbrev sp66 := TopologyByExample.LineWithOrigins Bool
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
private theorem fact2 : ¬(TopologyByExample.TDSpace (sp56)) :=
  have _h3 : Nonempty TopologyByExample.Telophase := condition0
  have _h5 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic67 _ _ _ Shared03.fact34 («conditional_rule.product-t-d» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact3 : ¬(T1Space (sp56)) :=
  have _h8 : Nonempty TopologyByExample.Telophase := condition0
  have _h9 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic67 _ _ _ Shared02.fact190 («conditional_rule.product-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact4 : ¬(TopologyByExample.KCSpace (sp56)) :=
  have _h12 : Nonempty TopologyByExample.Telophase := condition0
  have _h13 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic71 _ _ _ Shared02.fact184 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact5 : ¬(T2Space (sp56)) :=
  have _h16 : Nonempty TopologyByExample.Telophase := condition0
  have _h17 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic67 _ _ _ Shared02.fact191 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact6 : TopologyByExample.DSpace (sp56) :=
  propLogic29 _ _ _ Shared02.fact730 Shared03.fact28 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact7 : ¬(TopologyByExample.WellFilteredSpace (sp56)) :=
  have _h22 : Nonempty TopologyByExample.Telophase := condition0
  have _h23 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic72 _ _ _ _ _ Shared03.fact31 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact8 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  have _h26 : Nonempty TopologyByExample.Telophase := condition0
  have _h27 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic67 _ _ _ Shared03.fact32 («conditional_rule.product-sober» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact9 : ¬(AlexandrovDiscrete (sp56)) :=
  have _h30 : Nonempty TopologyByExample.Telophase := condition0
  have _h31 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic67 _ _ _ Shared03.fact1 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact10 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  have _h34 : Nonempty TopologyByExample.Telophase := condition0
  have _h35 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic73 _ _ _ _ _ Shared03.fact690 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact11 : ¬(TopologyByExample.BSpace (sp56)) :=
  have _h38 : Nonempty TopologyByExample.Telophase := condition0
  have _h39 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic67 _ _ _ Shared03.fact6 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact12 : ¬(TopologyByExample.CSpace (sp56)) :=
  have _h42 : Nonempty TopologyByExample.Telophase := condition0
  have _h43 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic67 _ _ _ Shared03.fact5 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact13 : ¬(TopologyByExample.CoreCompactSpace (sp56)) :=
  have _h46 : Nonempty TopologyByExample.Telophase := condition0
  have _h47 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic67 _ _ _ Shared03.fact14 («conditional_rule.product-core-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact14 : ¬(CompactSpace (sp56)) :=
  have _h50 : Nonempty TopologyByExample.Telophase := condition0
  have _h51 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic67 _ _ _ Shared03.fact12 («conditional_rule.product-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact15 : ¬(LocallyCompactSpace (sp56)) :=
  have _h54 : Nonempty TopologyByExample.Telophase := condition0
  have _h55 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic71 _ _ _ Shared03.fact15 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact16 : ¬(PrespectralSpace (sp56)) :=
  have _h58 : Nonempty TopologyByExample.Telophase := condition0
  have _h59 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic67 _ _ _ Shared03.fact16 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact17 : ¬(TopologyByExample.CoherentSpace (sp56)) :=
  have _h62 : Nonempty TopologyByExample.Telophase := condition0
  have _h63 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic75 _ _ _ _ _ Shared03.fact669 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact18 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  have _h66 : Nonempty TopologyByExample.Telophase := condition0
  have _h67 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic67 _ _ _ Shared03.fact25 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact19 : ¬(ZeroDimensionalSpace (sp56)) :=
  have _h70 : Nonempty TopologyByExample.Telophase := condition0
  have _h71 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic67 _ _ _ Shared02.fact193 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact20 : ¬(Finite (sp56)) :=
  have _h74 : Nonempty TopologyByExample.Telophase := condition0
  have _h75 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic67 _ _ _ Shared03.fact19 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact21 : ¬(Countable (sp56)) :=
  have _h78 : Nonempty TopologyByExample.Telophase := condition0
  have _h79 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic70 _ _ _ Shared03.fact680 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact22 : ¬(FirstCountableTopology (sp56)) :=
  have _h82 : Nonempty TopologyByExample.Telophase := condition0
  propLogic40 _ _ Shared03.fact0 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact23 : ¬(SecondCountableTopology (sp56)) :=
  have _h85 : Nonempty TopologyByExample.Telophase := condition0
  propLogic40 _ _ Shared03.fact4 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact24 : ¬(BaireSpace (sp56)) :=
  have _h88 : Nonempty TopologyByExample.Telophase := condition0
  have _h89 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic78 _ _ _ _ _ _ _ Shared02.fact175 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact25 : T0Space (sp56) :=
  propLogic29 _ _ _ Shared03.fact696 Shared03.fact36 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact26 : TopologyByExample.TDSpace (sp11) :=
  propLogic77 _ _ _ Shared01.fact476 Shared01.fact266 («conditional_rule.sum-t-d» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact27 : ¬(T1Space (sp11)) :=
  propLogic61 _ _ _ Shared01.fact243 («conditional_rule.sum-t1» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact28 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic56 _ _ _ Shared01.fact469 («conditional_rule.sum-kc-space» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact29 : ¬(T2Space (sp11)) :=
  propLogic56 _ _ _ Shared01.fact483 («conditional_rule.sum-t2» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact30 : TopologyByExample.DSpace (sp11) :=
  propLogic77 _ _ _ Shared00.fact202 Shared01.fact234 («conditional_rule.sum-d-space» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact31 : TopologyByExample.WellFilteredSpace (sp66) :=
  propLogic4 _ _ Shared00.fact207 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp66)))
private theorem fact32 : TopologyByExample.WellFilteredSpace (sp11) :=
  propLogic77 _ _ _ fact31 Shared01.fact270 («conditional_rule.sum-well-filtered» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact33 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic61 _ _ _ Shared01.fact265 («conditional_rule.sum-sober» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact34 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic56 _ _ _ Shared00.fact186 («conditional_rule.sum-alexandrov» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact35 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic56 _ _ _ Shared00.fact206 («conditional_rule.sum-scott» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact36 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic56 _ _ _ Shared00.fact185 («conditional_rule.sum-b-space» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact37 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic56 _ _ _ Shared00.fact191 («conditional_rule.sum-c-space» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact38 : ¬(TopologyByExample.CoreCompactSpace (sp11)) :=
  propLogic61 _ _ _ Shared01.fact231 («conditional_rule.sum-core-compact» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact39 : ¬(CompactSpace (sp11)) :=
  propLogic56 _ _ _ Shared01.fact463 («conditional_rule.sum-compact» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact40 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic61 _ _ _ Shared01.fact246 («conditional_rule.sum-locally-compact» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact41 : ¬(PrespectralSpace (sp11)) :=
  propLogic56 _ _ _ Shared00.fact184 («conditional_rule.sum-compact-open-basis» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact42 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic56 _ _ _ Shared01.fact459 («conditional_rule.sum-coherent» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact43 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic56 _ _ _ Shared00.fact203 («conditional_rule.sum-noetherian» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact44 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic56 _ _ _ Shared00.fact210 («conditional_rule.sum-zero-dimensional» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact45 : ¬(Finite (sp11)) :=
  propLogic56 _ _ _ Shared00.fact204 («conditional_rule.sum-finite» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact46 : ¬(Countable (sp11)) :=
  propLogic56 _ _ _ Shared00.fact201 («conditional_rule.sum-countable» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact47 : ¬(FirstCountableTopology (sp11)) :=
  propLogic61 _ _ _ Shared01.fact240 («conditional_rule.sum-first-countable» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact48 : ¬(SecondCountableTopology (sp11)) :=
  propLogic61 _ _ _ Shared01.fact263 («conditional_rule.sum-second-countable» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact49 : ¬(BaireSpace (sp11)) :=
  propLogic61 _ _ _ Shared01.fact215 («conditional_rule.sum-baire» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact50 : T0Space (sp11) :=
  propLogic77 _ _ _ Shared01.fact478 Shared01.fact268 («conditional_rule.sum-t0» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact51 : ¬(T1Space (sp26)) :=
  propLogic79 _ _ _ Shared02.fact837 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact52 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic79 _ _ _ Shared02.fact832 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact53 : ¬(T2Space (sp26)) :=
  propLogic79 _ _ _ Shared02.fact838 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact54 : ¬(CompactSpace (sp26)) :=
  propLogic79 _ _ _ Shared03.fact910 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact55 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic79 _ _ _ Shared02.fact839 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact56 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic43 _ _ fact2 («conditional_rule.open-extension-t-d» (X := (sp56)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition57 : Nonempty (sp56) := by
  have h157 : Nonempty TopologyByExample.Telophase := condition0
  let : Nonempty TopologyByExample.Telophase := h157
  have h158 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h158
  have h156 : Nonempty (sp56) := inferInstance
  exact h156
private theorem fact58 : ¬(T1Space (sp33)) :=
  have _h159 : Nonempty (sp56) := condition57
  propLogic46 _ («conditional_rule.open-extension-not-t1» (X := (sp56)))
private theorem fact59 : ¬(TopologyByExample.KCSpace (sp33)) :=
  have _h162 : Nonempty (sp56) := condition57
  propLogic46 _ («conditional_rule.open-extension-not-kc-space» (X := (sp56)))
private theorem fact60 : ¬(T2Space (sp33)) :=
  have _h165 : Nonempty (sp56) := condition57
  propLogic46 _ («conditional_rule.open-extension-not-t2» (X := (sp56)))
private theorem fact61 : TopologyByExample.DSpace (sp33) :=
  propLogic45 _ _ fact6 («conditional_rule.open-extension-d-space» (X := (sp56)))
private theorem fact62 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic43 _ _ fact7 («conditional_rule.open-extension-well-filtered» (X := (sp56)))
private theorem fact63 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic43 _ _ fact8 («conditional_rule.open-extension-sober» (X := (sp56)))
private theorem fact64 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic43 _ _ fact9 («conditional_rule.open-extension-alexandrov» (X := (sp56)))
private theorem fact65 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic43 _ _ fact10 («conditional_rule.open-extension-scott» (X := (sp56)))
private theorem fact66 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic43 _ _ fact11 («conditional_rule.open-extension-b-space» (X := (sp56)))
private theorem fact67 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic43 _ _ fact12 («conditional_rule.open-extension-c-space» (X := (sp56)))
private theorem fact68 : ¬(TopologyByExample.CoreCompactSpace (sp33)) :=
  propLogic43 _ _ fact13 («conditional_rule.open-extension-core-compact» (X := (sp56)))
private theorem fact69 : CompactSpace (sp33) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp56)))
private theorem fact70 : ¬(LocallyCompactSpace (sp33)) :=
  propLogic43 _ _ fact15 («conditional_rule.open-extension-locally-compact» (X := (sp56)))
private theorem fact71 : ¬(PrespectralSpace (sp33)) :=
  propLogic43 _ _ fact16 («conditional_rule.open-extension-compact-open-basis» (X := (sp56)))
private theorem fact72 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic43 _ _ fact17 («conditional_rule.open-extension-coherent» (X := (sp56)))
private theorem fact73 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic43 _ _ fact18 («conditional_rule.open-extension-noetherian» (X := (sp56)))
private theorem fact74 : ¬(ZeroDimensionalSpace (sp33)) :=
  have _h194 : Nonempty (sp56) := condition57
  propLogic46 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp56)))
private theorem fact75 : ¬(Finite (sp33)) :=
  propLogic43 _ _ fact20 («conditional_rule.open-extension-finite» (X := (sp56)))
private theorem fact76 : ¬(Countable (sp33)) :=
  propLogic43 _ _ fact21 («conditional_rule.open-extension-countable» (X := (sp56)))
private theorem fact77 : ¬(FirstCountableTopology (sp33)) :=
  propLogic43 _ _ fact22 («conditional_rule.open-extension-first-countable» (X := (sp56)))
private theorem fact78 : ¬(SecondCountableTopology (sp33)) :=
  propLogic43 _ _ fact23 («conditional_rule.open-extension-second-countable» (X := (sp56)))
private theorem fact79 : ¬(BaireSpace (sp33)) :=
  propLogic43 _ _ fact24 («conditional_rule.open-extension-baire» (X := (sp56)))
private theorem fact80 : T0Space (sp33) :=
  propLogic45 _ _ fact25 («conditional_rule.open-extension-t0» (X := (sp56)))
private theorem fact81 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic79 _ _ _ Shared02.fact515 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact82 : ¬(T1Space (sp19)) :=
  propLogic79 _ _ _ Shared02.fact569 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition83 : Nonempty (sp66) := by
  have h215 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h215
  have h216 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h215
    exact (inferInstance))
  let : Nonempty Bool := h216
  have h214 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h215
    let h_nonempty := h216
    exact (inferInstance))
  exact h214
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition84 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := by
  have h218 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  exact h218
private theorem fact85 : ¬(TopologyByExample.KCSpace (sp43)) :=
  have _h217 : Nonempty (sp66) := condition83
  have _h219 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition84
  propLogic71 _ _ _ Shared03.fact727 («conditional_rule.product-kc-space-factors» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact86 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic80 _ _ _ fact85 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact87 : ¬(T2Space (sp43)) :=
  have _h224 : Nonempty (sp66) := condition83
  have _h225 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition84
  propLogic67 _ _ _ Shared03.fact739 («conditional_rule.product-t2» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact88 : ¬(T2Space (sp19)) :=
  propLogic80 _ _ _ fact87 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact89 : TopologyByExample.DSpace (sp43) :=
  propLogic29 _ _ _ Shared00.fact202 Shared03.fact275 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact90 : TopologyByExample.DSpace (sp19) :=
  propLogic81 _ _ _ Shared02.fact552 fact89 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact91 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  have _h234 : Nonempty (sp66) := condition83
  have _h235 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition84
  propLogic72 _ _ _ _ _ Shared03.fact287 («conditional_rule.product-well-filtered-transfers» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact92 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic80 _ _ _ fact91 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact93 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  have _h240 : Nonempty (sp66) := condition83
  have _h241 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition84
  propLogic67 _ _ _ Shared03.fact288 («conditional_rule.product-sober» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact94 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic80 _ _ _ fact93 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact95 : ¬(AlexandrovDiscrete (sp43)) :=
  have _h246 : Nonempty (sp66) := condition83
  have _h247 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition84
  propLogic67 _ _ _ Shared03.fact258 («conditional_rule.product-alexandrov» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact96 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic80 _ _ _ fact95 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact97 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  have _h252 : Nonempty (sp66) := condition83
  have _h253 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition84
  propLogic72 _ _ _ _ _ Shared03.fact283 («conditional_rule.product-scott-transfers» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact98 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic80 _ _ _ fact97 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact99 : ¬(TopologyByExample.BSpace (sp43)) :=
  have _h258 : Nonempty (sp66) := condition83
  have _h259 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition84
  propLogic67 _ _ _ Shared03.fact261 («conditional_rule.product-b-space» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact100 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic80 _ _ _ fact99 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact101 : ¬(TopologyByExample.CSpace (sp43)) :=
  have _h264 : Nonempty (sp66) := condition83
  have _h265 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition84
  propLogic67 _ _ _ Shared03.fact260 («conditional_rule.product-c-space» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact102 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic80 _ _ _ fact101 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact103 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic29 _ _ _ Shared01.fact466 Shared03.fact272 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact104 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic81 _ _ _ Shared02.fact500 fact103 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact105 : ¬(CompactSpace (sp43)) :=
  have _h274 : Nonempty (sp66) := condition83
  have _h275 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition84
  propLogic70 _ _ _ Shared01.fact463 («conditional_rule.product-compact» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact106 : ¬(CompactSpace (sp19)) :=
  propLogic80 _ _ _ fact105 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact107 : LocallyCompactSpace (sp43) :=
  propLogic29 _ _ _ Shared01.fact465 Shared03.fact271 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact108 : LocallyCompactSpace (sp19) :=
  propLogic81 _ _ _ Shared02.fact490 fact107 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact109 : ¬(PrespectralSpace (sp43)) :=
  have _h284 : Nonempty (sp66) := condition83
  have _h285 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition84
  propLogic70 _ _ _ Shared00.fact184 («conditional_rule.product-compact-open-basis» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact110 : ¬(PrespectralSpace (sp19)) :=
  propLogic80 _ _ _ fact109 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact111 : ¬(TopologyByExample.CoherentSpace (sp43)) :=
  have _h290 : Nonempty (sp66) := condition83
  have _h291 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition84
  propLogic75 _ _ _ _ _ Shared01.fact459 («conditional_rule.product-coherent-transfers» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact112 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic80 _ _ _ fact111 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact113 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  have _h296 : Nonempty (sp66) := condition83
  have _h297 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition84
  propLogic70 _ _ _ Shared00.fact203 («conditional_rule.product-noetherian» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact114 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic80 _ _ _ fact113 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact115 : ¬(ZeroDimensionalSpace (sp43)) :=
  have _h302 : Nonempty (sp66) := condition83
  have _h303 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition84
  propLogic67 _ _ _ Shared03.fact743 («conditional_rule.product-zero-dimensional» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact116 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic80 _ _ _ fact115 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact117 : ¬(Finite (sp43)) :=
  have _h308 : Nonempty (sp66) := condition83
  have _h309 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition84
  propLogic67 _ _ _ Shared03.fact277 («conditional_rule.product-finite» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact118 : ¬(Finite (sp19)) :=
  propLogic80 _ _ _ fact117 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact119 : ¬(Countable (sp43)) :=
  have _h314 : Nonempty (sp66) := condition83
  have _h315 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition84
  propLogic70 _ _ _ Shared00.fact201 («conditional_rule.product-countable» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact120 : ¬(Countable (sp19)) :=
  propLogic80 _ _ _ fact119 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact121 : ¬(FirstCountableTopology (sp43)) :=
  have _h320 : Nonempty (sp66) := condition83
  propLogic40 _ _ Shared03.fact257 («conditional_rule.product-first-countable-second-factor» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact122 : ¬(FirstCountableTopology (sp19)) :=
  propLogic80 _ _ _ fact121 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact123 : ¬(SecondCountableTopology (sp43)) :=
  have _h325 : Nonempty (sp66) := condition83
  propLogic40 _ _ Shared03.fact285 («conditional_rule.product-second-countable-second-factor» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact124 : ¬(SecondCountableTopology (sp19)) :=
  propLogic80 _ _ _ fact123 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact125 : ¬(BaireSpace (sp43)) :=
  have _h330 : Nonempty (sp66) := condition83
  have _h331 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition84
  propLogic78 _ _ _ _ _ _ _ Shared03.fact263 («conditional_rule.product-baire-transfers» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact126 : ¬(BaireSpace (sp19)) :=
  propLogic80 _ _ _ fact125 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact127 : T0Space (sp43) :=
  propLogic29 _ _ _ Shared01.fact478 Shared03.fact292 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact128 : T0Space (sp19) :=
  propLogic81 _ _ _ Shared02.fact517 fact127 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact129 : TopologyByExample.TDSpace (sp43) :=
  propLogic29 _ _ _ Shared01.fact476 Shared03.fact290 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact130 : T1Space (sp43) :=
  propLogic29 _ _ _ Shared01.fact475 Shared03.fact274 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact131 : T2Space TopologyByExample.KirchSpace := inferInstance
private theorem fact132 : T1Space TopologyByExample.KirchSpace :=
  propLogic3 _ _ fact131 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KirchSpace)))
private theorem fact133 : TopologyByExample.TDSpace TopologyByExample.KirchSpace :=
  propLogic3 _ _ fact132 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.KirchSpace)))
private theorem fact134 : TopologyByExample.TDSpace (sp61) :=
  propLogic77 _ _ _ Shared00.fact27 fact133 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact135 : T1Space (sp61) :=
  propLogic77 _ _ _ Shared00.fact23 fact132 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact136 : TopologyByExample.KCSpace TopologyByExample.KirchSpace :=
  propLogic3 _ _ fact131 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.KirchSpace)))
private theorem fact137 : TopologyByExample.KCSpace (sp61) :=
  propLogic77 _ _ _ Shared00.fact13 fact136 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact138 : T2Space (sp61) :=
  propLogic77 _ _ _ Shared00.fact12 fact131 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact139 : TopologyByExample.DSpace TopologyByExample.KirchSpace :=
  propLogic3 _ _ fact132 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.KirchSpace)))
private theorem fact140 : TopologyByExample.DSpace (sp61) :=
  propLogic77 _ _ _ Shared00.fact24 fact139 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact141 : TopologyByExample.WellFilteredSpace TopologyByExample.KirchSpace :=
  propLogic4 _ _ fact136 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.KirchSpace)))
private theorem fact142 : TopologyByExample.WellFilteredSpace (sp61) :=
  propLogic77 _ _ _ Shared00.fact29 fact141 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact143 : TopologyByExample.SoberSpace TopologyByExample.KirchSpace :=
  propLogic3 _ _ fact131 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.KirchSpace)))
private theorem fact144 : TopologyByExample.SoberSpace (sp61) :=
  propLogic77 _ _ _ Shared00.fact21 fact143 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact145 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic56 _ _ _ Shared00.fact2 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact146 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic56 _ _ _ Shared00.fact28 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact147 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic56 _ _ _ Shared00.fact6 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact148 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic56 _ _ _ Shared00.fact5 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact149 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  propLogic56 _ _ _ Shared00.fact22 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact150 : ¬(CompactSpace (sp61)) :=
  propLogic56 _ _ _ Shared00.fact18 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact151 : ¬(LocallyCompactSpace (sp61)) :=
  propLogic56 _ _ _ Shared00.fact19 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact152 : ¬(PrespectralSpace (sp61)) :=
  propLogic56 _ _ _ Shared00.fact20 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact153 : TopologyByExample.CoherentSpace TopologyByExample.KirchSpace :=
  propLogic3 _ _ fact136 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.KirchSpace)))
private theorem fact154 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic77 _ _ _ Shared00.fact14 fact153 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact155 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic56 _ _ _ Shared00.fact26 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact156 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_semiregularSpace
private theorem fact157 : ¬(RegularSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact156 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.KirchSpace)))
private theorem fact158 : ¬(CompletelyRegularSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact157 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact159 : ¬(ZeroDimensionalSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact158 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact160 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic61 _ _ _ fact159 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact161 : ¬(Finite (sp61)) :=
  propLogic56 _ _ _ Shared00.fact25 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact162 : Countable TopologyByExample.KirchSpace := inferInstance
private theorem fact163 : Countable (sp61) :=
  propLogic77 _ _ _ Shared00.fact3 fact162 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact164 : ¬(FirstCountableTopology (sp61)) :=
  propLogic56 _ _ _ Shared00.fact1 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact165 : ¬(SecondCountableTopology (sp61)) :=
  propLogic56 _ _ _ Shared00.fact4 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact166 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_hasIsolatedPoint
private theorem fact167 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.KirchSpace)) :=
  propLogic44 _ _ _ _ fact162 fact132 fact166 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (TopologyByExample.KirchSpace)) (h3 := h3))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition168 : Nonempty TopologyByExample.KirchSpace := by
  have h410 : Nonempty TopologyByExample.KirchSpace := inferInstance
  exact h410
private theorem fact169 : ¬(BaireSpace TopologyByExample.KirchSpace) :=
  have _h411 : Nonempty TopologyByExample.KirchSpace := condition168
  propLogic0 _ _ fact167 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.KirchSpace)))
private theorem fact170 : ¬(BaireSpace (sp61)) :=
  propLogic61 _ _ _ fact169 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact171 : T0Space TopologyByExample.KirchSpace :=
  propLogic3 _ _ fact132 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KirchSpace)))
private theorem fact172 : T0Space (sp61) :=
  propLogic77 _ _ _ Shared00.fact10 fact171 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition173 : Nonempty TopologyByExample.NatUpperSpace := by
  have h420 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  exact h420
private theorem fact174 : ¬(AlexandrovDiscrete (sp50)) :=
  have _h419 : Nonempty (sp66) := condition83
  have _h421 : Nonempty TopologyByExample.NatUpperSpace := condition173
  propLogic56 _ _ _ Shared00.fact186 («conditional_rule.product-alexandrov» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact175 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  have _h424 : Nonempty (sp66) := condition83
  have _h425 : Nonempty TopologyByExample.NatUpperSpace := condition173
  propLogic58 _ _ _ _ _ Shared00.fact206 («conditional_rule.product-scott-transfers» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact176 : ¬(TopologyByExample.BSpace (sp50)) :=
  have _h428 : Nonempty (sp66) := condition83
  have _h429 : Nonempty TopologyByExample.NatUpperSpace := condition173
  propLogic56 _ _ _ Shared00.fact185 («conditional_rule.product-b-space» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact177 : ¬(TopologyByExample.CSpace (sp50)) :=
  have _h432 : Nonempty (sp66) := condition83
  have _h433 : Nonempty TopologyByExample.NatUpperSpace := condition173
  propLogic56 _ _ _ Shared00.fact191 («conditional_rule.product-c-space» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact178 : ¬(PrespectralSpace (sp50)) :=
  have _h436 : Nonempty (sp66) := condition83
  have _h437 : Nonempty TopologyByExample.NatUpperSpace := condition173
  propLogic56 _ _ _ Shared00.fact184 («conditional_rule.product-compact-open-basis» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact179 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  have _h440 : Nonempty (sp66) := condition83
  have _h441 : Nonempty TopologyByExample.NatUpperSpace := condition173
  propLogic56 _ _ _ Shared00.fact203 («conditional_rule.product-noetherian» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact180 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h444 : Nonempty (sp66) := condition83
  have _h445 : Nonempty TopologyByExample.NatUpperSpace := condition173
  propLogic56 _ _ _ Shared00.fact210 («conditional_rule.product-zero-dimensional» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact181 : ¬(Finite (sp50)) :=
  have _h448 : Nonempty (sp66) := condition83
  have _h449 : Nonempty TopologyByExample.NatUpperSpace := condition173
  propLogic56 _ _ _ Shared00.fact204 («conditional_rule.product-finite» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact182 : ¬(Countable (sp50)) :=
  have _h452 : Nonempty (sp66) := condition83
  have _h453 : Nonempty TopologyByExample.NatUpperSpace := condition173
  propLogic56 _ _ _ Shared00.fact201 («conditional_rule.product-countable» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact183 : FirstCountableTopology (sp66) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.firstCountableTopology))
private theorem fact184 : FirstCountableTopology (sp50) :=
  propLogic26 _ _ _ fact183 Shared03.fact530 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact185 : SecondCountableTopology (sp66) :=
  have h460 : Finite Bool := inferInstance
  let : Finite Bool := h460
  have h461 : Countable Bool := (by
    let I := Bool
    let h_finite := h460
    exact (inferInstance))
  let : Countable Bool := h461
  (by
    let I := Bool
    let h_finite := h460
    let h_countable := h461
    exact (TopologyByExample.LineWithOrigins.secondCountableTopology))
private theorem fact186 : SecondCountableTopology (sp50) :=
  propLogic26 _ _ _ fact185 Shared03.fact535 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact187 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic80 _ _ _ Shared01.fact423 («conditional_rule.sum-t-d» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact188 : ¬(T1Space (sp32)) :=
  propLogic80 _ _ _ Shared01.fact426 («conditional_rule.sum-t1» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact189 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic79 _ _ _ Shared01.fact469 («conditional_rule.sum-kc-space» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact190 : ¬(T2Space (sp32)) :=
  propLogic79 _ _ _ Shared01.fact483 («conditional_rule.sum-t2» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact191 : TopologyByExample.DSpace (sp32) :=
  propLogic81 _ _ _ Shared00.fact202 Shared01.fact413 («conditional_rule.sum-d-space» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact192 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic80 _ _ _ Shared01.fact428 («conditional_rule.sum-well-filtered» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact193 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic80 _ _ _ Shared01.fact422 («conditional_rule.sum-sober» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact194 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic79 _ _ _ Shared00.fact186 («conditional_rule.sum-alexandrov» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact195 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic79 _ _ _ Shared00.fact206 («conditional_rule.sum-scott» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact196 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic79 _ _ _ Shared00.fact185 («conditional_rule.sum-b-space» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact197 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic79 _ _ _ Shared00.fact191 («conditional_rule.sum-c-space» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact198 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic81 _ _ _ Shared01.fact466 Shared01.fact410 («conditional_rule.sum-core-compact» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact199 : ¬(CompactSpace (sp32)) :=
  propLogic79 _ _ _ Shared01.fact463 («conditional_rule.sum-compact» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact200 : LocallyCompactSpace (sp32) :=
  propLogic81 _ _ _ Shared01.fact465 Shared01.fact419 («conditional_rule.sum-locally-compact» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact201 : ¬(PrespectralSpace (sp32)) :=
  propLogic79 _ _ _ Shared00.fact184 («conditional_rule.sum-compact-open-basis» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact202 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic79 _ _ _ Shared01.fact459 («conditional_rule.sum-coherent» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact203 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic79 _ _ _ Shared00.fact203 («conditional_rule.sum-noetherian» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact204 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic79 _ _ _ Shared00.fact210 («conditional_rule.sum-zero-dimensional» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact205 : ¬(Finite (sp32)) :=
  propLogic79 _ _ _ Shared00.fact204 («conditional_rule.sum-finite» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact206 : ¬(Countable (sp32)) :=
  propLogic79 _ _ _ Shared00.fact201 («conditional_rule.sum-countable» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact207 : FirstCountableTopology (sp32) :=
  propLogic81 _ _ _ fact183 Shared01.fact417 («conditional_rule.sum-first-countable» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact208 : SecondCountableTopology (sp32) :=
  propLogic81 _ _ _ fact185 Shared01.fact421 («conditional_rule.sum-second-countable» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact209 : ¬(BaireSpace (sp32)) :=
  propLogic80 _ _ _ Shared01.fact404 («conditional_rule.sum-baire» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact210 : T0Space (sp32) :=
  propLogic81 _ _ _ Shared01.fact478 Shared01.fact424 («conditional_rule.sum-t0» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact211 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic79 _ _ _ Shared03.fact398 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact212 : ¬(T1Space (sp5)) :=
  propLogic79 _ _ _ Shared03.fact828 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact213 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic79 _ _ _ Shared03.fact818 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact214 : ¬(T2Space (sp5)) :=
  propLogic79 _ _ _ Shared03.fact830 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact215 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic80 _ _ _ Shared00.fact531 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact216 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic80 _ _ _ fact215 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact217 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic80 _ _ _ Shared00.fact556 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact218 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic80 _ _ _ fact217 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact219 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic80 _ _ _ Shared00.fact548 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact220 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic80 _ _ _ fact219 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact221 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic79 _ _ _ Shared03.fact399 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact222 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic80 _ _ _ Shared00.fact541 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact223 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic80 _ _ _ fact222 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact224 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic80 _ _ _ Shared00.fact514 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact225 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic80 _ _ _ fact224 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact226 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic80 _ _ _ Shared00.fact517 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact227 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic80 _ _ _ fact226 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact228 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic81 _ _ _ Shared03.fact85 Shared00.fact527 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact229 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic81 _ _ _ Shared03.fact419 fact228 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact230 : ¬(CompactSpace (sp25)) :=
  propLogic79 _ _ _ Shared03.fact81 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact231 : ¬(CompactSpace (sp5)) :=
  propLogic80 _ _ _ fact230 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact232 : LocallyCompactSpace (sp25) :=
  propLogic81 _ _ _ Shared03.fact84 Shared00.fact538 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact233 : LocallyCompactSpace (sp5) :=
  propLogic81 _ _ _ Shared03.fact406 fact232 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact234 : PrespectralSpace (sp25) :=
  propLogic81 _ _ _ Shared03.fact82 Shared00.fact523 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact235 : PrespectralSpace (sp5) :=
  propLogic81 _ _ _ Shared03.fact417 fact234 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact236 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic80 _ _ _ Shared00.fact518 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact237 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic80 _ _ _ fact236 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact238 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic79 _ _ _ Shared03.fact94 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact239 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic80 _ _ _ fact238 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact240 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic79 _ _ _ Shared03.fact834 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact241 : ¬(Finite (sp5)) :=
  propLogic79 _ _ _ Shared03.fact817 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact242 : ¬(Countable (sp25)) :=
  propLogic80 _ _ _ Shared00.fact529 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact243 : ¬(Countable (sp5)) :=
  propLogic80 _ _ _ fact242 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact244 : FirstCountableTopology (sp25) :=
  propLogic81 _ _ _ Shared03.fact89 Shared00.fact535 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact245 : FirstCountableTopology (sp5) :=
  propLogic81 _ _ _ Shared03.fact426 fact244 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact246 : SecondCountableTopology (sp25) :=
  propLogic81 _ _ _ Shared03.fact99 Shared00.fact544 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact247 : SecondCountableTopology (sp5) :=
  propLogic81 _ _ _ Shared03.fact425 fact246 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact248 : ¬(BaireSpace (sp25)) :=
  propLogic80 _ _ _ Shared00.fact516 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact249 : ¬(BaireSpace (sp5)) :=
  propLogic80 _ _ _ fact248 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact250 : T0Space (sp25) :=
  propLogic81 _ _ _ Shared03.fact102 Shared00.fact551 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact251 : T0Space (sp5) :=
  propLogic81 _ _ _ Shared03.fact397 fact250 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact252 : TopologyByExample.TDSpace (sp25) :=
  propLogic81 _ _ _ Shared03.fact103 Shared00.fact550 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact253 : ¬(T1Space (sp25)) :=
  propLogic79 _ _ _ Shared03.fact105 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact254 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic79 _ _ _ Shared03.fact93 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact255 : ¬(T2Space (sp25)) :=
  propLogic79 _ _ _ Shared03.fact106 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact256 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic80 _ _ _ Shared00.fact513 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact257 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic79 _ _ _ Shared03.fact92 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact258 : ¬(Finite (sp25)) :=
  propLogic79 _ _ _ Shared03.fact88 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact259 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic56 _ _ _ Shared01.fact423 («conditional_rule.sum-t-d» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact260 : ¬(T1Space (sp8)) :=
  propLogic56 _ _ _ Shared01.fact426 («conditional_rule.sum-t1» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact261 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic56 _ _ _ Shared01.fact418 («conditional_rule.sum-kc-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact262 : ¬(T2Space (sp8)) :=
  propLogic56 _ _ _ Shared01.fact427 («conditional_rule.sum-t2» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact263 : TopologyByExample.DSpace (sp49) :=
  propLogic29 _ _ _ Shared03.fact87 Shared03.fact473 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact264 : TopologyByExample.DSpace (sp8) :=
  propLogic77 _ _ _ Shared01.fact413 fact263 («conditional_rule.sum-d-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact265 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic56 _ _ _ Shared01.fact428 («conditional_rule.sum-well-filtered» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact266 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic56 _ _ _ Shared01.fact422 («conditional_rule.sum-sober» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact267 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic56 _ _ _ Shared01.fact402 («conditional_rule.sum-alexandrov» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact268 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic56 _ _ _ Shared01.fact420 («conditional_rule.sum-scott» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact269 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic56 _ _ _ Shared01.fact403 («conditional_rule.sum-b-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact270 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic56 _ _ _ Shared01.fact405 («conditional_rule.sum-c-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact271 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic29 _ _ _ Shared03.fact85 Shared03.fact468 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact272 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic77 _ _ _ Shared01.fact410 fact271 («conditional_rule.sum-core-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition273 : Nonempty TopologyByExample.KhalimskyLine := by
  have h637 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  exact h637
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition274 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h639 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h639
private theorem fact275 : ¬(CompactSpace (sp49)) :=
  have _h638 : Nonempty TopologyByExample.KhalimskyLine := condition273
  have _h640 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition274
  propLogic70 _ _ _ Shared03.fact81 («conditional_rule.product-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact276 : ¬(CompactSpace (sp8)) :=
  propLogic61 _ _ _ fact275 («conditional_rule.sum-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact277 : LocallyCompactSpace (sp49) :=
  propLogic29 _ _ _ Shared03.fact84 Shared03.fact467 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact278 : LocallyCompactSpace (sp8) :=
  propLogic77 _ _ _ Shared01.fact419 fact277 («conditional_rule.sum-locally-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact279 : PrespectralSpace (sp49) :=
  propLogic29 _ _ _ Shared03.fact82 Shared03.fact463 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact280 : PrespectralSpace (sp8) :=
  propLogic77 _ _ _ Shared01.fact409 fact279 («conditional_rule.sum-compact-open-basis» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact281 : ¬(TopologyByExample.CoherentSpace (sp49)) :=
  have _h653 : Nonempty TopologyByExample.KhalimskyLine := condition273
  have _h654 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition274
  propLogic69 _ _ _ _ _ Shared03.fact456 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact282 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic61 _ _ _ fact281 («conditional_rule.sum-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact283 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  have _h659 : Nonempty TopologyByExample.KhalimskyLine := condition273
  have _h660 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition274
  propLogic67 _ _ _ Shared03.fact485 («conditional_rule.product-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact284 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic61 _ _ _ fact283 («conditional_rule.sum-noetherian» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact285 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic56 _ _ _ Shared01.fact429 («conditional_rule.sum-zero-dimensional» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact286 : ¬(Finite (sp8)) :=
  propLogic56 _ _ _ Shared01.fact414 («conditional_rule.sum-finite» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact287 : ¬(Countable (sp49)) :=
  have _h669 : Nonempty TopologyByExample.KhalimskyLine := condition273
  have _h670 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition274
  propLogic67 _ _ _ Shared03.fact470 («conditional_rule.product-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact288 : ¬(Countable (sp8)) :=
  propLogic61 _ _ _ fact287 («conditional_rule.sum-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact289 : FirstCountableTopology (sp49) :=
  propLogic29 _ _ _ Shared03.fact89 Shared03.fact480 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact290 : FirstCountableTopology (sp8) :=
  propLogic77 _ _ _ Shared01.fact417 fact289 («conditional_rule.sum-first-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact291 : SecondCountableTopology (sp49) :=
  propLogic29 _ _ _ Shared03.fact99 Shared03.fact479 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact292 : SecondCountableTopology (sp8) :=
  propLogic77 _ _ _ Shared01.fact421 fact291 («conditional_rule.sum-second-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact293 : ¬(BaireSpace (sp8)) :=
  propLogic56 _ _ _ Shared01.fact404 («conditional_rule.sum-baire» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact294 : T0Space (sp49) :=
  propLogic29 _ _ _ Shared03.fact102 Shared03.fact497 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact295 : T0Space (sp8) :=
  propLogic77 _ _ _ Shared01.fact424 fact294 («conditional_rule.sum-t0» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact296 : TopologyByExample.TDSpace (sp36) :=
  propLogic81 _ _ _ Shared03.fact103 Shared03.fact495 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact297 : ¬(T1Space (sp36)) :=
  propLogic79 _ _ _ Shared03.fact105 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact298 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic79 _ _ _ Shared03.fact93 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact299 : ¬(T2Space (sp36)) :=
  propLogic79 _ _ _ Shared03.fact106 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact300 : TopologyByExample.DSpace (sp36) :=
  propLogic81 _ _ _ Shared03.fact87 Shared03.fact474 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact301 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic80 _ _ _ Shared03.fact502 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact302 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic80 _ _ _ Shared03.fact492 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact303 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic80 _ _ _ Shared03.fact445 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact304 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic80 _ _ _ Shared03.fact488 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact305 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic80 _ _ _ Shared03.fact448 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact306 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic80 _ _ _ Shared03.fact455 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact307 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic81 _ _ _ Shared03.fact85 Shared03.fact469 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact308 : ¬(CompactSpace (sp36)) :=
  propLogic79 _ _ _ Shared03.fact81 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact309 : LocallyCompactSpace (sp36) :=
  propLogic81 _ _ _ Shared03.fact84 Shared03.fact484 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact310 : PrespectralSpace (sp36) :=
  propLogic81 _ _ _ Shared03.fact82 Shared03.fact464 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact311 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  propLogic80 _ _ _ Shared03.fact457 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact312 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic79 _ _ _ Shared03.fact94 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact313 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic79 _ _ _ Shared03.fact92 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact314 : ¬(Finite (sp36)) :=
  propLogic79 _ _ _ Shared03.fact88 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact315 : ¬(Countable (sp36)) :=
  propLogic80 _ _ _ Shared03.fact471 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact316 : FirstCountableTopology (sp36) :=
  propLogic81 _ _ _ Shared03.fact89 Shared03.fact481 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact317 : SecondCountableTopology (sp36) :=
  propLogic81 _ _ _ Shared03.fact99 Shared03.fact489 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact318 : ¬(BaireSpace (sp36)) :=
  propLogic80 _ _ _ Shared03.fact454 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact319 : T0Space (sp36) :=
  propLogic81 _ _ _ Shared03.fact102 Shared03.fact498 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact320 : T2Space TopologyByExample.KTopology := TopologyByExample.KTopology.instT2Space
private theorem fact321 : T1Space TopologyByExample.KTopology :=
  propLogic3 _ _ fact320 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KTopology)))
private theorem fact322 : TopologyByExample.TDSpace TopologyByExample.KTopology :=
  propLogic3 _ _ fact321 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.KTopology)))
private theorem fact323 : TopologyByExample.TDSpace (sp59) :=
  propLogic77 _ _ _ fact322 Shared03.fact539 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact324 : ¬(T1Space (sp59)) :=
  propLogic61 _ _ _ Shared03.fact698 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact325 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic61 _ _ _ Shared03.fact687 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact326 : ¬(T2Space (sp59)) :=
  propLogic61 _ _ _ Shared03.fact700 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact327 : ¬(TopologyByExample.DSpace (sp59)) :=
  propLogic61 _ _ _ Shared03.fact528 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact328 : ¬(TopologyByExample.WellFilteredSpace (sp59)) :=
  propLogic61 _ _ _ Shared03.fact692 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact329 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  propLogic61 _ _ _ Shared03.fact693 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact330 : ¬(LocallyConnectedSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_locallyConnectedSpace
private theorem fact331 : ¬(LocallyPathConnectedSpace TopologyByExample.KTopology) :=
  propLogic1 _ _ fact330 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.KTopology)))
private theorem fact332 : ¬(AlexandrovDiscrete TopologyByExample.KTopology) :=
  propLogic0 _ _ fact331 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.KTopology)))
private theorem fact333 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic56 _ _ _ fact332 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact334 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.KTopology) :=
  propLogic10 _ _ _ fact322 fact332 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.KTopology)))
private theorem fact335 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic56 _ _ _ fact334 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact336 : ¬(RegularSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_regularSpace
private theorem fact337 : ¬(WeaklyLocallyCompactSpace TopologyByExample.KTopology) :=
  propLogic14 _ _ _ fact320 fact336 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.KTopology)))
private theorem fact338 : ¬(LocallyCompactSpace TopologyByExample.KTopology) :=
  propLogic0 _ _ fact337 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.KTopology)))
private theorem fact339 : ¬(TopologyByExample.CSpace TopologyByExample.KTopology) :=
  propLogic0 _ _ fact338 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.KTopology)))
private theorem fact340 : ¬(TopologyByExample.BSpace TopologyByExample.KTopology) :=
  propLogic0 _ _ fact339 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.KTopology)))
private theorem fact341 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic56 _ _ _ fact340 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact342 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic56 _ _ _ fact339 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact343 : TopologyByExample.SoberSpace TopologyByExample.KTopology :=
  propLogic3 _ _ fact320 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.KTopology)))
private theorem fact344 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.KTopology) :=
  propLogic9 _ _ _ fact343 fact338 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.KTopology)))
private theorem fact345 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  propLogic56 _ _ _ fact344 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact346 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_pseudocompactSpace
private theorem fact347 : ¬(CountablyCompactSpace TopologyByExample.KTopology) :=
  propLogic0 _ _ fact346 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.KTopology)))
private theorem fact348 : ¬(CompactSpace TopologyByExample.KTopology) :=
  propLogic0 _ _ fact347 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KTopology)))
private theorem fact349 : ¬(CompactSpace (sp59)) :=
  propLogic56 _ _ _ fact348 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact350 : ¬(LocallyCompactSpace (sp59)) :=
  propLogic56 _ _ _ fact338 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact351 : ¬(PrespectralSpace TopologyByExample.KTopology) :=
  propLogic0 _ _ fact338 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.KTopology)))
private theorem fact352 : ¬(PrespectralSpace (sp59)) :=
  propLogic56 _ _ _ fact351 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact353 : TopologyByExample.KCSpace TopologyByExample.KTopology :=
  propLogic3 _ _ fact320 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.KTopology)))
private theorem fact354 : TopologyByExample.CoherentSpace TopologyByExample.KTopology :=
  propLogic3 _ _ fact353 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.KTopology)))
private theorem fact355 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic77 _ _ _ fact354 Shared02.fact284 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact356 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.KTopology) :=
  propLogic1 _ _ fact348 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.KTopology)))
private theorem fact357 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic56 _ _ _ fact356 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact358 : ¬(CompletelyRegularSpace TopologyByExample.KTopology) :=
  propLogic0 _ _ fact336 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.KTopology)))
private theorem fact359 : ¬(ZeroDimensionalSpace TopologyByExample.KTopology) :=
  propLogic1 _ _ fact358 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.KTopology)))
private theorem fact360 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic56 _ _ _ fact359 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact361 : PreconnectedSpace TopologyByExample.KTopology := TopologyByExample.KTopology.preconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact362 : ¬(∃ o : LinearOrder TopologyByExample.KTopology, @OrderTopology TopologyByExample.KTopology _ o.toPreorder) := by
  have h812 : (∃ o : LinearOrder TopologyByExample.KTopology, @OrderTopology TopologyByExample.KTopology _ o.toPreorder) → (PreconnectedSpace TopologyByExample.KTopology) → (LocallyConnectedSpace TopologyByExample.KTopology) := by
    clear * -
    let X : Type _ := TopologyByExample.KTopology
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.KTopology := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.KTopology)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.KTopology)
  have h811 : ¬(∃ o : LinearOrder TopologyByExample.KTopology, @OrderTopology TopologyByExample.KTopology _ o.toPreorder) := propLogic47 (PreconnectedSpace TopologyByExample.KTopology) (∃ o : LinearOrder TopologyByExample.KTopology, @OrderTopology TopologyByExample.KTopology _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.KTopology) fact361 fact330 h812
  exact h811
private theorem fact363 : ¬(Finite TopologyByExample.KTopology) :=
  propLogic13 _ _ _ fact321 fact362 (fun _ _ ↦ «conditional_rule.finite-t1-implies-linearly-orderable» (X := (TopologyByExample.KTopology)))
private theorem fact364 : ¬(Finite (sp59)) :=
  propLogic56 _ _ _ fact363 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact365 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_totallyPathDisconnectedSpace
private theorem fact366 : ¬(Countable TopologyByExample.KTopology) :=
  propLogic24 _ _ _ fact321 fact365 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.KTopology)))
private theorem fact367 : ¬(Countable (sp59)) :=
  propLogic56 _ _ _ fact366 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact368 : SecondCountableTopology TopologyByExample.KTopology := TopologyByExample.KTopology.instSecondCountableTopology
private theorem fact369 : FirstCountableTopology TopologyByExample.KTopology :=
  propLogic3 _ _ fact368 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.KTopology)))
private theorem fact370 : FirstCountableTopology (sp59) :=
  propLogic77 _ _ _ fact369 Shared03.fact530 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact371 : SecondCountableTopology (sp59) :=
  propLogic77 _ _ _ fact368 Shared03.fact535 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact372 : ¬(BaireSpace (sp59)) :=
  propLogic61 _ _ _ Shared03.fact663 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact373 : T0Space TopologyByExample.KTopology :=
  propLogic3 _ _ fact321 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KTopology)))
private theorem fact374 : T0Space (sp59) :=
  propLogic77 _ _ _ fact373 Shared03.fact538 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact375 : ¬(TopologyByExample.TDSpace (sp41)) :=
  propLogic80 _ _ _ Shared01.fact423 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact376 : ¬(T1Space (sp41)) :=
  propLogic80 _ _ _ Shared01.fact426 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact377 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic80 _ _ _ Shared01.fact418 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact378 : ¬(T2Space (sp41)) :=
  propLogic80 _ _ _ Shared01.fact427 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact379 : TopologyByExample.DSpace TopologyByExample.KTopology :=
  propLogic3 _ _ fact321 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.KTopology)))
private theorem fact380 : TopologyByExample.DSpace (sp41) :=
  propLogic81 _ _ _ fact379 Shared01.fact413 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact381 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic80 _ _ _ Shared01.fact428 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact382 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic80 _ _ _ Shared01.fact422 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact383 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic79 _ _ _ fact332 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact384 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic79 _ _ _ fact334 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact385 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic79 _ _ _ fact340 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact386 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic79 _ _ _ fact339 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact387 : ¬(TopologyByExample.CoreCompactSpace (sp41)) :=
  propLogic79 _ _ _ fact344 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact388 : ¬(CompactSpace (sp41)) :=
  propLogic79 _ _ _ fact348 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact389 : ¬(LocallyCompactSpace (sp41)) :=
  propLogic79 _ _ _ fact338 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact390 : ¬(PrespectralSpace (sp41)) :=
  propLogic79 _ _ _ fact351 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact391 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic81 _ _ _ fact354 Shared01.fact407 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact392 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic79 _ _ _ fact356 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact393 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic79 _ _ _ fact359 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact394 : ¬(Finite (sp41)) :=
  propLogic79 _ _ _ fact363 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact395 : ¬(Countable (sp41)) :=
  propLogic79 _ _ _ fact366 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact396 : FirstCountableTopology (sp41) :=
  propLogic81 _ _ _ fact369 Shared01.fact417 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact397 : SecondCountableTopology (sp41) :=
  propLogic81 _ _ _ fact368 Shared01.fact421 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact398 : ¬(BaireSpace (sp41)) :=
  propLogic80 _ _ _ Shared01.fact404 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact399 : T0Space (sp41) :=
  propLogic81 _ _ _ fact373 Shared01.fact424 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact400 : TopologyByExample.TDSpace (sp46) :=
  propLogic77 _ _ _ fact322 Shared00.fact355 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact401 : ¬(T1Space (sp46)) :=
  propLogic61 _ _ _ Shared00.fact358 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact402 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic61 _ _ _ Shared00.fact348 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact403 : ¬(T2Space (sp46)) :=
  propLogic61 _ _ _ Shared00.fact359 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact404 : TopologyByExample.DSpace (sp46) :=
  propLogic77 _ _ _ fact379 Shared00.fact340 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact405 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic61 _ _ _ Shared00.fact360 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact406 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic61 _ _ _ Shared00.fact354 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact407 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic56 _ _ _ fact332 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact408 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic56 _ _ _ fact334 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact409 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic56 _ _ _ fact340 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact410 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic56 _ _ _ fact339 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact411 : ¬(TopologyByExample.CoreCompactSpace (sp46)) :=
  propLogic56 _ _ _ fact344 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact412 : ¬(CompactSpace (sp46)) :=
  propLogic56 _ _ _ fact348 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact413 : ¬(LocallyCompactSpace (sp46)) :=
  propLogic56 _ _ _ fact338 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact414 : ¬(PrespectralSpace (sp46)) :=
  propLogic56 _ _ _ fact351 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact415 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic77 _ _ _ fact354 Shared00.fact333 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact416 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic56 _ _ _ fact356 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact417 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic56 _ _ _ fact359 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact418 : ¬(Finite (sp46)) :=
  propLogic56 _ _ _ fact363 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact419 : ¬(Countable (sp46)) :=
  propLogic56 _ _ _ fact366 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact420 : FirstCountableTopology (sp46) :=
  propLogic77 _ _ _ fact369 Shared00.fact347 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact421 : SecondCountableTopology (sp46) :=
  propLogic77 _ _ _ fact368 Shared00.fact353 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact422 : ¬(BaireSpace (sp46)) :=
  propLogic61 _ _ _ Shared00.fact329 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact423 : T0Space (sp46) :=
  propLogic77 _ _ _ fact373 Shared00.fact357 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact424 : TopologyByExample.TDSpace (sp64) :=
  propLogic76 _ _ _ fact322 Shared03.fact493 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact425 : T1Space (sp64) :=
  propLogic76 _ _ _ fact321 Shared03.fact450 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact426 : ¬(TopologyByExample.KCSpace (sp64)) :=
  propLogic67 _ _ _ Shared02.fact559 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact427 : ¬(T2Space (sp64)) :=
  propLogic67 _ _ _ Shared02.fact571 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact428 : TopologyByExample.DSpace (sp64) :=
  propLogic76 _ _ _ fact379 Shared03.fact472 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact429 : ¬(TopologyByExample.WellFilteredSpace (sp64)) :=
  propLogic67 _ _ _ Shared03.fact490 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact430 : ¬(TopologyByExample.SoberSpace (sp64)) :=
  propLogic67 _ _ _ Shared03.fact491 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact431 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic67 _ _ _ Shared03.fact507 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact432 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic67 _ _ _ Shared03.fact533 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact433 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic67 _ _ _ Shared03.fact511 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact434 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic67 _ _ _ Shared03.fact510 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact435 : ¬(TopologyByExample.CoreCompactSpace (sp64)) :=
  propLogic70 _ _ _ fact344 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact436 : ¬(CompactSpace (sp64)) :=
  propLogic70 _ _ _ fact348 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact437 : ¬(LocallyCompactSpace (sp64)) :=
  propLogic70 _ _ _ fact338 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact438 : ¬(PrespectralSpace (sp64)) :=
  propLogic70 _ _ _ fact351 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact439 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic76 _ _ _ fact354 Shared01.fact67 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact440 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic70 _ _ _ fact356 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact441 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic67 _ _ _ Shared02.fact575 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact442 : ¬(Finite (sp64)) :=
  propLogic67 _ _ _ Shared02.fact556 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact443 : ¬(Countable (sp64)) :=
  propLogic70 _ _ _ fact366 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact444 : FirstCountableTopology (sp64) :=
  propLogic76 _ _ _ fact369 Shared03.fact478 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact445 : SecondCountableTopology (sp64) :=
  propLogic76 _ _ _ fact368 Shared03.fact477 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact446 : ¬(BaireSpace (sp64)) :=
  propLogic67 _ _ _ Shared03.fact453 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact447 : T0Space (sp64) :=
  propLogic76 _ _ _ fact373 Shared03.fact496 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact448 : TopologyByExample.TDSpace (sp38) :=
  propLogic45 _ _ fact323 («conditional_rule.open-extension-t-d» (X := (sp59)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition449 : Nonempty (sp59) := by
  have h981 : Nonempty TopologyByExample.NatUpperSpace := condition173
  let : Nonempty TopologyByExample.NatUpperSpace := h981
  have h980 : Nonempty (sp59) := inferInstance
  exact h980
private theorem fact450 : ¬(T1Space (sp38)) :=
  have _h982 : Nonempty (sp59) := condition449
  propLogic46 _ («conditional_rule.open-extension-not-t1» (X := (sp59)))
private theorem fact451 : ¬(TopologyByExample.KCSpace (sp38)) :=
  have _h985 : Nonempty (sp59) := condition449
  propLogic46 _ («conditional_rule.open-extension-not-kc-space» (X := (sp59)))
private theorem fact452 : ¬(T2Space (sp38)) :=
  have _h988 : Nonempty (sp59) := condition449
  propLogic46 _ («conditional_rule.open-extension-not-t2» (X := (sp59)))
private theorem fact453 : ¬(TopologyByExample.DSpace (sp38)) :=
  propLogic43 _ _ fact327 («conditional_rule.open-extension-d-space» (X := (sp59)))
private theorem fact454 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic43 _ _ fact328 («conditional_rule.open-extension-well-filtered» (X := (sp59)))
private theorem fact455 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic43 _ _ fact329 («conditional_rule.open-extension-sober» (X := (sp59)))
private theorem fact456 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic43 _ _ fact333 («conditional_rule.open-extension-alexandrov» (X := (sp59)))
private theorem fact457 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic43 _ _ fact335 («conditional_rule.open-extension-scott» (X := (sp59)))
private theorem fact458 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic43 _ _ fact341 («conditional_rule.open-extension-b-space» (X := (sp59)))
private theorem fact459 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic43 _ _ fact342 («conditional_rule.open-extension-c-space» (X := (sp59)))
private theorem fact460 : ¬(TopologyByExample.CoreCompactSpace (sp38)) :=
  propLogic43 _ _ fact345 («conditional_rule.open-extension-core-compact» (X := (sp59)))
private theorem fact461 : CompactSpace (sp38) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp59)))
private theorem fact462 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic43 _ _ fact350 («conditional_rule.open-extension-locally-compact» (X := (sp59)))
private theorem fact463 : ¬(PrespectralSpace (sp38)) :=
  propLogic43 _ _ fact352 («conditional_rule.open-extension-compact-open-basis» (X := (sp59)))
private theorem fact464 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic45 _ _ fact355 («conditional_rule.open-extension-coherent» (X := (sp59)))
private theorem fact465 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic43 _ _ fact357 («conditional_rule.open-extension-noetherian» (X := (sp59)))
private theorem fact466 : ¬(ZeroDimensionalSpace (sp38)) :=
  have _h1017 : Nonempty (sp59) := condition449
  propLogic46 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp59)))
private theorem fact467 : ¬(Finite (sp38)) :=
  propLogic43 _ _ fact364 («conditional_rule.open-extension-finite» (X := (sp59)))
private theorem fact468 : ¬(Countable (sp38)) :=
  propLogic43 _ _ fact367 («conditional_rule.open-extension-countable» (X := (sp59)))
private theorem fact469 : FirstCountableTopology (sp38) :=
  propLogic45 _ _ fact370 («conditional_rule.open-extension-first-countable» (X := (sp59)))
private theorem fact470 : SecondCountableTopology (sp38) :=
  propLogic45 _ _ fact371 («conditional_rule.open-extension-second-countable» (X := (sp59)))
private theorem fact471 : ¬(BaireSpace (sp38)) :=
  propLogic43 _ _ fact372 («conditional_rule.open-extension-baire» (X := (sp59)))
private theorem fact472 : T0Space (sp38) :=
  propLogic45 _ _ fact374 («conditional_rule.open-extension-t0» (X := (sp59)))
private theorem fact473 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic43 _ _ fact375 («conditional_rule.open-extension-t-d» (X := (sp41)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition474 : Nonempty (CofiniteTopology ℕ) := by
  have h1037 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1037
  have h1036 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1037
    exact (inferInstance))
  exact h1036
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition475 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h1039 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h1039
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition476 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := by
  have h1038 : Nonempty (CofiniteTopology ℕ) := condition474
  let : Nonempty (CofiniteTopology ℕ) := h1038
  have h1040 : Nonempty TopologyByExample.NatTopScottSpace := condition475
  let : Nonempty TopologyByExample.NatTopScottSpace := h1040
  have h1035 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h1035
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition477 : Nonempty (sp41) := by
  have h1041 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := condition476
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h1041
  have h1034 : Nonempty (sp41) := inferInstance
  exact h1034
private theorem fact478 : ¬(T1Space (sp20)) :=
  have _h1042 : Nonempty (sp41) := condition477
  propLogic46 _ («conditional_rule.open-extension-not-t1» (X := (sp41)))
private theorem fact479 : ¬(TopologyByExample.KCSpace (sp20)) :=
  have _h1045 : Nonempty (sp41) := condition477
  propLogic46 _ («conditional_rule.open-extension-not-kc-space» (X := (sp41)))
private theorem fact480 : ¬(T2Space (sp20)) :=
  have _h1048 : Nonempty (sp41) := condition477
  propLogic46 _ («conditional_rule.open-extension-not-t2» (X := (sp41)))
private theorem fact481 : TopologyByExample.DSpace (sp20) :=
  propLogic45 _ _ fact380 («conditional_rule.open-extension-d-space» (X := (sp41)))
private theorem fact482 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic43 _ _ fact381 («conditional_rule.open-extension-well-filtered» (X := (sp41)))
private theorem fact483 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic43 _ _ fact382 («conditional_rule.open-extension-sober» (X := (sp41)))
private theorem fact484 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic43 _ _ fact383 («conditional_rule.open-extension-alexandrov» (X := (sp41)))
private theorem fact485 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic43 _ _ fact384 («conditional_rule.open-extension-scott» (X := (sp41)))
private theorem fact486 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic43 _ _ fact385 («conditional_rule.open-extension-b-space» (X := (sp41)))
private theorem fact487 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic43 _ _ fact386 («conditional_rule.open-extension-c-space» (X := (sp41)))
private theorem fact488 : ¬(TopologyByExample.CoreCompactSpace (sp20)) :=
  propLogic43 _ _ fact387 («conditional_rule.open-extension-core-compact» (X := (sp41)))
private theorem fact489 : CompactSpace (sp20) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp41)))
private theorem fact490 : ¬(LocallyCompactSpace (sp20)) :=
  propLogic43 _ _ fact389 («conditional_rule.open-extension-locally-compact» (X := (sp41)))
private theorem fact491 : ¬(PrespectralSpace (sp20)) :=
  propLogic43 _ _ fact390 («conditional_rule.open-extension-compact-open-basis» (X := (sp41)))
private theorem fact492 : TopologyByExample.CoherentSpace (sp20) :=
  propLogic45 _ _ fact391 («conditional_rule.open-extension-coherent» (X := (sp41)))
private theorem fact493 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic43 _ _ fact392 («conditional_rule.open-extension-noetherian» (X := (sp41)))
private theorem fact494 : ¬(ZeroDimensionalSpace (sp20)) :=
  have _h1077 : Nonempty (sp41) := condition477
  propLogic46 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp41)))
private theorem fact495 : ¬(Finite (sp20)) :=
  propLogic43 _ _ fact394 («conditional_rule.open-extension-finite» (X := (sp41)))
private theorem fact496 : ¬(Countable (sp20)) :=
  propLogic43 _ _ fact395 («conditional_rule.open-extension-countable» (X := (sp41)))
private theorem fact497 : FirstCountableTopology (sp20) :=
  propLogic45 _ _ fact396 («conditional_rule.open-extension-first-countable» (X := (sp41)))
private theorem fact498 : SecondCountableTopology (sp20) :=
  propLogic45 _ _ fact397 («conditional_rule.open-extension-second-countable» (X := (sp41)))
private theorem fact499 : ¬(BaireSpace (sp20)) :=
  propLogic43 _ _ fact398 («conditional_rule.open-extension-baire» (X := (sp41)))
private theorem fact500 : T0Space (sp20) :=
  propLogic45 _ _ fact399 («conditional_rule.open-extension-t0» (X := (sp41)))
private theorem fact501 : TopologyByExample.TDSpace (sp47) :=
  propLogic45 _ _ fact424 («conditional_rule.open-extension-t-d» (X := (sp64)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition502 : Nonempty (sp64) := by
  have h1095 : Nonempty (CofiniteTopology ℕ) := condition474
  let : Nonempty (CofiniteTopology ℕ) := h1095
  have h1094 : Nonempty (sp64) := inferInstance
  exact h1094
private theorem fact503 : ¬(T1Space (sp47)) :=
  have _h1096 : Nonempty (sp64) := condition502
  propLogic46 _ («conditional_rule.open-extension-not-t1» (X := (sp64)))
private theorem fact504 : ¬(TopologyByExample.KCSpace (sp47)) :=
  have _h1099 : Nonempty (sp64) := condition502
  propLogic46 _ («conditional_rule.open-extension-not-kc-space» (X := (sp64)))
private theorem fact505 : ¬(T2Space (sp47)) :=
  have _h1102 : Nonempty (sp64) := condition502
  propLogic46 _ («conditional_rule.open-extension-not-t2» (X := (sp64)))
private theorem fact506 : TopologyByExample.DSpace (sp47) :=
  propLogic45 _ _ fact428 («conditional_rule.open-extension-d-space» (X := (sp64)))
private theorem fact507 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic43 _ _ fact429 («conditional_rule.open-extension-well-filtered» (X := (sp64)))
private theorem fact508 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic43 _ _ fact430 («conditional_rule.open-extension-sober» (X := (sp64)))
private theorem fact509 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic43 _ _ fact431 («conditional_rule.open-extension-alexandrov» (X := (sp64)))
private theorem fact510 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic43 _ _ fact432 («conditional_rule.open-extension-scott» (X := (sp64)))
private theorem fact511 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic43 _ _ fact433 («conditional_rule.open-extension-b-space» (X := (sp64)))
private theorem fact512 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic43 _ _ fact434 («conditional_rule.open-extension-c-space» (X := (sp64)))
private theorem fact513 : ¬(TopologyByExample.CoreCompactSpace (sp47)) :=
  propLogic43 _ _ fact435 («conditional_rule.open-extension-core-compact» (X := (sp64)))
private theorem fact514 : CompactSpace (sp47) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp64)))
private theorem fact515 : ¬(LocallyCompactSpace (sp47)) :=
  propLogic43 _ _ fact437 («conditional_rule.open-extension-locally-compact» (X := (sp64)))
private theorem fact516 : ¬(PrespectralSpace (sp47)) :=
  propLogic43 _ _ fact438 («conditional_rule.open-extension-compact-open-basis» (X := (sp64)))
private theorem fact517 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic45 _ _ fact439 («conditional_rule.open-extension-coherent» (X := (sp64)))
private theorem fact518 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic43 _ _ fact440 («conditional_rule.open-extension-noetherian» (X := (sp64)))
private theorem fact519 : ¬(ZeroDimensionalSpace (sp47)) :=
  have _h1131 : Nonempty (sp64) := condition502
  propLogic46 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp64)))
private theorem fact520 : ¬(Finite (sp47)) :=
  propLogic43 _ _ fact442 («conditional_rule.open-extension-finite» (X := (sp64)))
private theorem fact521 : ¬(Countable (sp47)) :=
  propLogic43 _ _ fact443 («conditional_rule.open-extension-countable» (X := (sp64)))
private theorem fact522 : FirstCountableTopology (sp47) :=
  propLogic45 _ _ fact444 («conditional_rule.open-extension-first-countable» (X := (sp64)))
private theorem fact523 : SecondCountableTopology (sp47) :=
  propLogic45 _ _ fact445 («conditional_rule.open-extension-second-countable» (X := (sp64)))
private theorem fact524 : ¬(BaireSpace (sp47)) :=
  propLogic43 _ _ fact446 («conditional_rule.open-extension-baire» (X := (sp64)))
private theorem fact525 : T0Space (sp47) :=
  propLogic45 _ _ fact447 («conditional_rule.open-extension-t0» (X := (sp64)))
private theorem fact526 : PreconnectedSpace TopologyByExample.KirchSpace := inferInstance
private theorem fact527 : ¬(Subsingleton TopologyByExample.KirchSpace) :=
  have _h1148 : Nonempty TopologyByExample.KirchSpace := condition168
  propLogic1 _ _ fact166 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.KirchSpace)))
private theorem fact528 : ¬(DiscreteTopology TopologyByExample.KirchSpace) :=
  propLogic47 _ _ _ fact526 fact527 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
private theorem fact529 : ¬(AlexandrovDiscrete TopologyByExample.KirchSpace) :=
  propLogic13 _ _ _ fact132 fact528 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.KirchSpace)))
private theorem fact530 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.KirchSpace) :=
  propLogic10 _ _ _ fact133 fact529 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.KirchSpace)))
private theorem fact531 : ¬(WeaklyLocallyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic14 _ _ _ fact131 fact157 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact532 : ¬(LocallyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact531 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact533 : ¬(TopologyByExample.CSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact532 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact534 : ¬(TopologyByExample.BSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact533 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.KirchSpace)))
private theorem fact535 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.KirchSpace) :=
  propLogic9 _ _ _ fact143 fact532 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact536 : FirstCountableTopology TopologyByExample.KirchSpace := inferInstance
private theorem fact537 : ¬(CountablyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic117 _ _ _ _ fact536 fact131 fact157 (fun _ _ _ ↦ «conditional_rule.first-countable-t2-countably-compact-implies-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact538 : ¬(CompactSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact537 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact539 : ¬(PrespectralSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact532 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact540 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact538 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact541 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.KirchSpace) :=
  propLogic118 _ _ _ fact166 fact527 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X := (TopologyByExample.KirchSpace)) (h2 := h2))
private theorem fact542 : ¬(Finite TopologyByExample.KirchSpace) :=
  propLogic13 _ _ _ fact171 fact541 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (TopologyByExample.KirchSpace)))
private theorem fact543 : SecondCountableTopology TopologyByExample.KirchSpace :=
  propLogic18 _ _ _ fact162 fact536 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.KirchSpace)))
private theorem fact544 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic79 _ _ _ Shared03.fact398 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact545 : ¬(T1Space (sp14)) :=
  propLogic79 _ _ _ Shared03.fact828 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact546 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic79 _ _ _ Shared03.fact818 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact547 : ¬(T2Space (sp14)) :=
  propLogic79 _ _ _ Shared03.fact830 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact548 : ¬(TopologyByExample.DSpace (sp40)) :=
  propLogic80 _ _ _ Shared03.fact529 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact549 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic80 _ _ _ fact548 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact550 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic80 _ _ _ Shared03.fact542 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact551 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic80 _ _ _ fact550 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact552 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic80 _ _ _ Shared03.fact537 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact553 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic80 _ _ _ fact552 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact554 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic79 _ _ _ Shared03.fact399 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact555 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic80 _ _ _ Shared03.fact534 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact556 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic80 _ _ _ fact555 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact557 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic80 _ _ _ Shared03.fact512 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact558 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic80 _ _ _ fact557 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact559 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic80 _ _ _ Shared03.fact514 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact560 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic80 _ _ _ fact559 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact561 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic81 _ _ _ Shared03.fact85 Shared03.fact525 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact562 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic81 _ _ _ Shared03.fact419 fact561 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact563 : ¬(CompactSpace (sp40)) :=
  propLogic79 _ _ _ Shared03.fact81 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact564 : ¬(CompactSpace (sp14)) :=
  propLogic80 _ _ _ fact563 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact565 : LocallyCompactSpace (sp40) :=
  propLogic81 _ _ _ Shared03.fact84 Shared03.fact532 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact566 : LocallyCompactSpace (sp14) :=
  propLogic81 _ _ _ Shared03.fact406 fact565 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact567 : PrespectralSpace (sp40) :=
  propLogic81 _ _ _ Shared03.fact82 Shared03.fact521 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact568 : PrespectralSpace (sp14) :=
  propLogic81 _ _ _ Shared03.fact417 fact567 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact569 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic81 _ _ _ Shared03.fact78 Shared03.fact517 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact570 : TopologyByExample.CoherentSpace (sp14) :=
  propLogic81 _ _ _ Shared03.fact806 fact569 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact571 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic79 _ _ _ Shared03.fact94 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact572 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic80 _ _ _ fact571 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact573 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic79 _ _ _ Shared03.fact834 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact574 : ¬(Finite (sp14)) :=
  propLogic79 _ _ _ Shared03.fact817 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact575 : Countable (sp40) :=
  propLogic81 _ _ _ Shared03.fact86 Shared03.fact527 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact576 : Countable (sp14) :=
  propLogic81 _ _ _ Shared03.fact424 fact575 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact577 : FirstCountableTopology (sp40) :=
  propLogic81 _ _ _ Shared03.fact89 Shared03.fact531 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact578 : FirstCountableTopology (sp14) :=
  propLogic81 _ _ _ Shared03.fact426 fact577 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact579 : SecondCountableTopology (sp40) :=
  propLogic81 _ _ _ Shared03.fact99 Shared03.fact536 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact580 : SecondCountableTopology (sp14) :=
  propLogic81 _ _ _ Shared03.fact425 fact579 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact581 : ¬(BaireSpace (sp40)) :=
  propLogic80 _ _ _ Shared03.fact513 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact582 : ¬(BaireSpace (sp14)) :=
  propLogic80 _ _ _ fact581 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact583 : T0Space (sp40) :=
  propLogic81 _ _ _ Shared03.fact102 Shared03.fact541 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact584 : T0Space (sp14) :=
  propLogic81 _ _ _ Shared03.fact397 fact583 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact585 : TopologyByExample.TDSpace (sp40) :=
  propLogic81 _ _ _ Shared03.fact103 Shared03.fact540 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact586 : ¬(T1Space (sp40)) :=
  propLogic79 _ _ _ Shared03.fact105 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact587 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic79 _ _ _ Shared03.fact93 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact588 : ¬(T2Space (sp40)) :=
  propLogic79 _ _ _ Shared03.fact106 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact589 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic80 _ _ _ Shared03.fact509 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact590 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic79 _ _ _ Shared03.fact92 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact591 : ¬(Finite (sp40)) :=
  propLogic79 _ _ _ Shared03.fact88 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact592 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic80 _ _ _ Shared01.fact423 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact593 : ¬(T1Space (sp39)) :=
  propLogic79 _ _ _ Shared03.fact105 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact594 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic79 _ _ _ Shared03.fact93 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact595 : ¬(T2Space (sp39)) :=
  propLogic79 _ _ _ Shared03.fact106 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact596 : TopologyByExample.DSpace (sp39) :=
  propLogic81 _ _ _ Shared03.fact87 Shared01.fact413 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact597 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic80 _ _ _ Shared01.fact428 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact598 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic80 _ _ _ Shared01.fact422 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact599 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic80 _ _ _ Shared01.fact402 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact600 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic80 _ _ _ Shared01.fact420 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact601 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic80 _ _ _ Shared01.fact403 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact602 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic80 _ _ _ Shared01.fact405 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact603 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic81 _ _ _ Shared03.fact85 Shared01.fact410 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact604 : ¬(CompactSpace (sp39)) :=
  propLogic79 _ _ _ Shared03.fact81 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact605 : LocallyCompactSpace (sp39) :=
  propLogic81 _ _ _ Shared03.fact84 Shared01.fact419 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact606 : PrespectralSpace (sp39) :=
  propLogic81 _ _ _ Shared03.fact82 Shared01.fact409 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact607 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic81 _ _ _ Shared03.fact78 Shared01.fact407 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact608 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic79 _ _ _ Shared03.fact94 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact609 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic79 _ _ _ Shared03.fact92 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact610 : ¬(Finite (sp39)) :=
  propLogic79 _ _ _ Shared03.fact88 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact611 : Countable (sp39) :=
  propLogic81 _ _ _ Shared03.fact86 Shared01.fact411 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact612 : FirstCountableTopology (sp39) :=
  propLogic81 _ _ _ Shared03.fact89 Shared01.fact417 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact613 : SecondCountableTopology (sp39) :=
  propLogic81 _ _ _ Shared03.fact99 Shared01.fact421 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact614 : ¬(BaireSpace (sp39)) :=
  propLogic80 _ _ _ Shared01.fact404 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact615 : T0Space (sp39) :=
  propLogic81 _ _ _ Shared03.fact102 Shared01.fact424 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact616 : TopologyByExample.TDSpace (sp63) :=
  propLogic76 _ _ _ Shared03.fact103 Shared03.fact493 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact617 : ¬(T1Space (sp63)) :=
  propLogic70 _ _ _ Shared03.fact105 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact618 : ¬(TopologyByExample.KCSpace (sp63)) :=
  propLogic67 _ _ _ Shared02.fact559 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact619 : ¬(T2Space (sp63)) :=
  propLogic67 _ _ _ Shared02.fact571 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact620 : TopologyByExample.DSpace (sp63) :=
  propLogic76 _ _ _ Shared03.fact87 Shared03.fact472 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact621 : ¬(TopologyByExample.WellFilteredSpace (sp63)) :=
  propLogic67 _ _ _ Shared03.fact490 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact622 : ¬(TopologyByExample.SoberSpace (sp63)) :=
  propLogic67 _ _ _ Shared03.fact491 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact623 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic67 _ _ _ Shared03.fact507 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact624 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic67 _ _ _ Shared03.fact533 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact625 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic67 _ _ _ Shared03.fact511 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact626 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic67 _ _ _ Shared03.fact510 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact627 : TopologyByExample.CoreCompactSpace (sp63) :=
  propLogic76 _ _ _ Shared03.fact85 Shared03.fact466 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact628 : ¬(CompactSpace (sp63)) :=
  propLogic70 _ _ _ Shared03.fact81 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact629 : LocallyCompactSpace (sp63) :=
  propLogic76 _ _ _ Shared03.fact84 Shared03.fact465 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact630 : PrespectralSpace (sp63) :=
  propLogic76 _ _ _ Shared03.fact82 Shared03.fact462 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact631 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic76 _ _ _ Shared03.fact78 Shared01.fact67 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact632 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic70 _ _ _ Shared03.fact94 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact633 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic67 _ _ _ Shared02.fact575 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact634 : ¬(Finite (sp63)) :=
  propLogic67 _ _ _ Shared02.fact556 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact635 : Countable (sp63) :=
  propLogic76 _ _ _ Shared03.fact86 Shared03.fact449 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact636 : FirstCountableTopology (sp63) :=
  propLogic76 _ _ _ Shared03.fact89 Shared03.fact478 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact637 : SecondCountableTopology (sp63) :=
  propLogic76 _ _ _ Shared03.fact99 Shared03.fact477 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact638 : ¬(BaireSpace (sp63)) :=
  propLogic67 _ _ _ Shared03.fact453 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact639 : T0Space (sp63) :=
  propLogic76 _ _ _ Shared03.fact102 Shared03.fact496 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact640 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic79 _ _ _ Shared03.fact398 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact641 : ¬(T1Space (sp28)) :=
  propLogic79 _ _ _ Shared03.fact828 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact642 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic79 _ _ _ Shared03.fact818 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact643 : ¬(T2Space (sp28)) :=
  propLogic79 _ _ _ Shared03.fact830 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact644 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic80 _ _ _ Shared02.fact844 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact645 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic80 _ _ _ Shared02.fact857 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact646 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic80 _ _ _ Shared02.fact853 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact647 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic79 _ _ _ Shared03.fact399 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact648 : TopologyByExample.ScottTopologySpace (sp28) :=
  propLogic81 _ _ _ Shared01.fact893 Shared02.fact851 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact649 : TopologyByExample.BSpace (sp57) :=
  propLogic77 _ _ _ Shared03.fact73 Shared02.fact280 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact650 : TopologyByExample.BSpace (sp28) :=
  propLogic81 _ _ _ Shared03.fact403 fact649 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact651 : TopologyByExample.CSpace (sp57) :=
  propLogic77 _ _ _ Shared03.fact77 Shared02.fact282 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact652 : TopologyByExample.CSpace (sp28) :=
  propLogic81 _ _ _ Shared03.fact405 fact651 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact653 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic81 _ _ _ Shared03.fact419 Shared02.fact843 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact654 : ¬(CompactSpace (sp28)) :=
  propLogic80 _ _ _ Shared02.fact841 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact655 : LocallyCompactSpace (sp28) :=
  propLogic81 _ _ _ Shared03.fact406 Shared02.fact848 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact656 : PrespectralSpace (sp28) :=
  propLogic81 _ _ _ Shared03.fact417 Shared02.fact842 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact657 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic77 _ _ _ Shared03.fact78 Shared02.fact284 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact658 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic81 _ _ _ Shared03.fact806 fact657 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact659 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic80 _ _ _ Shared02.fact849 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact660 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic79 _ _ _ Shared03.fact834 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact661 : ¬(Finite (sp28)) :=
  propLogic79 _ _ _ Shared03.fact817 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact662 : Countable (sp57) :=
  propLogic77 _ _ _ Shared03.fact86 Shared03.fact526 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact663 : Countable (sp28) :=
  propLogic81 _ _ _ Shared03.fact424 fact662 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact664 : FirstCountableTopology (sp28) :=
  propLogic81 _ _ _ Shared03.fact426 Shared02.fact846 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact665 : SecondCountableTopology (sp28) :=
  propLogic81 _ _ _ Shared03.fact425 Shared02.fact852 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact666 : ¬(BaireSpace (sp28)) :=
  propLogic80 _ _ _ Shared02.fact840 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact667 : T0Space (sp28) :=
  propLogic81 _ _ _ Shared03.fact397 Shared02.fact854 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact668 : TopologyByExample.TDSpace (sp57) :=
  propLogic77 _ _ _ Shared03.fact103 Shared03.fact539 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact669 : AlexandrovDiscrete (sp57) :=
  propLogic77 _ _ _ Shared03.fact72 Shared03.fact522 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact670 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic43 _ _ fact592 («conditional_rule.open-extension-t-d» (X := (sp39)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition671 : Nonempty (sp39) := by
  have h1434 : Nonempty TopologyByExample.KhalimskyLine := condition273
  let : Nonempty TopologyByExample.KhalimskyLine := h1434
  have h1433 : Nonempty (sp39) := inferInstance
  exact h1433
private theorem fact672 : ¬(T1Space (sp16)) :=
  have _h1435 : Nonempty (sp39) := condition671
  propLogic46 _ («conditional_rule.open-extension-not-t1» (X := (sp39)))
private theorem fact673 : ¬(TopologyByExample.KCSpace (sp16)) :=
  have _h1438 : Nonempty (sp39) := condition671
  propLogic46 _ («conditional_rule.open-extension-not-kc-space» (X := (sp39)))
private theorem fact674 : ¬(T2Space (sp16)) :=
  have _h1441 : Nonempty (sp39) := condition671
  propLogic46 _ («conditional_rule.open-extension-not-t2» (X := (sp39)))
private theorem fact675 : TopologyByExample.DSpace (sp16) :=
  propLogic45 _ _ fact596 («conditional_rule.open-extension-d-space» (X := (sp39)))
private theorem fact676 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic43 _ _ fact597 («conditional_rule.open-extension-well-filtered» (X := (sp39)))
private theorem fact677 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic43 _ _ fact598 («conditional_rule.open-extension-sober» (X := (sp39)))
private theorem fact678 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic43 _ _ fact599 («conditional_rule.open-extension-alexandrov» (X := (sp39)))
private theorem fact679 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic43 _ _ fact600 («conditional_rule.open-extension-scott» (X := (sp39)))
private theorem fact680 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic43 _ _ fact601 («conditional_rule.open-extension-b-space» (X := (sp39)))
private theorem fact681 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic43 _ _ fact602 («conditional_rule.open-extension-c-space» (X := (sp39)))
private theorem fact682 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic45 _ _ fact603 («conditional_rule.open-extension-core-compact» (X := (sp39)))
private theorem fact683 : CompactSpace (sp16) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp39)))
private theorem fact684 : LocallyCompactSpace (sp16) :=
  propLogic45 _ _ fact605 («conditional_rule.open-extension-locally-compact» (X := (sp39)))
private theorem fact685 : PrespectralSpace (sp16) :=
  propLogic45 _ _ fact606 («conditional_rule.open-extension-compact-open-basis» (X := (sp39)))
private theorem fact686 : TopologyByExample.CoherentSpace (sp16) :=
  propLogic45 _ _ fact607 («conditional_rule.open-extension-coherent» (X := (sp39)))
private theorem fact687 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic43 _ _ fact608 («conditional_rule.open-extension-noetherian» (X := (sp39)))
private theorem fact688 : ¬(ZeroDimensionalSpace (sp16)) :=
  have _h1470 : Nonempty (sp39) := condition671
  propLogic46 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp39)))
private theorem fact689 : ¬(Finite (sp16)) :=
  propLogic43 _ _ fact610 («conditional_rule.open-extension-finite» (X := (sp39)))
private theorem fact690 : Countable (sp16) :=
  propLogic45 _ _ fact611 («conditional_rule.open-extension-countable» (X := (sp39)))
private theorem fact691 : FirstCountableTopology (sp16) :=
  propLogic45 _ _ fact612 («conditional_rule.open-extension-first-countable» (X := (sp39)))
private theorem fact692 : SecondCountableTopology (sp16) :=
  propLogic45 _ _ fact613 («conditional_rule.open-extension-second-countable» (X := (sp39)))
private theorem fact693 : ¬(BaireSpace (sp16)) :=
  propLogic43 _ _ fact614 («conditional_rule.open-extension-baire» (X := (sp39)))
private theorem fact694 : T0Space (sp16) :=
  propLogic45 _ _ fact615 («conditional_rule.open-extension-t0» (X := (sp39)))
private theorem fact695 : TopologyByExample.TDSpace (sp44) :=
  propLogic45 _ _ fact616 («conditional_rule.open-extension-t-d» (X := (sp63)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition696 : Nonempty (sp63) := by
  have h1488 : Nonempty TopologyByExample.KhalimskyLine := condition273
  let : Nonempty TopologyByExample.KhalimskyLine := h1488
  have h1487 : Nonempty (sp63) := inferInstance
  exact h1487
private theorem fact697 : ¬(T1Space (sp44)) :=
  have _h1489 : Nonempty (sp63) := condition696
  propLogic46 _ («conditional_rule.open-extension-not-t1» (X := (sp63)))
private theorem fact698 : ¬(TopologyByExample.KCSpace (sp44)) :=
  have _h1492 : Nonempty (sp63) := condition696
  propLogic46 _ («conditional_rule.open-extension-not-kc-space» (X := (sp63)))
private theorem fact699 : ¬(T2Space (sp44)) :=
  have _h1495 : Nonempty (sp63) := condition696
  propLogic46 _ («conditional_rule.open-extension-not-t2» (X := (sp63)))
private theorem fact700 : TopologyByExample.DSpace (sp44) :=
  propLogic45 _ _ fact620 («conditional_rule.open-extension-d-space» (X := (sp63)))
private theorem fact701 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic43 _ _ fact621 («conditional_rule.open-extension-well-filtered» (X := (sp63)))
private theorem fact702 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic43 _ _ fact622 («conditional_rule.open-extension-sober» (X := (sp63)))
private theorem fact703 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic43 _ _ fact623 («conditional_rule.open-extension-alexandrov» (X := (sp63)))
private theorem fact704 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic43 _ _ fact624 («conditional_rule.open-extension-scott» (X := (sp63)))
private theorem fact705 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic43 _ _ fact625 («conditional_rule.open-extension-b-space» (X := (sp63)))
private theorem fact706 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic43 _ _ fact626 («conditional_rule.open-extension-c-space» (X := (sp63)))
private theorem fact707 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic45 _ _ fact627 («conditional_rule.open-extension-core-compact» (X := (sp63)))
private theorem fact708 : CompactSpace (sp44) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp63)))
private theorem fact709 : LocallyCompactSpace (sp44) :=
  propLogic45 _ _ fact629 («conditional_rule.open-extension-locally-compact» (X := (sp63)))
private theorem fact710 : PrespectralSpace (sp44) :=
  propLogic45 _ _ fact630 («conditional_rule.open-extension-compact-open-basis» (X := (sp63)))
private theorem fact711 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic45 _ _ fact631 («conditional_rule.open-extension-coherent» (X := (sp63)))
private theorem fact712 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic43 _ _ fact632 («conditional_rule.open-extension-noetherian» (X := (sp63)))
private theorem fact713 : ¬(ZeroDimensionalSpace (sp44)) :=
  have _h1524 : Nonempty (sp63) := condition696
  propLogic46 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp63)))
private theorem fact714 : ¬(Finite (sp44)) :=
  propLogic43 _ _ fact634 («conditional_rule.open-extension-finite» (X := (sp63)))
private theorem fact715 : Countable (sp44) :=
  propLogic45 _ _ fact635 («conditional_rule.open-extension-countable» (X := (sp63)))
private theorem fact716 : FirstCountableTopology (sp44) :=
  propLogic45 _ _ fact636 («conditional_rule.open-extension-first-countable» (X := (sp63)))
private theorem fact717 : SecondCountableTopology (sp44) :=
  propLogic45 _ _ fact637 («conditional_rule.open-extension-second-countable» (X := (sp63)))
private theorem fact718 : ¬(BaireSpace (sp44)) :=
  propLogic43 _ _ fact638 («conditional_rule.open-extension-baire» (X := (sp63)))
private theorem fact719 : T0Space (sp44) :=
  propLogic45 _ _ fact639 («conditional_rule.open-extension-t0» (X := (sp63)))
private theorem fact720 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic43 _ _ fact640 («conditional_rule.open-extension-t-d» (X := (sp28)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition721 : Nonempty (sp28) := by
  have h1542 : Nonempty TopologyByExample.NatTopScottSpace := condition475
  let : Nonempty TopologyByExample.NatTopScottSpace := h1542
  have h1541 : Nonempty (sp28) := inferInstance
  exact h1541
private theorem fact722 : ¬(T1Space (sp7)) :=
  have _h1543 : Nonempty (sp28) := condition721
  propLogic46 _ («conditional_rule.open-extension-not-t1» (X := (sp28)))
private theorem fact723 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have _h1546 : Nonempty (sp28) := condition721
  propLogic46 _ («conditional_rule.open-extension-not-kc-space» (X := (sp28)))
private theorem fact724 : ¬(T2Space (sp7)) :=
  have _h1549 : Nonempty (sp28) := condition721
  propLogic46 _ («conditional_rule.open-extension-not-t2» (X := (sp28)))
private theorem fact725 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic43 _ _ fact644 («conditional_rule.open-extension-d-space» (X := (sp28)))
private theorem fact726 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic43 _ _ fact645 («conditional_rule.open-extension-well-filtered» (X := (sp28)))
private theorem fact727 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic43 _ _ fact646 («conditional_rule.open-extension-sober» (X := (sp28)))
private theorem fact728 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic43 _ _ fact647 («conditional_rule.open-extension-alexandrov» (X := (sp28)))
private theorem fact729 : TopologyByExample.ScottTopologySpace (sp7) :=
  propLogic45 _ _ fact648 («conditional_rule.open-extension-scott» (X := (sp28)))
private theorem fact730 : TopologyByExample.BSpace (sp7) :=
  propLogic45 _ _ fact650 («conditional_rule.open-extension-b-space» (X := (sp28)))
private theorem fact731 : TopologyByExample.CSpace (sp7) :=
  propLogic45 _ _ fact652 («conditional_rule.open-extension-c-space» (X := (sp28)))
private theorem fact732 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic45 _ _ fact653 («conditional_rule.open-extension-core-compact» (X := (sp28)))
private theorem fact733 : CompactSpace (sp7) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp28)))
private theorem fact734 : LocallyCompactSpace (sp7) :=
  propLogic45 _ _ fact655 («conditional_rule.open-extension-locally-compact» (X := (sp28)))
private theorem fact735 : PrespectralSpace (sp7) :=
  propLogic45 _ _ fact656 («conditional_rule.open-extension-compact-open-basis» (X := (sp28)))
private theorem fact736 : TopologyByExample.CoherentSpace (sp7) :=
  propLogic45 _ _ fact658 («conditional_rule.open-extension-coherent» (X := (sp28)))
private theorem fact737 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic43 _ _ fact659 («conditional_rule.open-extension-noetherian» (X := (sp28)))
private theorem fact738 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h1578 : Nonempty (sp28) := condition721
  propLogic46 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp28)))
private theorem fact739 : ¬(Finite (sp7)) :=
  propLogic43 _ _ fact661 («conditional_rule.open-extension-finite» (X := (sp28)))
private theorem fact740 : Countable (sp7) :=
  propLogic45 _ _ fact663 («conditional_rule.open-extension-countable» (X := (sp28)))
private theorem fact741 : FirstCountableTopology (sp7) :=
  propLogic45 _ _ fact664 («conditional_rule.open-extension-first-countable» (X := (sp28)))
private theorem fact742 : SecondCountableTopology (sp7) :=
  propLogic45 _ _ fact665 («conditional_rule.open-extension-second-countable» (X := (sp28)))
private theorem fact743 : ¬(BaireSpace (sp7)) :=
  propLogic43 _ _ fact666 («conditional_rule.open-extension-baire» (X := (sp28)))
private theorem fact744 : T0Space (sp7) :=
  propLogic45 _ _ fact667 («conditional_rule.open-extension-t0» (X := (sp28)))
private theorem fact745 : TopologyByExample.TDSpace (sp34) :=
  propLogic45 _ _ fact668 («conditional_rule.open-extension-t-d» (X := (sp57)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition746 : Nonempty (sp57) := by
  have h1596 : Nonempty TopologyByExample.KhalimskyLine := condition273
  let : Nonempty TopologyByExample.KhalimskyLine := h1596
  have h1595 : Nonempty (sp57) := inferInstance
  exact h1595
private theorem fact747 : ¬(T1Space (sp34)) :=
  have _h1597 : Nonempty (sp57) := condition746
  propLogic46 _ («conditional_rule.open-extension-not-t1» (X := (sp57)))
private theorem fact748 : ¬(TopologyByExample.KCSpace (sp34)) :=
  have _h1600 : Nonempty (sp57) := condition746
  propLogic46 _ («conditional_rule.open-extension-not-kc-space» (X := (sp57)))
private theorem fact749 : ¬(T2Space (sp34)) :=
  have _h1603 : Nonempty (sp57) := condition746
  propLogic46 _ («conditional_rule.open-extension-not-t2» (X := (sp57)))
private theorem fact750 : ¬(TopologyByExample.DSpace (sp34)) :=
  propLogic43 _ _ Shared02.fact844 («conditional_rule.open-extension-d-space» (X := (sp57)))
private theorem fact751 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic43 _ _ Shared02.fact857 («conditional_rule.open-extension-well-filtered» (X := (sp57)))
private theorem fact752 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic43 _ _ Shared02.fact853 («conditional_rule.open-extension-sober» (X := (sp57)))
private theorem fact753 : AlexandrovDiscrete (sp34) :=
  propLogic45 _ _ fact669 («conditional_rule.open-extension-alexandrov» (X := (sp57)))
private theorem fact754 : TopologyByExample.ScottTopologySpace (sp34) :=
  propLogic45 _ _ Shared02.fact851 («conditional_rule.open-extension-scott» (X := (sp57)))
private theorem fact755 : TopologyByExample.BSpace (sp34) :=
  propLogic45 _ _ fact649 («conditional_rule.open-extension-b-space» (X := (sp57)))
private theorem fact756 : TopologyByExample.CSpace (sp34) :=
  propLogic45 _ _ fact651 («conditional_rule.open-extension-c-space» (X := (sp57)))
private theorem fact757 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic45 _ _ Shared02.fact843 («conditional_rule.open-extension-core-compact» (X := (sp57)))
private theorem fact758 : CompactSpace (sp34) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp57)))
private theorem fact759 : LocallyCompactSpace (sp34) :=
  propLogic45 _ _ Shared02.fact848 («conditional_rule.open-extension-locally-compact» (X := (sp57)))
private theorem fact760 : PrespectralSpace (sp34) :=
  propLogic45 _ _ Shared02.fact842 («conditional_rule.open-extension-compact-open-basis» (X := (sp57)))
private theorem fact761 : TopologyByExample.CoherentSpace (sp34) :=
  propLogic45 _ _ fact657 («conditional_rule.open-extension-coherent» (X := (sp57)))
private theorem fact762 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic43 _ _ Shared02.fact849 («conditional_rule.open-extension-noetherian» (X := (sp57)))
private theorem fact763 : ¬(ZeroDimensionalSpace (sp34)) :=
  have _h1632 : Nonempty (sp57) := condition746
  propLogic46 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp57)))
private theorem fact764 : ¬(Finite (sp34)) :=
  propLogic43 _ _ Shared02.fact845 («conditional_rule.open-extension-finite» (X := (sp57)))
private theorem fact765 : Countable (sp34) :=
  propLogic45 _ _ fact662 («conditional_rule.open-extension-countable» (X := (sp57)))
private theorem fact766 : FirstCountableTopology (sp34) :=
  propLogic45 _ _ Shared02.fact846 («conditional_rule.open-extension-first-countable» (X := (sp57)))
private theorem fact767 : SecondCountableTopology (sp34) :=
  propLogic45 _ _ Shared02.fact852 («conditional_rule.open-extension-second-countable» (X := (sp57)))
private theorem fact768 : ¬(BaireSpace (sp34)) :=
  propLogic43 _ _ Shared02.fact840 («conditional_rule.open-extension-baire» (X := (sp57)))
private theorem fact769 : T0Space (sp34) :=
  propLogic45 _ _ Shared02.fact854 («conditional_rule.open-extension-t0» (X := (sp57)))
private theorem fact770 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic43 _ _ fact2 («conditional_rule.closed-extension-t-d» (X := (sp56)))
private theorem fact771 : ¬(T1Space (sp29)) :=
  have _h1649 : Nonempty (sp56) := condition57
  propLogic46 _ («conditional_rule.closed-extension-not-t1» (X := (sp56)))
private theorem fact772 : ¬(TopologyByExample.KCSpace (sp29)) :=
  have _h1652 : Nonempty (sp56) := condition57
  propLogic46 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp56)))
private theorem fact773 : ¬(T2Space (sp29)) :=
  have _h1655 : Nonempty (sp56) := condition57
  propLogic46 _ («conditional_rule.closed-extension-not-t2» (X := (sp56)))
private theorem fact774 : TopologyByExample.DSpace (sp29) :=
  propLogic45 _ _ fact6 («conditional_rule.closed-extension-d-space» (X := (sp56)))
private theorem fact775 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic43 _ _ fact7 («conditional_rule.closed-extension-well-filtered» (X := (sp56)))
private theorem fact776 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic43 _ _ fact8 («conditional_rule.closed-extension-sober» (X := (sp56)))
private theorem fact777 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic95 _ _ fact9 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp56)))
private theorem fact778 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic96 _ _ _ fact10 («conditional_rule.closed-extension-scott» (X := (sp56)))
private theorem fact779 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic43 _ _ fact11 («conditional_rule.closed-extension-b-space» (X := (sp56)))
private theorem fact780 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic43 _ _ fact12 («conditional_rule.closed-extension-c-space» (X := (sp56)))
private theorem fact781 : ¬(TopologyByExample.CoreCompactSpace (sp29)) :=
  propLogic43 _ _ fact13 («conditional_rule.closed-extension-core-compact» (X := (sp56)))
private theorem fact782 : ¬(CompactSpace (sp29)) :=
  propLogic43 _ _ fact14 («conditional_rule.closed-extension-compact» (X := (sp56)))
private theorem fact783 : ¬(LocallyCompactSpace (sp29)) :=
  propLogic43 _ _ fact15 («conditional_rule.closed-extension-locally-compact» (X := (sp56)))
private theorem fact784 : ¬(PrespectralSpace (sp29)) :=
  propLogic43 _ _ fact16 («conditional_rule.closed-extension-compact-open-basis» (X := (sp56)))
private theorem fact785 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic43 _ _ fact17 («conditional_rule.closed-extension-coherent» (X := (sp56)))
private theorem fact786 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic43 _ _ fact18 («conditional_rule.closed-extension-noetherian» (X := (sp56)))
private theorem fact787 : ¬(ZeroDimensionalSpace (sp29)) :=
  have _h1684 : Nonempty (sp56) := condition57
  propLogic46 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp56)))
private theorem fact788 : ¬(Finite (sp29)) :=
  propLogic43 _ _ fact20 («conditional_rule.closed-extension-finite» (X := (sp56)))
private theorem fact789 : ¬(Countable (sp29)) :=
  propLogic43 _ _ fact21 («conditional_rule.closed-extension-countable» (X := (sp56)))
private theorem fact790 : ¬(FirstCountableTopology (sp29)) :=
  propLogic43 _ _ fact22 («conditional_rule.closed-extension-first-countable» (X := (sp56)))
private theorem fact791 : ¬(SecondCountableTopology (sp29)) :=
  propLogic43 _ _ fact23 («conditional_rule.closed-extension-second-countable» (X := (sp56)))
private theorem fact792 : BaireSpace (sp29) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp56)))
private theorem fact793 : T0Space (sp29) :=
  propLogic45 _ _ fact25 («conditional_rule.closed-extension-t0» (X := (sp56)))
private theorem fact794 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic38 _ _ fact56 («conditional_rule.closed-extension-t-d» (X := (sp33)))
private theorem fact795 : ¬(T1Space (sp10)) :=
  propLogic1 _ _ fact794 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp10)))
private theorem fact796 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic38 _ _ fact72 («conditional_rule.closed-extension-coherent» (X := (sp33)))
private theorem fact797 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic1 _ _ fact796 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp10)))
private theorem fact798 : TopologyByExample.PathPreconnectedSpace (sp10) :=
  propLogic33 _ («conditional_rule.closed-extension-path-connected» (X := (sp33)))
private theorem fact799 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp33)) :=
  have _h1711 : Nonempty (sp56) := condition57
  propLogic46 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp56)))
private theorem fact800 : ¬(TopologyByExample.ArcConnectedSpace (sp10)) :=
  propLogic40 _ _ fact799 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp33)))
private theorem fact801 : ¬(T2Space (sp10)) :=
  propLogic19 _ _ _ fact798 fact800 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp10)))
private theorem fact802 : TopologyByExample.DSpace (sp10) :=
  propLogic37 _ _ fact61 («conditional_rule.closed-extension-d-space» (X := (sp33)))
private theorem fact803 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic38 _ _ fact62 («conditional_rule.closed-extension-well-filtered» (X := (sp33)))
private theorem fact804 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic38 _ _ fact63 («conditional_rule.closed-extension-sober» (X := (sp33)))
private theorem fact805 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic40 _ _ fact64 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp33)))
private theorem fact806 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic97 _ _ _ fact65 («conditional_rule.closed-extension-scott» (X := (sp33)))
private theorem fact807 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic38 _ _ fact66 («conditional_rule.closed-extension-b-space» (X := (sp33)))
private theorem fact808 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic38 _ _ fact67 («conditional_rule.closed-extension-c-space» (X := (sp33)))
private theorem fact809 : ¬(TopologyByExample.CoreCompactSpace (sp10)) :=
  propLogic38 _ _ fact68 («conditional_rule.closed-extension-core-compact» (X := (sp33)))
private theorem fact810 : CompactSpace (sp10) :=
  propLogic37 _ _ fact69 («conditional_rule.closed-extension-compact» (X := (sp33)))
private theorem fact811 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic38 _ _ fact70 («conditional_rule.closed-extension-locally-compact» (X := (sp33)))
private theorem fact812 : ¬(PrespectralSpace (sp10)) :=
  propLogic38 _ _ fact71 («conditional_rule.closed-extension-compact-open-basis» (X := (sp33)))
private theorem fact813 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic38 _ _ fact73 («conditional_rule.closed-extension-noetherian» (X := (sp33)))
private theorem fact814 : LocallyPathConnectedSpace (sp10) :=
  propLogic33 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp33)))
private theorem fact815 : LocallyConnectedSpace (sp10) :=
  propLogic3 _ _ fact814 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp10)))
private theorem fact816 : CountablyCompactSpace (sp33) :=
  propLogic33 _ («conditional_rule.open-extension-countably-compact» (X := (sp56)))
private theorem fact817 : CountablyCompactSpace (sp10) :=
  propLogic37 _ _ fact816 («conditional_rule.closed-extension-countably-compact» (X := (sp33)))
private theorem fact818 : ¬(FirstCountableTopology (sp10)) :=
  propLogic38 _ _ fact77 («conditional_rule.closed-extension-first-countable» (X := (sp33)))
private theorem fact819 : ¬(PerfectlyNormalSpace (sp10)) :=
  propLogic11 _ _ _ fact817 fact818 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp10)))
private theorem fact820 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic11 _ _ _ fact815 fact819 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp10)))
private theorem fact821 : ¬(Finite (sp10)) :=
  propLogic38 _ _ fact75 («conditional_rule.closed-extension-finite» (X := (sp33)))
private theorem fact822 : ¬(Countable (sp10)) :=
  propLogic38 _ _ fact76 («conditional_rule.closed-extension-countable» (X := (sp33)))
private theorem fact823 : ¬(SecondCountableTopology (sp10)) :=
  propLogic38 _ _ fact78 («conditional_rule.closed-extension-second-countable» (X := (sp33)))
private theorem fact824 : BaireSpace (sp10) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp33)))
private theorem fact825 : T0Space (sp10) :=
  propLogic37 _ _ fact80 («conditional_rule.closed-extension-t0» (X := (sp33)))
private theorem fact826 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic43 _ _ fact81 («conditional_rule.closed-extension-t-d» (X := (sp19)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition827 : Nonempty TopologyByExample.SpecRealSpace := by
  have h1767 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  exact h1767
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition828 : Nonempty (sp19) := by
  have h1768 : Nonempty TopologyByExample.SpecRealSpace := condition827
  let : Nonempty TopologyByExample.SpecRealSpace := h1768
  have h1766 : Nonempty (sp19) := inferInstance
  exact h1766
private theorem fact829 : ¬(T1Space (sp3)) :=
  have _h1769 : Nonempty (sp19) := condition828
  propLogic46 _ («conditional_rule.closed-extension-not-t1» (X := (sp19)))
private theorem fact830 : ¬(TopologyByExample.KCSpace (sp3)) :=
  have _h1772 : Nonempty (sp19) := condition828
  propLogic46 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp19)))
private theorem fact831 : ¬(T2Space (sp3)) :=
  have _h1775 : Nonempty (sp19) := condition828
  propLogic46 _ («conditional_rule.closed-extension-not-t2» (X := (sp19)))
private theorem fact832 : TopologyByExample.DSpace (sp3) :=
  propLogic45 _ _ fact90 («conditional_rule.closed-extension-d-space» (X := (sp19)))
private theorem fact833 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic43 _ _ fact92 («conditional_rule.closed-extension-well-filtered» (X := (sp19)))
private theorem fact834 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic43 _ _ fact94 («conditional_rule.closed-extension-sober» (X := (sp19)))
private theorem fact835 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic95 _ _ fact96 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp19)))
private theorem fact836 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic96 _ _ _ fact98 («conditional_rule.closed-extension-scott» (X := (sp19)))
private theorem fact837 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic43 _ _ fact100 («conditional_rule.closed-extension-b-space» (X := (sp19)))
private theorem fact838 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic43 _ _ fact102 («conditional_rule.closed-extension-c-space» (X := (sp19)))
private theorem fact839 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic45 _ _ fact104 («conditional_rule.closed-extension-core-compact» (X := (sp19)))
private theorem fact840 : ¬(CompactSpace (sp3)) :=
  propLogic43 _ _ fact106 («conditional_rule.closed-extension-compact» (X := (sp19)))
private theorem fact841 : LocallyCompactSpace (sp3) :=
  propLogic45 _ _ fact108 («conditional_rule.closed-extension-locally-compact» (X := (sp19)))
private theorem fact842 : ¬(PrespectralSpace (sp3)) :=
  propLogic43 _ _ fact110 («conditional_rule.closed-extension-compact-open-basis» (X := (sp19)))
private theorem fact843 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic43 _ _ fact112 («conditional_rule.closed-extension-coherent» (X := (sp19)))
private theorem fact844 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic43 _ _ fact114 («conditional_rule.closed-extension-noetherian» (X := (sp19)))
private theorem fact845 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h1804 : Nonempty (sp19) := condition828
  propLogic46 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp19)))
private theorem fact846 : ¬(Finite (sp3)) :=
  propLogic43 _ _ fact118 («conditional_rule.closed-extension-finite» (X := (sp19)))
private theorem fact847 : ¬(Countable (sp3)) :=
  propLogic43 _ _ fact120 («conditional_rule.closed-extension-countable» (X := (sp19)))
private theorem fact848 : ¬(FirstCountableTopology (sp3)) :=
  propLogic43 _ _ fact122 («conditional_rule.closed-extension-first-countable» (X := (sp19)))
private theorem fact849 : ¬(SecondCountableTopology (sp3)) :=
  propLogic43 _ _ fact124 («conditional_rule.closed-extension-second-countable» (X := (sp19)))
private theorem fact850 : BaireSpace (sp3) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp19)))
private theorem fact851 : T0Space (sp3) :=
  propLogic45 _ _ fact128 («conditional_rule.closed-extension-t0» (X := (sp19)))
private theorem fact852 : ¬(TopologyByExample.TDSpace (sp51)) :=
  have _h1819 : Nonempty (sp66) := condition83
  have _h1820 : Nonempty TopologyByExample.SpecRealSpace := condition827
  propLogic61 _ _ _ Shared02.fact515 («conditional_rule.product-t-d» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact853 : ¬(T1Space (sp51)) :=
  have _h1823 : Nonempty (sp66) := condition83
  have _h1824 : Nonempty TopologyByExample.SpecRealSpace := condition827
  propLogic61 _ _ _ Shared02.fact569 («conditional_rule.product-t1» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact854 : ¬(TopologyByExample.KCSpace (sp51)) :=
  have _h1827 : Nonempty (sp66) := condition83
  have _h1828 : Nonempty TopologyByExample.SpecRealSpace := condition827
  propLogic55 _ _ _ Shared01.fact469 («conditional_rule.product-kc-space-factors» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact855 : ¬(T2Space (sp51)) :=
  have _h1831 : Nonempty (sp66) := condition83
  have _h1832 : Nonempty TopologyByExample.SpecRealSpace := condition827
  propLogic56 _ _ _ Shared01.fact483 («conditional_rule.product-t2» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact856 : TopologyByExample.DSpace (sp51) :=
  propLogic26 _ _ _ Shared00.fact202 Shared02.fact552 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact857 : TopologyByExample.SoberSpace (sp51) :=
  propLogic26 _ _ _ Shared00.fact207 Shared02.fact491 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact858 : TopologyByExample.WellFilteredSpace (sp51) :=
  propLogic4 _ _ fact857 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp51)))
private theorem fact859 : ¬(AlexandrovDiscrete (sp51)) :=
  have _h1841 : Nonempty (sp66) := condition83
  have _h1842 : Nonempty TopologyByExample.SpecRealSpace := condition827
  propLogic56 _ _ _ Shared00.fact186 («conditional_rule.product-alexandrov» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact860 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  have _h1845 : Nonempty (sp66) := condition83
  have _h1846 : Nonempty TopologyByExample.SpecRealSpace := condition827
  propLogic58 _ _ _ _ _ Shared00.fact206 («conditional_rule.product-scott-transfers» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact861 : ¬(TopologyByExample.BSpace (sp51)) :=
  have _h1849 : Nonempty (sp66) := condition83
  have _h1850 : Nonempty TopologyByExample.SpecRealSpace := condition827
  propLogic56 _ _ _ Shared00.fact185 («conditional_rule.product-b-space» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact862 : ¬(TopologyByExample.CSpace (sp51)) :=
  have _h1853 : Nonempty (sp66) := condition83
  have _h1854 : Nonempty TopologyByExample.SpecRealSpace := condition827
  propLogic56 _ _ _ Shared00.fact191 («conditional_rule.product-c-space» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact863 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic26 _ _ _ Shared01.fact466 Shared02.fact500 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact864 : ¬(CompactSpace (sp51)) :=
  have _h1859 : Nonempty (sp66) := condition83
  have _h1860 : Nonempty TopologyByExample.SpecRealSpace := condition827
  propLogic56 _ _ _ Shared01.fact463 («conditional_rule.product-compact» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact865 : LocallyCompactSpace (sp51) :=
  propLogic26 _ _ _ Shared01.fact465 Shared02.fact490 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact866 : ¬(PrespectralSpace (sp51)) :=
  have _h1865 : Nonempty (sp66) := condition83
  have _h1866 : Nonempty TopologyByExample.SpecRealSpace := condition827
  propLogic56 _ _ _ Shared00.fact184 («conditional_rule.product-compact-open-basis» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact867 : ¬(TopologyByExample.CoherentSpace (sp51)) :=
  have _h1869 : Nonempty (sp66) := condition83
  have _h1870 : Nonempty TopologyByExample.SpecRealSpace := condition827
  propLogic60 _ _ _ _ _ Shared01.fact459 («conditional_rule.product-coherent-transfers» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact868 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  have _h1873 : Nonempty (sp66) := condition83
  have _h1874 : Nonempty TopologyByExample.SpecRealSpace := condition827
  propLogic56 _ _ _ Shared00.fact203 («conditional_rule.product-noetherian» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact869 : ¬(ZeroDimensionalSpace (sp51)) :=
  have _h1877 : Nonempty (sp66) := condition83
  have _h1878 : Nonempty TopologyByExample.SpecRealSpace := condition827
  propLogic56 _ _ _ Shared00.fact210 («conditional_rule.product-zero-dimensional» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact870 : ¬(Finite (sp51)) :=
  have _h1881 : Nonempty (sp66) := condition83
  have _h1882 : Nonempty TopologyByExample.SpecRealSpace := condition827
  propLogic56 _ _ _ Shared00.fact204 («conditional_rule.product-finite» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact871 : ¬(Countable (sp51)) :=
  have _h1885 : Nonempty (sp66) := condition83
  have _h1886 : Nonempty TopologyByExample.SpecRealSpace := condition827
  propLogic56 _ _ _ Shared00.fact201 («conditional_rule.product-countable» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact872 : ¬(FirstCountableTopology (sp51)) :=
  have _h1889 : Nonempty (sp66) := condition83
  propLogic40 _ _ Shared02.fact481 («conditional_rule.product-first-countable-second-factor» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact873 : ¬(SecondCountableTopology (sp51)) :=
  have _h1892 : Nonempty (sp66) := condition83
  propLogic40 _ _ Shared02.fact564 («conditional_rule.product-second-countable-second-factor» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact874 : BaireSpace (sp51) :=
  have _h1895 : Nonempty (sp66) := condition83
  have _h1896 : Nonempty TopologyByExample.SpecRealSpace := condition827
  propLogic59 _ _ _ _ _ _ _ Shared00.fact188 Shared02.fact490 Shared02.fact492 («conditional_rule.product-baire-transfers» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact875 : T0Space (sp51) :=
  propLogic26 _ _ _ Shared01.fact478 Shared02.fact517 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact876 : TopologyByExample.TDSpace (sp54) :=
  propLogic45 _ _ Shared02.fact214 («conditional_rule.open-extension-t-d» (X := (sp65)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition877 : Nonempty (sp65) := by
  have h1903 : Nonempty (sp65) := inferInstance
  exact h1903
private theorem fact878 : ¬(T1Space (sp54)) :=
  have _h1904 : Nonempty (sp65) := condition877
  propLogic46 _ («conditional_rule.open-extension-not-t1» (X := (sp65)))
private theorem fact879 : ¬(TopologyByExample.KCSpace (sp54)) :=
  have _h1907 : Nonempty (sp65) := condition877
  propLogic46 _ («conditional_rule.open-extension-not-kc-space» (X := (sp65)))
private theorem fact880 : ¬(T2Space (sp54)) :=
  have _h1910 : Nonempty (sp65) := condition877
  propLogic46 _ («conditional_rule.open-extension-not-t2» (X := (sp65)))
private theorem fact881 : TopologyByExample.DSpace (sp54) :=
  propLogic45 _ _ Shared02.fact225 («conditional_rule.open-extension-d-space» (X := (sp65)))
private theorem fact882 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic42 _ _ _ _ _ _ _ _ _ _ Shared03.fact344 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact883 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic45 _ _ fact882 («conditional_rule.open-extension-well-filtered» (X := (sp65)))
private theorem fact884 : TopologyByExample.SoberSpace (sp54) :=
  propLogic45 _ _ Shared02.fact239 («conditional_rule.open-extension-sober» (X := (sp65)))
private theorem fact885 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic43 _ _ Shared02.fact195 («conditional_rule.open-extension-alexandrov» (X := (sp65)))
private theorem fact886 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic43 _ _ Shared02.fact236 («conditional_rule.open-extension-scott» (X := (sp65)))
private theorem fact887 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic43 _ _ Shared02.fact207 («conditional_rule.open-extension-b-space» (X := (sp65)))
private theorem fact888 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic43 _ _ Shared02.fact215 («conditional_rule.open-extension-c-space» (X := (sp65)))
private theorem fact889 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic45 _ _ Shared02.fact220 («conditional_rule.open-extension-core-compact» (X := (sp65)))
private theorem fact890 : CompactSpace (sp54) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp65)))
private theorem fact891 : LocallyCompactSpace (sp54) :=
  propLogic45 _ _ Shared02.fact219 («conditional_rule.open-extension-locally-compact» (X := (sp65)))
private theorem fact892 : ¬(PrespectralSpace (sp54)) :=
  propLogic43 _ _ Shared02.fact206 («conditional_rule.open-extension-compact-open-basis» (X := (sp65)))
private theorem fact893 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic32 _ _ _ _ _ _ _ _ _ _ Shared03.fact344 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact894 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic45 _ _ fact893 («conditional_rule.open-extension-coherent» (X := (sp65)))
private theorem fact895 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic43 _ _ Shared02.fact235 («conditional_rule.open-extension-noetherian» (X := (sp65)))
private theorem fact896 : ¬(ZeroDimensionalSpace (sp54)) :=
  have _h1943 : Nonempty (sp65) := condition877
  propLogic46 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp65)))
private theorem fact897 : ¬(Finite (sp54)) :=
  propLogic43 _ _ Shared02.fact229 («conditional_rule.open-extension-finite» (X := (sp65)))
private theorem fact898 : ¬(Countable (sp54)) :=
  propLogic43 _ _ Shared02.fact224 («conditional_rule.open-extension-countable» (X := (sp65)))
private theorem fact899 : ¬(FirstCountableTopology (sp54)) :=
  propLogic43 _ _ Shared02.fact233 («conditional_rule.open-extension-first-countable» (X := (sp65)))
private theorem fact900 : ¬(SecondCountableTopology (sp54)) :=
  propLogic43 _ _ Shared02.fact238 («conditional_rule.open-extension-second-countable» (X := (sp65)))
private theorem fact901 : BaireSpace (sp54) :=
  propLogic45 _ _ Shared02.fact211 («conditional_rule.open-extension-baire» (X := (sp65)))
private theorem fact902 : T0Space (sp54) :=
  propLogic45 _ _ Shared02.fact241 («conditional_rule.open-extension-t0» (X := (sp65)))
private theorem fact903 : T2Space (sp65) :=
  propLogic107 _ _ _ Shared03.fact344 Shared03.fact345 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OpenLongRay)))
private theorem fact904 : TopologyByExample.TDSpace (sp24) :=
  propLogic76 _ _ _ fact322 Shared01.fact495 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact905 : ¬(T1Space (sp24)) :=
  propLogic67 _ _ _ Shared01.fact497 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact906 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic67 _ _ _ Shared01.fact492 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact907 : ¬(T2Space (sp24)) :=
  propLogic67 _ _ _ Shared01.fact498 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact908 : ¬(TopologyByExample.DSpace (sp24)) :=
  propLogic67 _ _ _ Shared01.fact490 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact909 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic67 _ _ _ Shared01.fact499 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact910 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic67 _ _ _ Shared01.fact494 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact911 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic70 _ _ _ fact332 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact912 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic70 _ _ _ fact334 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact913 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic70 _ _ _ fact340 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact914 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic70 _ _ _ fact339 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact915 : ¬(TopologyByExample.CoreCompactSpace (sp24)) :=
  propLogic70 _ _ _ fact344 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact916 : ¬(CompactSpace (sp24)) :=
  propLogic70 _ _ _ fact348 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact917 : ¬(LocallyCompactSpace (sp24)) :=
  propLogic70 _ _ _ fact338 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact918 : ¬(PrespectralSpace (sp24)) :=
  propLogic70 _ _ _ fact351 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact919 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic67 _ _ _ Shared01.fact489 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact920 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic70 _ _ _ fact356 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact921 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic70 _ _ _ fact359 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact922 : ¬(Finite (sp24)) :=
  propLogic70 _ _ _ fact363 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact923 : ¬(Countable (sp24)) :=
  propLogic70 _ _ _ fact366 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact924 : FirstCountableTopology (sp24) :=
  propLogic76 _ _ _ fact369 Shared01.fact491 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact925 : SecondCountableTopology (sp24) :=
  propLogic76 _ _ _ fact368 Shared01.fact493 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact926 : BaireSpace TopologyByExample.KTopology := TopologyByExample.KTopology.baireSpace
private theorem fact927 : BaireSpace (sp24) :=
  propLogic76 _ _ _ fact926 Shared01.fact488 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact928 : T0Space (sp24) :=
  propLogic76 _ _ _ fact373 Shared01.fact496 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact929 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic67 _ _ _ Shared02.fact747 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact930 : ¬(T1Space (sp35)) :=
  propLogic67 _ _ _ Shared02.fact751 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact931 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic67 _ _ _ Shared02.fact740 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact932 : ¬(T2Space (sp35)) :=
  propLogic67 _ _ _ Shared02.fact753 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact933 : TopologyByExample.DSpace (sp35) :=
  propLogic76 _ _ _ fact379 Shared02.fact731 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact934 : TopologyByExample.WellFilteredSpace TopologyByExample.KTopology :=
  propLogic4 _ _ fact353 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.KTopology)))
private theorem fact935 : TopologyByExample.WellFilteredSpace (sp35) :=
  propLogic76 _ _ _ fact934 Shared02.fact754 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact936 : TopologyByExample.SoberSpace (sp35) :=
  propLogic76 _ _ _ fact343 Shared02.fact746 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact937 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic70 _ _ _ fact332 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact938 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic70 _ _ _ fact334 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact939 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic70 _ _ _ fact340 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact940 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic70 _ _ _ fact339 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact941 : ¬(TopologyByExample.CoreCompactSpace (sp35)) :=
  propLogic70 _ _ _ fact344 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact942 : ¬(CompactSpace (sp35)) :=
  propLogic70 _ _ _ fact348 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact943 : ¬(LocallyCompactSpace (sp35)) :=
  propLogic70 _ _ _ fact338 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact944 : ¬(PrespectralSpace (sp35)) :=
  propLogic70 _ _ _ fact351 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact945 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic67 _ _ _ Shared02.fact720 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact946 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic70 _ _ _ fact356 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact947 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic70 _ _ _ fact359 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact948 : ¬(Finite (sp35)) :=
  propLogic70 _ _ _ fact363 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact949 : ¬(Countable (sp35)) :=
  propLogic70 _ _ _ fact366 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact950 : FirstCountableTopology (sp35) :=
  propLogic76 _ _ _ fact369 Shared02.fact737 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact951 : SecondCountableTopology (sp35) :=
  propLogic76 _ _ _ fact368 Shared02.fact744 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact952 : BaireSpace (sp35) :=
  propLogic76 _ _ _ fact926 Shared02.fact713 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact953 : T0Space (sp35) :=
  propLogic76 _ _ _ fact373 Shared02.fact749 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact954 : TopologyByExample.TDSpace (sp6) :=
  propLogic45 _ _ fact904 («conditional_rule.open-extension-t-d» (X := (sp24)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition955 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := by
  have h2062 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := inferInstance
  exact h2062
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition956 : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := by
  have h2063 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition955
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h2063
  have h2064 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition274
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2064
  have h2061 : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := inferInstance
  exact h2061
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition957 : Nonempty (sp24) := by
  have h2065 : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := condition956
  let : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := h2065
  have h2060 : Nonempty (sp24) := inferInstance
  exact h2060
private theorem fact958 : ¬(T1Space (sp6)) :=
  have _h2066 : Nonempty (sp24) := condition957
  propLogic46 _ («conditional_rule.open-extension-not-t1» (X := (sp24)))
private theorem fact959 : ¬(TopologyByExample.KCSpace (sp6)) :=
  have _h2069 : Nonempty (sp24) := condition957
  propLogic46 _ («conditional_rule.open-extension-not-kc-space» (X := (sp24)))
private theorem fact960 : ¬(T2Space (sp6)) :=
  have _h2072 : Nonempty (sp24) := condition957
  propLogic46 _ («conditional_rule.open-extension-not-t2» (X := (sp24)))
private theorem fact961 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic43 _ _ fact908 («conditional_rule.open-extension-d-space» (X := (sp24)))
private theorem fact962 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic43 _ _ fact909 («conditional_rule.open-extension-well-filtered» (X := (sp24)))
private theorem fact963 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic43 _ _ fact910 («conditional_rule.open-extension-sober» (X := (sp24)))
private theorem fact964 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic43 _ _ fact911 («conditional_rule.open-extension-alexandrov» (X := (sp24)))
private theorem fact965 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic43 _ _ fact912 («conditional_rule.open-extension-scott» (X := (sp24)))
private theorem fact966 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic43 _ _ fact913 («conditional_rule.open-extension-b-space» (X := (sp24)))
private theorem fact967 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic43 _ _ fact914 («conditional_rule.open-extension-c-space» (X := (sp24)))
private theorem fact968 : ¬(TopologyByExample.CoreCompactSpace (sp6)) :=
  propLogic43 _ _ fact915 («conditional_rule.open-extension-core-compact» (X := (sp24)))
private theorem fact969 : CompactSpace (sp6) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp24)))
private theorem fact970 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic43 _ _ fact917 («conditional_rule.open-extension-locally-compact» (X := (sp24)))
private theorem fact971 : ¬(PrespectralSpace (sp6)) :=
  propLogic43 _ _ fact918 («conditional_rule.open-extension-compact-open-basis» (X := (sp24)))
private theorem fact972 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic43 _ _ fact919 («conditional_rule.open-extension-coherent» (X := (sp24)))
private theorem fact973 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic43 _ _ fact920 («conditional_rule.open-extension-noetherian» (X := (sp24)))
private theorem fact974 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h2101 : Nonempty (sp24) := condition957
  propLogic46 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp24)))
private theorem fact975 : ¬(Finite (sp6)) :=
  propLogic43 _ _ fact922 («conditional_rule.open-extension-finite» (X := (sp24)))
private theorem fact976 : ¬(Countable (sp6)) :=
  propLogic43 _ _ fact923 («conditional_rule.open-extension-countable» (X := (sp24)))
private theorem fact977 : FirstCountableTopology (sp6) :=
  propLogic45 _ _ fact924 («conditional_rule.open-extension-first-countable» (X := (sp24)))
private theorem fact978 : SecondCountableTopology (sp6) :=
  propLogic45 _ _ fact925 («conditional_rule.open-extension-second-countable» (X := (sp24)))
private theorem fact979 : BaireSpace (sp6) :=
  propLogic45 _ _ fact927 («conditional_rule.open-extension-baire» (X := (sp24)))
private theorem fact980 : T0Space (sp6) :=
  propLogic45 _ _ fact928 («conditional_rule.open-extension-t0» (X := (sp24)))
private theorem fact981 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic43 _ _ fact929 («conditional_rule.open-extension-t-d» (X := (sp35)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition982 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := by
  have h2120 : Nonempty TopologyByExample.Telophase := condition0
  let : Nonempty TopologyByExample.Telophase := h2120
  have h2121 : Nonempty TopologyByExample.NatTopScottSpace := condition475
  let : Nonempty TopologyByExample.NatTopScottSpace := h2121
  have h2119 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h2119
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition983 : Nonempty (sp35) := by
  have h2122 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := condition982
  let : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := h2122
  have h2118 : Nonempty (sp35) := inferInstance
  exact h2118
private theorem fact984 : ¬(T1Space (sp13)) :=
  have _h2123 : Nonempty (sp35) := condition983
  propLogic46 _ («conditional_rule.open-extension-not-t1» (X := (sp35)))
private theorem fact985 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have _h2126 : Nonempty (sp35) := condition983
  propLogic46 _ («conditional_rule.open-extension-not-kc-space» (X := (sp35)))
private theorem fact986 : ¬(T2Space (sp13)) :=
  have _h2129 : Nonempty (sp35) := condition983
  propLogic46 _ («conditional_rule.open-extension-not-t2» (X := (sp35)))
private theorem fact987 : TopologyByExample.DSpace (sp13) :=
  propLogic45 _ _ fact933 («conditional_rule.open-extension-d-space» (X := (sp35)))
private theorem fact988 : TopologyByExample.WellFilteredSpace (sp13) :=
  propLogic45 _ _ fact935 («conditional_rule.open-extension-well-filtered» (X := (sp35)))
private theorem fact989 : TopologyByExample.SoberSpace (sp13) :=
  propLogic45 _ _ fact936 («conditional_rule.open-extension-sober» (X := (sp35)))
private theorem fact990 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic43 _ _ fact937 («conditional_rule.open-extension-alexandrov» (X := (sp35)))
private theorem fact991 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic43 _ _ fact938 («conditional_rule.open-extension-scott» (X := (sp35)))
private theorem fact992 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic43 _ _ fact939 («conditional_rule.open-extension-b-space» (X := (sp35)))
private theorem fact993 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic43 _ _ fact940 («conditional_rule.open-extension-c-space» (X := (sp35)))
private theorem fact994 : ¬(TopologyByExample.CoreCompactSpace (sp13)) :=
  propLogic43 _ _ fact941 («conditional_rule.open-extension-core-compact» (X := (sp35)))
private theorem fact995 : CompactSpace (sp13) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp35)))
private theorem fact996 : ¬(LocallyCompactSpace (sp13)) :=
  propLogic43 _ _ fact943 («conditional_rule.open-extension-locally-compact» (X := (sp35)))
private theorem fact997 : ¬(PrespectralSpace (sp13)) :=
  propLogic43 _ _ fact944 («conditional_rule.open-extension-compact-open-basis» (X := (sp35)))
private theorem fact998 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic43 _ _ fact945 («conditional_rule.open-extension-coherent» (X := (sp35)))
private theorem fact999 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic43 _ _ fact946 («conditional_rule.open-extension-noetherian» (X := (sp35)))
private theorem fact1000 : ¬(ZeroDimensionalSpace (sp13)) :=
  have _h2158 : Nonempty (sp35) := condition983
  propLogic46 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp35)))
private theorem fact1001 : ¬(Finite (sp13)) :=
  propLogic43 _ _ fact948 («conditional_rule.open-extension-finite» (X := (sp35)))
private theorem fact1002 : ¬(Countable (sp13)) :=
  propLogic43 _ _ fact949 («conditional_rule.open-extension-countable» (X := (sp35)))
private theorem fact1003 : FirstCountableTopology (sp13) :=
  propLogic45 _ _ fact950 («conditional_rule.open-extension-first-countable» (X := (sp35)))
private theorem fact1004 : SecondCountableTopology (sp13) :=
  propLogic45 _ _ fact951 («conditional_rule.open-extension-second-countable» (X := (sp35)))
private theorem fact1005 : BaireSpace (sp13) :=
  propLogic45 _ _ fact952 («conditional_rule.open-extension-baire» (X := (sp35)))
private theorem fact1006 : T0Space (sp13) :=
  propLogic45 _ _ fact953 («conditional_rule.open-extension-t0» (X := (sp35)))
private theorem fact1007 : TopologyByExample.TDSpace (sp27) :=
  propLogic45 _ _ Shared01.fact477 («conditional_rule.closed-extension-t-d» (X := (sp50)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1008 : Nonempty (sp50) := by
  have h2176 : Nonempty (sp66) := condition83
  let : Nonempty (sp66) := h2176
  have h2177 : Nonempty TopologyByExample.NatUpperSpace := condition173
  let : Nonempty TopologyByExample.NatUpperSpace := h2177
  have h2175 : Nonempty (sp50) := inferInstance
  exact h2175
private theorem fact1009 : ¬(T1Space (sp27)) :=
  have _h2178 : Nonempty (sp50) := condition1008
  propLogic46 _ («conditional_rule.closed-extension-not-t1» (X := (sp50)))
private theorem fact1010 : ¬(TopologyByExample.KCSpace (sp27)) :=
  have _h2181 : Nonempty (sp50) := condition1008
  propLogic46 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp50)))
private theorem fact1011 : ¬(T2Space (sp27)) :=
  have _h2184 : Nonempty (sp50) := condition1008
  propLogic46 _ («conditional_rule.closed-extension-not-t2» (X := (sp50)))
private theorem fact1012 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic43 _ _ Shared01.fact468 («conditional_rule.closed-extension-d-space» (X := (sp50)))
private theorem fact1013 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic43 _ _ Shared01.fact485 («conditional_rule.closed-extension-well-filtered» (X := (sp50)))
private theorem fact1014 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic43 _ _ Shared01.fact474 («conditional_rule.closed-extension-sober» (X := (sp50)))
private theorem fact1015 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic95 _ _ fact174 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp50)))
private theorem fact1016 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic96 _ _ _ fact175 («conditional_rule.closed-extension-scott» (X := (sp50)))
private theorem fact1017 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic43 _ _ fact176 («conditional_rule.closed-extension-b-space» (X := (sp50)))
private theorem fact1018 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic43 _ _ fact177 («conditional_rule.closed-extension-c-space» (X := (sp50)))
private theorem fact1019 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic45 _ _ Shared01.fact467 («conditional_rule.closed-extension-core-compact» (X := (sp50)))
private theorem fact1020 : ¬(CompactSpace (sp27)) :=
  propLogic43 _ _ Shared01.fact464 («conditional_rule.closed-extension-compact» (X := (sp50)))
private theorem fact1021 : LocallyCompactSpace (sp27) :=
  propLogic45 _ _ Shared01.fact471 («conditional_rule.closed-extension-locally-compact» (X := (sp50)))
private theorem fact1022 : ¬(PrespectralSpace (sp27)) :=
  propLogic43 _ _ fact178 («conditional_rule.closed-extension-compact-open-basis» (X := (sp50)))
private theorem fact1023 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic43 _ _ Shared01.fact460 («conditional_rule.closed-extension-coherent» (X := (sp50)))
private theorem fact1024 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic43 _ _ fact179 («conditional_rule.closed-extension-noetherian» (X := (sp50)))
private theorem fact1025 : ¬(ZeroDimensionalSpace (sp27)) :=
  have _h2213 : Nonempty (sp50) := condition1008
  propLogic46 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp50)))
private theorem fact1026 : ¬(Finite (sp27)) :=
  propLogic43 _ _ fact181 («conditional_rule.closed-extension-finite» (X := (sp50)))
private theorem fact1027 : ¬(Countable (sp27)) :=
  propLogic43 _ _ fact182 («conditional_rule.closed-extension-countable» (X := (sp50)))
private theorem fact1028 : FirstCountableTopology (sp27) :=
  propLogic45 _ _ fact184 («conditional_rule.closed-extension-first-countable» (X := (sp50)))
private theorem fact1029 : SecondCountableTopology (sp27) :=
  propLogic45 _ _ fact186 («conditional_rule.closed-extension-second-countable» (X := (sp50)))
private theorem fact1030 : BaireSpace (sp27) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp50)))
private theorem fact1031 : T0Space (sp27) :=
  propLogic45 _ _ Shared01.fact479 («conditional_rule.closed-extension-t0» (X := (sp50)))
private theorem fact1032 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic43 _ _ fact187 («conditional_rule.closed-extension-t-d» (X := (sp32)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1033 : Nonempty (sp32) := by
  have h2231 : Nonempty (sp66) := condition83
  let : Nonempty (sp66) := h2231
  have h2230 : Nonempty (sp32) := inferInstance
  exact h2230
private theorem fact1034 : ¬(T1Space (sp9)) :=
  have _h2232 : Nonempty (sp32) := condition1033
  propLogic46 _ («conditional_rule.closed-extension-not-t1» (X := (sp32)))
private theorem fact1035 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have _h2235 : Nonempty (sp32) := condition1033
  propLogic46 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp32)))
private theorem fact1036 : ¬(T2Space (sp9)) :=
  have _h2238 : Nonempty (sp32) := condition1033
  propLogic46 _ («conditional_rule.closed-extension-not-t2» (X := (sp32)))
private theorem fact1037 : TopologyByExample.DSpace (sp9) :=
  propLogic45 _ _ fact191 («conditional_rule.closed-extension-d-space» (X := (sp32)))
private theorem fact1038 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic43 _ _ fact192 («conditional_rule.closed-extension-well-filtered» (X := (sp32)))
private theorem fact1039 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic43 _ _ fact193 («conditional_rule.closed-extension-sober» (X := (sp32)))
private theorem fact1040 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic95 _ _ fact194 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp32)))
private theorem fact1041 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic96 _ _ _ fact195 («conditional_rule.closed-extension-scott» (X := (sp32)))
private theorem fact1042 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic43 _ _ fact196 («conditional_rule.closed-extension-b-space» (X := (sp32)))
private theorem fact1043 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic43 _ _ fact197 («conditional_rule.closed-extension-c-space» (X := (sp32)))
private theorem fact1044 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic45 _ _ fact198 («conditional_rule.closed-extension-core-compact» (X := (sp32)))
private theorem fact1045 : ¬(CompactSpace (sp9)) :=
  propLogic43 _ _ fact199 («conditional_rule.closed-extension-compact» (X := (sp32)))
private theorem fact1046 : LocallyCompactSpace (sp9) :=
  propLogic45 _ _ fact200 («conditional_rule.closed-extension-locally-compact» (X := (sp32)))
private theorem fact1047 : ¬(PrespectralSpace (sp9)) :=
  propLogic43 _ _ fact201 («conditional_rule.closed-extension-compact-open-basis» (X := (sp32)))
private theorem fact1048 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic43 _ _ fact202 («conditional_rule.closed-extension-coherent» (X := (sp32)))
private theorem fact1049 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic43 _ _ fact203 («conditional_rule.closed-extension-noetherian» (X := (sp32)))
private theorem fact1050 : ¬(ZeroDimensionalSpace (sp9)) :=
  have _h2267 : Nonempty (sp32) := condition1033
  propLogic46 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp32)))
private theorem fact1051 : ¬(Finite (sp9)) :=
  propLogic43 _ _ fact205 («conditional_rule.closed-extension-finite» (X := (sp32)))
private theorem fact1052 : ¬(Countable (sp9)) :=
  propLogic43 _ _ fact206 («conditional_rule.closed-extension-countable» (X := (sp32)))
private theorem fact1053 : FirstCountableTopology (sp9) :=
  propLogic45 _ _ fact207 («conditional_rule.closed-extension-first-countable» (X := (sp32)))
private theorem fact1054 : SecondCountableTopology (sp9) :=
  propLogic45 _ _ fact208 («conditional_rule.closed-extension-second-countable» (X := (sp32)))
private theorem fact1055 : BaireSpace (sp9) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp32)))
private theorem fact1056 : T0Space (sp9) :=
  propLogic45 _ _ fact210 («conditional_rule.closed-extension-t0» (X := (sp32)))
private theorem fact1057 : ¬(TopologyByExample.TDSpace (sp48)) :=
  have _h2282 : Nonempty (sp66) := condition83
  have _h2283 : Nonempty TopologyByExample.NatTopScottSpace := condition475
  propLogic61 _ _ _ Shared03.fact398 («conditional_rule.product-t-d» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1058 : ¬(T1Space (sp48)) :=
  have _h2286 : Nonempty (sp66) := condition83
  have _h2287 : Nonempty TopologyByExample.NatTopScottSpace := condition475
  propLogic61 _ _ _ Shared03.fact828 («conditional_rule.product-t1» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1059 : ¬(TopologyByExample.KCSpace (sp48)) :=
  have _h2290 : Nonempty (sp66) := condition83
  have _h2291 : Nonempty TopologyByExample.NatTopScottSpace := condition475
  propLogic55 _ _ _ Shared01.fact469 («conditional_rule.product-kc-space-factors» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1060 : ¬(T2Space (sp48)) :=
  have _h2294 : Nonempty (sp66) := condition83
  have _h2295 : Nonempty TopologyByExample.NatTopScottSpace := condition475
  propLogic56 _ _ _ Shared01.fact483 («conditional_rule.product-t2» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1061 : TopologyByExample.DSpace (sp48) :=
  propLogic26 _ _ _ Shared00.fact202 Shared03.fact407 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1062 : TopologyByExample.SoberSpace (sp48) :=
  propLogic26 _ _ _ Shared00.fact207 Shared03.fact408 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1063 : TopologyByExample.WellFilteredSpace (sp48) :=
  propLogic4 _ _ fact1062 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp48)))
private theorem fact1064 : ¬(AlexandrovDiscrete (sp48)) :=
  have _h2304 : Nonempty (sp66) := condition83
  have _h2305 : Nonempty TopologyByExample.NatTopScottSpace := condition475
  propLogic56 _ _ _ Shared00.fact186 («conditional_rule.product-alexandrov» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1065 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  have _h2308 : Nonempty (sp66) := condition83
  have _h2309 : Nonempty TopologyByExample.NatTopScottSpace := condition475
  propLogic58 _ _ _ _ _ Shared00.fact206 («conditional_rule.product-scott-transfers» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1066 : ¬(TopologyByExample.BSpace (sp48)) :=
  have _h2312 : Nonempty (sp66) := condition83
  have _h2313 : Nonempty TopologyByExample.NatTopScottSpace := condition475
  propLogic56 _ _ _ Shared00.fact185 («conditional_rule.product-b-space» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1067 : ¬(TopologyByExample.CSpace (sp48)) :=
  have _h2316 : Nonempty (sp66) := condition83
  have _h2317 : Nonempty TopologyByExample.NatTopScottSpace := condition475
  propLogic56 _ _ _ Shared00.fact191 («conditional_rule.product-c-space» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1068 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic26 _ _ _ Shared01.fact466 Shared03.fact419 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1069 : ¬(CompactSpace (sp48)) :=
  have _h2322 : Nonempty (sp66) := condition83
  have _h2323 : Nonempty TopologyByExample.NatTopScottSpace := condition475
  propLogic56 _ _ _ Shared01.fact463 («conditional_rule.product-compact» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1070 : LocallyCompactSpace (sp48) :=
  propLogic26 _ _ _ Shared01.fact465 Shared03.fact406 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1071 : ¬(PrespectralSpace (sp48)) :=
  have _h2328 : Nonempty (sp66) := condition83
  have _h2329 : Nonempty TopologyByExample.NatTopScottSpace := condition475
  propLogic56 _ _ _ Shared00.fact184 («conditional_rule.product-compact-open-basis» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1072 : ¬(TopologyByExample.CoherentSpace (sp48)) :=
  have _h2332 : Nonempty (sp66) := condition83
  have _h2333 : Nonempty TopologyByExample.NatTopScottSpace := condition475
  propLogic60 _ _ _ _ _ Shared01.fact459 («conditional_rule.product-coherent-transfers» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1073 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  have _h2336 : Nonempty (sp66) := condition83
  have _h2337 : Nonempty TopologyByExample.NatTopScottSpace := condition475
  propLogic56 _ _ _ Shared00.fact203 («conditional_rule.product-noetherian» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1074 : ¬(ZeroDimensionalSpace (sp48)) :=
  have _h2340 : Nonempty (sp66) := condition83
  have _h2341 : Nonempty TopologyByExample.NatTopScottSpace := condition475
  propLogic56 _ _ _ Shared00.fact210 («conditional_rule.product-zero-dimensional» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1075 : ¬(Finite (sp48)) :=
  have _h2344 : Nonempty (sp66) := condition83
  have _h2345 : Nonempty TopologyByExample.NatTopScottSpace := condition475
  propLogic56 _ _ _ Shared00.fact204 («conditional_rule.product-finite» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1076 : ¬(Countable (sp48)) :=
  have _h2348 : Nonempty (sp66) := condition83
  have _h2349 : Nonempty TopologyByExample.NatTopScottSpace := condition475
  propLogic56 _ _ _ Shared00.fact201 («conditional_rule.product-countable» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1077 : FirstCountableTopology (sp48) :=
  propLogic26 _ _ _ fact183 Shared03.fact426 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1078 : SecondCountableTopology (sp48) :=
  propLogic26 _ _ _ fact185 Shared03.fact425 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1079 : BaireSpace (sp48) :=
  have _h2356 : Nonempty (sp66) := condition83
  have _h2357 : Nonempty TopologyByExample.NatTopScottSpace := condition475
  propLogic59 _ _ _ _ _ _ _ Shared00.fact188 Shared03.fact406 Shared03.fact409 («conditional_rule.product-baire-transfers» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1080 : T0Space (sp48) :=
  propLogic26 _ _ _ Shared01.fact478 Shared03.fact397 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1081 : TopologyByExample.TDSpace (sp52) :=
  propLogic37 _ _ Shared01.fact476 («conditional_rule.closed-extension-t-d» (X := (sp66)))
private theorem fact1082 : ¬(T1Space (sp52)) :=
  have _h2364 : Nonempty (sp66) := condition83
  propLogic46 _ («conditional_rule.closed-extension-not-t1» (X := (sp66)))
private theorem fact1083 : ¬(TopologyByExample.KCSpace (sp52)) :=
  have _h2367 : Nonempty (sp66) := condition83
  propLogic46 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp66)))
private theorem fact1084 : ¬(T2Space (sp52)) :=
  have _h2370 : Nonempty (sp66) := condition83
  propLogic46 _ («conditional_rule.closed-extension-not-t2» (X := (sp66)))
private theorem fact1085 : TopologyByExample.DSpace (sp52) :=
  propLogic37 _ _ Shared00.fact202 («conditional_rule.closed-extension-d-space» (X := (sp66)))
private theorem fact1086 : TopologyByExample.WellFilteredSpace (sp52) :=
  propLogic37 _ _ fact31 («conditional_rule.closed-extension-well-filtered» (X := (sp66)))
private theorem fact1087 : TopologyByExample.SoberSpace (sp52) :=
  propLogic37 _ _ Shared00.fact207 («conditional_rule.closed-extension-sober» (X := (sp66)))
private theorem fact1088 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic40 _ _ Shared00.fact186 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp66)))
private theorem fact1089 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic97 _ _ _ Shared00.fact206 («conditional_rule.closed-extension-scott» (X := (sp66)))
private theorem fact1090 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic38 _ _ Shared00.fact185 («conditional_rule.closed-extension-b-space» (X := (sp66)))
private theorem fact1091 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic38 _ _ Shared00.fact191 («conditional_rule.closed-extension-c-space» (X := (sp66)))
private theorem fact1092 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic37 _ _ Shared01.fact466 («conditional_rule.closed-extension-core-compact» (X := (sp66)))
private theorem fact1093 : ¬(CompactSpace (sp52)) :=
  propLogic38 _ _ Shared01.fact463 («conditional_rule.closed-extension-compact» (X := (sp66)))
private theorem fact1094 : LocallyCompactSpace (sp52) :=
  propLogic37 _ _ Shared01.fact465 («conditional_rule.closed-extension-locally-compact» (X := (sp66)))
private theorem fact1095 : ¬(PrespectralSpace (sp52)) :=
  propLogic38 _ _ Shared00.fact184 («conditional_rule.closed-extension-compact-open-basis» (X := (sp66)))
private theorem fact1096 : ¬(TopologyByExample.CoherentSpace (sp52)) :=
  propLogic38 _ _ Shared01.fact459 («conditional_rule.closed-extension-coherent» (X := (sp66)))
private theorem fact1097 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic38 _ _ Shared00.fact203 («conditional_rule.closed-extension-noetherian» (X := (sp66)))
private theorem fact1098 : ¬(ZeroDimensionalSpace (sp52)) :=
  have _h2399 : Nonempty (sp66) := condition83
  propLogic46 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact1099 : ¬(Finite (sp52)) :=
  propLogic38 _ _ Shared00.fact204 («conditional_rule.closed-extension-finite» (X := (sp66)))
private theorem fact1100 : ¬(Countable (sp52)) :=
  propLogic38 _ _ Shared00.fact201 («conditional_rule.closed-extension-countable» (X := (sp66)))
private theorem fact1101 : FirstCountableTopology (sp52) :=
  propLogic37 _ _ fact183 («conditional_rule.closed-extension-first-countable» (X := (sp66)))
private theorem fact1102 : SecondCountableTopology (sp52) :=
  propLogic37 _ _ fact185 («conditional_rule.closed-extension-second-countable» (X := (sp66)))
private theorem fact1103 : BaireSpace (sp52) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp66)))
private theorem fact1104 : T0Space (sp52) :=
  propLogic37 _ _ Shared01.fact478 («conditional_rule.closed-extension-t0» (X := (sp66)))
private theorem fact1105 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic43 _ _ fact259 («conditional_rule.closed-extension-t-d» (X := (sp8)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1106 : Nonempty (sp8) := by
  have h2417 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := condition476
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h2417
  have h2416 : Nonempty (sp8) := inferInstance
  exact h2416
private theorem fact1107 : ¬(T1Space (sp0)) :=
  have _h2418 : Nonempty (sp8) := condition1106
  propLogic46 _ («conditional_rule.closed-extension-not-t1» (X := (sp8)))
private theorem fact1108 : ¬(TopologyByExample.KCSpace (sp0)) :=
  have _h2421 : Nonempty (sp8) := condition1106
  propLogic46 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp8)))
private theorem fact1109 : ¬(T2Space (sp0)) :=
  have _h2424 : Nonempty (sp8) := condition1106
  propLogic46 _ («conditional_rule.closed-extension-not-t2» (X := (sp8)))
private theorem fact1110 : TopologyByExample.DSpace (sp0) :=
  propLogic45 _ _ fact264 («conditional_rule.closed-extension-d-space» (X := (sp8)))
private theorem fact1111 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic43 _ _ fact265 («conditional_rule.closed-extension-well-filtered» (X := (sp8)))
private theorem fact1112 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic43 _ _ fact266 («conditional_rule.closed-extension-sober» (X := (sp8)))
private theorem fact1113 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic95 _ _ fact267 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp8)))
private theorem fact1114 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic96 _ _ _ fact268 («conditional_rule.closed-extension-scott» (X := (sp8)))
private theorem fact1115 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic43 _ _ fact269 («conditional_rule.closed-extension-b-space» (X := (sp8)))
private theorem fact1116 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic43 _ _ fact270 («conditional_rule.closed-extension-c-space» (X := (sp8)))
private theorem fact1117 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic45 _ _ fact272 («conditional_rule.closed-extension-core-compact» (X := (sp8)))
private theorem fact1118 : ¬(CompactSpace (sp0)) :=
  propLogic43 _ _ fact276 («conditional_rule.closed-extension-compact» (X := (sp8)))
private theorem fact1119 : LocallyCompactSpace (sp0) :=
  propLogic45 _ _ fact278 («conditional_rule.closed-extension-locally-compact» (X := (sp8)))
private theorem fact1120 : PrespectralSpace (sp0) :=
  propLogic45 _ _ fact280 («conditional_rule.closed-extension-compact-open-basis» (X := (sp8)))
private theorem fact1121 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic43 _ _ fact282 («conditional_rule.closed-extension-coherent» (X := (sp8)))
private theorem fact1122 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic43 _ _ fact284 («conditional_rule.closed-extension-noetherian» (X := (sp8)))
private theorem fact1123 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h2453 : Nonempty (sp8) := condition1106
  propLogic46 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp8)))
private theorem fact1124 : ¬(Finite (sp0)) :=
  propLogic43 _ _ fact286 («conditional_rule.closed-extension-finite» (X := (sp8)))
private theorem fact1125 : ¬(Countable (sp0)) :=
  propLogic43 _ _ fact288 («conditional_rule.closed-extension-countable» (X := (sp8)))
private theorem fact1126 : FirstCountableTopology (sp0) :=
  propLogic45 _ _ fact290 («conditional_rule.closed-extension-first-countable» (X := (sp8)))
private theorem fact1127 : SecondCountableTopology (sp0) :=
  propLogic45 _ _ fact292 («conditional_rule.closed-extension-second-countable» (X := (sp8)))
private theorem fact1128 : BaireSpace (sp0) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp8)))
private theorem fact1129 : T0Space (sp0) :=
  propLogic45 _ _ fact295 («conditional_rule.closed-extension-t0» (X := (sp8)))
private theorem fact1130 : TopologyByExample.TDSpace (sp12) :=
  propLogic45 _ _ fact296 («conditional_rule.closed-extension-t-d» (X := (sp36)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1131 : Nonempty (sp36) := by
  have h2471 : Nonempty TopologyByExample.KhalimskyLine := condition273
  let : Nonempty TopologyByExample.KhalimskyLine := h2471
  have h2470 : Nonempty (sp36) := inferInstance
  exact h2470
private theorem fact1132 : ¬(T1Space (sp12)) :=
  have _h2472 : Nonempty (sp36) := condition1131
  propLogic46 _ («conditional_rule.closed-extension-not-t1» (X := (sp36)))
private theorem fact1133 : ¬(TopologyByExample.KCSpace (sp12)) :=
  have _h2475 : Nonempty (sp36) := condition1131
  propLogic46 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp36)))
private theorem fact1134 : ¬(T2Space (sp12)) :=
  have _h2478 : Nonempty (sp36) := condition1131
  propLogic46 _ («conditional_rule.closed-extension-not-t2» (X := (sp36)))
private theorem fact1135 : TopologyByExample.DSpace (sp12) :=
  propLogic45 _ _ fact300 («conditional_rule.closed-extension-d-space» (X := (sp36)))
private theorem fact1136 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic43 _ _ fact301 («conditional_rule.closed-extension-well-filtered» (X := (sp36)))
private theorem fact1137 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic43 _ _ fact302 («conditional_rule.closed-extension-sober» (X := (sp36)))
private theorem fact1138 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic95 _ _ fact303 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp36)))
private theorem fact1139 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic96 _ _ _ fact304 («conditional_rule.closed-extension-scott» (X := (sp36)))
private theorem fact1140 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic43 _ _ fact305 («conditional_rule.closed-extension-b-space» (X := (sp36)))
private theorem fact1141 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic43 _ _ fact306 («conditional_rule.closed-extension-c-space» (X := (sp36)))
private theorem fact1142 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic45 _ _ fact307 («conditional_rule.closed-extension-core-compact» (X := (sp36)))
private theorem fact1143 : ¬(CompactSpace (sp12)) :=
  propLogic43 _ _ fact308 («conditional_rule.closed-extension-compact» (X := (sp36)))
private theorem fact1144 : LocallyCompactSpace (sp12) :=
  propLogic45 _ _ fact309 («conditional_rule.closed-extension-locally-compact» (X := (sp36)))
private theorem fact1145 : PrespectralSpace (sp12) :=
  propLogic45 _ _ fact310 («conditional_rule.closed-extension-compact-open-basis» (X := (sp36)))
private theorem fact1146 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic43 _ _ fact311 («conditional_rule.closed-extension-coherent» (X := (sp36)))
private theorem fact1147 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic43 _ _ fact312 («conditional_rule.closed-extension-noetherian» (X := (sp36)))
private theorem fact1148 : ¬(ZeroDimensionalSpace (sp12)) :=
  have _h2507 : Nonempty (sp36) := condition1131
  propLogic46 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp36)))
private theorem fact1149 : ¬(Finite (sp12)) :=
  propLogic43 _ _ fact314 («conditional_rule.closed-extension-finite» (X := (sp36)))
private theorem fact1150 : ¬(Countable (sp12)) :=
  propLogic43 _ _ fact315 («conditional_rule.closed-extension-countable» (X := (sp36)))
private theorem fact1151 : FirstCountableTopology (sp12) :=
  propLogic45 _ _ fact316 («conditional_rule.closed-extension-first-countable» (X := (sp36)))
private theorem fact1152 : SecondCountableTopology (sp12) :=
  propLogic45 _ _ fact317 («conditional_rule.closed-extension-second-countable» (X := (sp36)))
private theorem fact1153 : BaireSpace (sp12) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp36)))
private theorem fact1154 : T0Space (sp12) :=
  propLogic45 _ _ fact319 («conditional_rule.closed-extension-t0» (X := (sp36)))
private theorem fact1155 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic79 _ _ _ Shared03.fact398 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1156 : ¬(T1Space (sp23)) :=
  propLogic79 _ _ _ Shared03.fact828 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1157 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic79 _ _ _ Shared03.fact818 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1158 : ¬(T2Space (sp23)) :=
  propLogic79 _ _ _ Shared03.fact830 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1159 : TopologyByExample.DSpace (sp23) :=
  propLogic81 _ _ _ Shared03.fact407 fact263 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1160 : TopologyByExample.SoberSpace (sp49) :=
  propLogic29 _ _ _ Shared03.fact100 Shared03.fact545 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1161 : TopologyByExample.WellFilteredSpace (sp49) :=
  propLogic4 _ _ fact1160 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp49)))
private theorem fact1162 : TopologyByExample.WellFilteredSpace (sp23) :=
  propLogic81 _ _ _ Shared03.fact409 fact1161 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1163 : TopologyByExample.SoberSpace (sp23) :=
  propLogic81 _ _ _ Shared03.fact408 fact1160 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1164 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic79 _ _ _ Shared03.fact399 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1165 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  have _h2543 : Nonempty TopologyByExample.KhalimskyLine := condition273
  have _h2544 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition274
  propLogic72 _ _ _ _ _ Shared03.fact487 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1166 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic80 _ _ _ fact1165 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1167 : ¬(TopologyByExample.BSpace (sp49)) :=
  have _h2549 : Nonempty TopologyByExample.KhalimskyLine := condition273
  have _h2550 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition274
  propLogic67 _ _ _ Shared03.fact447 («conditional_rule.product-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1168 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic80 _ _ _ fact1167 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1169 : ¬(TopologyByExample.CSpace (sp49)) :=
  have _h2555 : Nonempty TopologyByExample.KhalimskyLine := condition273
  have _h2556 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition274
  propLogic67 _ _ _ Shared03.fact446 («conditional_rule.product-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1170 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic80 _ _ _ fact1169 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1171 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic81 _ _ _ Shared03.fact419 fact271 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1172 : ¬(CompactSpace (sp23)) :=
  propLogic80 _ _ _ fact275 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1173 : LocallyCompactSpace (sp23) :=
  propLogic81 _ _ _ Shared03.fact406 fact277 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1174 : PrespectralSpace (sp23) :=
  propLogic81 _ _ _ Shared03.fact417 fact279 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1175 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic80 _ _ _ fact281 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1176 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic80 _ _ _ fact283 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1177 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic79 _ _ _ Shared03.fact834 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1178 : ¬(Finite (sp23)) :=
  propLogic79 _ _ _ Shared03.fact817 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1179 : ¬(Countable (sp23)) :=
  propLogic80 _ _ _ fact287 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1180 : FirstCountableTopology (sp23) :=
  propLogic81 _ _ _ Shared03.fact426 fact289 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1181 : SecondCountableTopology (sp23) :=
  propLogic81 _ _ _ Shared03.fact425 fact291 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1182 : BaireSpace (sp49) :=
  have _h2583 : Nonempty TopologyByExample.KhalimskyLine := condition273
  have _h2584 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition274
  propLogic74 _ _ _ _ _ _ _ Shared03.fact75 Shared03.fact467 Shared03.fact546 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1183 : BaireSpace (sp23) :=
  propLogic81 _ _ _ Shared03.fact803 fact1182 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1184 : T0Space (sp23) :=
  propLogic81 _ _ _ Shared03.fact397 fact294 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1185 : TopologyByExample.TDSpace (sp49) :=
  propLogic29 _ _ _ Shared03.fact103 Shared03.fact494 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1186 : ¬(T1Space (sp49)) :=
  have _h2592 : Nonempty TopologyByExample.KhalimskyLine := condition273
  have _h2593 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition274
  propLogic70 _ _ _ Shared03.fact105 («conditional_rule.product-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1187 : ¬(TopologyByExample.KCSpace (sp49)) :=
  have _h2596 : Nonempty TopologyByExample.KhalimskyLine := condition273
  have _h2597 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition274
  propLogic71 _ _ _ Shared03.fact482 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1188 : ¬(T2Space (sp49)) :=
  have _h2600 : Nonempty TopologyByExample.KhalimskyLine := condition273
  have _h2601 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition274
  propLogic67 _ _ _ Shared03.fact500 («conditional_rule.product-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1189 : ¬(AlexandrovDiscrete (sp49)) :=
  have _h2604 : Nonempty TopologyByExample.KhalimskyLine := condition273
  have _h2605 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition274
  propLogic67 _ _ _ Shared03.fact442 («conditional_rule.product-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1190 : ¬(ZeroDimensionalSpace (sp49)) :=
  have _h2608 : Nonempty TopologyByExample.KhalimskyLine := condition273
  have _h2609 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition274
  propLogic67 _ _ _ Shared03.fact440 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1191 : ¬(Finite (sp49)) :=
  have _h2612 : Nonempty TopologyByExample.KhalimskyLine := condition273
  have _h2613 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition274
  propLogic67 _ _ _ Shared03.fact475 («conditional_rule.product-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1192 : TopologyByExample.TDSpace (sp55) :=
  propLogic77 _ _ _ fact322 Shared01.fact191 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1193 : ¬(T1Space (sp55)) :=
  propLogic61 _ _ _ Shared03.fact858 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1194 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic61 _ _ _ Shared03.fact849 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1195 : ¬(T2Space (sp55)) :=
  propLogic61 _ _ _ Shared03.fact860 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1196 : ¬(TopologyByExample.DSpace (sp55)) :=
  propLogic61 _ _ _ Shared03.fact812 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1197 : ¬(TopologyByExample.WellFilteredSpace (sp55)) :=
  propLogic61 _ _ _ Shared03.fact823 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1198 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic61 _ _ _ Shared03.fact824 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1199 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic56 _ _ _ fact332 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1200 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic56 _ _ _ fact334 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1201 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic56 _ _ _ fact340 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1202 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic56 _ _ _ fact339 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1203 : ¬(TopologyByExample.CoreCompactSpace (sp55)) :=
  propLogic56 _ _ _ fact344 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1204 : ¬(CompactSpace (sp55)) :=
  propLogic56 _ _ _ fact348 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1205 : ¬(LocallyCompactSpace (sp55)) :=
  propLogic56 _ _ _ fact338 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1206 : ¬(PrespectralSpace (sp55)) :=
  propLogic56 _ _ _ fact351 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1207 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic77 _ _ _ fact354 Shared03.fact808 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1208 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic56 _ _ _ fact356 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1209 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic56 _ _ _ fact359 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1210 : ¬(Finite (sp55)) :=
  propLogic56 _ _ _ fact363 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1211 : ¬(Countable (sp55)) :=
  propLogic56 _ _ _ fact366 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1212 : FirstCountableTopology (sp55) :=
  propLogic77 _ _ _ fact369 Shared03.fact815 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1213 : SecondCountableTopology (sp55) :=
  propLogic77 _ _ _ fact368 Shared03.fact820 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1214 : BaireSpace (sp55) :=
  propLogic77 _ _ _ fact926 Shared03.fact804 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1215 : T0Space (sp55) :=
  propLogic77 _ _ _ fact373 Shared03.fact822 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1216 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic43 _ _ fact375 («conditional_rule.closed-extension-t-d» (X := (sp41)))
private theorem fact1217 : ¬(T1Space (sp18)) :=
  have _h2666 : Nonempty (sp41) := condition477
  propLogic46 _ («conditional_rule.closed-extension-not-t1» (X := (sp41)))
private theorem fact1218 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have _h2669 : Nonempty (sp41) := condition477
  propLogic46 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp41)))
private theorem fact1219 : ¬(T2Space (sp18)) :=
  have _h2672 : Nonempty (sp41) := condition477
  propLogic46 _ («conditional_rule.closed-extension-not-t2» (X := (sp41)))
private theorem fact1220 : TopologyByExample.DSpace (sp18) :=
  propLogic45 _ _ fact380 («conditional_rule.closed-extension-d-space» (X := (sp41)))
private theorem fact1221 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic43 _ _ fact381 («conditional_rule.closed-extension-well-filtered» (X := (sp41)))
private theorem fact1222 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic43 _ _ fact382 («conditional_rule.closed-extension-sober» (X := (sp41)))
private theorem fact1223 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic95 _ _ fact383 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp41)))
private theorem fact1224 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic96 _ _ _ fact384 («conditional_rule.closed-extension-scott» (X := (sp41)))
private theorem fact1225 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic43 _ _ fact385 («conditional_rule.closed-extension-b-space» (X := (sp41)))
private theorem fact1226 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic43 _ _ fact386 («conditional_rule.closed-extension-c-space» (X := (sp41)))
private theorem fact1227 : ¬(TopologyByExample.CoreCompactSpace (sp18)) :=
  propLogic43 _ _ fact387 («conditional_rule.closed-extension-core-compact» (X := (sp41)))
private theorem fact1228 : ¬(CompactSpace (sp18)) :=
  propLogic43 _ _ fact388 («conditional_rule.closed-extension-compact» (X := (sp41)))
private theorem fact1229 : ¬(LocallyCompactSpace (sp18)) :=
  propLogic43 _ _ fact389 («conditional_rule.closed-extension-locally-compact» (X := (sp41)))
private theorem fact1230 : ¬(PrespectralSpace (sp18)) :=
  propLogic43 _ _ fact390 («conditional_rule.closed-extension-compact-open-basis» (X := (sp41)))
private theorem fact1231 : TopologyByExample.CoherentSpace (sp18) :=
  propLogic45 _ _ fact391 («conditional_rule.closed-extension-coherent» (X := (sp41)))
private theorem fact1232 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic43 _ _ fact392 («conditional_rule.closed-extension-noetherian» (X := (sp41)))
private theorem fact1233 : ¬(ZeroDimensionalSpace (sp18)) :=
  have _h2701 : Nonempty (sp41) := condition477
  propLogic46 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp41)))
private theorem fact1234 : ¬(Finite (sp18)) :=
  propLogic43 _ _ fact394 («conditional_rule.closed-extension-finite» (X := (sp41)))
private theorem fact1235 : ¬(Countable (sp18)) :=
  propLogic43 _ _ fact395 («conditional_rule.closed-extension-countable» (X := (sp41)))
private theorem fact1236 : FirstCountableTopology (sp18) :=
  propLogic45 _ _ fact396 («conditional_rule.closed-extension-first-countable» (X := (sp41)))
private theorem fact1237 : SecondCountableTopology (sp18) :=
  propLogic45 _ _ fact397 («conditional_rule.closed-extension-second-countable» (X := (sp41)))
private theorem fact1238 : BaireSpace (sp18) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp41)))
private theorem fact1239 : T0Space (sp18) :=
  propLogic45 _ _ fact399 («conditional_rule.closed-extension-t0» (X := (sp41)))
private theorem fact1240 : TopologyByExample.TDSpace (sp45) :=
  propLogic45 _ _ fact424 («conditional_rule.closed-extension-t-d» (X := (sp64)))
private theorem fact1241 : ¬(T1Space (sp45)) :=
  have _h2718 : Nonempty (sp64) := condition502
  propLogic46 _ («conditional_rule.closed-extension-not-t1» (X := (sp64)))
private theorem fact1242 : ¬(TopologyByExample.KCSpace (sp45)) :=
  have _h2721 : Nonempty (sp64) := condition502
  propLogic46 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp64)))
private theorem fact1243 : ¬(T2Space (sp45)) :=
  have _h2724 : Nonempty (sp64) := condition502
  propLogic46 _ («conditional_rule.closed-extension-not-t2» (X := (sp64)))
private theorem fact1244 : TopologyByExample.DSpace (sp45) :=
  propLogic45 _ _ fact428 («conditional_rule.closed-extension-d-space» (X := (sp64)))
private theorem fact1245 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic43 _ _ fact429 («conditional_rule.closed-extension-well-filtered» (X := (sp64)))
private theorem fact1246 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic43 _ _ fact430 («conditional_rule.closed-extension-sober» (X := (sp64)))
private theorem fact1247 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic95 _ _ fact431 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp64)))
private theorem fact1248 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic96 _ _ _ fact432 («conditional_rule.closed-extension-scott» (X := (sp64)))
private theorem fact1249 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic43 _ _ fact433 («conditional_rule.closed-extension-b-space» (X := (sp64)))
private theorem fact1250 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic43 _ _ fact434 («conditional_rule.closed-extension-c-space» (X := (sp64)))
private theorem fact1251 : ¬(TopologyByExample.CoreCompactSpace (sp45)) :=
  propLogic43 _ _ fact435 («conditional_rule.closed-extension-core-compact» (X := (sp64)))
private theorem fact1252 : ¬(CompactSpace (sp45)) :=
  propLogic43 _ _ fact436 («conditional_rule.closed-extension-compact» (X := (sp64)))
private theorem fact1253 : ¬(LocallyCompactSpace (sp45)) :=
  propLogic43 _ _ fact437 («conditional_rule.closed-extension-locally-compact» (X := (sp64)))
private theorem fact1254 : ¬(PrespectralSpace (sp45)) :=
  propLogic43 _ _ fact438 («conditional_rule.closed-extension-compact-open-basis» (X := (sp64)))
private theorem fact1255 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic45 _ _ fact439 («conditional_rule.closed-extension-coherent» (X := (sp64)))
private theorem fact1256 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic43 _ _ fact440 («conditional_rule.closed-extension-noetherian» (X := (sp64)))
private theorem fact1257 : ¬(ZeroDimensionalSpace (sp45)) :=
  have _h2753 : Nonempty (sp64) := condition502
  propLogic46 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp64)))
private theorem fact1258 : ¬(Finite (sp45)) :=
  propLogic43 _ _ fact442 («conditional_rule.closed-extension-finite» (X := (sp64)))
private theorem fact1259 : ¬(Countable (sp45)) :=
  propLogic43 _ _ fact443 («conditional_rule.closed-extension-countable» (X := (sp64)))
private theorem fact1260 : FirstCountableTopology (sp45) :=
  propLogic45 _ _ fact444 («conditional_rule.closed-extension-first-countable» (X := (sp64)))
private theorem fact1261 : SecondCountableTopology (sp45) :=
  propLogic45 _ _ fact445 («conditional_rule.closed-extension-second-countable» (X := (sp64)))
private theorem fact1262 : BaireSpace (sp45) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp64)))
private theorem fact1263 : T0Space (sp45) :=
  propLogic45 _ _ fact447 («conditional_rule.closed-extension-t0» (X := (sp64)))
private theorem fact1264 : ¬(TopologyByExample.TDSpace (sp58)) :=
  propLogic61 _ _ _ Shared03.fact398 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1265 : ¬(T1Space (sp58)) :=
  propLogic61 _ _ _ Shared03.fact828 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1266 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic61 _ _ _ Shared03.fact818 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1267 : ¬(T2Space (sp58)) :=
  propLogic61 _ _ _ Shared03.fact830 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1268 : TopologyByExample.DSpace (sp58) :=
  propLogic77 _ _ _ fact379 Shared03.fact407 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1269 : TopologyByExample.WellFilteredSpace (sp58) :=
  propLogic77 _ _ _ fact934 Shared03.fact409 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1270 : TopologyByExample.SoberSpace (sp58) :=
  propLogic77 _ _ _ fact343 Shared03.fact408 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1271 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic56 _ _ _ fact332 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1272 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic56 _ _ _ fact334 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1273 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic56 _ _ _ fact340 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1274 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic56 _ _ _ fact339 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1275 : ¬(TopologyByExample.CoreCompactSpace (sp58)) :=
  propLogic56 _ _ _ fact344 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1276 : ¬(CompactSpace (sp58)) :=
  propLogic56 _ _ _ fact348 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1277 : ¬(LocallyCompactSpace (sp58)) :=
  propLogic56 _ _ _ fact338 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1278 : ¬(PrespectralSpace (sp58)) :=
  propLogic56 _ _ _ fact351 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1279 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic77 _ _ _ fact354 Shared03.fact806 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1280 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic56 _ _ _ fact356 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1281 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic56 _ _ _ fact359 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1282 : ¬(Finite (sp58)) :=
  propLogic56 _ _ _ fact363 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1283 : ¬(Countable (sp58)) :=
  propLogic56 _ _ _ fact366 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1284 : FirstCountableTopology (sp58) :=
  propLogic77 _ _ _ fact369 Shared03.fact426 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1285 : SecondCountableTopology (sp58) :=
  propLogic77 _ _ _ fact368 Shared03.fact425 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1286 : BaireSpace (sp58) :=
  propLogic77 _ _ _ fact926 Shared03.fact803 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1287 : T0Space (sp58) :=
  propLogic77 _ _ _ fact373 Shared03.fact397 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1288 : TopologyByExample.TDSpace (sp31) :=
  propLogic45 _ _ fact1192 («conditional_rule.open-extension-t-d» (X := (sp55)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1289 : Nonempty (sp55) := by
  have h2819 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition955
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h2819
  have h2818 : Nonempty (sp55) := inferInstance
  exact h2818
private theorem fact1290 : ¬(T1Space (sp31)) :=
  have _h2820 : Nonempty (sp55) := condition1289
  propLogic46 _ («conditional_rule.open-extension-not-t1» (X := (sp55)))
private theorem fact1291 : ¬(TopologyByExample.KCSpace (sp31)) :=
  have _h2823 : Nonempty (sp55) := condition1289
  propLogic46 _ («conditional_rule.open-extension-not-kc-space» (X := (sp55)))
private theorem fact1292 : ¬(T2Space (sp31)) :=
  have _h2826 : Nonempty (sp55) := condition1289
  propLogic46 _ («conditional_rule.open-extension-not-t2» (X := (sp55)))
private theorem fact1293 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic43 _ _ fact1196 («conditional_rule.open-extension-d-space» (X := (sp55)))
private theorem fact1294 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic43 _ _ fact1197 («conditional_rule.open-extension-well-filtered» (X := (sp55)))
private theorem fact1295 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic43 _ _ fact1198 («conditional_rule.open-extension-sober» (X := (sp55)))
private theorem fact1296 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic43 _ _ fact1199 («conditional_rule.open-extension-alexandrov» (X := (sp55)))
private theorem fact1297 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic43 _ _ fact1200 («conditional_rule.open-extension-scott» (X := (sp55)))
private theorem fact1298 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic43 _ _ fact1201 («conditional_rule.open-extension-b-space» (X := (sp55)))
private theorem fact1299 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic43 _ _ fact1202 («conditional_rule.open-extension-c-space» (X := (sp55)))
private theorem fact1300 : ¬(TopologyByExample.CoreCompactSpace (sp31)) :=
  propLogic43 _ _ fact1203 («conditional_rule.open-extension-core-compact» (X := (sp55)))
private theorem fact1301 : CompactSpace (sp31) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp55)))
private theorem fact1302 : ¬(LocallyCompactSpace (sp31)) :=
  propLogic43 _ _ fact1205 («conditional_rule.open-extension-locally-compact» (X := (sp55)))
private theorem fact1303 : ¬(PrespectralSpace (sp31)) :=
  propLogic43 _ _ fact1206 («conditional_rule.open-extension-compact-open-basis» (X := (sp55)))
private theorem fact1304 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic45 _ _ fact1207 («conditional_rule.open-extension-coherent» (X := (sp55)))
private theorem fact1305 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic43 _ _ fact1208 («conditional_rule.open-extension-noetherian» (X := (sp55)))
private theorem fact1306 : ¬(ZeroDimensionalSpace (sp31)) :=
  have _h2855 : Nonempty (sp55) := condition1289
  propLogic46 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp55)))
private theorem fact1307 : ¬(Finite (sp31)) :=
  propLogic43 _ _ fact1210 («conditional_rule.open-extension-finite» (X := (sp55)))
private theorem fact1308 : ¬(Countable (sp31)) :=
  propLogic43 _ _ fact1211 («conditional_rule.open-extension-countable» (X := (sp55)))
private theorem fact1309 : FirstCountableTopology (sp31) :=
  propLogic45 _ _ fact1212 («conditional_rule.open-extension-first-countable» (X := (sp55)))
private theorem fact1310 : SecondCountableTopology (sp31) :=
  propLogic45 _ _ fact1213 («conditional_rule.open-extension-second-countable» (X := (sp55)))
private theorem fact1311 : BaireSpace (sp31) :=
  propLogic45 _ _ fact1214 («conditional_rule.open-extension-baire» (X := (sp55)))
private theorem fact1312 : T0Space (sp31) :=
  propLogic45 _ _ fact1215 («conditional_rule.open-extension-t0» (X := (sp55)))
private theorem fact1313 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic38 _ _ fact473 («conditional_rule.closed-extension-t-d» (X := (sp20)))
private theorem fact1314 : ¬(T1Space (sp4)) :=
  propLogic1 _ _ fact1313 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp4)))
private theorem fact1315 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic38 _ _ fact482 («conditional_rule.closed-extension-well-filtered» (X := (sp20)))
private theorem fact1316 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic0 _ _ fact1315 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp4)))
private theorem fact1317 : TopologyByExample.PathPreconnectedSpace (sp4) :=
  propLogic33 _ («conditional_rule.closed-extension-path-connected» (X := (sp20)))
private theorem fact1318 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp20)) :=
  have _h2882 : Nonempty (sp41) := condition477
  propLogic46 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp41)))
private theorem fact1319 : ¬(TopologyByExample.ArcConnectedSpace (sp4)) :=
  propLogic40 _ _ fact1318 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp20)))
private theorem fact1320 : ¬(T2Space (sp4)) :=
  propLogic19 _ _ _ fact1317 fact1319 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp4)))
private theorem fact1321 : TopologyByExample.DSpace (sp4) :=
  propLogic37 _ _ fact481 («conditional_rule.closed-extension-d-space» (X := (sp20)))
private theorem fact1322 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic38 _ _ fact483 («conditional_rule.closed-extension-sober» (X := (sp20)))
private theorem fact1323 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic40 _ _ fact484 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp20)))
private theorem fact1324 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic97 _ _ _ fact485 («conditional_rule.closed-extension-scott» (X := (sp20)))
private theorem fact1325 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic38 _ _ fact486 («conditional_rule.closed-extension-b-space» (X := (sp20)))
private theorem fact1326 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic38 _ _ fact487 («conditional_rule.closed-extension-c-space» (X := (sp20)))
private theorem fact1327 : ¬(TopologyByExample.CoreCompactSpace (sp4)) :=
  propLogic38 _ _ fact488 («conditional_rule.closed-extension-core-compact» (X := (sp20)))
private theorem fact1328 : CompactSpace (sp4) :=
  propLogic37 _ _ fact489 («conditional_rule.closed-extension-compact» (X := (sp20)))
private theorem fact1329 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic38 _ _ fact490 («conditional_rule.closed-extension-locally-compact» (X := (sp20)))
private theorem fact1330 : ¬(PrespectralSpace (sp4)) :=
  propLogic38 _ _ fact491 («conditional_rule.closed-extension-compact-open-basis» (X := (sp20)))
private theorem fact1331 : TopologyByExample.CoherentSpace (sp4) :=
  propLogic37 _ _ fact492 («conditional_rule.closed-extension-coherent» (X := (sp20)))
private theorem fact1332 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic38 _ _ fact493 («conditional_rule.closed-extension-noetherian» (X := (sp20)))
private theorem fact1333 : PreconnectedSpace (sp4) :=
  propLogic3 _ _ fact1317 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp4)))
private theorem fact1334 : ¬(IndiscreteTopology (sp4)) :=
  propLogic0 _ _ fact1332 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp4)))
private theorem fact1335 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic11 _ _ _ fact1333 fact1334 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp4)))
private theorem fact1336 : ¬(Finite (sp4)) :=
  propLogic38 _ _ fact495 («conditional_rule.closed-extension-finite» (X := (sp20)))
private theorem fact1337 : ¬(Countable (sp4)) :=
  propLogic38 _ _ fact496 («conditional_rule.closed-extension-countable» (X := (sp20)))
private theorem fact1338 : FirstCountableTopology (sp4) :=
  propLogic37 _ _ fact497 («conditional_rule.closed-extension-first-countable» (X := (sp20)))
private theorem fact1339 : SecondCountableTopology (sp4) :=
  propLogic37 _ _ fact498 («conditional_rule.closed-extension-second-countable» (X := (sp20)))
private theorem fact1340 : BaireSpace (sp4) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp20)))
private theorem fact1341 : T0Space (sp4) :=
  propLogic37 _ _ fact500 («conditional_rule.closed-extension-t0» (X := (sp20)))
private theorem fact1342 : TopologyByExample.TDSpace (sp22) :=
  propLogic37 _ _ fact501 («conditional_rule.closed-extension-t-d» (X := (sp47)))
private theorem fact1343 : TopologyByExample.PathPreconnectedSpace (sp22) :=
  propLogic33 _ («conditional_rule.closed-extension-path-connected» (X := (sp47)))
private theorem fact1344 : PreconnectedSpace (sp22) :=
  propLogic3 _ _ fact1343 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp22)))
private theorem fact1345 : TopologyByExample.HasIsolatedPoint (sp22) :=
  propLogic33 _ («conditional_rule.closed-extension-isolated-point» (X := (sp47)))
private theorem fact1346 : PreconnectedSpace (sp47) :=
  propLogic33 _ («conditional_rule.open-extension-connected» (X := (sp64)))
private theorem fact1347 : ¬(TotallyDisconnectedSpace (sp64)) :=
  propLogic67 _ _ _ Shared01.fact89 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact1348 : ¬(TopologyByExample.HasDispersionPoint (sp47)) :=
  propLogic112 _ _ fact1347 («conditional_rule.open-extension-dispersion-point» (X := (sp64)))
private theorem fact1349 : ¬(CompletelyNormalSpace (sp64)) :=
  propLogic67 _ _ _ Shared01.fact74 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact1350 : ¬(CompletelyNormalSpace (sp47)) :=
  propLogic43 _ _ fact1349 («conditional_rule.open-extension-completely-normal» (X := (sp64)))
private theorem fact1351 : ¬(TopologyByExample.BiconnectedSpace (sp47)) :=
  propLogic114 _ _ _ _ fact503 fact1348 fact1350 (fun h1 _ h3 ↦ «conditional_rule.not-t1-biconnected-not-dispersion-implies-completely-normal» (X := (sp47)) (h1 := h1) (h3 := h3))
private theorem fact1352 : ¬(TopologyByExample.BiconnectedSpace (sp22)) :=
  propLogic90 _ _ _ fact1346 fact1351 («conditional_rule.closed-extension-biconnected-reflection» (X := (sp47)))
private theorem fact1353 : ¬(Subsingleton (sp22)) :=
  propLogic1 _ _ fact1352 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (sp22)))
private theorem fact1354 : ¬(T1Space (sp22)) :=
  propLogic57 _ _ _ _ fact1344 fact1345 fact1353 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp22)))
private theorem fact1355 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic38 _ _ fact507 («conditional_rule.closed-extension-well-filtered» (X := (sp47)))
private theorem fact1356 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic0 _ _ fact1355 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp22)))
private theorem fact1357 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp47)) :=
  have _h2961 : Nonempty (sp64) := condition502
  propLogic46 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp64)))
private theorem fact1358 : ¬(TopologyByExample.ArcConnectedSpace (sp22)) :=
  propLogic40 _ _ fact1357 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp47)))
private theorem fact1359 : ¬(T2Space (sp22)) :=
  propLogic19 _ _ _ fact1343 fact1358 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp22)))
private theorem fact1360 : TopologyByExample.DSpace (sp22) :=
  propLogic37 _ _ fact506 («conditional_rule.closed-extension-d-space» (X := (sp47)))
private theorem fact1361 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic38 _ _ fact508 («conditional_rule.closed-extension-sober» (X := (sp47)))
private theorem fact1362 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic40 _ _ fact509 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp47)))
private theorem fact1363 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic97 _ _ _ fact510 («conditional_rule.closed-extension-scott» (X := (sp47)))
private theorem fact1364 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic38 _ _ fact511 («conditional_rule.closed-extension-b-space» (X := (sp47)))
private theorem fact1365 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic38 _ _ fact512 («conditional_rule.closed-extension-c-space» (X := (sp47)))
private theorem fact1366 : ¬(TopologyByExample.CoreCompactSpace (sp22)) :=
  propLogic38 _ _ fact513 («conditional_rule.closed-extension-core-compact» (X := (sp47)))
private theorem fact1367 : CompactSpace (sp22) :=
  propLogic37 _ _ fact514 («conditional_rule.closed-extension-compact» (X := (sp47)))
private theorem fact1368 : ¬(LocallyCompactSpace (sp22)) :=
  propLogic38 _ _ fact515 («conditional_rule.closed-extension-locally-compact» (X := (sp47)))
private theorem fact1369 : ¬(PrespectralSpace (sp22)) :=
  propLogic38 _ _ fact516 («conditional_rule.closed-extension-compact-open-basis» (X := (sp47)))
private theorem fact1370 : TopologyByExample.CoherentSpace (sp22) :=
  propLogic37 _ _ fact517 («conditional_rule.closed-extension-coherent» (X := (sp47)))
private theorem fact1371 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic38 _ _ fact518 («conditional_rule.closed-extension-noetherian» (X := (sp47)))
private theorem fact1372 : ¬(IndiscreteTopology (sp22)) :=
  propLogic0 _ _ fact1371 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp22)))
private theorem fact1373 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic11 _ _ _ fact1344 fact1372 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp22)))
private theorem fact1374 : ¬(Finite (sp22)) :=
  propLogic38 _ _ fact520 («conditional_rule.closed-extension-finite» (X := (sp47)))
private theorem fact1375 : ¬(Countable (sp22)) :=
  propLogic38 _ _ fact521 («conditional_rule.closed-extension-countable» (X := (sp47)))
private theorem fact1376 : FirstCountableTopology (sp22) :=
  propLogic37 _ _ fact522 («conditional_rule.closed-extension-first-countable» (X := (sp47)))
private theorem fact1377 : SecondCountableTopology (sp22) :=
  propLogic37 _ _ fact523 («conditional_rule.closed-extension-second-countable» (X := (sp47)))
private theorem fact1378 : BaireSpace (sp22) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp47)))
private theorem fact1379 : T0Space (sp22) :=
  propLogic37 _ _ fact525 («conditional_rule.closed-extension-t0» (X := (sp47)))
private theorem fact1380 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic43 _ _ fact1264 («conditional_rule.open-extension-t-d» (X := (sp58)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1381 : Nonempty (sp58) := by
  have h3009 : Nonempty TopologyByExample.NatTopScottSpace := condition475
  let : Nonempty TopologyByExample.NatTopScottSpace := h3009
  have h3008 : Nonempty (sp58) := inferInstance
  exact h3008
private theorem fact1382 : ¬(T1Space (sp37)) :=
  have _h3010 : Nonempty (sp58) := condition1381
  propLogic46 _ («conditional_rule.open-extension-not-t1» (X := (sp58)))
private theorem fact1383 : ¬(TopologyByExample.KCSpace (sp37)) :=
  have _h3013 : Nonempty (sp58) := condition1381
  propLogic46 _ («conditional_rule.open-extension-not-kc-space» (X := (sp58)))
private theorem fact1384 : ¬(T2Space (sp37)) :=
  have _h3016 : Nonempty (sp58) := condition1381
  propLogic46 _ («conditional_rule.open-extension-not-t2» (X := (sp58)))
private theorem fact1385 : TopologyByExample.DSpace (sp37) :=
  propLogic45 _ _ fact1268 («conditional_rule.open-extension-d-space» (X := (sp58)))
private theorem fact1386 : TopologyByExample.WellFilteredSpace (sp37) :=
  propLogic45 _ _ fact1269 («conditional_rule.open-extension-well-filtered» (X := (sp58)))
private theorem fact1387 : TopologyByExample.SoberSpace (sp37) :=
  propLogic45 _ _ fact1270 («conditional_rule.open-extension-sober» (X := (sp58)))
private theorem fact1388 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic43 _ _ fact1271 («conditional_rule.open-extension-alexandrov» (X := (sp58)))
private theorem fact1389 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic43 _ _ fact1272 («conditional_rule.open-extension-scott» (X := (sp58)))
private theorem fact1390 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic43 _ _ fact1273 («conditional_rule.open-extension-b-space» (X := (sp58)))
private theorem fact1391 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic43 _ _ fact1274 («conditional_rule.open-extension-c-space» (X := (sp58)))
private theorem fact1392 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic43 _ _ fact1275 («conditional_rule.open-extension-core-compact» (X := (sp58)))
private theorem fact1393 : CompactSpace (sp37) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp58)))
private theorem fact1394 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic43 _ _ fact1277 («conditional_rule.open-extension-locally-compact» (X := (sp58)))
private theorem fact1395 : ¬(PrespectralSpace (sp37)) :=
  propLogic43 _ _ fact1278 («conditional_rule.open-extension-compact-open-basis» (X := (sp58)))
private theorem fact1396 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic45 _ _ fact1279 («conditional_rule.open-extension-coherent» (X := (sp58)))
private theorem fact1397 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic43 _ _ fact1280 («conditional_rule.open-extension-noetherian» (X := (sp58)))
private theorem fact1398 : ¬(ZeroDimensionalSpace (sp37)) :=
  have _h3045 : Nonempty (sp58) := condition1381
  propLogic46 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp58)))
private theorem fact1399 : ¬(Finite (sp37)) :=
  propLogic43 _ _ fact1282 («conditional_rule.open-extension-finite» (X := (sp58)))
private theorem fact1400 : ¬(Countable (sp37)) :=
  propLogic43 _ _ fact1283 («conditional_rule.open-extension-countable» (X := (sp58)))
private theorem fact1401 : FirstCountableTopology (sp37) :=
  propLogic45 _ _ fact1284 («conditional_rule.open-extension-first-countable» (X := (sp58)))
private theorem fact1402 : SecondCountableTopology (sp37) :=
  propLogic45 _ _ fact1285 («conditional_rule.open-extension-second-countable» (X := (sp58)))
private theorem fact1403 : BaireSpace (sp37) :=
  propLogic45 _ _ fact1286 («conditional_rule.open-extension-baire» (X := (sp58)))
private theorem fact1404 : T0Space (sp37) :=
  propLogic45 _ _ fact1287 («conditional_rule.open-extension-t0» (X := (sp58)))
private theorem fact1405 : TopologyByExample.TDSpace (sp62) :=
  propLogic45 _ _ fact322 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.KTopology)))
private theorem fact1406 : TopologyByExample.UltraconnectedSpace (sp62) :=
  propLogic33 _ («conditional_rule.open-extension-ultraconnected» (X := (TopologyByExample.KTopology)))
private theorem fact1407 : ¬(LocallyPathConnectedSpace (sp62)) :=
  propLogic43 _ _ fact331 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.KTopology)))
private theorem fact1408 : ¬(IndiscreteTopology (sp62)) :=
  propLogic0 _ _ fact1407 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (sp62)))
private theorem fact1409 : ¬(R0Space (sp62)) :=
  propLogic10 _ _ _ fact1406 fact1408 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (sp62)))
private theorem fact1410 : ¬(T1Space (sp62)) :=
  propLogic1 _ _ fact1409 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (sp62)))
private theorem fact1411 : FirstCountableTopology (sp62) :=
  propLogic45 _ _ fact369 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.KTopology)))
private theorem fact1412 : WeaklyLocallyCompactSpace (sp62) :=
  propLogic33 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.KTopology)))
private theorem fact1413 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_semiregularSpace
private theorem fact1414 : ¬(TopologyByExample.SemiregularSpace (sp62)) :=
  propLogic95 _ _ fact1413 («conditional_rule.open-extension-semiregular-subspace» (X := (TopologyByExample.KTopology)))
private theorem fact1415 : ¬(RegularSpace (sp62)) :=
  propLogic0 _ _ fact1414 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (sp62)))
private theorem fact1416 : ¬(T2Space (sp62)) :=
  propLogic91 _ _ _ fact1412 fact1415 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (sp62)))
private theorem fact1417 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp62)) :=
  propLogic11 _ _ _ fact1411 fact1416 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (sp62)))
private theorem fact1418 : ¬(TopologyByExample.KCSpace (sp62)) :=
  propLogic0 _ _ fact1417 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp62)))
private theorem fact1419 : TopologyByExample.DSpace (sp62) :=
  propLogic45 _ _ fact379 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.KTopology)))
private theorem fact1420 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic45 _ _ fact934 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.KTopology)))
private theorem fact1421 : TopologyByExample.SoberSpace (sp62) :=
  propLogic45 _ _ fact343 («conditional_rule.open-extension-sober» (X := (TopologyByExample.KTopology)))
private theorem fact1422 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic43 _ _ fact332 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.KTopology)))
private theorem fact1423 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic43 _ _ fact334 («conditional_rule.open-extension-scott» (X := (TopologyByExample.KTopology)))
private theorem fact1424 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic43 _ _ fact340 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.KTopology)))
private theorem fact1425 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic43 _ _ fact339 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.KTopology)))
private theorem fact1426 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  propLogic43 _ _ fact344 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.KTopology)))
private theorem fact1427 : CompactSpace (sp62) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.KTopology)))
private theorem fact1428 : ¬(LocallyCompactSpace (sp62)) :=
  propLogic43 _ _ fact338 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.KTopology)))
private theorem fact1429 : ¬(PrespectralSpace (sp62)) :=
  propLogic43 _ _ fact351 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.KTopology)))
private theorem fact1430 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic45 _ _ fact354 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.KTopology)))
private theorem fact1431 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic43 _ _ fact356 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.KTopology)))
private theorem fact1432 : PreconnectedSpace (sp62) :=
  propLogic33 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.KTopology)))
private theorem fact1433 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic11 _ _ _ fact1432 fact1408 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp62)))
private theorem fact1434 : ¬(Finite (sp62)) :=
  propLogic43 _ _ fact363 («conditional_rule.open-extension-finite» (X := (TopologyByExample.KTopology)))
private theorem fact1435 : ¬(Countable (sp62)) :=
  propLogic43 _ _ fact366 («conditional_rule.open-extension-countable» (X := (TopologyByExample.KTopology)))
private theorem fact1436 : SecondCountableTopology (sp62) :=
  propLogic45 _ _ fact368 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.KTopology)))
private theorem fact1437 : BaireSpace (sp62) :=
  propLogic45 _ _ fact926 («conditional_rule.open-extension-baire» (X := (TopologyByExample.KTopology)))
private theorem fact1438 : T0Space (sp62) :=
  propLogic45 _ _ fact373 («conditional_rule.open-extension-t0» (X := (TopologyByExample.KTopology)))
private theorem fact1439 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic43 _ _ fact544 («conditional_rule.closed-extension-t-d» (X := (sp14)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1440 : Nonempty (sp14) := by
  have h3129 : Nonempty TopologyByExample.NatTopScottSpace := condition475
  let : Nonempty TopologyByExample.NatTopScottSpace := h3129
  have h3128 : Nonempty (sp14) := inferInstance
  exact h3128
private theorem fact1441 : ¬(T1Space (sp1)) :=
  have _h3130 : Nonempty (sp14) := condition1440
  propLogic46 _ («conditional_rule.closed-extension-not-t1» (X := (sp14)))
private theorem fact1442 : ¬(TopologyByExample.KCSpace (sp1)) :=
  have _h3133 : Nonempty (sp14) := condition1440
  propLogic46 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp14)))
private theorem fact1443 : ¬(T2Space (sp1)) :=
  have _h3136 : Nonempty (sp14) := condition1440
  propLogic46 _ («conditional_rule.closed-extension-not-t2» (X := (sp14)))
private theorem fact1444 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic43 _ _ fact549 («conditional_rule.closed-extension-d-space» (X := (sp14)))
private theorem fact1445 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic43 _ _ fact551 («conditional_rule.closed-extension-well-filtered» (X := (sp14)))
private theorem fact1446 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic43 _ _ fact553 («conditional_rule.closed-extension-sober» (X := (sp14)))
private theorem fact1447 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic95 _ _ fact554 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp14)))
private theorem fact1448 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic96 _ _ _ fact556 («conditional_rule.closed-extension-scott» (X := (sp14)))
private theorem fact1449 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic43 _ _ fact558 («conditional_rule.closed-extension-b-space» (X := (sp14)))
private theorem fact1450 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic43 _ _ fact560 («conditional_rule.closed-extension-c-space» (X := (sp14)))
private theorem fact1451 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic45 _ _ fact562 («conditional_rule.closed-extension-core-compact» (X := (sp14)))
private theorem fact1452 : ¬(CompactSpace (sp1)) :=
  propLogic43 _ _ fact564 («conditional_rule.closed-extension-compact» (X := (sp14)))
private theorem fact1453 : LocallyCompactSpace (sp1) :=
  propLogic45 _ _ fact566 («conditional_rule.closed-extension-locally-compact» (X := (sp14)))
private theorem fact1454 : PrespectralSpace (sp1) :=
  propLogic45 _ _ fact568 («conditional_rule.closed-extension-compact-open-basis» (X := (sp14)))
private theorem fact1455 : TopologyByExample.CoherentSpace (sp1) :=
  propLogic45 _ _ fact570 («conditional_rule.closed-extension-coherent» (X := (sp14)))
private theorem fact1456 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic43 _ _ fact572 («conditional_rule.closed-extension-noetherian» (X := (sp14)))
private theorem fact1457 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h3165 : Nonempty (sp14) := condition1440
  propLogic46 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp14)))
private theorem fact1458 : ¬(Finite (sp1)) :=
  propLogic43 _ _ fact574 («conditional_rule.closed-extension-finite» (X := (sp14)))
private theorem fact1459 : Countable (sp1) :=
  propLogic45 _ _ fact576 («conditional_rule.closed-extension-countable» (X := (sp14)))
private theorem fact1460 : FirstCountableTopology (sp1) :=
  propLogic45 _ _ fact578 («conditional_rule.closed-extension-first-countable» (X := (sp14)))
private theorem fact1461 : SecondCountableTopology (sp1) :=
  propLogic45 _ _ fact580 («conditional_rule.closed-extension-second-countable» (X := (sp14)))
private theorem fact1462 : BaireSpace (sp1) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp14)))
private theorem fact1463 : T0Space (sp1) :=
  propLogic45 _ _ fact584 («conditional_rule.closed-extension-t0» (X := (sp14)))
private theorem fact1464 : TopologyByExample.TDSpace (sp17) :=
  propLogic45 _ _ fact585 («conditional_rule.closed-extension-t-d» (X := (sp40)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1465 : Nonempty (sp40) := by
  have h3183 : Nonempty TopologyByExample.KhalimskyLine := condition273
  let : Nonempty TopologyByExample.KhalimskyLine := h3183
  have h3182 : Nonempty (sp40) := inferInstance
  exact h3182
private theorem fact1466 : ¬(T1Space (sp17)) :=
  have _h3184 : Nonempty (sp40) := condition1465
  propLogic46 _ («conditional_rule.closed-extension-not-t1» (X := (sp40)))
private theorem fact1467 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have _h3187 : Nonempty (sp40) := condition1465
  propLogic46 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp40)))
private theorem fact1468 : ¬(T2Space (sp17)) :=
  have _h3190 : Nonempty (sp40) := condition1465
  propLogic46 _ («conditional_rule.closed-extension-not-t2» (X := (sp40)))
private theorem fact1469 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic43 _ _ fact548 («conditional_rule.closed-extension-d-space» (X := (sp40)))
private theorem fact1470 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic43 _ _ fact550 («conditional_rule.closed-extension-well-filtered» (X := (sp40)))
private theorem fact1471 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic43 _ _ fact552 («conditional_rule.closed-extension-sober» (X := (sp40)))
private theorem fact1472 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic95 _ _ fact589 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp40)))
private theorem fact1473 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic96 _ _ _ fact555 («conditional_rule.closed-extension-scott» (X := (sp40)))
private theorem fact1474 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic43 _ _ fact557 («conditional_rule.closed-extension-b-space» (X := (sp40)))
private theorem fact1475 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic43 _ _ fact559 («conditional_rule.closed-extension-c-space» (X := (sp40)))
private theorem fact1476 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic45 _ _ fact561 («conditional_rule.closed-extension-core-compact» (X := (sp40)))
private theorem fact1477 : ¬(CompactSpace (sp17)) :=
  propLogic43 _ _ fact563 («conditional_rule.closed-extension-compact» (X := (sp40)))
private theorem fact1478 : LocallyCompactSpace (sp17) :=
  propLogic45 _ _ fact565 («conditional_rule.closed-extension-locally-compact» (X := (sp40)))
private theorem fact1479 : PrespectralSpace (sp17) :=
  propLogic45 _ _ fact567 («conditional_rule.closed-extension-compact-open-basis» (X := (sp40)))
private theorem fact1480 : TopologyByExample.CoherentSpace (sp17) :=
  propLogic45 _ _ fact569 («conditional_rule.closed-extension-coherent» (X := (sp40)))
private theorem fact1481 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic43 _ _ fact571 («conditional_rule.closed-extension-noetherian» (X := (sp40)))
private theorem fact1482 : ¬(ZeroDimensionalSpace (sp17)) :=
  have _h3219 : Nonempty (sp40) := condition1465
  propLogic46 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp40)))
private theorem fact1483 : ¬(Finite (sp17)) :=
  propLogic43 _ _ fact591 («conditional_rule.closed-extension-finite» (X := (sp40)))
private theorem fact1484 : Countable (sp17) :=
  propLogic45 _ _ fact575 («conditional_rule.closed-extension-countable» (X := (sp40)))
private theorem fact1485 : FirstCountableTopology (sp17) :=
  propLogic45 _ _ fact577 («conditional_rule.closed-extension-first-countable» (X := (sp40)))
private theorem fact1486 : SecondCountableTopology (sp17) :=
  propLogic45 _ _ fact579 («conditional_rule.closed-extension-second-countable» (X := (sp40)))
private theorem fact1487 : BaireSpace (sp17) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp40)))
private theorem fact1488 : T0Space (sp17) :=
  propLogic45 _ _ fact583 («conditional_rule.closed-extension-t0» (X := (sp40)))
private theorem fact1489 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic43 _ _ fact592 («conditional_rule.closed-extension-t-d» (X := (sp39)))
private theorem fact1490 : ¬(T1Space (sp15)) :=
  have _h3236 : Nonempty (sp39) := condition671
  propLogic46 _ («conditional_rule.closed-extension-not-t1» (X := (sp39)))
private theorem fact1491 : ¬(TopologyByExample.KCSpace (sp15)) :=
  have _h3239 : Nonempty (sp39) := condition671
  propLogic46 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp39)))
private theorem fact1492 : ¬(T2Space (sp15)) :=
  have _h3242 : Nonempty (sp39) := condition671
  propLogic46 _ («conditional_rule.closed-extension-not-t2» (X := (sp39)))
private theorem fact1493 : TopologyByExample.DSpace (sp15) :=
  propLogic45 _ _ fact596 («conditional_rule.closed-extension-d-space» (X := (sp39)))
private theorem fact1494 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic43 _ _ fact597 («conditional_rule.closed-extension-well-filtered» (X := (sp39)))
private theorem fact1495 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic43 _ _ fact598 («conditional_rule.closed-extension-sober» (X := (sp39)))
private theorem fact1496 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic95 _ _ fact599 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp39)))
private theorem fact1497 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic96 _ _ _ fact600 («conditional_rule.closed-extension-scott» (X := (sp39)))
private theorem fact1498 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic43 _ _ fact601 («conditional_rule.closed-extension-b-space» (X := (sp39)))
private theorem fact1499 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic43 _ _ fact602 («conditional_rule.closed-extension-c-space» (X := (sp39)))
private theorem fact1500 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic45 _ _ fact603 («conditional_rule.closed-extension-core-compact» (X := (sp39)))
private theorem fact1501 : ¬(CompactSpace (sp15)) :=
  propLogic43 _ _ fact604 («conditional_rule.closed-extension-compact» (X := (sp39)))
private theorem fact1502 : LocallyCompactSpace (sp15) :=
  propLogic45 _ _ fact605 («conditional_rule.closed-extension-locally-compact» (X := (sp39)))
private theorem fact1503 : PrespectralSpace (sp15) :=
  propLogic45 _ _ fact606 («conditional_rule.closed-extension-compact-open-basis» (X := (sp39)))
private theorem fact1504 : TopologyByExample.CoherentSpace (sp15) :=
  propLogic45 _ _ fact607 («conditional_rule.closed-extension-coherent» (X := (sp39)))
private theorem fact1505 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic43 _ _ fact608 («conditional_rule.closed-extension-noetherian» (X := (sp39)))
private theorem fact1506 : ¬(ZeroDimensionalSpace (sp15)) :=
  have _h3271 : Nonempty (sp39) := condition671
  propLogic46 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp39)))
private theorem fact1507 : ¬(Finite (sp15)) :=
  propLogic43 _ _ fact610 («conditional_rule.closed-extension-finite» (X := (sp39)))
private theorem fact1508 : Countable (sp15) :=
  propLogic45 _ _ fact611 («conditional_rule.closed-extension-countable» (X := (sp39)))
private theorem fact1509 : FirstCountableTopology (sp15) :=
  propLogic45 _ _ fact612 («conditional_rule.closed-extension-first-countable» (X := (sp39)))
private theorem fact1510 : SecondCountableTopology (sp15) :=
  propLogic45 _ _ fact613 («conditional_rule.closed-extension-second-countable» (X := (sp39)))
private theorem fact1511 : BaireSpace (sp15) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp39)))
private theorem fact1512 : T0Space (sp15) :=
  propLogic45 _ _ fact615 («conditional_rule.closed-extension-t0» (X := (sp39)))
private theorem fact1513 : TopologyByExample.TDSpace (sp42) :=
  propLogic45 _ _ fact616 («conditional_rule.closed-extension-t-d» (X := (sp63)))
private theorem fact1514 : ¬(T1Space (sp42)) :=
  have _h3288 : Nonempty (sp63) := condition696
  propLogic46 _ («conditional_rule.closed-extension-not-t1» (X := (sp63)))
private theorem fact1515 : ¬(TopologyByExample.KCSpace (sp42)) :=
  have _h3291 : Nonempty (sp63) := condition696
  propLogic46 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp63)))
private theorem fact1516 : ¬(T2Space (sp42)) :=
  have _h3294 : Nonempty (sp63) := condition696
  propLogic46 _ («conditional_rule.closed-extension-not-t2» (X := (sp63)))
private theorem fact1517 : TopologyByExample.DSpace (sp42) :=
  propLogic45 _ _ fact620 («conditional_rule.closed-extension-d-space» (X := (sp63)))
private theorem fact1518 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic43 _ _ fact621 («conditional_rule.closed-extension-well-filtered» (X := (sp63)))
private theorem fact1519 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic43 _ _ fact622 («conditional_rule.closed-extension-sober» (X := (sp63)))
private theorem fact1520 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic95 _ _ fact623 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp63)))
private theorem fact1521 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic96 _ _ _ fact624 («conditional_rule.closed-extension-scott» (X := (sp63)))
private theorem fact1522 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic43 _ _ fact625 («conditional_rule.closed-extension-b-space» (X := (sp63)))
private theorem fact1523 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic43 _ _ fact626 («conditional_rule.closed-extension-c-space» (X := (sp63)))
private theorem fact1524 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic45 _ _ fact627 («conditional_rule.closed-extension-core-compact» (X := (sp63)))
private theorem fact1525 : ¬(CompactSpace (sp42)) :=
  propLogic43 _ _ fact628 («conditional_rule.closed-extension-compact» (X := (sp63)))
private theorem fact1526 : LocallyCompactSpace (sp42) :=
  propLogic45 _ _ fact629 («conditional_rule.closed-extension-locally-compact» (X := (sp63)))
private theorem fact1527 : PrespectralSpace (sp42) :=
  propLogic45 _ _ fact630 («conditional_rule.closed-extension-compact-open-basis» (X := (sp63)))
private theorem fact1528 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic45 _ _ fact631 («conditional_rule.closed-extension-coherent» (X := (sp63)))
private theorem fact1529 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic43 _ _ fact632 («conditional_rule.closed-extension-noetherian» (X := (sp63)))
private theorem fact1530 : ¬(ZeroDimensionalSpace (sp42)) :=
  have _h3323 : Nonempty (sp63) := condition696
  propLogic46 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp63)))
private theorem fact1531 : ¬(Finite (sp42)) :=
  propLogic43 _ _ fact634 («conditional_rule.closed-extension-finite» (X := (sp63)))
private theorem fact1532 : Countable (sp42) :=
  propLogic45 _ _ fact635 («conditional_rule.closed-extension-countable» (X := (sp63)))
private theorem fact1533 : FirstCountableTopology (sp42) :=
  propLogic45 _ _ fact636 («conditional_rule.closed-extension-first-countable» (X := (sp63)))
private theorem fact1534 : SecondCountableTopology (sp42) :=
  propLogic45 _ _ fact637 («conditional_rule.closed-extension-second-countable» (X := (sp63)))
private theorem fact1535 : BaireSpace (sp42) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp63)))
private theorem fact1536 : T0Space (sp42) :=
  propLogic45 _ _ fact639 («conditional_rule.closed-extension-t0» (X := (sp63)))
private theorem fact1537 : TopologyByExample.DSpace (sp53) :=
  propLogic76 _ _ _ Shared03.fact407 Shared03.fact87 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1538 : TopologyByExample.WellFilteredSpace (sp53) :=
  propLogic76 _ _ _ Shared03.fact409 Shared03.fact107 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1539 : TopologyByExample.SoberSpace (sp53) :=
  propLogic76 _ _ _ Shared03.fact408 Shared03.fact100 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1540 : TopologyByExample.ScottTopologySpace (sp53) :=
  propLogic76 _ _ _ Shared01.fact893 Shared03.fact98 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1541 : BaireSpace (sp53) :=
  propLogic76 _ _ _ Shared03.fact803 Shared03.fact75 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1542 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic38 _ _ fact670 («conditional_rule.closed-extension-t-d» (X := (sp16)))
private theorem fact1543 : ¬(T1Space (sp2)) :=
  propLogic1 _ _ fact1542 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp2)))
private theorem fact1544 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic38 _ _ fact676 («conditional_rule.closed-extension-well-filtered» (X := (sp16)))
private theorem fact1545 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic0 _ _ fact1544 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp2)))
private theorem fact1546 : TopologyByExample.PathPreconnectedSpace (sp2) :=
  propLogic33 _ («conditional_rule.closed-extension-path-connected» (X := (sp16)))
private theorem fact1547 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp16)) :=
  have _h3360 : Nonempty (sp39) := condition671
  propLogic46 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp39)))
private theorem fact1548 : ¬(TopologyByExample.ArcConnectedSpace (sp2)) :=
  propLogic40 _ _ fact1547 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp16)))
private theorem fact1549 : ¬(T2Space (sp2)) :=
  propLogic19 _ _ _ fact1546 fact1548 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp2)))
private theorem fact1550 : TopologyByExample.DSpace (sp2) :=
  propLogic37 _ _ fact675 («conditional_rule.closed-extension-d-space» (X := (sp16)))
private theorem fact1551 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic38 _ _ fact677 («conditional_rule.closed-extension-sober» (X := (sp16)))
private theorem fact1552 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic40 _ _ fact678 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp16)))
private theorem fact1553 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic97 _ _ _ fact679 («conditional_rule.closed-extension-scott» (X := (sp16)))
private theorem fact1554 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic38 _ _ fact680 («conditional_rule.closed-extension-b-space» (X := (sp16)))
private theorem fact1555 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic38 _ _ fact681 («conditional_rule.closed-extension-c-space» (X := (sp16)))
private theorem fact1556 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic37 _ _ fact682 («conditional_rule.closed-extension-core-compact» (X := (sp16)))
private theorem fact1557 : CompactSpace (sp2) :=
  propLogic37 _ _ fact683 («conditional_rule.closed-extension-compact» (X := (sp16)))
private theorem fact1558 : LocallyCompactSpace (sp2) :=
  propLogic37 _ _ fact684 («conditional_rule.closed-extension-locally-compact» (X := (sp16)))
private theorem fact1559 : PrespectralSpace (sp2) :=
  propLogic37 _ _ fact685 («conditional_rule.closed-extension-compact-open-basis» (X := (sp16)))
private theorem fact1560 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic37 _ _ fact686 («conditional_rule.closed-extension-coherent» (X := (sp16)))
private theorem fact1561 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic38 _ _ fact687 («conditional_rule.closed-extension-noetherian» (X := (sp16)))
private theorem fact1562 : PreconnectedSpace (sp2) :=
  propLogic3 _ _ fact1546 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp2)))
private theorem fact1563 : ¬(IndiscreteTopology (sp2)) :=
  propLogic0 _ _ fact1561 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp2)))
private theorem fact1564 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic11 _ _ _ fact1562 fact1563 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp2)))
private theorem fact1565 : ¬(Finite (sp2)) :=
  propLogic38 _ _ fact689 («conditional_rule.closed-extension-finite» (X := (sp16)))
private theorem fact1566 : Countable (sp2) :=
  propLogic37 _ _ fact690 («conditional_rule.closed-extension-countable» (X := (sp16)))
private theorem fact1567 : FirstCountableTopology (sp2) :=
  propLogic37 _ _ fact691 («conditional_rule.closed-extension-first-countable» (X := (sp16)))
private theorem fact1568 : SecondCountableTopology (sp2) :=
  propLogic37 _ _ fact692 («conditional_rule.closed-extension-second-countable» (X := (sp16)))
private theorem fact1569 : BaireSpace (sp2) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp16)))
private theorem fact1570 : T0Space (sp2) :=
  propLogic37 _ _ fact694 («conditional_rule.closed-extension-t0» (X := (sp16)))
private theorem fact1571 : TopologyByExample.TDSpace (sp21) :=
  propLogic37 _ _ fact695 («conditional_rule.closed-extension-t-d» (X := (sp44)))
private theorem fact1572 : TopologyByExample.PathPreconnectedSpace (sp21) :=
  propLogic33 _ («conditional_rule.closed-extension-path-connected» (X := (sp44)))
private theorem fact1573 : PreconnectedSpace (sp21) :=
  propLogic3 _ _ fact1572 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp21)))
private theorem fact1574 : TopologyByExample.HasIsolatedPoint (sp21) :=
  propLogic33 _ («conditional_rule.closed-extension-isolated-point» (X := (sp44)))
private theorem fact1575 : PreconnectedSpace (sp44) :=
  propLogic33 _ («conditional_rule.open-extension-connected» (X := (sp63)))
private theorem fact1576 : ¬(TotallyDisconnectedSpace (sp63)) :=
  propLogic67 _ _ _ Shared01.fact89 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact1577 : ¬(TopologyByExample.HasDispersionPoint (sp44)) :=
  propLogic112 _ _ fact1576 («conditional_rule.open-extension-dispersion-point» (X := (sp63)))
private theorem fact1578 : ¬(CompletelyNormalSpace (sp63)) :=
  propLogic67 _ _ _ Shared01.fact74 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact1579 : ¬(CompletelyNormalSpace (sp44)) :=
  propLogic43 _ _ fact1578 («conditional_rule.open-extension-completely-normal» (X := (sp63)))
private theorem fact1580 : ¬(TopologyByExample.BiconnectedSpace (sp44)) :=
  propLogic114 _ _ _ _ fact697 fact1577 fact1579 (fun h1 _ h3 ↦ «conditional_rule.not-t1-biconnected-not-dispersion-implies-completely-normal» (X := (sp44)) (h1 := h1) (h3 := h3))
private theorem fact1581 : ¬(TopologyByExample.BiconnectedSpace (sp21)) :=
  propLogic90 _ _ _ fact1575 fact1580 («conditional_rule.closed-extension-biconnected-reflection» (X := (sp44)))
private theorem fact1582 : ¬(Subsingleton (sp21)) :=
  propLogic1 _ _ fact1581 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (sp21)))
private theorem fact1583 : ¬(T1Space (sp21)) :=
  propLogic57 _ _ _ _ fact1573 fact1574 fact1582 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp21)))
private theorem fact1584 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic38 _ _ fact701 («conditional_rule.closed-extension-well-filtered» (X := (sp44)))
private theorem fact1585 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic0 _ _ fact1584 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp21)))
private theorem fact1586 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp44)) :=
  have _h3439 : Nonempty (sp63) := condition696
  propLogic46 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp63)))
private theorem fact1587 : ¬(TopologyByExample.ArcConnectedSpace (sp21)) :=
  propLogic40 _ _ fact1586 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp44)))
private theorem fact1588 : ¬(T2Space (sp21)) :=
  propLogic19 _ _ _ fact1572 fact1587 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp21)))
private theorem fact1589 : TopologyByExample.DSpace (sp21) :=
  propLogic37 _ _ fact700 («conditional_rule.closed-extension-d-space» (X := (sp44)))
private theorem fact1590 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic38 _ _ fact702 («conditional_rule.closed-extension-sober» (X := (sp44)))
private theorem fact1591 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic40 _ _ fact703 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp44)))
private theorem fact1592 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic97 _ _ _ fact704 («conditional_rule.closed-extension-scott» (X := (sp44)))
private theorem fact1593 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic38 _ _ fact705 («conditional_rule.closed-extension-b-space» (X := (sp44)))
private theorem fact1594 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic38 _ _ fact706 («conditional_rule.closed-extension-c-space» (X := (sp44)))
private theorem fact1595 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic37 _ _ fact707 («conditional_rule.closed-extension-core-compact» (X := (sp44)))
private theorem fact1596 : CompactSpace (sp21) :=
  propLogic37 _ _ fact708 («conditional_rule.closed-extension-compact» (X := (sp44)))
private theorem fact1597 : LocallyCompactSpace (sp21) :=
  propLogic37 _ _ fact709 («conditional_rule.closed-extension-locally-compact» (X := (sp44)))
private theorem fact1598 : PrespectralSpace (sp21) :=
  propLogic37 _ _ fact710 («conditional_rule.closed-extension-compact-open-basis» (X := (sp44)))
private theorem fact1599 : TopologyByExample.CoherentSpace (sp21) :=
  propLogic37 _ _ fact711 («conditional_rule.closed-extension-coherent» (X := (sp44)))
private theorem fact1600 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic38 _ _ fact712 («conditional_rule.closed-extension-noetherian» (X := (sp44)))
private theorem fact1601 : ¬(IndiscreteTopology (sp21)) :=
  propLogic0 _ _ fact1600 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp21)))
private theorem fact1602 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic11 _ _ _ fact1573 fact1601 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp21)))
private theorem fact1603 : ¬(Finite (sp21)) :=
  propLogic38 _ _ fact714 («conditional_rule.closed-extension-finite» (X := (sp44)))
private theorem fact1604 : Countable (sp21) :=
  propLogic37 _ _ fact715 («conditional_rule.closed-extension-countable» (X := (sp44)))
private theorem fact1605 : FirstCountableTopology (sp21) :=
  propLogic37 _ _ fact716 («conditional_rule.closed-extension-first-countable» (X := (sp44)))
private theorem fact1606 : SecondCountableTopology (sp21) :=
  propLogic37 _ _ fact717 («conditional_rule.closed-extension-second-countable» (X := (sp44)))
private theorem fact1607 : BaireSpace (sp21) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp44)))
private theorem fact1608 : T0Space (sp21) :=
  propLogic37 _ _ fact719 («conditional_rule.closed-extension-t0» (X := (sp44)))
private theorem fact1609 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic43 _ _ Shared01.fact864 («conditional_rule.open-extension-t-d» (X := (sp53)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1610 : Nonempty (sp53) := by
  have h3487 : Nonempty TopologyByExample.NatTopScottSpace := condition475
  let : Nonempty TopologyByExample.NatTopScottSpace := h3487
  have h3486 : Nonempty (sp53) := inferInstance
  exact h3486
private theorem fact1611 : ¬(T1Space (sp30)) :=
  have _h3488 : Nonempty (sp53) := condition1610
  propLogic46 _ («conditional_rule.open-extension-not-t1» (X := (sp53)))
private theorem fact1612 : ¬(TopologyByExample.KCSpace (sp30)) :=
  have _h3491 : Nonempty (sp53) := condition1610
  propLogic46 _ («conditional_rule.open-extension-not-kc-space» (X := (sp53)))
private theorem fact1613 : ¬(T2Space (sp30)) :=
  have _h3494 : Nonempty (sp53) := condition1610
  propLogic46 _ («conditional_rule.open-extension-not-t2» (X := (sp53)))
private theorem fact1614 : TopologyByExample.DSpace (sp30) :=
  propLogic45 _ _ fact1537 («conditional_rule.open-extension-d-space» (X := (sp53)))
private theorem fact1615 : TopologyByExample.WellFilteredSpace (sp30) :=
  propLogic45 _ _ fact1538 («conditional_rule.open-extension-well-filtered» (X := (sp53)))
private theorem fact1616 : TopologyByExample.SoberSpace (sp30) :=
  propLogic45 _ _ fact1539 («conditional_rule.open-extension-sober» (X := (sp53)))
private theorem fact1617 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic43 _ _ Shared01.fact829 («conditional_rule.open-extension-alexandrov» (X := (sp53)))
private theorem fact1618 : TopologyByExample.ScottTopologySpace (sp30) :=
  propLogic45 _ _ fact1540 («conditional_rule.open-extension-scott» (X := (sp53)))
private theorem fact1619 : TopologyByExample.BSpace (sp30) :=
  propLogic45 _ _ Shared01.fact832 («conditional_rule.open-extension-b-space» (X := (sp53)))
private theorem fact1620 : TopologyByExample.CSpace (sp30) :=
  propLogic45 _ _ Shared01.fact834 («conditional_rule.open-extension-c-space» (X := (sp53)))
private theorem fact1621 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic45 _ _ Shared01.fact846 («conditional_rule.open-extension-core-compact» (X := (sp53)))
private theorem fact1622 : CompactSpace (sp30) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp53)))
private theorem fact1623 : LocallyCompactSpace (sp30) :=
  propLogic45 _ _ Shared01.fact859 («conditional_rule.open-extension-locally-compact» (X := (sp53)))
private theorem fact1624 : PrespectralSpace (sp30) :=
  propLogic45 _ _ Shared01.fact843 («conditional_rule.open-extension-compact-open-basis» (X := (sp53)))
private theorem fact1625 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic45 _ _ Shared01.fact837 («conditional_rule.open-extension-coherent» (X := (sp53)))
private theorem fact1626 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic43 _ _ Shared01.fact861 («conditional_rule.open-extension-noetherian» (X := (sp53)))
private theorem fact1627 : ¬(ZeroDimensionalSpace (sp30)) :=
  have _h3523 : Nonempty (sp53) := condition1610
  propLogic46 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp53)))
private theorem fact1628 : ¬(Finite (sp30)) :=
  propLogic43 _ _ Shared01.fact850 («conditional_rule.open-extension-finite» (X := (sp53)))
private theorem fact1629 : Countable (sp30) :=
  propLogic45 _ _ Shared01.fact848 («conditional_rule.open-extension-countable» (X := (sp53)))
private theorem fact1630 : FirstCountableTopology (sp30) :=
  propLogic45 _ _ Shared01.fact852 («conditional_rule.open-extension-first-countable» (X := (sp53)))
private theorem fact1631 : SecondCountableTopology (sp30) :=
  propLogic45 _ _ Shared01.fact863 («conditional_rule.open-extension-second-countable» (X := (sp53)))
private theorem fact1632 : BaireSpace (sp30) :=
  propLogic45 _ _ fact1541 («conditional_rule.open-extension-baire» (X := (sp53)))
private theorem fact1633 : T0Space (sp30) :=
  propLogic45 _ _ Shared01.fact867 («conditional_rule.open-extension-t0» (X := (sp53)))
private theorem fact1634 : TopologyByExample.TDSpace (sp60) :=
  propLogic45 _ _ Shared03.fact103 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1635 : ¬(T1Space (sp60)) :=
  have _h3540 : Nonempty TopologyByExample.KhalimskyLine := condition273
  propLogic46 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1636 : ¬(TopologyByExample.KCSpace (sp60)) :=
  have _h3543 : Nonempty TopologyByExample.KhalimskyLine := condition273
  propLogic46 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1637 : ¬(T2Space (sp60)) :=
  have _h3546 : Nonempty TopologyByExample.KhalimskyLine := condition273
  propLogic46 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1638 : TopologyByExample.DSpace (sp60) :=
  propLogic45 _ _ Shared03.fact87 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1639 : TopologyByExample.WellFilteredSpace (sp60) :=
  propLogic45 _ _ Shared03.fact107 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1640 : TopologyByExample.SoberSpace (sp60) :=
  propLogic45 _ _ Shared03.fact100 («conditional_rule.open-extension-sober» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1641 : AlexandrovDiscrete (sp60) :=
  propLogic45 _ _ Shared03.fact72 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1642 : TopologyByExample.ScottTopologySpace (sp60) :=
  propLogic45 _ _ Shared03.fact98 («conditional_rule.open-extension-scott» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1643 : TopologyByExample.BSpace (sp60) :=
  propLogic45 _ _ Shared03.fact73 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1644 : TopologyByExample.CSpace (sp60) :=
  propLogic45 _ _ Shared03.fact77 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1645 : TopologyByExample.CoreCompactSpace (sp60) :=
  propLogic45 _ _ Shared03.fact85 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1646 : CompactSpace (sp60) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1647 : LocallyCompactSpace (sp60) :=
  propLogic45 _ _ Shared03.fact84 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1648 : PrespectralSpace (sp60) :=
  propLogic45 _ _ Shared03.fact82 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1649 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic45 _ _ Shared03.fact78 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1650 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic43 _ _ Shared03.fact94 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1651 : ¬(ZeroDimensionalSpace (sp60)) :=
  have _h3575 : Nonempty TopologyByExample.KhalimskyLine := condition273
  propLogic46 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1652 : ¬(Finite (sp60)) :=
  propLogic43 _ _ Shared03.fact88 («conditional_rule.open-extension-finite» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1653 : Countable (sp60) :=
  propLogic45 _ _ Shared03.fact86 («conditional_rule.open-extension-countable» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1654 : FirstCountableTopology (sp60) :=
  propLogic45 _ _ Shared03.fact89 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1655 : SecondCountableTopology (sp60) :=
  propLogic45 _ _ Shared03.fact99 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1656 : BaireSpace (sp60) :=
  propLogic45 _ _ Shared03.fact75 («conditional_rule.open-extension-baire» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1657 : T0Space (sp60) :=
  propLogic45 _ _ Shared03.fact102 («conditional_rule.open-extension-t0» (X := (TopologyByExample.KhalimskyLine)))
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
theorem witness6 : (TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact26, fact27, fact28, fact29, fact30, fact32, fact33, fact34, fact35, fact36, fact37, fact38, fact39, fact40, fact41, fact42, fact43, fact44, fact45, fact46, fact47, fact48, fact49⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises6 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (49 : Nat).testBit i.val) :=
  Core.mk_realises 49 (dec_true fact26) (dec_false fact27) (dec_false fact28) (dec_false fact29) (dec_true fact30) (dec_true fact32) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_false fact39) (dec_false fact40) (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_false fact44) (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_false fact49)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow6 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (49 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact50, realises6⟩
-- 00000000100000000000000: sum(real-scott, sum(johnstone-dcpo, poset-two-zeros))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness11 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) := ⟨Shared01.fact982, fact51, fact52, fact53, Shared01.fact961, Shared01.fact986, Shared01.fact980, Shared01.fact941, Shared01.fact975, Shared01.fact944, Shared01.fact952, Shared01.fact958, fact54, Shared01.fact969, Shared01.fact955, Shared01.fact954, Shared01.fact971, fact55, Shared01.fact964, Shared01.fact959, Shared01.fact966, Shared01.fact977, Shared01.fact946⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises11 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))) = (fun i ↦ (256 : Nat).testBit i.val) :=
  Core.mk_realises 256 (dec_false Shared01.fact982) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_false Shared01.fact961) (dec_false Shared01.fact986) (dec_false Shared01.fact980) (dec_false Shared01.fact941) (dec_true Shared01.fact975) (dec_false Shared01.fact944) (dec_false Shared01.fact952) (dec_false Shared01.fact958) (dec_false fact54) (dec_false Shared01.fact969) (dec_false Shared01.fact955) (dec_false Shared01.fact954) (dec_false Shared01.fact971) (dec_false fact55) (dec_false Shared01.fact964) (dec_false Shared01.fact959) (dec_false Shared01.fact966) (dec_false Shared01.fact977) (dec_false Shared01.fact946)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow11 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (256 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))), inferInstance, Shared01.fact985, realises11⟩
-- 00001000000010000000000: open-extension(product(telophase, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness16 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact56, fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact75, fact76, fact77, fact78, fact79⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises16 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4112 : Nat).testBit i.val) :=
  Core.mk_realises 4112 (dec_false fact56) (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_true fact61) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_true fact69) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_false fact79)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow16 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4112 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact80, realises16⟩
-- 00001000000101000000000: sum(spec-reals, product(line-two-origins, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness29 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact81, fact82, fact86, fact88, fact90, fact92, fact94, fact96, fact98, fact100, fact102, fact104, fact106, fact108, fact110, fact112, fact114, fact116, fact118, fact120, fact122, fact124, fact126⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises29 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (10256 : Nat).testBit i.val) :=
  Core.mk_realises 10256 (dec_false fact81) (dec_false fact82) (dec_false fact86) (dec_false fact88) (dec_true fact90) (dec_false fact92) (dec_false fact94) (dec_false fact96) (dec_false fact98) (dec_false fact100) (dec_false fact102) (dec_true fact104) (dec_false fact106) (dec_true fact108) (dec_false fact110) (dec_false fact112) (dec_false fact114) (dec_false fact116) (dec_false fact118) (dec_false fact120) (dec_false fact122) (dec_false fact124) (dec_false fact126)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow29 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10256 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact128, realises29⟩
-- 11001000000101000000000: product(line-two-origins, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness31 : (TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact129, fact130, fact85, fact87, fact89, fact91, fact93, fact95, fact97, fact99, fact101, fact103, fact105, fact107, fact109, fact111, fact113, fact115, fact117, fact119, fact121, fact123, fact125⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises31 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (10259 : Nat).testBit i.val) :=
  Core.mk_realises 10259 (dec_true fact129) (dec_true fact130) (dec_false fact85) (dec_false fact87) (dec_true fact89) (dec_false fact91) (dec_false fact93) (dec_false fact95) (dec_false fact97) (dec_false fact99) (dec_false fact101) (dec_true fact103) (dec_false fact105) (dec_true fact107) (dec_false fact109) (dec_false fact111) (dec_false fact113) (dec_false fact115) (dec_false fact117) (dec_false fact119) (dec_false fact121) (dec_false fact123) (dec_false fact125)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow31 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10259 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact127, realises31⟩
-- 11111110000000010001000: sum(arens-space, kirch-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness179 : (TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (T1Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (T2Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (Countable ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) := ⟨fact134, fact135, fact137, fact138, fact140, fact142, fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact154, fact155, fact160, fact161, fact163, fact164, fact165, fact170⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises179 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)) = (fun i ↦ (557183 : Nat).testBit i.val) :=
  Core.mk_realises 557183 (dec_true fact134) (dec_true fact135) (dec_true fact137) (dec_true fact138) (dec_true fact140) (dec_true fact142) (dec_true fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_true fact154) (dec_false fact155) (dec_false fact160) (dec_false fact161) (dec_true fact163) (dec_false fact164) (dec_false fact165) (dec_false fact170)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow179 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557183 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)), inferInstance, fact172, realises179⟩
-- 10000000000101000000110: product(line-two-origins, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness340 : (TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) := ⟨Shared01.fact477, Shared01.fact480, Shared01.fact470, Shared01.fact484, Shared01.fact468, Shared01.fact485, Shared01.fact474, fact174, fact175, fact176, fact177, Shared01.fact467, Shared01.fact464, Shared01.fact471, fact178, Shared01.fact460, fact179, fact180, fact181, fact182, fact184, fact186, Shared01.fact458⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises340 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3155969 : Nat).testBit i.val) :=
  Core.mk_realises 3155969 (dec_true Shared01.fact477) (dec_false Shared01.fact480) (dec_false Shared01.fact470) (dec_false Shared01.fact484) (dec_false Shared01.fact468) (dec_false Shared01.fact485) (dec_false Shared01.fact474) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_true Shared01.fact467) (dec_false Shared01.fact464) (dec_true Shared01.fact471) (dec_false fact178) (dec_false Shared01.fact460) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_true fact184) (dec_true fact186) (dec_false Shared01.fact458)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow340 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155969 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)), inferInstance, Shared01.fact479, realises340⟩
-- 00001000000101000000110: sum(line-two-origins, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness341 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises341 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3155984 : Nat).testBit i.val) :=
  Core.mk_realises 3155984 (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_true fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_true fact198) (dec_false fact199) (dec_true fact200) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_true fact207) (dec_true fact208) (dec_false fact209)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow341 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155984 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact210, realises341⟩
-- 00000000000101100000110: sum(nat-top-scott, sum(khalimsky-line, product(cantor-two-origins, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness355 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact211, fact212, fact213, fact214, fact216, fact218, fact220, fact221, fact223, fact225, fact227, fact229, fact231, fact233, fact235, fact237, fact239, fact240, fact241, fact243, fact245, fact247, fact249⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises355 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3172352 : Nat).testBit i.val) :=
  Core.mk_realises 3172352 (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_false fact216) (dec_false fact218) (dec_false fact220) (dec_false fact221) (dec_false fact223) (dec_false fact225) (dec_false fact227) (dec_true fact229) (dec_false fact231) (dec_true fact233) (dec_true fact235) (dec_false fact237) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact243) (dec_true fact245) (dec_true fact247) (dec_false fact249)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow355 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172352 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact251, realises355⟩
-- 10000000000101100000110: sum(khalimsky-line, product(cantor-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness356 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) := ⟨fact252, fact253, fact254, fact255, fact215, fact217, fact219, fact256, fact222, fact224, fact226, fact228, fact230, fact232, fact234, fact236, fact238, fact257, fact258, fact242, fact244, fact246, fact248⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises356 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3172353 : Nat).testBit i.val) :=
  Core.mk_realises 3172353 (dec_true fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_false fact215) (dec_false fact217) (dec_false fact219) (dec_false fact256) (dec_false fact222) (dec_false fact224) (dec_false fact226) (dec_true fact228) (dec_false fact230) (dec_true fact232) (dec_true fact234) (dec_false fact236) (dec_false fact238) (dec_false fact257) (dec_false fact258) (dec_false fact242) (dec_true fact244) (dec_true fact246) (dec_false fact248)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow356 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172353 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))), inferInstance, fact250, realises356⟩
-- 00001000000101100000110: sum(product(cofinite-naturals, nat-top-scott), product(khalimsky-line, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness357 : (¬(TopologyByExample.TDSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact259, fact260, fact261, fact262, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact272, fact276, fact278, fact280, fact282, fact284, fact285, fact286, fact288, fact290, fact292, fact293⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises357 : Core.studyRow (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3172368 : Nat).testBit i.val) :=
  Core.mk_realises 3172368 (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_true fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_true fact272) (dec_false fact276) (dec_true fact278) (dec_true fact280) (dec_false fact282) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_false fact288) (dec_true fact290) (dec_true fact292) (dec_false fact293)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow357 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172368 : Nat).testBit i.val) :=
  ⟨(((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact295, realises357⟩
-- 10001000000101100000110: sum(khalimsky-line, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness358 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises358 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3172369 : Nat).testBit i.val) :=
  Core.mk_realises 3172369 (dec_true fact296) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_true fact300) (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_true fact307) (dec_false fact308) (dec_true fact309) (dec_true fact310) (dec_false fact311) (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_true fact316) (dec_true fact317) (dec_false fact318)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow358 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172369 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact319, realises358⟩
-- 10000000000000010000110: sum(k-topology, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness372 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact333, fact335, fact341, fact342, fact345, fact349, fact350, fact352, fact355, fact357, fact360, fact364, fact367, fact370, fact371, fact372⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises372 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3178497 : Nat).testBit i.val) :=
  Core.mk_realises 3178497 (dec_true fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_false fact333) (dec_false fact335) (dec_false fact341) (dec_false fact342) (dec_false fact345) (dec_false fact349) (dec_false fact350) (dec_false fact352) (dec_true fact355) (dec_false fact357) (dec_false fact360) (dec_false fact364) (dec_false fact367) (dec_true fact370) (dec_true fact371) (dec_false fact372)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow372 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178497 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact374, realises372⟩
-- 00001000000000010000110: sum(k-topology, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness373 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact375, fact376, fact377, fact378, fact380, fact381, fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises373 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3178512 : Nat).testBit i.val) :=
  Core.mk_realises 3178512 (dec_false fact375) (dec_false fact376) (dec_false fact377) (dec_false fact378) (dec_true fact380) (dec_false fact381) (dec_false fact382) (dec_false fact383) (dec_false fact384) (dec_false fact385) (dec_false fact386) (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_false fact390) (dec_true fact391) (dec_false fact392) (dec_false fact393) (dec_false fact394) (dec_false fact395) (dec_true fact396) (dec_true fact397) (dec_false fact398)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow373 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178512 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact399, realises373⟩
-- 10001000000000010000110: sum(k-topology, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness374 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact413, fact414, fact415, fact416, fact417, fact418, fact419, fact420, fact421, fact422⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises374 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (3178513 : Nat).testBit i.val) :=
  Core.mk_realises 3178513 (dec_true fact400) (dec_false fact401) (dec_false fact402) (dec_false fact403) (dec_true fact404) (dec_false fact405) (dec_false fact406) (dec_false fact407) (dec_false fact408) (dec_false fact409) (dec_false fact410) (dec_false fact411) (dec_false fact412) (dec_false fact413) (dec_false fact414) (dec_true fact415) (dec_false fact416) (dec_false fact417) (dec_false fact418) (dec_false fact419) (dec_true fact420) (dec_true fact421) (dec_false fact422)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow374 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178513 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact423, realises374⟩
-- 11001000000000010000110: sum(k-topology, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness375 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) := ⟨fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact446⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises375 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3178515 : Nat).testBit i.val) :=
  Core.mk_realises 3178515 (dec_true fact424) (dec_true fact425) (dec_false fact426) (dec_false fact427) (dec_true fact428) (dec_false fact429) (dec_false fact430) (dec_false fact431) (dec_false fact432) (dec_false fact433) (dec_false fact434) (dec_false fact435) (dec_false fact436) (dec_false fact437) (dec_false fact438) (dec_true fact439) (dec_false fact440) (dec_false fact441) (dec_false fact442) (dec_false fact443) (dec_true fact444) (dec_true fact445) (dec_false fact446)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow375 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178515 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)), inferInstance, fact447, realises375⟩
-- 10000000000010010000110: open-extension(sum(k-topology, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness381 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact448, fact450, fact451, fact452, fact453, fact454, fact455, fact456, fact457, fact458, fact459, fact460, fact461, fact462, fact463, fact464, fact465, fact466, fact467, fact468, fact469, fact470, fact471⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises381 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3182593 : Nat).testBit i.val) :=
  Core.mk_realises 3182593 (dec_true fact448) (dec_false fact450) (dec_false fact451) (dec_false fact452) (dec_false fact453) (dec_false fact454) (dec_false fact455) (dec_false fact456) (dec_false fact457) (dec_false fact458) (dec_false fact459) (dec_false fact460) (dec_true fact461) (dec_false fact462) (dec_false fact463) (dec_true fact464) (dec_false fact465) (dec_false fact466) (dec_false fact467) (dec_false fact468) (dec_true fact469) (dec_true fact470) (dec_false fact471)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow381 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182593 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact472, realises381⟩
-- 00001000000010010000110: open-extension(sum(k-topology, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness382 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact473, fact478, fact479, fact480, fact481, fact482, fact483, fact484, fact485, fact486, fact487, fact488, fact489, fact490, fact491, fact492, fact493, fact494, fact495, fact496, fact497, fact498, fact499⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises382 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3182608 : Nat).testBit i.val) :=
  Core.mk_realises 3182608 (dec_false fact473) (dec_false fact478) (dec_false fact479) (dec_false fact480) (dec_true fact481) (dec_false fact482) (dec_false fact483) (dec_false fact484) (dec_false fact485) (dec_false fact486) (dec_false fact487) (dec_false fact488) (dec_true fact489) (dec_false fact490) (dec_false fact491) (dec_true fact492) (dec_false fact493) (dec_false fact494) (dec_false fact495) (dec_false fact496) (dec_true fact497) (dec_true fact498) (dec_false fact499)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow382 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182608 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact500, realises382⟩
-- 10001000000010010000110: open-extension(sum(k-topology, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness383 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) := ⟨fact501, fact503, fact504, fact505, fact506, fact507, fact508, fact509, fact510, fact511, fact512, fact513, fact514, fact515, fact516, fact517, fact518, fact519, fact520, fact521, fact522, fact523, fact524⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises383 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (3182609 : Nat).testBit i.val) :=
  Core.mk_realises 3182609 (dec_true fact501) (dec_false fact503) (dec_false fact504) (dec_false fact505) (dec_true fact506) (dec_false fact507) (dec_false fact508) (dec_false fact509) (dec_false fact510) (dec_false fact511) (dec_false fact512) (dec_false fact513) (dec_true fact514) (dec_false fact515) (dec_false fact516) (dec_true fact517) (dec_false fact518) (dec_false fact519) (dec_false fact520) (dec_false fact521) (dec_true fact522) (dec_true fact523) (dec_false fact524)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow383 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182609 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))), inferInstance, fact525, realises383⟩
-- 11111110000000010001110: kirch-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness461 : (TopologyByExample.TDSpace TopologyByExample.KirchSpace) ∧ (T1Space TopologyByExample.KirchSpace) ∧ (TopologyByExample.KCSpace TopologyByExample.KirchSpace) ∧ (T2Space TopologyByExample.KirchSpace) ∧ (TopologyByExample.DSpace TopologyByExample.KirchSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.KirchSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.KirchSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.KirchSpace)) ∧ (¬(CompactSpace TopologyByExample.KirchSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.KirchSpace)) ∧ (¬(PrespectralSpace TopologyByExample.KirchSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.KirchSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.KirchSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.KirchSpace)) ∧ (¬(Finite TopologyByExample.KirchSpace)) ∧ (Countable TopologyByExample.KirchSpace) ∧ (FirstCountableTopology TopologyByExample.KirchSpace) ∧ (SecondCountableTopology TopologyByExample.KirchSpace) ∧ (¬(BaireSpace TopologyByExample.KirchSpace)) := ⟨fact133, fact132, fact136, fact131, fact139, fact141, fact143, fact529, fact530, fact534, fact533, fact535, fact538, fact532, fact539, fact153, fact540, fact159, fact542, fact162, fact536, fact543, fact169⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises461 : Core.studyRow (TopologyByExample.KirchSpace) = (fun i ↦ (3702911 : Nat).testBit i.val) :=
  Core.mk_realises 3702911 (dec_true fact133) (dec_true fact132) (dec_true fact136) (dec_true fact131) (dec_true fact139) (dec_true fact141) (dec_true fact143) (dec_false fact529) (dec_false fact530) (dec_false fact534) (dec_false fact533) (dec_false fact535) (dec_false fact538) (dec_false fact532) (dec_false fact539) (dec_true fact153) (dec_false fact540) (dec_false fact159) (dec_false fact542) (dec_true fact162) (dec_true fact536) (dec_true fact543) (dec_false fact169)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow461 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702911 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.KirchSpace), inferInstance, fact171, realises461⟩
-- 00000000000101110001110: sum(nat-top-scott, sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness468 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact544, fact545, fact546, fact547, fact549, fact551, fact553, fact554, fact556, fact558, fact560, fact562, fact564, fact566, fact568, fact570, fact572, fact573, fact574, fact576, fact578, fact580, fact582⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises468 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3729408 : Nat).testBit i.val) :=
  Core.mk_realises 3729408 (dec_false fact544) (dec_false fact545) (dec_false fact546) (dec_false fact547) (dec_false fact549) (dec_false fact551) (dec_false fact553) (dec_false fact554) (dec_false fact556) (dec_false fact558) (dec_false fact560) (dec_true fact562) (dec_false fact564) (dec_true fact566) (dec_true fact568) (dec_true fact570) (dec_false fact572) (dec_false fact573) (dec_false fact574) (dec_true fact576) (dec_true fact578) (dec_true fact580) (dec_false fact582)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow468 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729408 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact584, realises468⟩
-- 10000000000101110001110: sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness469 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact585, fact586, fact587, fact588, fact548, fact550, fact552, fact589, fact555, fact557, fact559, fact561, fact563, fact565, fact567, fact569, fact571, fact590, fact591, fact575, fact577, fact579, fact581⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises469 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3729409 : Nat).testBit i.val) :=
  Core.mk_realises 3729409 (dec_true fact585) (dec_false fact586) (dec_false fact587) (dec_false fact588) (dec_false fact548) (dec_false fact550) (dec_false fact552) (dec_false fact589) (dec_false fact555) (dec_false fact557) (dec_false fact559) (dec_true fact561) (dec_false fact563) (dec_true fact565) (dec_true fact567) (dec_true fact569) (dec_false fact571) (dec_false fact590) (dec_false fact591) (dec_true fact575) (dec_true fact577) (dec_true fact579) (dec_false fact581)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow469 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729409 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact583, realises469⟩
-- 00001000000101110001110: sum(khalimsky-line, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness470 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact592, fact593, fact594, fact595, fact596, fact597, fact598, fact599, fact600, fact601, fact602, fact603, fact604, fact605, fact606, fact607, fact608, fact609, fact610, fact611, fact612, fact613, fact614⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises470 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3729424 : Nat).testBit i.val) :=
  Core.mk_realises 3729424 (dec_false fact592) (dec_false fact593) (dec_false fact594) (dec_false fact595) (dec_true fact596) (dec_false fact597) (dec_false fact598) (dec_false fact599) (dec_false fact600) (dec_false fact601) (dec_false fact602) (dec_true fact603) (dec_false fact604) (dec_true fact605) (dec_true fact606) (dec_true fact607) (dec_false fact608) (dec_false fact609) (dec_false fact610) (dec_true fact611) (dec_true fact612) (dec_true fact613) (dec_false fact614)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow470 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729424 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact615, realises470⟩
-- 10001000000101110001110: sum(khalimsky-line, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness471 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) := ⟨fact616, fact617, fact618, fact619, fact620, fact621, fact622, fact623, fact624, fact625, fact626, fact627, fact628, fact629, fact630, fact631, fact632, fact633, fact634, fact635, fact636, fact637, fact638⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises471 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3729425 : Nat).testBit i.val) :=
  Core.mk_realises 3729425 (dec_true fact616) (dec_false fact617) (dec_false fact618) (dec_false fact619) (dec_true fact620) (dec_false fact621) (dec_false fact622) (dec_false fact623) (dec_false fact624) (dec_false fact625) (dec_false fact626) (dec_true fact627) (dec_false fact628) (dec_true fact629) (dec_true fact630) (dec_true fact631) (dec_false fact632) (dec_false fact633) (dec_false fact634) (dec_true fact635) (dec_true fact636) (dec_true fact637) (dec_false fact638)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow471 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729425 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)), inferInstance, fact639, realises471⟩
-- 00000000111101110001110: sum(nat-top-scott, sum(khalimsky-line, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness476 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact640, fact641, fact642, fact643, fact644, fact645, fact646, fact647, fact648, fact650, fact652, fact653, fact654, fact655, fact656, fact658, fact659, fact660, fact661, fact663, fact664, fact665, fact666⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises476 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3731200 : Nat).testBit i.val) :=
  Core.mk_realises 3731200 (dec_false fact640) (dec_false fact641) (dec_false fact642) (dec_false fact643) (dec_false fact644) (dec_false fact645) (dec_false fact646) (dec_false fact647) (dec_true fact648) (dec_true fact650) (dec_true fact652) (dec_true fact653) (dec_false fact654) (dec_true fact655) (dec_true fact656) (dec_true fact658) (dec_false fact659) (dec_false fact660) (dec_false fact661) (dec_true fact663) (dec_true fact664) (dec_true fact665) (dec_false fact666)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow476 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3731200 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact667, realises476⟩
-- 10000001111101110001110: sum(khalimsky-line, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness477 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact668, Shared02.fact855, Shared02.fact847, Shared02.fact856, Shared02.fact844, Shared02.fact857, Shared02.fact853, fact669, Shared02.fact851, fact649, fact651, Shared02.fact843, Shared02.fact841, Shared02.fact848, Shared02.fact842, fact657, Shared02.fact849, Shared02.fact858, Shared02.fact845, fact662, Shared02.fact846, Shared02.fact852, Shared02.fact840⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises477 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3731329 : Nat).testBit i.val) :=
  Core.mk_realises 3731329 (dec_true fact668) (dec_false Shared02.fact855) (dec_false Shared02.fact847) (dec_false Shared02.fact856) (dec_false Shared02.fact844) (dec_false Shared02.fact857) (dec_false Shared02.fact853) (dec_true fact669) (dec_true Shared02.fact851) (dec_true fact649) (dec_true fact651) (dec_true Shared02.fact843) (dec_false Shared02.fact841) (dec_true Shared02.fact848) (dec_true Shared02.fact842) (dec_true fact657) (dec_false Shared02.fact849) (dec_false Shared02.fact858) (dec_false Shared02.fact845) (dec_true fact662) (dec_true Shared02.fact846) (dec_true Shared02.fact852) (dec_false Shared02.fact840)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow477 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3731329 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, Shared02.fact854, realises477⟩
-- 00001000000111110001110: open-extension(sum(khalimsky-line, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness480 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact670, fact672, fact673, fact674, fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact693⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises480 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3733520 : Nat).testBit i.val) :=
  Core.mk_realises 3733520 (dec_false fact670) (dec_false fact672) (dec_false fact673) (dec_false fact674) (dec_true fact675) (dec_false fact676) (dec_false fact677) (dec_false fact678) (dec_false fact679) (dec_false fact680) (dec_false fact681) (dec_true fact682) (dec_true fact683) (dec_true fact684) (dec_true fact685) (dec_true fact686) (dec_false fact687) (dec_false fact688) (dec_false fact689) (dec_true fact690) (dec_true fact691) (dec_true fact692) (dec_false fact693)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow480 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3733520 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact694, realises480⟩
-- 10001000000111110001110: open-extension(sum(khalimsky-line, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness481 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) := ⟨fact695, fact697, fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717, fact718⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises481 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (3733521 : Nat).testBit i.val) :=
  Core.mk_realises 3733521 (dec_true fact695) (dec_false fact697) (dec_false fact698) (dec_false fact699) (dec_true fact700) (dec_false fact701) (dec_false fact702) (dec_false fact703) (dec_false fact704) (dec_false fact705) (dec_false fact706) (dec_true fact707) (dec_true fact708) (dec_true fact709) (dec_true fact710) (dec_true fact711) (dec_false fact712) (dec_false fact713) (dec_false fact714) (dec_true fact715) (dec_true fact716) (dec_true fact717) (dec_false fact718)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow481 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3733521 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))), inferInstance, fact719, realises481⟩
-- 00000000111111110001110: open-extension(sum(nat-top-scott, sum(khalimsky-line, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness486 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) := ⟨fact720, fact722, fact723, fact724, fact725, fact726, fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises486 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3735296 : Nat).testBit i.val) :=
  Core.mk_realises 3735296 (dec_false fact720) (dec_false fact722) (dec_false fact723) (dec_false fact724) (dec_false fact725) (dec_false fact726) (dec_false fact727) (dec_false fact728) (dec_true fact729) (dec_true fact730) (dec_true fact731) (dec_true fact732) (dec_true fact733) (dec_true fact734) (dec_true fact735) (dec_true fact736) (dec_false fact737) (dec_false fact738) (dec_false fact739) (dec_true fact740) (dec_true fact741) (dec_true fact742) (dec_false fact743)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow486 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3735296 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))), inferInstance, fact744, realises486⟩
-- 10000001111111110001110: open-extension(sum(khalimsky-line, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness487 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact745, fact747, fact748, fact749, fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises487 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3735425 : Nat).testBit i.val) :=
  Core.mk_realises 3735425 (dec_true fact745) (dec_false fact747) (dec_false fact748) (dec_false fact749) (dec_false fact750) (dec_false fact751) (dec_false fact752) (dec_true fact753) (dec_true fact754) (dec_true fact755) (dec_true fact756) (dec_true fact757) (dec_true fact758) (dec_true fact759) (dec_true fact760) (dec_true fact761) (dec_false fact762) (dec_false fact763) (dec_false fact764) (dec_true fact765) (dec_true fact766) (dec_true fact767) (dec_false fact768)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow487 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3735425 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact769, realises487⟩
-- 00001000000000000000001: closed-extension(product(telophase, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness501 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises501 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4194320 : Nat).testBit i.val) :=
  Core.mk_realises 4194320 (dec_false fact770) (dec_false fact771) (dec_false fact772) (dec_false fact773) (dec_true fact774) (dec_false fact775) (dec_false fact776) (dec_false fact777) (dec_false fact778) (dec_false fact779) (dec_false fact780) (dec_false fact781) (dec_false fact782) (dec_false fact783) (dec_false fact784) (dec_false fact785) (dec_false fact786) (dec_false fact787) (dec_false fact788) (dec_false fact789) (dec_false fact790) (dec_false fact791) (dec_true fact792)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow501 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194320 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact793, realises501⟩
-- 00001000000010000000001: closed-extension(open-extension(product(telophase, johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness515 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact794, fact795, fact797, fact801, fact802, fact803, fact804, fact805, fact806, fact807, fact808, fact809, fact810, fact811, fact812, fact796, fact813, fact820, fact821, fact822, fact818, fact823, fact824⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises515 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4198416 : Nat).testBit i.val) :=
  Core.mk_realises 4198416 (dec_false fact794) (dec_false fact795) (dec_false fact797) (dec_false fact801) (dec_true fact802) (dec_false fact803) (dec_false fact804) (dec_false fact805) (dec_false fact806) (dec_false fact807) (dec_false fact808) (dec_false fact809) (dec_true fact810) (dec_false fact811) (dec_false fact812) (dec_false fact796) (dec_false fact813) (dec_false fact820) (dec_false fact821) (dec_false fact822) (dec_false fact818) (dec_false fact823) (dec_true fact824)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow515 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198416 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact825, realises515⟩
-- 00001000000101000000001: closed-extension(sum(spec-reals, product(line-two-origins, almost-disjoint-noetherian-nat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness528 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact826, fact829, fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises528 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) = (fun i ↦ (4204560 : Nat).testBit i.val) :=
  Core.mk_realises 4204560 (dec_false fact826) (dec_false fact829) (dec_false fact830) (dec_false fact831) (dec_true fact832) (dec_false fact833) (dec_false fact834) (dec_false fact835) (dec_false fact836) (dec_false fact837) (dec_false fact838) (dec_true fact839) (dec_false fact840) (dec_true fact841) (dec_false fact842) (dec_false fact843) (dec_false fact844) (dec_false fact845) (dec_false fact846) (dec_false fact847) (dec_false fact848) (dec_false fact849) (dec_true fact850)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow528 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204560 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))), inferInstance, fact851, realises528⟩
-- 00001110000101000000001: product(line-two-origins, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness531 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) := ⟨fact852, fact853, fact854, fact855, fact856, fact858, fact857, fact859, fact860, fact861, fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact870, fact871, fact872, fact873, fact874⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises531 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4204656 : Nat).testBit i.val) :=
  Core.mk_realises 4204656 (dec_false fact852) (dec_false fact853) (dec_false fact854) (dec_false fact855) (dec_true fact856) (dec_true fact858) (dec_true fact857) (dec_false fact859) (dec_false fact860) (dec_false fact861) (dec_false fact862) (dec_true fact863) (dec_false fact864) (dec_true fact865) (dec_false fact866) (dec_false fact867) (dec_false fact868) (dec_false fact869) (dec_false fact870) (dec_false fact871) (dec_false fact872) (dec_false fact873) (dec_true fact874)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow531 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204656 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)), inferInstance, fact875, realises531⟩
-- 10001110000111010000001: open-extension(long-circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness628 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (CompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) := ⟨fact876, fact878, fact879, fact880, fact881, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact901⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises628 : Core.studyRow (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) = (fun i ↦ (4241521 : Nat).testBit i.val) :=
  Core.mk_realises 4241521 (dec_true fact876) (dec_false fact878) (dec_false fact879) (dec_false fact880) (dec_true fact881) (dec_true fact883) (dec_true fact884) (dec_false fact885) (dec_false fact886) (dec_false fact887) (dec_false fact888) (dec_true fact889) (dec_true fact890) (dec_true fact891) (dec_false fact892) (dec_true fact894) (dec_false fact895) (dec_false fact896) (dec_false fact897) (dec_false fact898) (dec_false fact899) (dec_false fact900) (dec_true fact901)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow628 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241521 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)), inferInstance, fact902, realises628⟩
-- 11111110000111010000001: long-circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness629 : (TopologyByExample.TDSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (T1Space (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.KCSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (T2Space (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.DSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.WellFilteredSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.SoberSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(AlexandrovDiscrete (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.ScottTopologySpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.BSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.CSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.CoreCompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (CompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (LocallyCompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(PrespectralSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.CoherentSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(TopologicalSpace.NoetherianSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(ZeroDimensionalSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(Finite (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(Countable (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(SecondCountableTopology (OnePoint TopologyByExample.OpenLongRay))) ∧ (BaireSpace (OnePoint TopologyByExample.OpenLongRay)) := ⟨Shared02.fact214, Shared02.fact213, Shared02.fact199, fact903, Shared02.fact225, fact882, Shared02.fact239, Shared02.fact195, Shared02.fact236, Shared02.fact207, Shared02.fact215, Shared02.fact220, Shared02.fact216, Shared02.fact219, Shared02.fact206, fact893, Shared02.fact235, Shared02.fact205, Shared02.fact229, Shared02.fact224, Shared02.fact233, Shared02.fact238, Shared02.fact211⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises629 : Core.studyRow (OnePoint TopologyByExample.OpenLongRay) = (fun i ↦ (4241535 : Nat).testBit i.val) :=
  Core.mk_realises 4241535 (dec_true Shared02.fact214) (dec_true Shared02.fact213) (dec_true Shared02.fact199) (dec_true fact903) (dec_true Shared02.fact225) (dec_true fact882) (dec_true Shared02.fact239) (dec_false Shared02.fact195) (dec_false Shared02.fact236) (dec_false Shared02.fact207) (dec_false Shared02.fact215) (dec_true Shared02.fact220) (dec_true Shared02.fact216) (dec_true Shared02.fact219) (dec_false Shared02.fact206) (dec_true fact893) (dec_false Shared02.fact235) (dec_false Shared02.fact205) (dec_false Shared02.fact229) (dec_false Shared02.fact224) (dec_false Shared02.fact233) (dec_false Shared02.fact238) (dec_true Shared02.fact211)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow629 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241535 : Nat).testBit i.val) :=
  ⟨(OnePoint TopologyByExample.OpenLongRay), inferInstance, Shared02.fact241, realises629⟩
-- 10000000000000000000111: sum(k-topology, product(nat-two-tops-alexandrov, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness889 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact904, fact905, fact906, fact907, fact908, fact909, fact910, fact911, fact912, fact913, fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact927⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises889 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7340033 : Nat).testBit i.val) :=
  Core.mk_realises 7340033 (dec_true fact904) (dec_false fact905) (dec_false fact906) (dec_false fact907) (dec_false fact908) (dec_false fact909) (dec_false fact910) (dec_false fact911) (dec_false fact912) (dec_false fact913) (dec_false fact914) (dec_false fact915) (dec_false fact916) (dec_false fact917) (dec_false fact918) (dec_false fact919) (dec_false fact920) (dec_false fact921) (dec_false fact922) (dec_false fact923) (dec_true fact924) (dec_true fact925) (dec_true fact927)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow889 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340033 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact928, realises889⟩
-- 00001110000000000000111: sum(k-topology, product(telophase, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness892 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact929, fact930, fact931, fact932, fact933, fact935, fact936, fact937, fact938, fact939, fact940, fact941, fact942, fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises892 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7340144 : Nat).testBit i.val) :=
  Core.mk_realises 7340144 (dec_false fact929) (dec_false fact930) (dec_false fact931) (dec_false fact932) (dec_true fact933) (dec_true fact935) (dec_true fact936) (dec_false fact937) (dec_false fact938) (dec_false fact939) (dec_false fact940) (dec_false fact941) (dec_false fact942) (dec_false fact943) (dec_false fact944) (dec_false fact945) (dec_false fact946) (dec_false fact947) (dec_false fact948) (dec_false fact949) (dec_true fact950) (dec_true fact951) (dec_true fact952)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow892 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340144 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact953, realises892⟩
-- 10000000000010000000111: open-extension(sum(k-topology, product(nat-two-tops-alexandrov, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness897 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact954, fact958, fact959, fact960, fact961, fact962, fact963, fact964, fact965, fact966, fact967, fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises897 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7344129 : Nat).testBit i.val) :=
  Core.mk_realises 7344129 (dec_true fact954) (dec_false fact958) (dec_false fact959) (dec_false fact960) (dec_false fact961) (dec_false fact962) (dec_false fact963) (dec_false fact964) (dec_false fact965) (dec_false fact966) (dec_false fact967) (dec_false fact968) (dec_true fact969) (dec_false fact970) (dec_false fact971) (dec_false fact972) (dec_false fact973) (dec_false fact974) (dec_false fact975) (dec_false fact976) (dec_true fact977) (dec_true fact978) (dec_true fact979)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow897 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344129 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact980, realises897⟩
-- 00001110000010000000111: open-extension(sum(k-topology, product(telophase, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness900 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact981, fact984, fact985, fact986, fact987, fact988, fact989, fact990, fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises900 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7344240 : Nat).testBit i.val) :=
  Core.mk_realises 7344240 (dec_false fact981) (dec_false fact984) (dec_false fact985) (dec_false fact986) (dec_true fact987) (dec_true fact988) (dec_true fact989) (dec_false fact990) (dec_false fact991) (dec_false fact992) (dec_false fact993) (dec_false fact994) (dec_true fact995) (dec_false fact996) (dec_false fact997) (dec_false fact998) (dec_false fact999) (dec_false fact1000) (dec_false fact1001) (dec_false fact1002) (dec_true fact1003) (dec_true fact1004) (dec_true fact1005)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow900 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344240 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1006, realises900⟩
-- 10000000000101000000111: closed-extension(product(line-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness904 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) := ⟨fact1007, fact1009, fact1010, fact1011, fact1012, fact1013, fact1014, fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises904 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (7350273 : Nat).testBit i.val) :=
  Core.mk_realises 7350273 (dec_true fact1007) (dec_false fact1009) (dec_false fact1010) (dec_false fact1011) (dec_false fact1012) (dec_false fact1013) (dec_false fact1014) (dec_false fact1015) (dec_false fact1016) (dec_false fact1017) (dec_false fact1018) (dec_true fact1019) (dec_false fact1020) (dec_true fact1021) (dec_false fact1022) (dec_false fact1023) (dec_false fact1024) (dec_false fact1025) (dec_false fact1026) (dec_false fact1027) (dec_true fact1028) (dec_true fact1029) (dec_true fact1030)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow904 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350273 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))), inferInstance, fact1031, realises904⟩
-- 00001000000101000000111: closed-extension(sum(line-two-origins, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness905 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1032, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises905 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7350288 : Nat).testBit i.val) :=
  Core.mk_realises 7350288 (dec_false fact1032) (dec_false fact1034) (dec_false fact1035) (dec_false fact1036) (dec_true fact1037) (dec_false fact1038) (dec_false fact1039) (dec_false fact1040) (dec_false fact1041) (dec_false fact1042) (dec_false fact1043) (dec_true fact1044) (dec_false fact1045) (dec_true fact1046) (dec_false fact1047) (dec_false fact1048) (dec_false fact1049) (dec_false fact1050) (dec_false fact1051) (dec_false fact1052) (dec_true fact1053) (dec_true fact1054) (dec_true fact1055)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow905 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350288 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1056, realises905⟩
-- 00001110000101000000111: product(line-two-origins, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness907 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) := ⟨fact1057, fact1058, fact1059, fact1060, fact1061, fact1063, fact1062, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises907 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7350384 : Nat).testBit i.val) :=
  Core.mk_realises 7350384 (dec_false fact1057) (dec_false fact1058) (dec_false fact1059) (dec_false fact1060) (dec_true fact1061) (dec_true fact1063) (dec_true fact1062) (dec_false fact1064) (dec_false fact1065) (dec_false fact1066) (dec_false fact1067) (dec_true fact1068) (dec_false fact1069) (dec_true fact1070) (dec_false fact1071) (dec_false fact1072) (dec_false fact1073) (dec_false fact1074) (dec_false fact1075) (dec_false fact1076) (dec_true fact1077) (dec_true fact1078) (dec_true fact1079)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow907 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350384 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)), inferInstance, fact1080, realises907⟩
-- 10001110000101000000111: closed-extension(line-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness908 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) := ⟨fact1081, fact1082, fact1083, fact1084, fact1085, fact1086, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises908 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)) = (fun i ↦ (7350385 : Nat).testBit i.val) :=
  Core.mk_realises 7350385 (dec_true fact1081) (dec_false fact1082) (dec_false fact1083) (dec_false fact1084) (dec_true fact1085) (dec_true fact1086) (dec_true fact1087) (dec_false fact1088) (dec_false fact1089) (dec_false fact1090) (dec_false fact1091) (dec_true fact1092) (dec_false fact1093) (dec_true fact1094) (dec_false fact1095) (dec_false fact1096) (dec_false fact1097) (dec_false fact1098) (dec_false fact1099) (dec_false fact1100) (dec_true fact1101) (dec_true fact1102) (dec_true fact1103)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow908 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350385 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)), inferInstance, fact1104, realises908⟩
-- 11001110000101000000111: line-two-origins
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness909 : (TopologyByExample.TDSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (T1Space (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(T2Space (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.DSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (TopologyByExample.SoberSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(AlexandrovDiscrete (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(CompactSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (LocallyCompactSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(PrespectralSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(Finite (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(Countable (TopologyByExample.LineWithOrigins Bool))) ∧ (FirstCountableTopology (TopologyByExample.LineWithOrigins Bool)) ∧ (SecondCountableTopology (TopologyByExample.LineWithOrigins Bool)) ∧ (BaireSpace (TopologyByExample.LineWithOrigins Bool)) := ⟨Shared01.fact476, Shared01.fact475, Shared01.fact469, Shared01.fact483, Shared00.fact202, fact31, Shared00.fact207, Shared00.fact186, Shared00.fact206, Shared00.fact185, Shared00.fact191, Shared01.fact466, Shared01.fact463, Shared01.fact465, Shared00.fact184, Shared01.fact459, Shared00.fact203, Shared00.fact210, Shared00.fact204, Shared00.fact201, fact183, fact185, Shared00.fact188⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises909 : Core.studyRow (TopologyByExample.LineWithOrigins Bool) = (fun i ↦ (7350387 : Nat).testBit i.val) :=
  Core.mk_realises 7350387 (dec_true Shared01.fact476) (dec_true Shared01.fact475) (dec_false Shared01.fact469) (dec_false Shared01.fact483) (dec_true Shared00.fact202) (dec_true fact31) (dec_true Shared00.fact207) (dec_false Shared00.fact186) (dec_false Shared00.fact206) (dec_false Shared00.fact185) (dec_false Shared00.fact191) (dec_true Shared01.fact466) (dec_false Shared01.fact463) (dec_true Shared01.fact465) (dec_false Shared00.fact184) (dec_false Shared01.fact459) (dec_false Shared00.fact203) (dec_false Shared00.fact210) (dec_false Shared00.fact204) (dec_false Shared00.fact201) (dec_true fact183) (dec_true fact185) (dec_true Shared00.fact188)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow909 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350387 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.LineWithOrigins Bool), inferInstance, Shared01.fact478, realises909⟩
-- 00001000000101100000111: closed-extension(sum(product(cofinite-naturals, nat-top-scott), product(khalimsky-line, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness929 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1105, fact1107, fact1108, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises929 : Core.studyRow (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7366672 : Nat).testBit i.val) :=
  Core.mk_realises 7366672 (dec_false fact1105) (dec_false fact1107) (dec_false fact1108) (dec_false fact1109) (dec_true fact1110) (dec_false fact1111) (dec_false fact1112) (dec_false fact1113) (dec_false fact1114) (dec_false fact1115) (dec_false fact1116) (dec_true fact1117) (dec_false fact1118) (dec_true fact1119) (dec_true fact1120) (dec_false fact1121) (dec_false fact1122) (dec_false fact1123) (dec_false fact1124) (dec_false fact1125) (dec_true fact1126) (dec_true fact1127) (dec_true fact1128)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow929 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366672 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1129, realises929⟩
-- 10001000000101100000111: closed-extension(sum(khalimsky-line, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness930 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1130, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises930 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7366673 : Nat).testBit i.val) :=
  Core.mk_realises 7366673 (dec_true fact1130) (dec_false fact1132) (dec_false fact1133) (dec_false fact1134) (dec_true fact1135) (dec_false fact1136) (dec_false fact1137) (dec_false fact1138) (dec_false fact1139) (dec_false fact1140) (dec_false fact1141) (dec_true fact1142) (dec_false fact1143) (dec_true fact1144) (dec_true fact1145) (dec_false fact1146) (dec_false fact1147) (dec_false fact1148) (dec_false fact1149) (dec_false fact1150) (dec_true fact1151) (dec_true fact1152) (dec_true fact1153)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow930 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366673 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1154, realises930⟩
-- 00001110000101100000111: sum(nat-top-scott, product(khalimsky-line, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness931 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1155, fact1156, fact1157, fact1158, fact1159, fact1162, fact1163, fact1164, fact1166, fact1168, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1183⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises931 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7366768 : Nat).testBit i.val) :=
  Core.mk_realises 7366768 (dec_false fact1155) (dec_false fact1156) (dec_false fact1157) (dec_false fact1158) (dec_true fact1159) (dec_true fact1162) (dec_true fact1163) (dec_false fact1164) (dec_false fact1166) (dec_false fact1168) (dec_false fact1170) (dec_true fact1171) (dec_false fact1172) (dec_true fact1173) (dec_true fact1174) (dec_false fact1175) (dec_false fact1176) (dec_false fact1177) (dec_false fact1178) (dec_false fact1179) (dec_true fact1180) (dec_true fact1181) (dec_true fact1183)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow931 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366768 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1184, realises931⟩
-- 10001110000101100000111: product(khalimsky-line, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness932 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1185, fact1186, fact1187, fact1188, fact263, fact1161, fact1160, fact1189, fact1165, fact1167, fact1169, fact271, fact275, fact277, fact279, fact281, fact283, fact1190, fact1191, fact287, fact289, fact291, fact1182⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises932 : Core.studyRow ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (7366769 : Nat).testBit i.val) :=
  Core.mk_realises 7366769 (dec_true fact1185) (dec_false fact1186) (dec_false fact1187) (dec_false fact1188) (dec_true fact263) (dec_true fact1161) (dec_true fact1160) (dec_false fact1189) (dec_false fact1165) (dec_false fact1167) (dec_false fact1169) (dec_true fact271) (dec_false fact275) (dec_true fact277) (dec_true fact279) (dec_false fact281) (dec_false fact283) (dec_false fact1190) (dec_false fact1191) (dec_false fact287) (dec_true fact289) (dec_true fact291) (dec_true fact1182)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow932 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366769 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact294, realises932⟩
-- 10000000000000010000111: sum(k-topology, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness952 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises952 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7372801 : Nat).testBit i.val) :=
  Core.mk_realises 7372801 (dec_true fact1192) (dec_false fact1193) (dec_false fact1194) (dec_false fact1195) (dec_false fact1196) (dec_false fact1197) (dec_false fact1198) (dec_false fact1199) (dec_false fact1200) (dec_false fact1201) (dec_false fact1202) (dec_false fact1203) (dec_false fact1204) (dec_false fact1205) (dec_false fact1206) (dec_true fact1207) (dec_false fact1208) (dec_false fact1209) (dec_false fact1210) (dec_false fact1211) (dec_true fact1212) (dec_true fact1213) (dec_true fact1214)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow952 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372801 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1215, realises952⟩
-- 00001000000000010000111: closed-extension(sum(k-topology, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness953 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236, fact1237, fact1238⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises953 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7372816 : Nat).testBit i.val) :=
  Core.mk_realises 7372816 (dec_false fact1216) (dec_false fact1217) (dec_false fact1218) (dec_false fact1219) (dec_true fact1220) (dec_false fact1221) (dec_false fact1222) (dec_false fact1223) (dec_false fact1224) (dec_false fact1225) (dec_false fact1226) (dec_false fact1227) (dec_false fact1228) (dec_false fact1229) (dec_false fact1230) (dec_true fact1231) (dec_false fact1232) (dec_false fact1233) (dec_false fact1234) (dec_false fact1235) (dec_true fact1236) (dec_true fact1237) (dec_true fact1238)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow953 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372816 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1239, realises953⟩
-- 10001000000000010000111: closed-extension(sum(k-topology, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness954 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises954 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (7372817 : Nat).testBit i.val) :=
  Core.mk_realises 7372817 (dec_true fact1240) (dec_false fact1241) (dec_false fact1242) (dec_false fact1243) (dec_true fact1244) (dec_false fact1245) (dec_false fact1246) (dec_false fact1247) (dec_false fact1248) (dec_false fact1249) (dec_false fact1250) (dec_false fact1251) (dec_false fact1252) (dec_false fact1253) (dec_false fact1254) (dec_true fact1255) (dec_false fact1256) (dec_false fact1257) (dec_false fact1258) (dec_false fact1259) (dec_true fact1260) (dec_true fact1261) (dec_true fact1262)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow954 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372817 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1263, realises954⟩
-- 00001110000000010000111: sum(k-topology, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness955 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact1284, fact1285, fact1286⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises955 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7372912 : Nat).testBit i.val) :=
  Core.mk_realises 7372912 (dec_false fact1264) (dec_false fact1265) (dec_false fact1266) (dec_false fact1267) (dec_true fact1268) (dec_true fact1269) (dec_true fact1270) (dec_false fact1271) (dec_false fact1272) (dec_false fact1273) (dec_false fact1274) (dec_false fact1275) (dec_false fact1276) (dec_false fact1277) (dec_false fact1278) (dec_true fact1279) (dec_false fact1280) (dec_false fact1281) (dec_false fact1282) (dec_false fact1283) (dec_true fact1284) (dec_true fact1285) (dec_true fact1286)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow955 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372912 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1287, realises955⟩
-- 11111110000000010000111: k-topology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness957 : (TopologyByExample.TDSpace TopologyByExample.KTopology) ∧ (T1Space TopologyByExample.KTopology) ∧ (TopologyByExample.KCSpace TopologyByExample.KTopology) ∧ (T2Space TopologyByExample.KTopology) ∧ (TopologyByExample.DSpace TopologyByExample.KTopology) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.KTopology) ∧ (TopologyByExample.SoberSpace TopologyByExample.KTopology) ∧ (¬(AlexandrovDiscrete TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.KTopology)) ∧ (¬(CompactSpace TopologyByExample.KTopology)) ∧ (¬(LocallyCompactSpace TopologyByExample.KTopology)) ∧ (¬(PrespectralSpace TopologyByExample.KTopology)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.KTopology) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.KTopology)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.KTopology)) ∧ (¬(Finite TopologyByExample.KTopology)) ∧ (¬(Countable TopologyByExample.KTopology)) ∧ (FirstCountableTopology TopologyByExample.KTopology) ∧ (SecondCountableTopology TopologyByExample.KTopology) ∧ (BaireSpace TopologyByExample.KTopology) := ⟨fact322, fact321, fact353, fact320, fact379, fact934, fact343, fact332, fact334, fact340, fact339, fact344, fact348, fact338, fact351, fact354, fact356, fact359, fact363, fact366, fact369, fact368, fact926⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises957 : Core.studyRow (TopologyByExample.KTopology) = (fun i ↦ (7372927 : Nat).testBit i.val) :=
  Core.mk_realises 7372927 (dec_true fact322) (dec_true fact321) (dec_true fact353) (dec_true fact320) (dec_true fact379) (dec_true fact934) (dec_true fact343) (dec_false fact332) (dec_false fact334) (dec_false fact340) (dec_false fact339) (dec_false fact344) (dec_false fact348) (dec_false fact338) (dec_false fact351) (dec_true fact354) (dec_false fact356) (dec_false fact359) (dec_false fact363) (dec_false fact366) (dec_true fact369) (dec_true fact368) (dec_true fact926)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow957 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372927 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.KTopology), inferInstance, fact373, realises957⟩
-- 10000000000010010000111: open-extension(sum(k-topology, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness960 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1288, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307, fact1308, fact1309, fact1310, fact1311⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises960 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7376897 : Nat).testBit i.val) :=
  Core.mk_realises 7376897 (dec_true fact1288) (dec_false fact1290) (dec_false fact1291) (dec_false fact1292) (dec_false fact1293) (dec_false fact1294) (dec_false fact1295) (dec_false fact1296) (dec_false fact1297) (dec_false fact1298) (dec_false fact1299) (dec_false fact1300) (dec_true fact1301) (dec_false fact1302) (dec_false fact1303) (dec_true fact1304) (dec_false fact1305) (dec_false fact1306) (dec_false fact1307) (dec_false fact1308) (dec_true fact1309) (dec_true fact1310) (dec_true fact1311)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow960 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376897 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1312, realises960⟩
-- 00001000000010010000111: closed-extension(open-extension(sum(k-topology, product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness961 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1313, fact1314, fact1316, fact1320, fact1321, fact1315, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331, fact1332, fact1335, fact1336, fact1337, fact1338, fact1339, fact1340⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises961 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7376912 : Nat).testBit i.val) :=
  Core.mk_realises 7376912 (dec_false fact1313) (dec_false fact1314) (dec_false fact1316) (dec_false fact1320) (dec_true fact1321) (dec_false fact1315) (dec_false fact1322) (dec_false fact1323) (dec_false fact1324) (dec_false fact1325) (dec_false fact1326) (dec_false fact1327) (dec_true fact1328) (dec_false fact1329) (dec_false fact1330) (dec_true fact1331) (dec_false fact1332) (dec_false fact1335) (dec_false fact1336) (dec_false fact1337) (dec_true fact1338) (dec_true fact1339) (dec_true fact1340)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow961 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376912 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1341, realises961⟩
-- 10001000000010010000111: closed-extension(open-extension(sum(k-topology, cofinite-naturals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness962 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) := ⟨fact1342, fact1354, fact1356, fact1359, fact1360, fact1355, fact1361, fact1362, fact1363, fact1364, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370, fact1371, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises962 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) = (fun i ↦ (7376913 : Nat).testBit i.val) :=
  Core.mk_realises 7376913 (dec_true fact1342) (dec_false fact1354) (dec_false fact1356) (dec_false fact1359) (dec_true fact1360) (dec_false fact1355) (dec_false fact1361) (dec_false fact1362) (dec_false fact1363) (dec_false fact1364) (dec_false fact1365) (dec_false fact1366) (dec_true fact1367) (dec_false fact1368) (dec_false fact1369) (dec_true fact1370) (dec_false fact1371) (dec_false fact1373) (dec_false fact1374) (dec_false fact1375) (dec_true fact1376) (dec_true fact1377) (dec_true fact1378)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow962 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376913 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))), inferInstance, fact1379, realises962⟩
-- 00001110000010010000111: open-extension(sum(k-topology, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness963 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) := ⟨fact1380, fact1382, fact1383, fact1384, fact1385, fact1386, fact1387, fact1388, fact1389, fact1390, fact1391, fact1392, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises963 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7377008 : Nat).testBit i.val) :=
  Core.mk_realises 7377008 (dec_false fact1380) (dec_false fact1382) (dec_false fact1383) (dec_false fact1384) (dec_true fact1385) (dec_true fact1386) (dec_true fact1387) (dec_false fact1388) (dec_false fact1389) (dec_false fact1390) (dec_false fact1391) (dec_false fact1392) (dec_true fact1393) (dec_false fact1394) (dec_false fact1395) (dec_true fact1396) (dec_false fact1397) (dec_false fact1398) (dec_false fact1399) (dec_false fact1400) (dec_true fact1401) (dec_true fact1402) (dec_true fact1403)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow963 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7377008 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))), inferInstance, fact1404, realises963⟩
-- 10001110000010010000111: open-extension(k-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness964 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) := ⟨fact1405, fact1410, fact1418, fact1416, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1433, fact1434, fact1435, fact1411, fact1436, fact1437⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises964 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.KTopology)) = (fun i ↦ (7377009 : Nat).testBit i.val) :=
  Core.mk_realises 7377009 (dec_true fact1405) (dec_false fact1410) (dec_false fact1418) (dec_false fact1416) (dec_true fact1419) (dec_true fact1420) (dec_true fact1421) (dec_false fact1422) (dec_false fact1423) (dec_false fact1424) (dec_false fact1425) (dec_false fact1426) (dec_true fact1427) (dec_false fact1428) (dec_false fact1429) (dec_true fact1430) (dec_false fact1431) (dec_false fact1433) (dec_false fact1434) (dec_false fact1435) (dec_true fact1411) (dec_true fact1436) (dec_true fact1437)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow964 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7377009 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.KTopology)), inferInstance, fact1438, realises964⟩
-- 00000000000101110001111: closed-extension(sum(nat-top-scott, sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1071 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact1439, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1071 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) = (fun i ↦ (7923712 : Nat).testBit i.val) :=
  Core.mk_realises 7923712 (dec_false fact1439) (dec_false fact1441) (dec_false fact1442) (dec_false fact1443) (dec_false fact1444) (dec_false fact1445) (dec_false fact1446) (dec_false fact1447) (dec_false fact1448) (dec_false fact1449) (dec_false fact1450) (dec_true fact1451) (dec_false fact1452) (dec_true fact1453) (dec_true fact1454) (dec_true fact1455) (dec_false fact1456) (dec_false fact1457) (dec_false fact1458) (dec_true fact1459) (dec_true fact1460) (dec_true fact1461) (dec_true fact1462)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1071 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))), inferInstance, fact1463, realises1071⟩
-- 10000000000101110001111: closed-extension(sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1072 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1464, fact1466, fact1467, fact1468, fact1469, fact1470, fact1471, fact1472, fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1072 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (7923713 : Nat).testBit i.val) :=
  Core.mk_realises 7923713 (dec_true fact1464) (dec_false fact1466) (dec_false fact1467) (dec_false fact1468) (dec_false fact1469) (dec_false fact1470) (dec_false fact1471) (dec_false fact1472) (dec_false fact1473) (dec_false fact1474) (dec_false fact1475) (dec_true fact1476) (dec_false fact1477) (dec_true fact1478) (dec_true fact1479) (dec_true fact1480) (dec_false fact1481) (dec_false fact1482) (dec_false fact1483) (dec_true fact1484) (dec_true fact1485) (dec_true fact1486) (dec_true fact1487)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1072 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923713 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1488, realises1072⟩
-- 00001000000101110001111: closed-extension(sum(khalimsky-line, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1073 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1489, fact1490, fact1491, fact1492, fact1493, fact1494, fact1495, fact1496, fact1497, fact1498, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1073 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7923728 : Nat).testBit i.val) :=
  Core.mk_realises 7923728 (dec_false fact1489) (dec_false fact1490) (dec_false fact1491) (dec_false fact1492) (dec_true fact1493) (dec_false fact1494) (dec_false fact1495) (dec_false fact1496) (dec_false fact1497) (dec_false fact1498) (dec_false fact1499) (dec_true fact1500) (dec_false fact1501) (dec_true fact1502) (dec_true fact1503) (dec_true fact1504) (dec_false fact1505) (dec_false fact1506) (dec_false fact1507) (dec_true fact1508) (dec_true fact1509) (dec_true fact1510) (dec_true fact1511)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1073 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923728 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1512, realises1073⟩
-- 10001000000101110001111: closed-extension(sum(khalimsky-line, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1074 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1513, fact1514, fact1515, fact1516, fact1517, fact1518, fact1519, fact1520, fact1521, fact1522, fact1523, fact1524, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1074 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (7923729 : Nat).testBit i.val) :=
  Core.mk_realises 7923729 (dec_true fact1513) (dec_false fact1514) (dec_false fact1515) (dec_false fact1516) (dec_true fact1517) (dec_false fact1518) (dec_false fact1519) (dec_false fact1520) (dec_false fact1521) (dec_false fact1522) (dec_false fact1523) (dec_true fact1524) (dec_false fact1525) (dec_true fact1526) (dec_true fact1527) (dec_true fact1528) (dec_false fact1529) (dec_false fact1530) (dec_false fact1531) (dec_true fact1532) (dec_true fact1533) (dec_true fact1534) (dec_true fact1535)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1074 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923729 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1536, realises1074⟩
-- 00001110111101110001111: sum(nat-top-scott, khalimsky-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1082 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) := ⟨Shared01.fact864, Shared01.fact872, Shared01.fact858, Shared01.fact877, fact1537, fact1538, fact1539, Shared01.fact829, fact1540, Shared01.fact832, Shared01.fact834, Shared01.fact846, Shared01.fact841, Shared01.fact859, Shared01.fact843, Shared01.fact837, Shared01.fact861, Shared01.fact878, Shared01.fact850, Shared01.fact848, Shared01.fact852, Shared01.fact863, fact1541⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1082 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) = (fun i ↦ (7925616 : Nat).testBit i.val) :=
  Core.mk_realises 7925616 (dec_false Shared01.fact864) (dec_false Shared01.fact872) (dec_false Shared01.fact858) (dec_false Shared01.fact877) (dec_true fact1537) (dec_true fact1538) (dec_true fact1539) (dec_false Shared01.fact829) (dec_true fact1540) (dec_true Shared01.fact832) (dec_true Shared01.fact834) (dec_true Shared01.fact846) (dec_false Shared01.fact841) (dec_true Shared01.fact859) (dec_true Shared01.fact843) (dec_true Shared01.fact837) (dec_false Shared01.fact861) (dec_false Shared01.fact878) (dec_false Shared01.fact850) (dec_true Shared01.fact848) (dec_true Shared01.fact852) (dec_true Shared01.fact863) (dec_true fact1541)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1082 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7925616 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)), inferInstance, Shared01.fact867, realises1082⟩
-- 10001111111101110001111: khalimsky-line
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1084 : (TopologyByExample.TDSpace TopologyByExample.KhalimskyLine) ∧ (¬(T1Space TopologyByExample.KhalimskyLine)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.KhalimskyLine)) ∧ (¬(T2Space TopologyByExample.KhalimskyLine)) ∧ (TopologyByExample.DSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.SoberSpace TopologyByExample.KhalimskyLine) ∧ (AlexandrovDiscrete TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.BSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.KhalimskyLine) ∧ (¬(CompactSpace TopologyByExample.KhalimskyLine)) ∧ (LocallyCompactSpace TopologyByExample.KhalimskyLine) ∧ (PrespectralSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CoherentSpace TopologyByExample.KhalimskyLine) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.KhalimskyLine)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.KhalimskyLine)) ∧ (¬(Finite TopologyByExample.KhalimskyLine)) ∧ (Countable TopologyByExample.KhalimskyLine) ∧ (FirstCountableTopology TopologyByExample.KhalimskyLine) ∧ (SecondCountableTopology TopologyByExample.KhalimskyLine) ∧ (BaireSpace TopologyByExample.KhalimskyLine) := ⟨Shared03.fact103, Shared03.fact105, Shared03.fact93, Shared03.fact106, Shared03.fact87, Shared03.fact107, Shared03.fact100, Shared03.fact72, Shared03.fact98, Shared03.fact73, Shared03.fact77, Shared03.fact85, Shared03.fact81, Shared03.fact84, Shared03.fact82, Shared03.fact78, Shared03.fact94, Shared03.fact92, Shared03.fact88, Shared03.fact86, Shared03.fact89, Shared03.fact99, Shared03.fact75⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1084 : Core.studyRow (TopologyByExample.KhalimskyLine) = (fun i ↦ (7925745 : Nat).testBit i.val) :=
  Core.mk_realises 7925745 (dec_true Shared03.fact103) (dec_false Shared03.fact105) (dec_false Shared03.fact93) (dec_false Shared03.fact106) (dec_true Shared03.fact87) (dec_true Shared03.fact107) (dec_true Shared03.fact100) (dec_true Shared03.fact72) (dec_true Shared03.fact98) (dec_true Shared03.fact73) (dec_true Shared03.fact77) (dec_true Shared03.fact85) (dec_false Shared03.fact81) (dec_true Shared03.fact84) (dec_true Shared03.fact82) (dec_true Shared03.fact78) (dec_false Shared03.fact94) (dec_false Shared03.fact92) (dec_false Shared03.fact88) (dec_true Shared03.fact86) (dec_true Shared03.fact89) (dec_true Shared03.fact99) (dec_true Shared03.fact75)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1084 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7925745 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.KhalimskyLine), inferInstance, Shared03.fact102, realises1084⟩
-- 00001000000111110001111: closed-extension(open-extension(sum(khalimsky-line, product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1087 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1542, fact1543, fact1545, fact1549, fact1550, fact1544, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1087 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7927824 : Nat).testBit i.val) :=
  Core.mk_realises 7927824 (dec_false fact1542) (dec_false fact1543) (dec_false fact1545) (dec_false fact1549) (dec_true fact1550) (dec_false fact1544) (dec_false fact1551) (dec_false fact1552) (dec_false fact1553) (dec_false fact1554) (dec_false fact1555) (dec_true fact1556) (dec_true fact1557) (dec_true fact1558) (dec_true fact1559) (dec_true fact1560) (dec_false fact1561) (dec_false fact1564) (dec_false fact1565) (dec_true fact1566) (dec_true fact1567) (dec_true fact1568) (dec_true fact1569)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1087 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927824 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1570, realises1087⟩
-- 10001000000111110001111: closed-extension(open-extension(sum(khalimsky-line, cofinite-naturals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1088 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) := ⟨fact1571, fact1583, fact1585, fact1588, fact1589, fact1584, fact1590, fact1591, fact1592, fact1593, fact1594, fact1595, fact1596, fact1597, fact1598, fact1599, fact1600, fact1602, fact1603, fact1604, fact1605, fact1606, fact1607⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1088 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) = (fun i ↦ (7927825 : Nat).testBit i.val) :=
  Core.mk_realises 7927825 (dec_true fact1571) (dec_false fact1583) (dec_false fact1585) (dec_false fact1588) (dec_true fact1589) (dec_false fact1584) (dec_false fact1590) (dec_false fact1591) (dec_false fact1592) (dec_false fact1593) (dec_false fact1594) (dec_true fact1595) (dec_true fact1596) (dec_true fact1597) (dec_true fact1598) (dec_true fact1599) (dec_false fact1600) (dec_false fact1602) (dec_false fact1603) (dec_true fact1604) (dec_true fact1605) (dec_true fact1606) (dec_true fact1607)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1088 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927825 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))), inferInstance, fact1608, realises1088⟩
-- 00001110111111110001111: open-extension(sum(nat-top-scott, khalimsky-line))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1096 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) := ⟨fact1609, fact1611, fact1612, fact1613, fact1614, fact1615, fact1616, fact1617, fact1618, fact1619, fact1620, fact1621, fact1622, fact1623, fact1624, fact1625, fact1626, fact1627, fact1628, fact1629, fact1630, fact1631, fact1632⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1096 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) = (fun i ↦ (7929712 : Nat).testBit i.val) :=
  Core.mk_realises 7929712 (dec_false fact1609) (dec_false fact1611) (dec_false fact1612) (dec_false fact1613) (dec_true fact1614) (dec_true fact1615) (dec_true fact1616) (dec_false fact1617) (dec_true fact1618) (dec_true fact1619) (dec_true fact1620) (dec_true fact1621) (dec_true fact1622) (dec_true fact1623) (dec_true fact1624) (dec_true fact1625) (dec_false fact1626) (dec_false fact1627) (dec_false fact1628) (dec_true fact1629) (dec_true fact1630) (dec_true fact1631) (dec_true fact1632)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1096 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7929712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))), inferInstance, fact1633, realises1096⟩
-- 10001111111111110001111: open-extension(khalimsky-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1098 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) := ⟨fact1634, fact1635, fact1636, fact1637, fact1638, fact1639, fact1640, fact1641, fact1642, fact1643, fact1644, fact1645, fact1646, fact1647, fact1648, fact1649, fact1650, fact1651, fact1652, fact1653, fact1654, fact1655, fact1656⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1098 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)) = (fun i ↦ (7929841 : Nat).testBit i.val) :=
  Core.mk_realises 7929841 (dec_true fact1634) (dec_false fact1635) (dec_false fact1636) (dec_false fact1637) (dec_true fact1638) (dec_true fact1639) (dec_true fact1640) (dec_true fact1641) (dec_true fact1642) (dec_true fact1643) (dec_true fact1644) (dec_true fact1645) (dec_true fact1646) (dec_true fact1647) (dec_true fact1648) (dec_true fact1649) (dec_false fact1650) (dec_false fact1651) (dec_false fact1652) (dec_true fact1653) (dec_true fact1654) (dec_true fact1655) (dec_true fact1656)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1098 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7929841 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)), inferInstance, fact1657, realises1098⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
