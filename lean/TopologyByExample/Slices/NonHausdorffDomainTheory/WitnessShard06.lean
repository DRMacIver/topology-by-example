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
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.FreeUltrafilterTopology
public import TopologyByExample.Spaces.KTopology
public import TopologyByExample.Spaces.KhalimskyLine
public import TopologyByExample.Spaces.KirchSpace
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.Telophase
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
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
public import TopologyByExample.Theorems.LinesWithOrigins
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
private noncomputable abbrev sp5 := TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp6 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp7 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp8 := TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp9 := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp10 := TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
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
private noncomputable abbrev sp23 := (OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp24 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp25 := (TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp26 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))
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
private theorem fact0 : ¬(TopologyByExample.TDSpace (sp56)) :=
  have _h2 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h3 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic41 _ _ _ Shared03.fact79 («conditional_rule.product-t-d» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1 : ¬(T1Space (sp56)) :=
  have _h6 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h7 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic41 _ _ _ Shared03.fact81 («conditional_rule.product-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp56)) :=
  have _h10 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h11 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic47 _ _ _ Shared03.fact75 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact3 : ¬(T2Space (sp56)) :=
  have _h14 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h15 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic41 _ _ _ Shared03.fact82 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact4 : TopologyByExample.DSpace (sp56) :=
  propLogic26 _ _ _ Shared02.fact251 Shared03.fact72 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact5 : ¬(TopologyByExample.WellFilteredSpace (sp56)) :=
  have _h20 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h21 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic39 _ _ _ _ _ Shared03.fact74 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  have _h24 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h25 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic41 _ _ _ Shared03.fact78 («conditional_rule.product-sober» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact7 : ¬(AlexandrovDiscrete (sp56)) :=
  have _h28 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h29 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic41 _ _ _ Shared03.fact61 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact8 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  have _h32 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h33 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic70 _ _ _ _ _ Shared02.fact256 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact9 : ¬(TopologyByExample.BSpace (sp56)) :=
  have _h36 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h37 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic41 _ _ _ Shared03.fact65 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact10 : ¬(TopologyByExample.CSpace (sp56)) :=
  have _h40 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h41 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic41 _ _ _ Shared03.fact64 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact11 : ¬(TopologyByExample.CoreCompactSpace (sp56)) :=
  have _h44 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h45 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic41 _ _ _ Shared03.fact69 («conditional_rule.product-core-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact12 : ¬(CompactSpace (sp56)) :=
  have _h48 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h49 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic41 _ _ _ Shared03.fact68 («conditional_rule.product-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact13 : ¬(LocallyCompactSpace (sp56)) :=
  have _h52 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h53 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic47 _ _ _ Shared03.fact70 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact14 : ¬(PrespectralSpace (sp56)) :=
  have _h56 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h57 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic41 _ _ _ Shared03.fact71 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact15 : ¬(TopologyByExample.CoherentSpace (sp56)) :=
  have _h60 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h61 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic44 _ _ _ _ _ Shared02.fact243 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact16 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  have _h64 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h65 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic41 _ _ _ Shared03.fact76 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact17 : ¬(ZeroDimensionalSpace (sp56)) :=
  have _h68 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h69 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic41 _ _ _ Shared03.fact84 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact18 : ¬(Finite (sp56)) :=
  have _h72 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h73 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic41 _ _ _ Shared03.fact73 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact19 : ¬(Countable (sp56)) :=
  have _h76 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h77 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic43 _ _ _ Shared02.fact250 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact20 : ¬(FirstCountableTopology (sp56)) :=
  have _h80 : Nonempty TopologyByExample.Telophase := inferInstance
  propLogic45 _ _ Shared03.fact60 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact21 : ¬(SecondCountableTopology (sp56)) :=
  have _h83 : Nonempty TopologyByExample.Telophase := inferInstance
  propLogic45 _ _ Shared03.fact63 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact22 : ¬(BaireSpace (sp56)) :=
  have _h86 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h87 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic46 _ _ _ _ _ _ _ Shared03.fact66 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact23 : T0Space (sp56) :=
  propLogic26 _ _ _ Shared02.fact258 Shared03.fact80 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact24 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic67 _ _ Shared00.fact89 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact25 : TopologyByExample.TDSpace (sp11) :=
  propLogic58 _ _ _ Shared00.fact103 fact24 («conditional_rule.sum-t-d» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact26 : Countable (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic67 _ _ Shared00.fact58 («conditional_rule.open-extension-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact27 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic42 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact28 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic66 _ _ Shared00.fact74 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact29 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic2 _ _ fact28 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact30 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic24 _ _ _ _ fact26 fact27 fact29 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact31 : ¬(T1Space (sp11)) :=
  propLogic51 _ _ _ fact30 («conditional_rule.sum-t1» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact32 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic49 _ _ _ Shared00.fact118 («conditional_rule.sum-kc-space» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact33 : ¬(T2Space (sp11)) :=
  propLogic49 _ _ _ Shared00.fact122 («conditional_rule.sum-t2» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact34 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic67 _ _ Shared00.fact78 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact35 : TopologyByExample.DSpace (sp11) :=
  propLogic58 _ _ _ Shared00.fact115 fact34 («conditional_rule.sum-d-space» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact36 : TopologyByExample.WellFilteredSpace (sp66) :=
  propLogic0 _ _ Shared00.fact120 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp66)))
private theorem fact37 : TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic67 _ _ Shared00.fact76 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact38 : TopologyByExample.WellFilteredSpace (sp11) :=
  propLogic58 _ _ _ fact36 fact37 («conditional_rule.sum-well-filtered» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact39 : ¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic66 _ _ Shared00.fact92 («conditional_rule.open-extension-sober» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact40 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic51 _ _ _ fact39 («conditional_rule.sum-sober» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact41 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic49 _ _ _ Shared00.fact99 («conditional_rule.sum-alexandrov» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact42 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic49 _ _ _ Shared00.fact119 («conditional_rule.sum-scott» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact43 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic49 _ _ _ Shared00.fact98 («conditional_rule.sum-b-space» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact44 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic49 _ _ _ Shared00.fact104 («conditional_rule.sum-c-space» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact45 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic66 _ _ Shared00.fact77 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact46 : ¬(TopologyByExample.CoreCompactSpace (sp11)) :=
  propLogic51 _ _ _ fact45 («conditional_rule.sum-core-compact» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact47 : ¬(CompactSpace (sp11)) :=
  propLogic49 _ _ _ Shared00.fact108 («conditional_rule.sum-compact» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact48 : ¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic66 _ _ Shared00.fact54 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact49 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic51 _ _ _ fact48 («conditional_rule.sum-locally-compact» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact50 : ¬(PrespectralSpace (sp11)) :=
  propLogic49 _ _ _ Shared00.fact97 («conditional_rule.sum-compact-open-basis» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact51 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic49 _ _ _ Shared00.fact105 («conditional_rule.sum-coherent» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact52 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic49 _ _ _ Shared00.fact116 («conditional_rule.sum-noetherian» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact53 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic49 _ _ _ Shared00.fact123 («conditional_rule.sum-zero-dimensional» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact54 : ¬(Finite (sp11)) :=
  propLogic49 _ _ _ Shared00.fact117 («conditional_rule.sum-finite» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact55 : ¬(Countable (sp11)) :=
  propLogic49 _ _ _ Shared00.fact114 («conditional_rule.sum-countable» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact56 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic66 _ _ Shared00.fact82 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact57 : ¬(FirstCountableTopology (sp11)) :=
  propLogic51 _ _ _ fact56 («conditional_rule.sum-first-countable» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact58 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic66 _ _ Shared00.fact91 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact59 : ¬(SecondCountableTopology (sp11)) :=
  propLogic51 _ _ _ fact58 («conditional_rule.sum-second-countable» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact60 : ¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic66 _ _ Shared00.fact66 («conditional_rule.open-extension-baire» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact61 : ¬(BaireSpace (sp11)) :=
  propLogic51 _ _ _ fact60 («conditional_rule.sum-baire» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact62 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic67 _ _ Shared00.fact93 («conditional_rule.open-extension-t0» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact63 : T0Space (sp11) :=
  propLogic58 _ _ _ Shared00.fact121 fact62 («conditional_rule.sum-t0» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact64 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic40 _ _ fact0 («conditional_rule.open-extension-t-d» (X := (sp56)))
private theorem fact65 : ¬(T1Space (sp33)) :=
  have h175 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h175
  have h176 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h176
  have _h174 : Nonempty (sp56) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-t1» (X := (sp56)))
private theorem fact66 : ¬(TopologyByExample.KCSpace (sp33)) :=
  have h180 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h180
  have h181 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h181
  have _h179 : Nonempty (sp56) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-kc-space» (X := (sp56)))
private theorem fact67 : ¬(T2Space (sp33)) :=
  have h185 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h185
  have h186 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h186
  have _h184 : Nonempty (sp56) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-t2» (X := (sp56)))
private theorem fact68 : TopologyByExample.DSpace (sp33) :=
  propLogic37 _ _ fact4 («conditional_rule.open-extension-d-space» (X := (sp56)))
private theorem fact69 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic40 _ _ fact5 («conditional_rule.open-extension-well-filtered» (X := (sp56)))
private theorem fact70 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic40 _ _ fact6 («conditional_rule.open-extension-sober» (X := (sp56)))
private theorem fact71 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic40 _ _ fact7 («conditional_rule.open-extension-alexandrov» (X := (sp56)))
private theorem fact72 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic40 _ _ fact8 («conditional_rule.open-extension-scott» (X := (sp56)))
private theorem fact73 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic40 _ _ fact9 («conditional_rule.open-extension-b-space» (X := (sp56)))
private theorem fact74 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic40 _ _ fact10 («conditional_rule.open-extension-c-space» (X := (sp56)))
private theorem fact75 : ¬(TopologyByExample.CoreCompactSpace (sp33)) :=
  propLogic40 _ _ fact11 («conditional_rule.open-extension-core-compact» (X := (sp56)))
private theorem fact76 : CompactSpace (sp33) :=
  propLogic42 _ («conditional_rule.open-extension-compact» (X := (sp56)))
private theorem fact77 : ¬(LocallyCompactSpace (sp33)) :=
  propLogic40 _ _ fact13 («conditional_rule.open-extension-locally-compact» (X := (sp56)))
private theorem fact78 : ¬(PrespectralSpace (sp33)) :=
  propLogic40 _ _ fact14 («conditional_rule.open-extension-compact-open-basis» (X := (sp56)))
private theorem fact79 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic40 _ _ fact15 («conditional_rule.open-extension-coherent» (X := (sp56)))
private theorem fact80 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic40 _ _ fact16 («conditional_rule.open-extension-noetherian» (X := (sp56)))
private theorem fact81 : ¬(ZeroDimensionalSpace (sp33)) :=
  have h216 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h216
  have h217 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h217
  have _h215 : Nonempty (sp56) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp56)))
private theorem fact82 : ¬(Finite (sp33)) :=
  propLogic40 _ _ fact18 («conditional_rule.open-extension-finite» (X := (sp56)))
private theorem fact83 : ¬(Countable (sp33)) :=
  propLogic40 _ _ fact19 («conditional_rule.open-extension-countable» (X := (sp56)))
private theorem fact84 : ¬(FirstCountableTopology (sp33)) :=
  propLogic40 _ _ fact20 («conditional_rule.open-extension-first-countable» (X := (sp56)))
private theorem fact85 : ¬(SecondCountableTopology (sp33)) :=
  propLogic40 _ _ fact21 («conditional_rule.open-extension-second-countable» (X := (sp56)))
private theorem fact86 : ¬(BaireSpace (sp33)) :=
  propLogic40 _ _ fact22 («conditional_rule.open-extension-baire» (X := (sp56)))
private theorem fact87 : T0Space (sp33) :=
  propLogic37 _ _ fact23 («conditional_rule.open-extension-t0» (X := (sp56)))
private theorem fact88 : T1Space (sp65) :=
  propLogic67 _ _ Shared01.fact268 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.OpenLongRay)))
private theorem fact89 : TopologyByExample.TDSpace (sp65) :=
  propLogic4 _ _ fact88 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp65)))
private theorem fact90 : TopologyByExample.TDSpace (sp50) :=
  propLogic1 _ _ _ Shared00.fact103 Shared03.fact178 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact91 : TopologyByExample.TDSpace (sp23) :=
  propLogic54 _ _ _ fact89 fact90 («conditional_rule.sum-t-d» (X := (sp65)) (Y := (sp50)))
private theorem fact92 : ¬(T1Space (sp50)) :=
  have h242 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h242
  have h243 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h242
    exact (inferInstance))
  let : Nonempty Bool := h243
  have _h241 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h242
    let h_nonempty := h243
    exact (inferInstance))
  have _h244 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic51 _ _ _ Shared03.fact179 («conditional_rule.product-t1» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact93 : ¬(T1Space (sp23)) :=
  propLogic41 _ _ _ fact92 («conditional_rule.sum-t1» (X := (sp65)) (Y := (sp50)))
private theorem fact94 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have h250 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h250
  have h251 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h250
    exact (inferInstance))
  let : Nonempty Bool := h251
  have _h249 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h250
    let h_nonempty := h251
    exact (inferInstance))
  have _h252 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic53 _ _ _ Shared00.fact118 («conditional_rule.product-kc-space-factors» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact95 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic41 _ _ _ fact94 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := (sp50)))
private theorem fact96 : ¬(T2Space (sp50)) :=
  have h258 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h258
  have h259 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h258
    exact (inferInstance))
  let : Nonempty Bool := h259
  have _h257 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h258
    let h_nonempty := h259
    exact (inferInstance))
  have _h260 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic49 _ _ _ Shared00.fact122 («conditional_rule.product-t2» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact97 : ¬(T2Space (sp23)) :=
  propLogic41 _ _ _ fact96 («conditional_rule.sum-t2» (X := (sp65)) (Y := (sp50)))
private theorem fact98 : ¬(TopologyByExample.DSpace (sp50)) :=
  have h266 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h266
  have h267 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h266
    exact (inferInstance))
  let : Nonempty Bool := h267
  have _h265 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h266
    let h_nonempty := h267
    exact (inferInstance))
  have _h268 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic51 _ _ _ Shared03.fact169 («conditional_rule.product-d-space» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact99 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic41 _ _ _ fact98 («conditional_rule.sum-d-space» (X := (sp65)) (Y := (sp50)))
private theorem fact100 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  have h274 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h274
  have h275 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h274
    exact (inferInstance))
  let : Nonempty Bool := h275
  have _h273 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h274
    let h_nonempty := h275
    exact (inferInstance))
  have _h276 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic76 _ _ _ _ _ Shared03.fact176 («conditional_rule.product-well-filtered-transfers» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact101 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic41 _ _ _ fact100 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := (sp50)))
private theorem fact102 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  have h282 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h282
  have h283 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h282
    exact (inferInstance))
  let : Nonempty Bool := h283
  have _h281 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h282
    let h_nonempty := h283
    exact (inferInstance))
  have _h284 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic51 _ _ _ Shared03.fact177 («conditional_rule.product-sober» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact103 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic41 _ _ _ fact102 («conditional_rule.sum-sober» (X := (sp65)) (Y := (sp50)))
private theorem fact104 : ¬(LocallyPathConnectedSpace (sp65)) := TopologyByExample.LongCircle.not_locallyPathConnectedSpace
private theorem fact105 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic5 _ _ fact104 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (sp65)))
private theorem fact106 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic43 _ _ _ fact105 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := (sp50)))
private theorem fact107 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic11 _ _ _ fact89 fact105 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (sp65)))
private theorem fact108 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic43 _ _ _ fact107 («conditional_rule.sum-scott» (X := (sp65)) (Y := (sp50)))
private theorem fact109 : TopologyByExample.KCSpace (sp65) :=
  propLogic82 _ _ _ _ _ _ _ _ _ _ Shared01.fact267 Shared01.fact260 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact110 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic45 _ _ Shared01.fact271 («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.OpenLongRay)))
private theorem fact111 : ¬(PrespectralSpace (sp65)) :=
  propLogic23 _ _ _ fact109 fact110 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (sp65)))
private theorem fact112 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic5 _ _ fact111 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (sp65)))
private theorem fact113 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic43 _ _ _ fact112 («conditional_rule.sum-b-space» (X := (sp65)) (Y := (sp50)))
private theorem fact114 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic11 _ _ _ fact89 fact105 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (sp65)))
private theorem fact115 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic43 _ _ _ fact114 («conditional_rule.sum-c-space» (X := (sp65)) (Y := (sp50)))
private theorem fact116 : RegularSpace (sp65) :=
  propLogic79 _ _ _ _ Shared01.fact267 Shared01.fact270 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.OpenLongRay)))
private theorem fact117 : CompactSpace (sp65) :=
  propLogic42 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact118 : WeaklyLocallyCompactSpace (sp65) :=
  propLogic0 _ _ fact117 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (sp65)))
private theorem fact119 : LocallyCompactSpace (sp65) :=
  propLogic1 _ _ _ fact116 fact118 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp65)))
private theorem fact120 : TopologyByExample.CoreCompactSpace (sp65) :=
  propLogic4 _ _ fact119 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (sp65)))
private theorem fact121 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic1 _ _ _ Shared00.fact112 Shared03.fact167 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact122 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic54 _ _ _ fact120 fact121 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := (sp50)))
private theorem fact123 : ¬(CompactSpace (sp50)) :=
  have h326 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h326
  have h327 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h326
    exact (inferInstance))
  let : Nonempty Bool := h327
  have _h325 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h326
    let h_nonempty := h327
    exact (inferInstance))
  have _h328 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic49 _ _ _ Shared00.fact108 («conditional_rule.product-compact» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact124 : ¬(CompactSpace (sp23)) :=
  propLogic41 _ _ _ fact123 («conditional_rule.sum-compact» (X := (sp65)) (Y := (sp50)))
private theorem fact125 : LocallyCompactSpace (sp50) :=
  propLogic1 _ _ _ Shared00.fact111 Shared03.fact166 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact126 : LocallyCompactSpace (sp23) :=
  propLogic54 _ _ _ fact119 fact125 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := (sp50)))
private theorem fact127 : ¬(PrespectralSpace (sp23)) :=
  propLogic43 _ _ _ fact111 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := (sp50)))
private theorem fact128 : ¬(TopologyByExample.CoherentSpace (sp50)) :=
  have h340 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h340
  have h341 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h340
    exact (inferInstance))
  let : Nonempty Bool := h341
  have _h339 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h340
    let h_nonempty := h341
    exact (inferInstance))
  have _h342 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic61 _ _ _ _ _ Shared00.fact105 («conditional_rule.product-coherent-transfers» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact129 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic41 _ _ _ fact128 («conditional_rule.sum-coherent» (X := (sp65)) (Y := (sp50)))
private theorem fact130 : ¬(Finite (sp65)) :=
  propLogic66 _ _ Shared01.fact259 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.OpenLongRay)))
private theorem fact131 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic14 _ _ _ fact109 fact130 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (sp65)))
private theorem fact132 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic43 _ _ _ fact131 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := (sp50)))
private theorem fact133 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic43 _ _ _ fact110 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := (sp50)))
private theorem fact134 : ¬(Finite (sp23)) :=
  propLogic43 _ _ _ fact130 («conditional_rule.sum-finite» (X := (sp65)) (Y := (sp50)))
private theorem fact135 : ¬(Countable (sp65)) :=
  propLogic66 _ _ Shared01.fact257 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact136 : ¬(Countable (sp23)) :=
  propLogic43 _ _ _ fact135 («conditional_rule.sum-countable» (X := (sp65)) (Y := (sp50)))
private theorem fact137 : ¬(FirstCountableTopology (sp65)) :=
  propLogic104 _ _ _ Shared01.fact268 Shared01.fact264 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact138 : ¬(FirstCountableTopology (sp23)) :=
  propLogic43 _ _ _ fact137 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := (sp50)))
private theorem fact139 : ¬(SecondCountableTopology (sp65)) :=
  propLogic45 _ _ Shared01.fact266 («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact140 : ¬(SecondCountableTopology (sp23)) :=
  propLogic43 _ _ _ fact139 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := (sp50)))
private theorem fact141 : ¬(BaireSpace (sp50)) :=
  have h370 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h370
  have h371 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h370
    exact (inferInstance))
  let : Nonempty Bool := h371
  have _h369 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h370
    let h_nonempty := h371
    exact (inferInstance))
  have _h372 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic59 _ _ _ _ _ _ _ Shared03.fact160 («conditional_rule.product-baire-transfers» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact142 : ¬(BaireSpace (sp23)) :=
  propLogic41 _ _ _ fact141 («conditional_rule.sum-baire» (X := (sp65)) (Y := (sp50)))
private theorem fact143 : T0Space (sp65) :=
  propLogic67 _ _ Shared01.fact269 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.OpenLongRay)))
private theorem fact144 : T0Space (sp50) :=
  propLogic1 _ _ _ Shared00.fact121 Shared03.fact175 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact145 : T0Space (sp23) :=
  propLogic54 _ _ _ fact143 fact144 («conditional_rule.sum-t0» (X := (sp65)) (Y := (sp50)))
private theorem fact146 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic57 _ _ _ Shared01.fact292 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact147 : ¬(T1Space (sp19)) :=
  propLogic57 _ _ _ Shared01.fact293 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact148 : ¬(TopologyByExample.KCSpace (sp43)) :=
  have h388 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h388
  have h389 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h388
    exact (inferInstance))
  let : Nonempty Bool := h389
  have _h387 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h388
    let h_nonempty := h389
    exact (inferInstance))
  have _h390 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic47 _ _ _ Shared01.fact16 («conditional_rule.product-kc-space-factors» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact149 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic56 _ _ _ fact148 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact150 : ¬(T2Space (sp43)) :=
  have h396 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h396
  have h397 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h396
    exact (inferInstance))
  let : Nonempty Bool := h397
  have _h395 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h396
    let h_nonempty := h397
    exact (inferInstance))
  have _h398 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic41 _ _ _ Shared01.fact23 («conditional_rule.product-t2» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact151 : ¬(T2Space (sp19)) :=
  propLogic56 _ _ _ fact150 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact152 : TopologyByExample.DSpace (sp43) :=
  propLogic26 _ _ _ Shared00.fact115 Shared01.fact13 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact153 : TopologyByExample.DSpace (sp19) :=
  propLogic55 _ _ _ Shared01.fact287 fact152 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact154 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  have h408 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h408
  have h409 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h408
    exact (inferInstance))
  let : Nonempty Bool := h409
  have _h407 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h408
    let h_nonempty := h409
    exact (inferInstance))
  have _h410 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic39 _ _ _ _ _ Shared01.fact15 («conditional_rule.product-well-filtered-transfers» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact155 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic56 _ _ _ fact154 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact156 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  have h416 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h416
  have h417 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h416
    exact (inferInstance))
  let : Nonempty Bool := h417
  have _h415 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h416
    let h_nonempty := h417
    exact (inferInstance))
  have _h418 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic41 _ _ _ Shared01.fact20 («conditional_rule.product-sober» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact157 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic56 _ _ _ fact156 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact158 : ¬(AlexandrovDiscrete (sp43)) :=
  have h424 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h424
  have h425 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h424
    exact (inferInstance))
  let : Nonempty Bool := h425
  have _h423 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h424
    let h_nonempty := h425
    exact (inferInstance))
  have _h426 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic41 _ _ _ Shared01.fact1 («conditional_rule.product-alexandrov» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact159 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic56 _ _ _ fact158 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact160 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  have h432 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h432
  have h433 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h432
    exact (inferInstance))
  let : Nonempty Bool := h433
  have _h431 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h432
    let h_nonempty := h433
    exact (inferInstance))
  have _h434 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic39 _ _ _ _ _ Shared01.fact18 («conditional_rule.product-scott-transfers» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact161 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic56 _ _ _ fact160 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact162 : ¬(TopologyByExample.BSpace (sp43)) :=
  have h440 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h440
  have h441 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h440
    exact (inferInstance))
  let : Nonempty Bool := h441
  have _h439 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h440
    let h_nonempty := h441
    exact (inferInstance))
  have _h442 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic41 _ _ _ Shared01.fact3 («conditional_rule.product-b-space» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact163 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic56 _ _ _ fact162 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact164 : ¬(TopologyByExample.CSpace (sp43)) :=
  have h448 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h448
  have h449 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h448
    exact (inferInstance))
  let : Nonempty Bool := h449
  have _h447 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h448
    let h_nonempty := h449
    exact (inferInstance))
  have _h450 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic41 _ _ _ Shared01.fact2 («conditional_rule.product-c-space» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact165 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic56 _ _ _ fact164 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact166 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic26 _ _ _ Shared00.fact112 Shared01.fact10 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact167 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic55 _ _ _ Shared01.fact282 fact166 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact168 : ¬(CompactSpace (sp43)) :=
  have h460 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h460
  have h461 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h460
    exact (inferInstance))
  let : Nonempty Bool := h461
  have _h459 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h460
    let h_nonempty := h461
    exact (inferInstance))
  have _h462 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic43 _ _ _ Shared00.fact108 («conditional_rule.product-compact» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact169 : ¬(CompactSpace (sp19)) :=
  propLogic56 _ _ _ fact168 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact170 : LocallyCompactSpace (sp43) :=
  propLogic26 _ _ _ Shared00.fact111 Shared01.fact9 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact171 : LocallyCompactSpace (sp19) :=
  propLogic55 _ _ _ Shared01.fact281 fact170 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact172 : ¬(PrespectralSpace (sp43)) :=
  have h472 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h472
  have h473 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h472
    exact (inferInstance))
  let : Nonempty Bool := h473
  have _h471 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h472
    let h_nonempty := h473
    exact (inferInstance))
  have _h474 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic43 _ _ _ Shared00.fact97 («conditional_rule.product-compact-open-basis» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact173 : ¬(PrespectralSpace (sp19)) :=
  propLogic56 _ _ _ fact172 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact174 : ¬(TopologyByExample.CoherentSpace (sp43)) :=
  have h480 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h480
  have h481 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h480
    exact (inferInstance))
  let : Nonempty Bool := h481
  have _h479 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h480
    let h_nonempty := h481
    exact (inferInstance))
  have _h482 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic44 _ _ _ _ _ Shared00.fact105 («conditional_rule.product-coherent-transfers» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact175 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic56 _ _ _ fact174 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact176 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  have h488 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h488
  have h489 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h488
    exact (inferInstance))
  let : Nonempty Bool := h489
  have _h487 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h488
    let h_nonempty := h489
    exact (inferInstance))
  have _h490 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic43 _ _ _ Shared00.fact116 («conditional_rule.product-noetherian» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact177 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic56 _ _ _ fact176 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact178 : ¬(ZeroDimensionalSpace (sp43)) :=
  have h496 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h496
  have h497 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h496
    exact (inferInstance))
  let : Nonempty Bool := h497
  have _h495 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h496
    let h_nonempty := h497
    exact (inferInstance))
  have _h498 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic41 _ _ _ Shared01.fact25 («conditional_rule.product-zero-dimensional» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact179 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic56 _ _ _ fact178 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact180 : ¬(Finite (sp43)) :=
  have h504 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h504
  have h505 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h504
    exact (inferInstance))
  let : Nonempty Bool := h505
  have _h503 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h504
    let h_nonempty := h505
    exact (inferInstance))
  have _h506 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic41 _ _ _ Shared01.fact14 («conditional_rule.product-finite» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact181 : ¬(Finite (sp19)) :=
  propLogic56 _ _ _ fact180 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact182 : ¬(Countable (sp43)) :=
  have h512 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h512
  have h513 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h512
    exact (inferInstance))
  let : Nonempty Bool := h513
  have _h511 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h512
    let h_nonempty := h513
    exact (inferInstance))
  have _h514 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic43 _ _ _ Shared00.fact114 («conditional_rule.product-countable» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact183 : ¬(Countable (sp19)) :=
  propLogic56 _ _ _ fact182 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact184 : ¬(FirstCountableTopology (sp43)) :=
  have h520 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h520
  have h521 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h520
    exact (inferInstance))
  let : Nonempty Bool := h521
  have _h519 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h520
    let h_nonempty := h521
    exact (inferInstance))
  propLogic45 _ _ Shared01.fact0 («conditional_rule.product-first-countable-second-factor» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact185 : ¬(FirstCountableTopology (sp19)) :=
  propLogic56 _ _ _ fact184 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact186 : ¬(SecondCountableTopology (sp43)) :=
  have h527 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h527
  have h528 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h527
    exact (inferInstance))
  let : Nonempty Bool := h528
  have _h526 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h527
    let h_nonempty := h528
    exact (inferInstance))
  propLogic45 _ _ Shared01.fact19 («conditional_rule.product-second-countable-second-factor» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact187 : ¬(SecondCountableTopology (sp19)) :=
  propLogic56 _ _ _ fact186 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact188 : ¬(BaireSpace (sp43)) :=
  have h534 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h534
  have h535 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h534
    exact (inferInstance))
  let : Nonempty Bool := h535
  have _h533 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h534
    let h_nonempty := h535
    exact (inferInstance))
  have _h536 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic46 _ _ _ _ _ _ _ Shared01.fact4 («conditional_rule.product-baire-transfers» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact189 : ¬(BaireSpace (sp19)) :=
  propLogic56 _ _ _ fact188 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact190 : T0Space (sp43) :=
  propLogic26 _ _ _ Shared00.fact121 Shared01.fact22 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact191 : T0Space (sp19) :=
  propLogic55 _ _ _ Shared01.fact284 fact190 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact192 : TopologyByExample.TDSpace (sp43) :=
  propLogic26 _ _ _ Shared00.fact103 Shared01.fact21 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact193 : T1Space (sp43) :=
  propLogic26 _ _ _ Shared00.fact102 Shared01.fact12 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact194 : T2Space TopologyByExample.KirchSpace := inferInstance
private theorem fact195 : T1Space TopologyByExample.KirchSpace :=
  propLogic4 _ _ fact194 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KirchSpace)))
private theorem fact196 : TopologyByExample.TDSpace TopologyByExample.KirchSpace :=
  propLogic4 _ _ fact195 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.KirchSpace)))
private theorem fact197 : TopologyByExample.TDSpace (sp61) :=
  propLogic58 _ _ _ Shared03.fact27 fact196 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact198 : T1Space (sp61) :=
  propLogic58 _ _ _ Shared03.fact23 fact195 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact199 : TopologyByExample.KCSpace TopologyByExample.KirchSpace :=
  propLogic4 _ _ fact194 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.KirchSpace)))
private theorem fact200 : TopologyByExample.KCSpace (sp61) :=
  propLogic58 _ _ _ Shared03.fact13 fact199 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact201 : T2Space (sp61) :=
  propLogic58 _ _ _ Shared03.fact12 fact194 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact202 : TopologyByExample.DSpace TopologyByExample.KirchSpace :=
  propLogic4 _ _ fact195 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.KirchSpace)))
private theorem fact203 : TopologyByExample.DSpace (sp61) :=
  propLogic58 _ _ _ Shared03.fact24 fact202 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact204 : TopologyByExample.WellFilteredSpace TopologyByExample.KirchSpace :=
  propLogic0 _ _ fact199 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.KirchSpace)))
private theorem fact205 : TopologyByExample.WellFilteredSpace (sp61) :=
  propLogic58 _ _ _ Shared03.fact29 fact204 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact206 : TopologyByExample.SoberSpace TopologyByExample.KirchSpace :=
  propLogic4 _ _ fact194 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.KirchSpace)))
private theorem fact207 : TopologyByExample.SoberSpace (sp61) :=
  propLogic58 _ _ _ Shared03.fact21 fact206 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact208 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic49 _ _ _ Shared03.fact2 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact209 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic49 _ _ _ Shared03.fact28 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact210 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic49 _ _ _ Shared03.fact6 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact211 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic49 _ _ _ Shared03.fact5 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact212 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  propLogic49 _ _ _ Shared03.fact22 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact213 : ¬(CompactSpace (sp61)) :=
  propLogic49 _ _ _ Shared03.fact18 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact214 : ¬(LocallyCompactSpace (sp61)) :=
  propLogic49 _ _ _ Shared03.fact19 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact215 : ¬(PrespectralSpace (sp61)) :=
  propLogic49 _ _ _ Shared03.fact20 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact216 : TopologyByExample.CoherentSpace TopologyByExample.KirchSpace :=
  propLogic4 _ _ fact199 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.KirchSpace)))
private theorem fact217 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic58 _ _ _ Shared03.fact14 fact216 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact218 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic49 _ _ _ Shared03.fact26 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact219 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_semiregularSpace
private theorem fact220 : ¬(RegularSpace TopologyByExample.KirchSpace) :=
  propLogic5 _ _ fact219 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.KirchSpace)))
private theorem fact221 : ¬(CompletelyRegularSpace TopologyByExample.KirchSpace) :=
  propLogic5 _ _ fact220 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact222 : ¬(ZeroDimensionalSpace TopologyByExample.KirchSpace) :=
  propLogic2 _ _ fact221 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact223 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic51 _ _ _ fact222 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact224 : ¬(Finite (sp61)) :=
  propLogic49 _ _ _ Shared03.fact25 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact225 : Countable TopologyByExample.KirchSpace := inferInstance
private theorem fact226 : Countable (sp61) :=
  propLogic58 _ _ _ Shared03.fact3 fact225 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact227 : ¬(FirstCountableTopology (sp61)) :=
  propLogic49 _ _ _ Shared03.fact1 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact228 : ¬(SecondCountableTopology (sp61)) :=
  propLogic49 _ _ _ Shared03.fact4 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact229 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_hasIsolatedPoint
private theorem fact230 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.KirchSpace)) :=
  propLogic21 _ _ _ _ fact225 fact195 fact229 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (TopologyByExample.KirchSpace)) (h3 := h3))
private theorem fact231 : ¬(BaireSpace TopologyByExample.KirchSpace) :=
  have _h615 : Nonempty TopologyByExample.KirchSpace := inferInstance
  propLogic5 _ _ fact230 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.KirchSpace)))
private theorem fact232 : ¬(BaireSpace (sp61)) :=
  propLogic51 _ _ _ fact231 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact233 : T0Space TopologyByExample.KirchSpace :=
  propLogic4 _ _ fact195 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KirchSpace)))
private theorem fact234 : T0Space (sp61) :=
  propLogic58 _ _ _ Shared03.fact10 fact233 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact235 : ¬(AlexandrovDiscrete (sp50)) :=
  have h624 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h624
  have h625 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h624
    exact (inferInstance))
  let : Nonempty Bool := h625
  have _h623 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h624
    let h_nonempty := h625
    exact (inferInstance))
  have _h626 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic49 _ _ _ Shared00.fact99 («conditional_rule.product-alexandrov» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact236 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  have h630 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h630
  have h631 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h630
    exact (inferInstance))
  let : Nonempty Bool := h631
  have _h629 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h630
    let h_nonempty := h631
    exact (inferInstance))
  have _h632 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic48 _ _ _ _ _ Shared00.fact119 («conditional_rule.product-scott-transfers» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact237 : ¬(TopologyByExample.BSpace (sp50)) :=
  have h636 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h636
  have h637 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h636
    exact (inferInstance))
  let : Nonempty Bool := h637
  have _h635 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h636
    let h_nonempty := h637
    exact (inferInstance))
  have _h638 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic49 _ _ _ Shared00.fact98 («conditional_rule.product-b-space» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact238 : ¬(TopologyByExample.CSpace (sp50)) :=
  have h642 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h642
  have h643 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h642
    exact (inferInstance))
  let : Nonempty Bool := h643
  have _h641 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h642
    let h_nonempty := h643
    exact (inferInstance))
  have _h644 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic49 _ _ _ Shared00.fact104 («conditional_rule.product-c-space» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact239 : ¬(PrespectralSpace (sp50)) :=
  have h648 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h648
  have h649 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h648
    exact (inferInstance))
  let : Nonempty Bool := h649
  have _h647 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h648
    let h_nonempty := h649
    exact (inferInstance))
  have _h650 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic49 _ _ _ Shared00.fact97 («conditional_rule.product-compact-open-basis» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact240 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  have h654 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h654
  have h655 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h654
    exact (inferInstance))
  let : Nonempty Bool := h655
  have _h653 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h654
    let h_nonempty := h655
    exact (inferInstance))
  have _h656 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic49 _ _ _ Shared00.fact116 («conditional_rule.product-noetherian» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact241 : ¬(ZeroDimensionalSpace (sp50)) :=
  have h660 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h660
  have h661 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h660
    exact (inferInstance))
  let : Nonempty Bool := h661
  have _h659 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h660
    let h_nonempty := h661
    exact (inferInstance))
  have _h662 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic49 _ _ _ Shared00.fact123 («conditional_rule.product-zero-dimensional» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact242 : ¬(Finite (sp50)) :=
  have h666 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h666
  have h667 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h666
    exact (inferInstance))
  let : Nonempty Bool := h667
  have _h665 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h666
    let h_nonempty := h667
    exact (inferInstance))
  have _h668 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic49 _ _ _ Shared00.fact117 («conditional_rule.product-finite» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact243 : ¬(Countable (sp50)) :=
  have h672 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h672
  have h673 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h672
    exact (inferInstance))
  let : Nonempty Bool := h673
  have _h671 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h672
    let h_nonempty := h673
    exact (inferInstance))
  have _h674 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic49 _ _ _ Shared00.fact114 («conditional_rule.product-countable» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact244 : FirstCountableTopology (sp66) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.firstCountableTopology))
private theorem fact245 : FirstCountableTopology (sp50) :=
  propLogic1 _ _ _ fact244 Shared03.fact171 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact246 : SecondCountableTopology (sp66) :=
  have h681 : Finite Bool := inferInstance
  let : Finite Bool := h681
  have h682 : Countable Bool := (by
    let I := Bool
    let h_finite := h681
    exact (inferInstance))
  let : Countable Bool := h682
  (by
    let I := Bool
    let h_finite := h681
    let h_countable := h682
    exact (TopologyByExample.LineWithOrigins.secondCountableTopology))
private theorem fact247 : SecondCountableTopology (sp50) :=
  propLogic1 _ _ _ fact246 Shared03.fact174 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact248 : ¬(TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have h687 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h687
  have _h686 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h687
    exact (inferInstance))
  have _h688 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic51 _ _ _ Shared01.fact193 («conditional_rule.product-t-d» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact249 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic56 _ _ _ fact248 («conditional_rule.sum-t-d» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact250 : ¬(T1Space ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have h694 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h694
  have _h693 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h694
    exact (inferInstance))
  have _h695 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic51 _ _ _ Shared01.fact213 («conditional_rule.product-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact251 : ¬(T1Space (sp32)) :=
  propLogic56 _ _ _ fact250 («conditional_rule.sum-t1» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact252 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic57 _ _ _ Shared00.fact118 («conditional_rule.sum-kc-space» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact253 : ¬(T2Space (sp32)) :=
  propLogic57 _ _ _ Shared00.fact122 («conditional_rule.sum-t2» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact254 : TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic1 _ _ _ Shared01.fact69 Shared01.fact198 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact255 : TopologyByExample.DSpace (sp32) :=
  propLogic55 _ _ _ Shared00.fact115 fact254 («conditional_rule.sum-d-space» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact256 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have h709 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h709
  have _h708 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h709
    exact (inferInstance))
  have _h710 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic48 _ _ _ _ _ Shared01.fact70 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact257 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic56 _ _ _ fact256 («conditional_rule.sum-well-filtered» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact258 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have h716 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h716
  have _h715 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h716
    exact (inferInstance))
  have _h717 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic49 _ _ _ Shared01.fact71 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact259 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic56 _ _ _ fact258 («conditional_rule.sum-sober» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact260 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic57 _ _ _ Shared00.fact99 («conditional_rule.sum-alexandrov» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact261 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic57 _ _ _ Shared00.fact119 («conditional_rule.sum-scott» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact262 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic57 _ _ _ Shared00.fact98 («conditional_rule.sum-b-space» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact263 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic57 _ _ _ Shared00.fact104 («conditional_rule.sum-c-space» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact264 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic1 _ _ _ Shared01.fact89 Shared01.fact206 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact265 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic55 _ _ _ Shared00.fact112 fact264 («conditional_rule.sum-core-compact» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact266 : ¬(CompactSpace (sp32)) :=
  propLogic57 _ _ _ Shared00.fact108 («conditional_rule.sum-compact» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact267 : LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic1 _ _ _ Shared01.fact88 Shared01.fact197 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact268 : LocallyCompactSpace (sp32) :=
  propLogic55 _ _ _ Shared00.fact111 fact267 («conditional_rule.sum-locally-compact» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact269 : ¬(PrespectralSpace (sp32)) :=
  propLogic57 _ _ _ Shared00.fact97 («conditional_rule.sum-compact-open-basis» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact270 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic57 _ _ _ Shared00.fact105 («conditional_rule.sum-coherent» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact271 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic57 _ _ _ Shared00.fact116 («conditional_rule.sum-noetherian» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact272 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic57 _ _ _ Shared00.fact123 («conditional_rule.sum-zero-dimensional» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact273 : ¬(Finite (sp32)) :=
  propLogic57 _ _ _ Shared00.fact117 («conditional_rule.sum-finite» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact274 : ¬(Countable (sp32)) :=
  propLogic57 _ _ _ Shared00.fact114 («conditional_rule.sum-countable» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact275 : FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic1 _ _ _ Shared01.fact93 Shared01.fact210 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact276 : FirstCountableTopology (sp32) :=
  propLogic55 _ _ _ fact244 fact275 («conditional_rule.sum-first-countable» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact277 : SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic1 _ _ _ Shared01.fact92 Shared01.fact209 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact278 : SecondCountableTopology (sp32) :=
  propLogic55 _ _ _ fact246 fact277 («conditional_rule.sum-second-countable» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact279 : ¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have h761 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h761
  have _h760 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h761
    exact (inferInstance))
  have _h762 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic52 _ _ _ _ _ _ _ Shared01.fact77 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact280 : ¬(BaireSpace (sp32)) :=
  propLogic56 _ _ _ fact279 («conditional_rule.sum-baire» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact281 : T0Space ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic1 _ _ _ Shared01.fact90 Shared01.fact192 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact282 : T0Space (sp32) :=
  propLogic55 _ _ _ Shared00.fact121 fact281 («conditional_rule.sum-t0» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact283 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic57 _ _ _ Shared01.fact193 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact284 : ¬(T1Space (sp6)) :=
  propLogic57 _ _ _ Shared01.fact213 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact285 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic57 _ _ _ Shared01.fact211 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact286 : ¬(T2Space (sp6)) :=
  propLogic57 _ _ _ Shared01.fact214 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact287 : ¬(TopologyByExample.DSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h780 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  have _h781 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic51 _ _ _ Shared03.fact169 («conditional_rule.product-d-space» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact288 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic56 _ _ _ fact287 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact289 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic56 _ _ _ fact288 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact290 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h788 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  have _h789 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic76 _ _ _ _ _ Shared03.fact176 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact291 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic56 _ _ _ fact290 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact292 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic56 _ _ _ fact291 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact293 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h796 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  have _h797 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic51 _ _ _ Shared03.fact177 («conditional_rule.product-sober» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact294 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic56 _ _ _ fact293 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact295 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic56 _ _ _ fact294 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact296 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic57 _ _ _ Shared01.fact194 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact297 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h806 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  have _h807 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic48 _ _ _ _ _ Shared01.fact60 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact298 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic56 _ _ _ fact297 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact299 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic56 _ _ _ fact298 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact300 : ¬(TopologyByExample.BSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h814 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  have _h815 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic49 _ _ _ Shared01.fact44 («conditional_rule.product-b-space» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact301 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic56 _ _ _ fact300 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact302 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic56 _ _ _ fact301 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact303 : ¬(TopologyByExample.CSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h822 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  have _h823 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic49 _ _ _ Shared01.fact43 («conditional_rule.product-c-space» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact304 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic56 _ _ _ fact303 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact305 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic56 _ _ _ fact304 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact306 : TopologyByExample.CoreCompactSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)) :=
  propLogic1 _ _ _ Shared01.fact52 Shared03.fact167 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact307 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic55 _ _ _ Shared03.fact98 fact306 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact308 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic55 _ _ _ Shared01.fact206 fact307 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact309 : ¬(CompactSpace (sp26)) :=
  propLogic57 _ _ _ Shared03.fact94 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact310 : ¬(CompactSpace (sp6)) :=
  propLogic56 _ _ _ fact309 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact311 : LocallyCompactSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)) :=
  propLogic1 _ _ _ Shared01.fact46 Shared03.fact166 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact312 : LocallyCompactSpace (sp26) :=
  propLogic55 _ _ _ Shared03.fact97 fact311 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact313 : LocallyCompactSpace (sp6) :=
  propLogic55 _ _ _ Shared01.fact197 fact312 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact314 : PrespectralSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)) :=
  propLogic1 _ _ _ Shared01.fact45 Shared03.fact165 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact315 : PrespectralSpace (sp26) :=
  propLogic55 _ _ _ Shared03.fact95 fact314 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact316 : PrespectralSpace (sp6) :=
  propLogic55 _ _ _ Shared01.fact205 fact315 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact317 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h852 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  have _h853 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic61 _ _ _ _ _ Shared01.fact50 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact318 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic56 _ _ _ fact317 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact319 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic56 _ _ _ fact318 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact320 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic57 _ _ _ Shared03.fact107 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact321 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic56 _ _ _ fact320 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact322 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic57 _ _ _ Shared01.fact216 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact323 : ¬(Finite (sp6)) :=
  propLogic57 _ _ _ Shared01.fact208 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact324 : ¬(Countable ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h868 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  have _h869 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic49 _ _ _ Shared01.fact53 («conditional_rule.product-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact325 : ¬(Countable (sp26)) :=
  propLogic56 _ _ _ fact324 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact326 : ¬(Countable (sp6)) :=
  propLogic56 _ _ _ fact325 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact327 : FirstCountableTopology ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)) :=
  propLogic1 _ _ _ Shared01.fact57 Shared03.fact171 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact328 : FirstCountableTopology (sp26) :=
  propLogic55 _ _ _ Shared03.fact102 fact327 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact329 : FirstCountableTopology (sp6) :=
  propLogic55 _ _ _ Shared01.fact210 fact328 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact330 : SecondCountableTopology ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)) :=
  propLogic1 _ _ _ Shared01.fact56 Shared03.fact174 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact331 : SecondCountableTopology (sp26) :=
  propLogic55 _ _ _ Shared03.fact112 fact330 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact332 : SecondCountableTopology (sp6) :=
  propLogic55 _ _ _ Shared01.fact209 fact331 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact333 : ¬(BaireSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h888 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  have _h889 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic59 _ _ _ _ _ _ _ Shared03.fact160 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact334 : ¬(BaireSpace (sp26)) :=
  propLogic56 _ _ _ fact333 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact335 : ¬(BaireSpace (sp6)) :=
  propLogic56 _ _ _ fact334 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact336 : T0Space ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)) :=
  propLogic1 _ _ _ Shared01.fact62 Shared03.fact175 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact337 : T0Space (sp26) :=
  propLogic55 _ _ _ Shared03.fact115 fact336 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact338 : T0Space (sp6) :=
  propLogic55 _ _ _ Shared01.fact192 fact337 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact339 : TopologyByExample.TDSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)) :=
  propLogic1 _ _ _ Shared01.fact61 Shared03.fact178 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact340 : TopologyByExample.TDSpace (sp26) :=
  propLogic55 _ _ _ Shared03.fact116 fact339 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact341 : ¬(T1Space (sp26)) :=
  propLogic57 _ _ _ Shared03.fact118 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact342 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic57 _ _ _ Shared03.fact106 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact343 : ¬(T2Space (sp26)) :=
  propLogic57 _ _ _ Shared03.fact119 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact344 : ¬(AlexandrovDiscrete ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h911 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  have _h912 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic49 _ _ _ Shared01.fact42 («conditional_rule.product-alexandrov» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact345 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic56 _ _ _ fact344 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact346 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic57 _ _ _ Shared03.fact105 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact347 : ¬(Finite (sp26)) :=
  propLogic57 _ _ _ Shared03.fact101 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact348 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic49 _ _ _ fact248 («conditional_rule.sum-t-d» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact349 : ¬(T1Space (sp9)) :=
  propLogic49 _ _ _ fact250 («conditional_rule.sum-t1» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact350 : ¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have h926 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h926
  have _h925 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h926
    exact (inferInstance))
  have _h927 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic53 _ _ _ Shared01.fact94 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact351 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic49 _ _ _ fact350 («conditional_rule.sum-kc-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact352 : ¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have h933 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h933
  have _h932 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h933
    exact (inferInstance))
  have _h934 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic49 _ _ _ Shared01.fact98 («conditional_rule.product-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact353 : ¬(T2Space (sp9)) :=
  propLogic49 _ _ _ fact352 («conditional_rule.sum-t2» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact354 : TopologyByExample.DSpace (sp49) :=
  propLogic26 _ _ _ Shared03.fact100 Shared01.fact54 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact355 : TopologyByExample.DSpace (sp9) :=
  propLogic58 _ _ _ fact254 fact354 («conditional_rule.sum-d-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact356 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic49 _ _ _ fact256 («conditional_rule.sum-well-filtered» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact357 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic49 _ _ _ fact258 («conditional_rule.sum-sober» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact358 : ¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have h948 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h948
  have _h947 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h948
    exact (inferInstance))
  have _h949 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic49 _ _ _ Shared01.fact67 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact359 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic49 _ _ _ fact358 («conditional_rule.sum-alexandrov» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact360 : ¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have h955 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h955
  have _h954 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h955
    exact (inferInstance))
  have _h956 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic48 _ _ _ _ _ Shared01.fact96 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact361 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic49 _ _ _ fact360 («conditional_rule.sum-scott» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact362 : ¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have h962 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h962
  have _h961 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h962
    exact (inferInstance))
  have _h963 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic49 _ _ _ Shared01.fact73 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact363 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic49 _ _ _ fact362 («conditional_rule.sum-b-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact364 : ¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have h969 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h969
  have _h968 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h969
    exact (inferInstance))
  have _h970 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic49 _ _ _ Shared01.fact72 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact365 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic49 _ _ _ fact364 («conditional_rule.sum-c-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact366 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic26 _ _ _ Shared03.fact98 Shared01.fact52 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact367 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic58 _ _ _ fact264 fact366 («conditional_rule.sum-core-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact368 : ¬(CompactSpace (sp49)) :=
  have _h979 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  have _h980 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic43 _ _ _ Shared03.fact94 («conditional_rule.product-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact369 : ¬(CompactSpace (sp9)) :=
  propLogic51 _ _ _ fact368 («conditional_rule.sum-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact370 : LocallyCompactSpace (sp49) :=
  propLogic26 _ _ _ Shared03.fact97 Shared01.fact46 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact371 : LocallyCompactSpace (sp9) :=
  propLogic58 _ _ _ fact267 fact370 («conditional_rule.sum-locally-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact372 : PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic1 _ _ _ Shared01.fact82 Shared01.fact205 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact373 : PrespectralSpace (sp49) :=
  propLogic26 _ _ _ Shared03.fact95 Shared01.fact45 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact374 : PrespectralSpace (sp9) :=
  propLogic58 _ _ _ fact372 fact373 («conditional_rule.sum-compact-open-basis» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact375 : ¬(TopologyByExample.CoherentSpace (sp49)) :=
  have _h995 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  have _h996 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic73 _ _ _ _ _ Shared01.fact50 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact376 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic51 _ _ _ fact375 («conditional_rule.sum-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact377 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  have _h1001 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  have _h1002 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic41 _ _ _ Shared01.fact59 («conditional_rule.product-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact378 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic51 _ _ _ fact377 («conditional_rule.sum-noetherian» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact379 : ¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have h1008 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1008
  have _h1007 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1008
    exact (inferInstance))
  have _h1009 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic49 _ _ _ Shared01.fact101 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact380 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic49 _ _ _ fact379 («conditional_rule.sum-zero-dimensional» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact381 : ¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have h1015 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1015
  have _h1014 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1015
    exact (inferInstance))
  have _h1016 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic49 _ _ _ Shared01.fact91 («conditional_rule.product-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact382 : ¬(Finite (sp9)) :=
  propLogic49 _ _ _ fact381 («conditional_rule.sum-finite» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact383 : ¬(Countable (sp49)) :=
  have _h1021 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  have _h1022 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic41 _ _ _ Shared01.fact53 («conditional_rule.product-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact384 : ¬(Countable (sp9)) :=
  propLogic51 _ _ _ fact383 («conditional_rule.sum-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact385 : FirstCountableTopology (sp49) :=
  propLogic26 _ _ _ Shared03.fact102 Shared01.fact57 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact386 : FirstCountableTopology (sp9) :=
  propLogic58 _ _ _ fact275 fact385 («conditional_rule.sum-first-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact387 : SecondCountableTopology (sp49) :=
  propLogic26 _ _ _ Shared03.fact112 Shared01.fact56 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact388 : SecondCountableTopology (sp9) :=
  propLogic58 _ _ _ fact277 fact387 («conditional_rule.sum-second-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact389 : ¬(BaireSpace (sp9)) :=
  propLogic49 _ _ _ fact279 («conditional_rule.sum-baire» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact390 : T0Space (sp49) :=
  propLogic26 _ _ _ Shared03.fact115 Shared01.fact62 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact391 : T0Space (sp9) :=
  propLogic58 _ _ _ fact281 fact390 («conditional_rule.sum-t0» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact392 : TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic1 _ _ _ Shared01.fact95 Shared01.fact61 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact393 : TopologyByExample.TDSpace (sp36) :=
  propLogic55 _ _ _ Shared03.fact116 fact392 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact394 : ¬(T1Space (sp36)) :=
  propLogic57 _ _ _ Shared03.fact118 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact395 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic57 _ _ _ Shared03.fact106 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact396 : ¬(T2Space (sp36)) :=
  propLogic57 _ _ _ Shared03.fact119 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact397 : TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic1 _ _ _ Shared01.fact69 Shared01.fact54 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact398 : TopologyByExample.DSpace (sp36) :=
  propLogic55 _ _ _ Shared03.fact100 fact397 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact399 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h1056 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1056
  have _h1055 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1056
    exact (inferInstance))
  have _h1057 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic48 _ _ _ _ _ Shared01.fact70 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact400 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic56 _ _ _ fact399 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact401 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h1063 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1063
  have _h1062 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1063
    exact (inferInstance))
  have _h1064 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic49 _ _ _ Shared01.fact71 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact402 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic56 _ _ _ fact401 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact403 : ¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h1070 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1070
  have _h1069 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1070
    exact (inferInstance))
  have _h1071 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic51 _ _ _ Shared01.fact42 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact404 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic56 _ _ _ fact403 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact405 : ¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h1077 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1077
  have _h1076 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1077
    exact (inferInstance))
  have _h1078 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic76 _ _ _ _ _ Shared01.fact60 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact406 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic56 _ _ _ fact405 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact407 : ¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h1084 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1084
  have _h1083 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1084
    exact (inferInstance))
  have _h1085 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic51 _ _ _ Shared01.fact44 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact408 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic56 _ _ _ fact407 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact409 : ¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h1091 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1091
  have _h1090 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1091
    exact (inferInstance))
  have _h1092 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic51 _ _ _ Shared01.fact43 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact410 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic56 _ _ _ fact409 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact411 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic1 _ _ _ Shared01.fact89 Shared01.fact52 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact412 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic55 _ _ _ Shared03.fact98 fact411 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact413 : ¬(CompactSpace (sp36)) :=
  propLogic57 _ _ _ Shared03.fact94 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact414 : LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic1 _ _ _ Shared01.fact88 Shared01.fact46 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact415 : LocallyCompactSpace (sp36) :=
  propLogic55 _ _ _ Shared03.fact97 fact414 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact416 : PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic1 _ _ _ Shared01.fact82 Shared01.fact45 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact417 : PrespectralSpace (sp36) :=
  propLogic55 _ _ _ Shared03.fact95 fact416 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact418 : ¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h1112 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1112
  have _h1111 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1112
    exact (inferInstance))
  have _h1113 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic50 _ _ _ _ _ Shared01.fact50 («conditional_rule.product-coherent-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact419 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  propLogic56 _ _ _ fact418 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact420 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic57 _ _ _ Shared03.fact107 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact421 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic57 _ _ _ Shared03.fact105 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact422 : ¬(Finite (sp36)) :=
  propLogic57 _ _ _ Shared03.fact101 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact423 : ¬(Countable ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h1125 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1125
  have _h1124 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1125
    exact (inferInstance))
  have _h1126 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic51 _ _ _ Shared01.fact53 («conditional_rule.product-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact424 : ¬(Countable (sp36)) :=
  propLogic56 _ _ _ fact423 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact425 : FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic1 _ _ _ Shared01.fact93 Shared01.fact57 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact426 : FirstCountableTopology (sp36) :=
  propLogic55 _ _ _ Shared03.fact102 fact425 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact427 : SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic1 _ _ _ Shared01.fact92 Shared01.fact56 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact428 : SecondCountableTopology (sp36) :=
  propLogic55 _ _ _ Shared03.fact112 fact427 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact429 : ¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h1140 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1140
  have _h1139 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1140
    exact (inferInstance))
  have _h1141 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic52 _ _ _ _ _ _ _ Shared01.fact77 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact430 : ¬(BaireSpace (sp36)) :=
  propLogic56 _ _ _ fact429 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact431 : T0Space ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic1 _ _ _ Shared01.fact90 Shared01.fact62 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact432 : T0Space (sp36) :=
  propLogic55 _ _ _ Shared03.fact115 fact431 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact433 : T2Space TopologyByExample.KTopology := TopologyByExample.KTopology.instT2Space
private theorem fact434 : T1Space TopologyByExample.KTopology :=
  propLogic4 _ _ fact433 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KTopology)))
private theorem fact435 : TopologyByExample.TDSpace TopologyByExample.KTopology :=
  propLogic4 _ _ fact434 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.KTopology)))
private theorem fact436 : TopologyByExample.TDSpace (sp59) :=
  propLogic58 _ _ _ fact435 Shared03.fact178 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact437 : ¬(T1Space (sp59)) :=
  propLogic51 _ _ _ Shared03.fact179 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact438 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic51 _ _ _ Shared03.fact172 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact439 : ¬(T2Space (sp59)) :=
  propLogic51 _ _ _ Shared03.fact180 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact440 : ¬(TopologyByExample.DSpace (sp59)) :=
  propLogic51 _ _ _ Shared03.fact169 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact441 : ¬(TopologyByExample.WellFilteredSpace (sp59)) :=
  propLogic51 _ _ _ Shared03.fact176 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact442 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  propLogic51 _ _ _ Shared03.fact177 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact443 : ¬(LocallyConnectedSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_locallyConnectedSpace
private theorem fact444 : ¬(LocallyPathConnectedSpace TopologyByExample.KTopology) :=
  propLogic2 _ _ fact443 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.KTopology)))
private theorem fact445 : ¬(AlexandrovDiscrete TopologyByExample.KTopology) :=
  propLogic5 _ _ fact444 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.KTopology)))
private theorem fact446 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic49 _ _ _ fact445 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact447 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.KTopology) :=
  propLogic11 _ _ _ fact435 fact445 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.KTopology)))
private theorem fact448 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic49 _ _ _ fact447 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact449 : ¬(RegularSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_regularSpace
private theorem fact450 : ¬(WeaklyLocallyCompactSpace TopologyByExample.KTopology) :=
  propLogic8 _ _ _ fact433 fact449 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.KTopology)))
private theorem fact451 : ¬(LocallyCompactSpace TopologyByExample.KTopology) :=
  propLogic5 _ _ fact450 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.KTopology)))
private theorem fact452 : ¬(TopologyByExample.CSpace TopologyByExample.KTopology) :=
  propLogic5 _ _ fact451 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.KTopology)))
private theorem fact453 : ¬(TopologyByExample.BSpace TopologyByExample.KTopology) :=
  propLogic5 _ _ fact452 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.KTopology)))
private theorem fact454 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic49 _ _ _ fact453 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact455 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic49 _ _ _ fact452 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact456 : TopologyByExample.SoberSpace TopologyByExample.KTopology :=
  propLogic4 _ _ fact433 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.KTopology)))
private theorem fact457 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.KTopology) :=
  propLogic6 _ _ _ fact456 fact451 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.KTopology)))
private theorem fact458 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  propLogic49 _ _ _ fact457 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact459 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_pseudocompactSpace
private theorem fact460 : ¬(CountablyCompactSpace TopologyByExample.KTopology) :=
  propLogic5 _ _ fact459 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.KTopology)))
private theorem fact461 : ¬(CompactSpace TopologyByExample.KTopology) :=
  propLogic5 _ _ fact460 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KTopology)))
private theorem fact462 : ¬(CompactSpace (sp59)) :=
  propLogic49 _ _ _ fact461 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact463 : ¬(LocallyCompactSpace (sp59)) :=
  propLogic49 _ _ _ fact451 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact464 : ¬(PrespectralSpace TopologyByExample.KTopology) :=
  propLogic5 _ _ fact451 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.KTopology)))
private theorem fact465 : ¬(PrespectralSpace (sp59)) :=
  propLogic49 _ _ _ fact464 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact466 : TopologyByExample.KCSpace TopologyByExample.KTopology :=
  propLogic4 _ _ fact433 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.KTopology)))
private theorem fact467 : TopologyByExample.CoherentSpace TopologyByExample.KTopology :=
  propLogic4 _ _ fact466 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.KTopology)))
private theorem fact468 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic58 _ _ _ fact467 Shared03.fact163 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact469 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.KTopology) :=
  propLogic2 _ _ fact461 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.KTopology)))
private theorem fact470 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic49 _ _ _ fact469 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact471 : ¬(CompletelyRegularSpace TopologyByExample.KTopology) :=
  propLogic5 _ _ fact449 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.KTopology)))
private theorem fact472 : ¬(ZeroDimensionalSpace TopologyByExample.KTopology) :=
  propLogic2 _ _ fact471 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.KTopology)))
private theorem fact473 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic49 _ _ _ fact472 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact474 : PreconnectedSpace TopologyByExample.KTopology := TopologyByExample.KTopology.preconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact475 : ¬(∃ o : LinearOrder TopologyByExample.KTopology, @OrderTopology TopologyByExample.KTopology _ o.toPreorder) := by
  have h1225 : (∃ o : LinearOrder TopologyByExample.KTopology, @OrderTopology TopologyByExample.KTopology _ o.toPreorder) → (PreconnectedSpace TopologyByExample.KTopology) → (LocallyConnectedSpace TopologyByExample.KTopology) := by
    clear * - 
    let X : Type _ := TopologyByExample.KTopology
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.KTopology := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.KTopology)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.KTopology)
  have h1224 : ¬(∃ o : LinearOrder TopologyByExample.KTopology, @OrderTopology TopologyByExample.KTopology _ o.toPreorder) := propLogic3 (PreconnectedSpace TopologyByExample.KTopology) (∃ o : LinearOrder TopologyByExample.KTopology, @OrderTopology TopologyByExample.KTopology _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.KTopology) fact474 fact443 h1225
  exact h1224
private theorem fact476 : ¬(Finite TopologyByExample.KTopology) :=
  propLogic7 _ _ _ fact434 fact475 (fun _ _ ↦ «conditional_rule.finite-t1-implies-linearly-orderable» (X := (TopologyByExample.KTopology)))
private theorem fact477 : ¬(Finite (sp59)) :=
  propLogic49 _ _ _ fact476 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact478 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_totallyPathDisconnectedSpace
private theorem fact479 : ¬(Countable TopologyByExample.KTopology) :=
  propLogic15 _ _ _ fact434 fact478 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.KTopology)))
private theorem fact480 : ¬(Countable (sp59)) :=
  propLogic49 _ _ _ fact479 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact481 : SecondCountableTopology TopologyByExample.KTopology := TopologyByExample.KTopology.instSecondCountableTopology
private theorem fact482 : FirstCountableTopology TopologyByExample.KTopology :=
  propLogic4 _ _ fact481 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.KTopology)))
private theorem fact483 : FirstCountableTopology (sp59) :=
  propLogic58 _ _ _ fact482 Shared03.fact171 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact484 : SecondCountableTopology (sp59) :=
  propLogic58 _ _ _ fact481 Shared03.fact174 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact485 : ¬(BaireSpace (sp59)) :=
  propLogic51 _ _ _ Shared03.fact160 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact486 : T0Space TopologyByExample.KTopology :=
  propLogic4 _ _ fact434 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KTopology)))
private theorem fact487 : T0Space (sp59) :=
  propLogic58 _ _ _ fact486 Shared03.fact175 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact488 : ¬(TopologyByExample.TDSpace (sp41)) :=
  propLogic56 _ _ _ fact248 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact489 : ¬(T1Space (sp41)) :=
  propLogic56 _ _ _ fact250 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact490 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic56 _ _ _ fact350 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact491 : ¬(T2Space (sp41)) :=
  propLogic56 _ _ _ fact352 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact492 : TopologyByExample.DSpace TopologyByExample.KTopology :=
  propLogic4 _ _ fact434 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.KTopology)))
private theorem fact493 : TopologyByExample.DSpace (sp41) :=
  propLogic55 _ _ _ fact492 fact254 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact494 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic56 _ _ _ fact256 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact495 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic56 _ _ _ fact258 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact496 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic57 _ _ _ fact445 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact497 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic57 _ _ _ fact447 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact498 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic57 _ _ _ fact453 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact499 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic57 _ _ _ fact452 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact500 : ¬(TopologyByExample.CoreCompactSpace (sp41)) :=
  propLogic57 _ _ _ fact457 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact501 : ¬(CompactSpace (sp41)) :=
  propLogic57 _ _ _ fact461 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact502 : ¬(LocallyCompactSpace (sp41)) :=
  propLogic57 _ _ _ fact451 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact503 : ¬(PrespectralSpace (sp41)) :=
  propLogic57 _ _ _ fact464 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact504 : TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic1 _ _ _ Shared01.fact79 Shared01.fact202 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact505 : TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic4 _ _ fact504 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact506 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic55 _ _ _ fact467 fact505 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact507 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic57 _ _ _ fact469 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact508 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic57 _ _ _ fact472 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact509 : ¬(Finite (sp41)) :=
  propLogic57 _ _ _ fact476 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact510 : ¬(Countable (sp41)) :=
  propLogic57 _ _ _ fact479 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact511 : FirstCountableTopology (sp41) :=
  propLogic55 _ _ _ fact482 fact275 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact512 : SecondCountableTopology (sp41) :=
  propLogic55 _ _ _ fact481 fact277 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact513 : ¬(BaireSpace (sp41)) :=
  propLogic56 _ _ _ fact279 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact514 : T0Space (sp41) :=
  propLogic55 _ _ _ fact486 fact281 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact515 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic37 _ _ Shared01.fact95 («conditional_rule.open-extension-t-d» (X := (CofiniteTopology ℕ)))
private theorem fact516 : TopologyByExample.TDSpace (sp46) :=
  propLogic58 _ _ _ fact435 fact515 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact517 : ¬(T1Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have h1305 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1305
  have _h1304 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1305
    exact (inferInstance))
  propLogic38 _ («conditional_rule.open-extension-not-t1» (X := (CofiniteTopology ℕ)))
private theorem fact518 : ¬(T1Space (sp46)) :=
  propLogic51 _ _ _ fact517 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact519 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have h1311 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1311
  have _h1310 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1311
    exact (inferInstance))
  propLogic38 _ («conditional_rule.open-extension-not-kc-space» (X := (CofiniteTopology ℕ)))
private theorem fact520 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic51 _ _ _ fact519 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact521 : ¬(T2Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have h1317 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1317
  have _h1316 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1317
    exact (inferInstance))
  propLogic38 _ («conditional_rule.open-extension-not-t2» (X := (CofiniteTopology ℕ)))
private theorem fact522 : ¬(T2Space (sp46)) :=
  propLogic51 _ _ _ fact521 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact523 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic37 _ _ Shared01.fact69 («conditional_rule.open-extension-d-space» (X := (CofiniteTopology ℕ)))
private theorem fact524 : TopologyByExample.DSpace (sp46) :=
  propLogic58 _ _ _ fact492 fact523 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact525 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic40 _ _ Shared01.fact70 («conditional_rule.open-extension-well-filtered» (X := (CofiniteTopology ℕ)))
private theorem fact526 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic51 _ _ _ fact525 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact527 : ¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic40 _ _ Shared01.fact71 («conditional_rule.open-extension-sober» (X := (CofiniteTopology ℕ)))
private theorem fact528 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic51 _ _ _ fact527 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact529 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic49 _ _ _ fact445 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact530 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic49 _ _ _ fact447 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact531 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic49 _ _ _ fact453 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact532 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic49 _ _ _ fact452 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact533 : ¬(TopologyByExample.CoreCompactSpace (sp46)) :=
  propLogic49 _ _ _ fact457 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact534 : ¬(CompactSpace (sp46)) :=
  propLogic49 _ _ _ fact461 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact535 : ¬(LocallyCompactSpace (sp46)) :=
  propLogic49 _ _ _ fact451 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact536 : ¬(PrespectralSpace (sp46)) :=
  propLogic49 _ _ _ fact464 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact537 : TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic37 _ _ Shared01.fact80 («conditional_rule.open-extension-coherent» (X := (CofiniteTopology ℕ)))
private theorem fact538 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic58 _ _ _ fact467 fact537 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact539 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic49 _ _ _ fact469 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact540 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic49 _ _ _ fact472 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact541 : ¬(Finite (sp46)) :=
  propLogic49 _ _ _ fact476 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact542 : ¬(Countable (sp46)) :=
  propLogic49 _ _ _ fact479 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact543 : FirstCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic37 _ _ Shared01.fact93 («conditional_rule.open-extension-first-countable» (X := (CofiniteTopology ℕ)))
private theorem fact544 : FirstCountableTopology (sp46) :=
  propLogic58 _ _ _ fact482 fact543 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact545 : SecondCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic37 _ _ Shared01.fact92 («conditional_rule.open-extension-second-countable» (X := (CofiniteTopology ℕ)))
private theorem fact546 : SecondCountableTopology (sp46) :=
  propLogic58 _ _ _ fact481 fact545 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact547 : ¬(BaireSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic40 _ _ Shared01.fact77 («conditional_rule.open-extension-baire» (X := (CofiniteTopology ℕ)))
private theorem fact548 : ¬(BaireSpace (sp46)) :=
  propLogic51 _ _ _ fact547 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact549 : T0Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic37 _ _ Shared01.fact90 («conditional_rule.open-extension-t0» (X := (CofiniteTopology ℕ)))
private theorem fact550 : T0Space (sp46) :=
  propLogic58 _ _ _ fact486 fact549 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact551 : TopologyByExample.TDSpace (sp64) :=
  propLogic54 _ _ _ fact435 Shared01.fact95 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact552 : T1Space (sp64) :=
  propLogic54 _ _ _ fact434 Shared01.fact68 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact553 : ¬(TopologyByExample.KCSpace (sp64)) :=
  propLogic41 _ _ _ Shared01.fact94 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact554 : ¬(T2Space (sp64)) :=
  propLogic41 _ _ _ Shared01.fact98 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact555 : TopologyByExample.DSpace (sp64) :=
  propLogic54 _ _ _ fact492 Shared01.fact69 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact556 : ¬(TopologyByExample.WellFilteredSpace (sp64)) :=
  propLogic41 _ _ _ Shared01.fact70 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact557 : ¬(TopologyByExample.SoberSpace (sp64)) :=
  propLogic41 _ _ _ Shared01.fact71 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact558 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic41 _ _ _ Shared01.fact67 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact559 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic41 _ _ _ Shared01.fact96 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact560 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic41 _ _ _ Shared01.fact73 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact561 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic41 _ _ _ Shared01.fact72 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact562 : ¬(TopologyByExample.CoreCompactSpace (sp64)) :=
  propLogic43 _ _ _ fact457 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact563 : ¬(CompactSpace (sp64)) :=
  propLogic43 _ _ _ fact461 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact564 : ¬(LocallyCompactSpace (sp64)) :=
  propLogic43 _ _ _ fact451 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact565 : ¬(PrespectralSpace (sp64)) :=
  propLogic43 _ _ _ fact464 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact566 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic54 _ _ _ fact467 Shared01.fact80 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact567 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic43 _ _ _ fact469 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact568 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic41 _ _ _ Shared01.fact101 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact569 : ¬(Finite (sp64)) :=
  propLogic41 _ _ _ Shared01.fact91 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact570 : ¬(Countable (sp64)) :=
  propLogic43 _ _ _ fact479 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact571 : FirstCountableTopology (sp64) :=
  propLogic54 _ _ _ fact482 Shared01.fact93 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact572 : SecondCountableTopology (sp64) :=
  propLogic54 _ _ _ fact481 Shared01.fact92 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact573 : ¬(BaireSpace (sp64)) :=
  propLogic41 _ _ _ Shared01.fact77 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact574 : T0Space (sp64) :=
  propLogic54 _ _ _ fact486 Shared01.fact90 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact575 : TopologyByExample.TDSpace (sp38) :=
  propLogic37 _ _ fact436 («conditional_rule.open-extension-t-d» (X := (sp59)))
private theorem fact576 : ¬(T1Space (sp38)) :=
  have h1428 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  let : Nonempty TopologyByExample.NatUpperSpace := h1428
  have _h1427 : Nonempty (sp59) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-t1» (X := (sp59)))
private theorem fact577 : ¬(TopologyByExample.KCSpace (sp38)) :=
  have h1432 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  let : Nonempty TopologyByExample.NatUpperSpace := h1432
  have _h1431 : Nonempty (sp59) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-kc-space» (X := (sp59)))
private theorem fact578 : ¬(T2Space (sp38)) :=
  have h1436 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  let : Nonempty TopologyByExample.NatUpperSpace := h1436
  have _h1435 : Nonempty (sp59) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-t2» (X := (sp59)))
private theorem fact579 : ¬(TopologyByExample.DSpace (sp38)) :=
  propLogic40 _ _ fact440 («conditional_rule.open-extension-d-space» (X := (sp59)))
private theorem fact580 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic40 _ _ fact441 («conditional_rule.open-extension-well-filtered» (X := (sp59)))
private theorem fact581 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic40 _ _ fact442 («conditional_rule.open-extension-sober» (X := (sp59)))
private theorem fact582 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic40 _ _ fact446 («conditional_rule.open-extension-alexandrov» (X := (sp59)))
private theorem fact583 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic40 _ _ fact448 («conditional_rule.open-extension-scott» (X := (sp59)))
private theorem fact584 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic40 _ _ fact454 («conditional_rule.open-extension-b-space» (X := (sp59)))
private theorem fact585 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic40 _ _ fact455 («conditional_rule.open-extension-c-space» (X := (sp59)))
private theorem fact586 : ¬(TopologyByExample.CoreCompactSpace (sp38)) :=
  propLogic40 _ _ fact458 («conditional_rule.open-extension-core-compact» (X := (sp59)))
private theorem fact587 : CompactSpace (sp38) :=
  propLogic42 _ («conditional_rule.open-extension-compact» (X := (sp59)))
private theorem fact588 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic40 _ _ fact463 («conditional_rule.open-extension-locally-compact» (X := (sp59)))
private theorem fact589 : ¬(PrespectralSpace (sp38)) :=
  propLogic40 _ _ fact465 («conditional_rule.open-extension-compact-open-basis» (X := (sp59)))
private theorem fact590 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic37 _ _ fact468 («conditional_rule.open-extension-coherent» (X := (sp59)))
private theorem fact591 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic40 _ _ fact470 («conditional_rule.open-extension-noetherian» (X := (sp59)))
private theorem fact592 : ¬(ZeroDimensionalSpace (sp38)) :=
  have h1466 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  let : Nonempty TopologyByExample.NatUpperSpace := h1466
  have _h1465 : Nonempty (sp59) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp59)))
private theorem fact593 : ¬(Finite (sp38)) :=
  propLogic40 _ _ fact477 («conditional_rule.open-extension-finite» (X := (sp59)))
private theorem fact594 : ¬(Countable (sp38)) :=
  propLogic40 _ _ fact480 («conditional_rule.open-extension-countable» (X := (sp59)))
private theorem fact595 : FirstCountableTopology (sp38) :=
  propLogic37 _ _ fact483 («conditional_rule.open-extension-first-countable» (X := (sp59)))
private theorem fact596 : SecondCountableTopology (sp38) :=
  propLogic37 _ _ fact484 («conditional_rule.open-extension-second-countable» (X := (sp59)))
private theorem fact597 : ¬(BaireSpace (sp38)) :=
  propLogic40 _ _ fact485 («conditional_rule.open-extension-baire» (X := (sp59)))
private theorem fact598 : T0Space (sp38) :=
  propLogic37 _ _ fact487 («conditional_rule.open-extension-t0» (X := (sp59)))
private theorem fact599 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic40 _ _ fact488 («conditional_rule.open-extension-t-d» (X := (sp41)))
private theorem fact600 : ¬(T1Space (sp20)) :=
  have h1486 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1486
  have h1485 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1486
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h1485
  have h1487 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h1487
  have h1484 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h1484
  have _h1483 : Nonempty (sp41) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-t1» (X := (sp41)))
private theorem fact601 : ¬(TopologyByExample.KCSpace (sp20)) :=
  have h1493 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1493
  have h1492 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1493
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h1492
  have h1494 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h1494
  have h1491 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h1491
  have _h1490 : Nonempty (sp41) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-kc-space» (X := (sp41)))
private theorem fact602 : ¬(T2Space (sp20)) :=
  have h1500 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1500
  have h1499 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1500
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h1499
  have h1501 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h1501
  have h1498 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h1498
  have _h1497 : Nonempty (sp41) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-t2» (X := (sp41)))
private theorem fact603 : TopologyByExample.DSpace (sp20) :=
  propLogic37 _ _ fact493 («conditional_rule.open-extension-d-space» (X := (sp41)))
private theorem fact604 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic40 _ _ fact494 («conditional_rule.open-extension-well-filtered» (X := (sp41)))
private theorem fact605 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic40 _ _ fact495 («conditional_rule.open-extension-sober» (X := (sp41)))
private theorem fact606 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic40 _ _ fact496 («conditional_rule.open-extension-alexandrov» (X := (sp41)))
private theorem fact607 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic40 _ _ fact497 («conditional_rule.open-extension-scott» (X := (sp41)))
private theorem fact608 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic40 _ _ fact498 («conditional_rule.open-extension-b-space» (X := (sp41)))
private theorem fact609 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic40 _ _ fact499 («conditional_rule.open-extension-c-space» (X := (sp41)))
private theorem fact610 : ¬(TopologyByExample.CoreCompactSpace (sp20)) :=
  propLogic40 _ _ fact500 («conditional_rule.open-extension-core-compact» (X := (sp41)))
private theorem fact611 : CompactSpace (sp20) :=
  propLogic42 _ («conditional_rule.open-extension-compact» (X := (sp41)))
private theorem fact612 : ¬(LocallyCompactSpace (sp20)) :=
  propLogic40 _ _ fact502 («conditional_rule.open-extension-locally-compact» (X := (sp41)))
private theorem fact613 : ¬(PrespectralSpace (sp20)) :=
  propLogic40 _ _ fact503 («conditional_rule.open-extension-compact-open-basis» (X := (sp41)))
private theorem fact614 : TopologyByExample.CoherentSpace (sp20) :=
  propLogic37 _ _ fact506 («conditional_rule.open-extension-coherent» (X := (sp41)))
private theorem fact615 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic40 _ _ fact507 («conditional_rule.open-extension-noetherian» (X := (sp41)))
private theorem fact616 : ¬(ZeroDimensionalSpace (sp20)) :=
  have h1533 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1533
  have h1532 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1533
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h1532
  have h1534 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h1534
  have h1531 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h1531
  have _h1530 : Nonempty (sp41) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp41)))
private theorem fact617 : ¬(Finite (sp20)) :=
  propLogic40 _ _ fact509 («conditional_rule.open-extension-finite» (X := (sp41)))
private theorem fact618 : ¬(Countable (sp20)) :=
  propLogic40 _ _ fact510 («conditional_rule.open-extension-countable» (X := (sp41)))
private theorem fact619 : FirstCountableTopology (sp20) :=
  propLogic37 _ _ fact511 («conditional_rule.open-extension-first-countable» (X := (sp41)))
private theorem fact620 : SecondCountableTopology (sp20) :=
  propLogic37 _ _ fact512 («conditional_rule.open-extension-second-countable» (X := (sp41)))
private theorem fact621 : ¬(BaireSpace (sp20)) :=
  propLogic40 _ _ fact513 («conditional_rule.open-extension-baire» (X := (sp41)))
private theorem fact622 : T0Space (sp20) :=
  propLogic37 _ _ fact514 («conditional_rule.open-extension-t0» (X := (sp41)))
private theorem fact623 : TopologyByExample.TDSpace (sp47) :=
  propLogic37 _ _ fact551 («conditional_rule.open-extension-t-d» (X := (sp64)))
private theorem fact624 : ¬(T1Space (sp47)) :=
  have h1553 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1553
  have h1552 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1553
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h1552
  have _h1551 : Nonempty (sp64) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-t1» (X := (sp64)))
private theorem fact625 : ¬(TopologyByExample.KCSpace (sp47)) :=
  have h1558 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1558
  have h1557 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1558
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h1557
  have _h1556 : Nonempty (sp64) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-kc-space» (X := (sp64)))
private theorem fact626 : ¬(T2Space (sp47)) :=
  have h1563 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1563
  have h1562 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1563
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h1562
  have _h1561 : Nonempty (sp64) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-t2» (X := (sp64)))
private theorem fact627 : TopologyByExample.DSpace (sp47) :=
  propLogic37 _ _ fact555 («conditional_rule.open-extension-d-space» (X := (sp64)))
private theorem fact628 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic40 _ _ fact556 («conditional_rule.open-extension-well-filtered» (X := (sp64)))
private theorem fact629 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic40 _ _ fact557 («conditional_rule.open-extension-sober» (X := (sp64)))
private theorem fact630 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic40 _ _ fact558 («conditional_rule.open-extension-alexandrov» (X := (sp64)))
private theorem fact631 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic40 _ _ fact559 («conditional_rule.open-extension-scott» (X := (sp64)))
private theorem fact632 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic40 _ _ fact560 («conditional_rule.open-extension-b-space» (X := (sp64)))
private theorem fact633 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic40 _ _ fact561 («conditional_rule.open-extension-c-space» (X := (sp64)))
private theorem fact634 : ¬(TopologyByExample.CoreCompactSpace (sp47)) :=
  propLogic40 _ _ fact562 («conditional_rule.open-extension-core-compact» (X := (sp64)))
private theorem fact635 : CompactSpace (sp47) :=
  propLogic42 _ («conditional_rule.open-extension-compact» (X := (sp64)))
private theorem fact636 : ¬(LocallyCompactSpace (sp47)) :=
  propLogic40 _ _ fact564 («conditional_rule.open-extension-locally-compact» (X := (sp64)))
private theorem fact637 : ¬(PrespectralSpace (sp47)) :=
  propLogic40 _ _ fact565 («conditional_rule.open-extension-compact-open-basis» (X := (sp64)))
private theorem fact638 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic37 _ _ fact566 («conditional_rule.open-extension-coherent» (X := (sp64)))
private theorem fact639 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic40 _ _ fact567 («conditional_rule.open-extension-noetherian» (X := (sp64)))
private theorem fact640 : ¬(ZeroDimensionalSpace (sp47)) :=
  have h1594 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1594
  have h1593 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1594
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h1593
  have _h1592 : Nonempty (sp64) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp64)))
private theorem fact641 : ¬(Finite (sp47)) :=
  propLogic40 _ _ fact569 («conditional_rule.open-extension-finite» (X := (sp64)))
private theorem fact642 : ¬(Countable (sp47)) :=
  propLogic40 _ _ fact570 («conditional_rule.open-extension-countable» (X := (sp64)))
private theorem fact643 : FirstCountableTopology (sp47) :=
  propLogic37 _ _ fact571 («conditional_rule.open-extension-first-countable» (X := (sp64)))
private theorem fact644 : SecondCountableTopology (sp47) :=
  propLogic37 _ _ fact572 («conditional_rule.open-extension-second-countable» (X := (sp64)))
private theorem fact645 : ¬(BaireSpace (sp47)) :=
  propLogic40 _ _ fact573 («conditional_rule.open-extension-baire» (X := (sp64)))
private theorem fact646 : T0Space (sp47) :=
  propLogic37 _ _ fact574 («conditional_rule.open-extension-t0» (X := (sp64)))
private theorem fact647 : PreconnectedSpace TopologyByExample.KirchSpace := inferInstance
private theorem fact648 : ¬(Subsingleton TopologyByExample.KirchSpace) :=
  have _h1611 : Nonempty TopologyByExample.KirchSpace := inferInstance
  propLogic2 _ _ fact229 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.KirchSpace)))
private theorem fact649 : ¬(DiscreteTopology TopologyByExample.KirchSpace) :=
  propLogic3 _ _ _ fact647 fact648 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
private theorem fact650 : ¬(AlexandrovDiscrete TopologyByExample.KirchSpace) :=
  propLogic7 _ _ _ fact195 fact649 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.KirchSpace)))
private theorem fact651 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.KirchSpace) :=
  propLogic11 _ _ _ fact196 fact650 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.KirchSpace)))
private theorem fact652 : ¬(WeaklyLocallyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic8 _ _ _ fact194 fact220 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact653 : ¬(LocallyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic5 _ _ fact652 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact654 : ¬(TopologyByExample.CSpace TopologyByExample.KirchSpace) :=
  propLogic5 _ _ fact653 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact655 : ¬(TopologyByExample.BSpace TopologyByExample.KirchSpace) :=
  propLogic5 _ _ fact654 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.KirchSpace)))
private theorem fact656 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.KirchSpace) :=
  propLogic6 _ _ _ fact206 fact653 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact657 : FirstCountableTopology TopologyByExample.KirchSpace := inferInstance
private theorem fact658 : ¬(CountablyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic107 _ _ _ _ fact657 fact194 fact220 (fun _ _ _ ↦ «conditional_rule.first-countable-t2-countably-compact-implies-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact659 : ¬(CompactSpace TopologyByExample.KirchSpace) :=
  propLogic5 _ _ fact658 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact660 : ¬(PrespectralSpace TopologyByExample.KirchSpace) :=
  propLogic5 _ _ fact653 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact661 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.KirchSpace) :=
  propLogic2 _ _ fact659 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact662 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.KirchSpace) :=
  propLogic108 _ _ _ fact229 fact648 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X := (TopologyByExample.KirchSpace)) (h2 := h2))
private theorem fact663 : ¬(Finite TopologyByExample.KirchSpace) :=
  propLogic7 _ _ _ fact233 fact662 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (TopologyByExample.KirchSpace)))
private theorem fact664 : SecondCountableTopology TopologyByExample.KirchSpace :=
  propLogic16 _ _ _ fact225 fact657 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.KirchSpace)))
private theorem fact665 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic57 _ _ _ Shared01.fact193 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact666 : ¬(T1Space (sp14)) :=
  propLogic57 _ _ _ Shared01.fact213 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact667 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic57 _ _ _ Shared01.fact211 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact668 : ¬(T2Space (sp14)) :=
  propLogic57 _ _ _ Shared01.fact214 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact669 : ¬(TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) :=
  have h1653 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1653
  have _h1652 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1653
    exact (inferInstance))
  have _h1654 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic51 _ _ _ Shared03.fact169 («conditional_rule.product-d-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact670 : ¬(TopologyByExample.DSpace (sp40)) :=
  propLogic56 _ _ _ fact669 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact671 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic56 _ _ _ fact670 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact672 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) :=
  have h1662 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1662
  have _h1661 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1662
    exact (inferInstance))
  have _h1663 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic48 _ _ _ _ _ Shared01.fact70 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact673 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic56 _ _ _ fact672 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact674 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic56 _ _ _ fact673 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact675 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) :=
  have h1671 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1671
  have _h1670 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1671
    exact (inferInstance))
  have _h1672 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic49 _ _ _ Shared01.fact71 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact676 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic56 _ _ _ fact675 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact677 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic56 _ _ _ fact676 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact678 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic57 _ _ _ Shared01.fact194 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact679 : ¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) :=
  have h1682 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1682
  have _h1681 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1682
    exact (inferInstance))
  have _h1683 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic48 _ _ _ _ _ Shared01.fact96 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact680 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic56 _ _ _ fact679 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact681 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic56 _ _ _ fact680 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact682 : ¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) :=
  have h1691 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1691
  have _h1690 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1691
    exact (inferInstance))
  have _h1692 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic49 _ _ _ Shared01.fact73 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact683 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic56 _ _ _ fact682 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact684 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic56 _ _ _ fact683 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact685 : ¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) :=
  have h1700 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1700
  have _h1699 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1700
    exact (inferInstance))
  have _h1701 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic49 _ _ _ Shared01.fact72 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact686 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic56 _ _ _ fact685 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact687 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic56 _ _ _ fact686 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact688 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic1 _ _ _ Shared01.fact89 Shared03.fact167 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact689 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic55 _ _ _ Shared03.fact98 fact688 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact690 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic55 _ _ _ Shared01.fact206 fact689 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact691 : ¬(CompactSpace (sp40)) :=
  propLogic57 _ _ _ Shared03.fact94 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact692 : ¬(CompactSpace (sp14)) :=
  propLogic56 _ _ _ fact691 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact693 : LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic1 _ _ _ Shared01.fact88 Shared03.fact166 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact694 : LocallyCompactSpace (sp40) :=
  propLogic55 _ _ _ Shared03.fact97 fact693 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact695 : LocallyCompactSpace (sp14) :=
  propLogic55 _ _ _ Shared01.fact197 fact694 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact696 : PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic1 _ _ _ Shared01.fact82 Shared03.fact165 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact697 : PrespectralSpace (sp40) :=
  propLogic55 _ _ _ Shared03.fact95 fact696 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact698 : PrespectralSpace (sp14) :=
  propLogic55 _ _ _ Shared01.fact205 fact697 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact699 : TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic1 _ _ _ Shared01.fact79 Shared03.fact162 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact700 : TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic4 _ _ fact699 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact701 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic55 _ _ _ Shared03.fact91 fact700 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact702 : TopologyByExample.CoherentSpace (sp14) :=
  propLogic55 _ _ _ Shared01.fact203 fact701 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact703 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic57 _ _ _ Shared03.fact107 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact704 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic56 _ _ _ fact703 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact705 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic57 _ _ _ Shared01.fact216 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact706 : ¬(Finite (sp14)) :=
  propLogic57 _ _ _ Shared01.fact208 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact707 : Countable ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic1 _ _ _ Shared01.fact74 Shared03.fact168 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact708 : Countable (sp40) :=
  propLogic55 _ _ _ Shared03.fact99 fact707 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact709 : Countable (sp14) :=
  propLogic55 _ _ _ Shared01.fact207 fact708 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact710 : FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic1 _ _ _ Shared01.fact93 Shared03.fact171 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact711 : FirstCountableTopology (sp40) :=
  propLogic55 _ _ _ Shared03.fact102 fact710 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact712 : FirstCountableTopology (sp14) :=
  propLogic55 _ _ _ Shared01.fact210 fact711 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact713 : SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic1 _ _ _ Shared01.fact92 Shared03.fact174 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact714 : SecondCountableTopology (sp40) :=
  propLogic55 _ _ _ Shared03.fact112 fact713 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact715 : SecondCountableTopology (sp14) :=
  propLogic55 _ _ _ Shared01.fact209 fact714 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact716 : ¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) :=
  have h1765 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1765
  have _h1764 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1765
    exact (inferInstance))
  have _h1766 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic52 _ _ _ _ _ _ _ Shared01.fact77 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact717 : ¬(BaireSpace (sp40)) :=
  propLogic56 _ _ _ fact716 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact718 : ¬(BaireSpace (sp14)) :=
  propLogic56 _ _ _ fact717 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact719 : T0Space ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic1 _ _ _ Shared01.fact90 Shared03.fact175 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact720 : T0Space (sp40) :=
  propLogic55 _ _ _ Shared03.fact115 fact719 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact721 : T0Space (sp14) :=
  propLogic55 _ _ _ Shared01.fact192 fact720 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact722 : TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic1 _ _ _ Shared01.fact95 Shared03.fact178 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact723 : TopologyByExample.TDSpace (sp40) :=
  propLogic55 _ _ _ Shared03.fact116 fact722 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact724 : ¬(T1Space (sp40)) :=
  propLogic57 _ _ _ Shared03.fact118 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact725 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic57 _ _ _ Shared03.fact106 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact726 : ¬(T2Space (sp40)) :=
  propLogic57 _ _ _ Shared03.fact119 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact727 : ¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) :=
  have h1789 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1789
  have _h1788 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1789
    exact (inferInstance))
  have _h1790 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic49 _ _ _ Shared01.fact67 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact728 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic56 _ _ _ fact727 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact729 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic57 _ _ _ Shared03.fact105 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact730 : ¬(Finite (sp40)) :=
  propLogic57 _ _ _ Shared03.fact101 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact731 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic56 _ _ _ fact248 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact732 : ¬(T1Space (sp39)) :=
  propLogic57 _ _ _ Shared03.fact118 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact733 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic57 _ _ _ Shared03.fact106 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact734 : ¬(T2Space (sp39)) :=
  propLogic57 _ _ _ Shared03.fact119 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact735 : TopologyByExample.DSpace (sp39) :=
  propLogic55 _ _ _ Shared03.fact100 fact254 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact736 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic56 _ _ _ fact256 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact737 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic56 _ _ _ fact258 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact738 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic56 _ _ _ fact358 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact739 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic56 _ _ _ fact360 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact740 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic56 _ _ _ fact362 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact741 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic56 _ _ _ fact364 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact742 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic55 _ _ _ Shared03.fact98 fact264 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact743 : ¬(CompactSpace (sp39)) :=
  propLogic57 _ _ _ Shared03.fact94 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact744 : LocallyCompactSpace (sp39) :=
  propLogic55 _ _ _ Shared03.fact97 fact267 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact745 : PrespectralSpace (sp39) :=
  propLogic55 _ _ _ Shared03.fact95 fact372 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact746 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic55 _ _ _ Shared03.fact91 fact505 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact747 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic57 _ _ _ Shared03.fact107 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact748 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic57 _ _ _ Shared03.fact105 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact749 : ¬(Finite (sp39)) :=
  propLogic57 _ _ _ Shared03.fact101 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact750 : Countable ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic1 _ _ _ Shared01.fact74 Shared01.fact207 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact751 : Countable (sp39) :=
  propLogic55 _ _ _ Shared03.fact99 fact750 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact752 : FirstCountableTopology (sp39) :=
  propLogic55 _ _ _ Shared03.fact102 fact275 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact753 : SecondCountableTopology (sp39) :=
  propLogic55 _ _ _ Shared03.fact112 fact277 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact754 : ¬(BaireSpace (sp39)) :=
  propLogic56 _ _ _ fact279 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact755 : T0Space (sp39) :=
  propLogic55 _ _ _ Shared03.fact115 fact281 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact756 : TopologyByExample.TDSpace (sp63) :=
  propLogic54 _ _ _ Shared03.fact116 Shared01.fact95 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact757 : ¬(T1Space (sp63)) :=
  propLogic43 _ _ _ Shared03.fact118 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact758 : ¬(TopologyByExample.KCSpace (sp63)) :=
  propLogic41 _ _ _ Shared01.fact94 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact759 : ¬(T2Space (sp63)) :=
  propLogic41 _ _ _ Shared01.fact98 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact760 : TopologyByExample.DSpace (sp63) :=
  propLogic54 _ _ _ Shared03.fact100 Shared01.fact69 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact761 : ¬(TopologyByExample.WellFilteredSpace (sp63)) :=
  propLogic41 _ _ _ Shared01.fact70 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact762 : ¬(TopologyByExample.SoberSpace (sp63)) :=
  propLogic41 _ _ _ Shared01.fact71 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact763 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic41 _ _ _ Shared01.fact67 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact764 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic41 _ _ _ Shared01.fact96 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact765 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic41 _ _ _ Shared01.fact73 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact766 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic41 _ _ _ Shared01.fact72 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact767 : TopologyByExample.CoreCompactSpace (sp63) :=
  propLogic54 _ _ _ Shared03.fact98 Shared01.fact89 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact768 : ¬(CompactSpace (sp63)) :=
  propLogic43 _ _ _ Shared03.fact94 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact769 : LocallyCompactSpace (sp63) :=
  propLogic54 _ _ _ Shared03.fact97 Shared01.fact88 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact770 : PrespectralSpace (sp63) :=
  propLogic54 _ _ _ Shared03.fact95 Shared01.fact82 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact771 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic54 _ _ _ Shared03.fact91 Shared01.fact80 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact772 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic43 _ _ _ Shared03.fact107 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact773 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic41 _ _ _ Shared01.fact101 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact774 : ¬(Finite (sp63)) :=
  propLogic41 _ _ _ Shared01.fact91 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact775 : Countable (sp63) :=
  propLogic54 _ _ _ Shared03.fact99 Shared01.fact74 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact776 : FirstCountableTopology (sp63) :=
  propLogic54 _ _ _ Shared03.fact102 Shared01.fact93 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact777 : SecondCountableTopology (sp63) :=
  propLogic54 _ _ _ Shared03.fact112 Shared01.fact92 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact778 : ¬(BaireSpace (sp63)) :=
  propLogic41 _ _ _ Shared01.fact77 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact779 : T0Space (sp63) :=
  propLogic54 _ _ _ Shared03.fact115 Shared01.fact90 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact780 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic57 _ _ _ Shared01.fact193 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact781 : ¬(T1Space (sp28)) :=
  propLogic57 _ _ _ Shared01.fact213 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact782 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic57 _ _ _ Shared01.fact211 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact783 : ¬(T2Space (sp28)) :=
  propLogic57 _ _ _ Shared01.fact214 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact784 : ¬(TopologyByExample.DSpace (sp57)) :=
  propLogic51 _ _ _ Shared03.fact169 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact785 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic56 _ _ _ fact784 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact786 : ¬(TopologyByExample.WellFilteredSpace (sp57)) :=
  propLogic51 _ _ _ Shared03.fact176 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact787 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic56 _ _ _ fact786 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact788 : ¬(TopologyByExample.SoberSpace (sp57)) :=
  propLogic51 _ _ _ Shared03.fact177 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact789 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic56 _ _ _ fact788 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact790 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic57 _ _ _ Shared01.fact194 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact791 : TopologyByExample.ScottTopologySpace (sp57) :=
  propLogic58 _ _ _ Shared03.fact111 Shared03.fact173 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact792 : TopologyByExample.ScottTopologySpace (sp28) :=
  propLogic55 _ _ _ Shared01.fact212 fact791 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact793 : TopologyByExample.BSpace (sp57) :=
  propLogic58 _ _ _ Shared03.fact86 Shared03.fact159 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact794 : TopologyByExample.BSpace (sp28) :=
  propLogic55 _ _ _ Shared01.fact195 fact793 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact795 : TopologyByExample.CSpace (sp57) :=
  propLogic58 _ _ _ Shared03.fact90 Shared03.fact161 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact796 : TopologyByExample.CSpace (sp28) :=
  propLogic55 _ _ _ Shared01.fact196 fact795 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact797 : TopologyByExample.CoreCompactSpace (sp57) :=
  propLogic58 _ _ _ Shared03.fact98 Shared03.fact167 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact798 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic55 _ _ _ Shared01.fact206 fact797 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact799 : ¬(CompactSpace (sp57)) :=
  propLogic49 _ _ _ Shared03.fact94 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact800 : ¬(CompactSpace (sp28)) :=
  propLogic56 _ _ _ fact799 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact801 : LocallyCompactSpace (sp57) :=
  propLogic58 _ _ _ Shared03.fact97 Shared03.fact166 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact802 : LocallyCompactSpace (sp28) :=
  propLogic55 _ _ _ Shared01.fact197 fact801 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact803 : PrespectralSpace (sp57) :=
  propLogic58 _ _ _ Shared03.fact95 Shared03.fact165 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact804 : PrespectralSpace (sp28) :=
  propLogic55 _ _ _ Shared01.fact205 fact803 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact805 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic58 _ _ _ Shared03.fact91 Shared03.fact163 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact806 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic55 _ _ _ Shared01.fact203 fact805 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact807 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic49 _ _ _ Shared03.fact107 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact808 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic56 _ _ _ fact807 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact809 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic57 _ _ _ Shared01.fact216 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact810 : ¬(Finite (sp28)) :=
  propLogic57 _ _ _ Shared01.fact208 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact811 : Countable (sp57) :=
  propLogic58 _ _ _ Shared03.fact99 Shared03.fact168 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact812 : Countable (sp28) :=
  propLogic55 _ _ _ Shared01.fact207 fact811 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact813 : FirstCountableTopology (sp57) :=
  propLogic58 _ _ _ Shared03.fact102 Shared03.fact171 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact814 : FirstCountableTopology (sp28) :=
  propLogic55 _ _ _ Shared01.fact210 fact813 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact815 : SecondCountableTopology (sp57) :=
  propLogic58 _ _ _ Shared03.fact112 Shared03.fact174 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact816 : SecondCountableTopology (sp28) :=
  propLogic55 _ _ _ Shared01.fact209 fact815 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact817 : ¬(BaireSpace (sp57)) :=
  propLogic51 _ _ _ Shared03.fact160 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact818 : ¬(BaireSpace (sp28)) :=
  propLogic56 _ _ _ fact817 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact819 : T0Space (sp57) :=
  propLogic58 _ _ _ Shared03.fact115 Shared03.fact175 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact820 : T0Space (sp28) :=
  propLogic55 _ _ _ Shared01.fact192 fact819 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact821 : TopologyByExample.TDSpace (sp57) :=
  propLogic58 _ _ _ Shared03.fact116 Shared03.fact178 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact822 : ¬(T1Space (sp57)) :=
  propLogic49 _ _ _ Shared03.fact118 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact823 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic49 _ _ _ Shared03.fact106 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact824 : ¬(T2Space (sp57)) :=
  propLogic49 _ _ _ Shared03.fact119 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact825 : AlexandrovDiscrete (sp57) :=
  propLogic58 _ _ _ Shared03.fact85 Shared03.fact158 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact826 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic49 _ _ _ Shared03.fact105 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact827 : ¬(Finite (sp57)) :=
  propLogic49 _ _ _ Shared03.fact101 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact828 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic40 _ _ fact731 («conditional_rule.open-extension-t-d» (X := (sp39)))
private theorem fact829 : ¬(T1Space (sp16)) :=
  have h1995 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h1995
  have _h1994 : Nonempty (sp39) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-t1» (X := (sp39)))
private theorem fact830 : ¬(TopologyByExample.KCSpace (sp16)) :=
  have h1999 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h1999
  have _h1998 : Nonempty (sp39) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-kc-space» (X := (sp39)))
private theorem fact831 : ¬(T2Space (sp16)) :=
  have h2003 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h2003
  have _h2002 : Nonempty (sp39) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-t2» (X := (sp39)))
private theorem fact832 : TopologyByExample.DSpace (sp16) :=
  propLogic37 _ _ fact735 («conditional_rule.open-extension-d-space» (X := (sp39)))
private theorem fact833 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic40 _ _ fact736 («conditional_rule.open-extension-well-filtered» (X := (sp39)))
private theorem fact834 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic40 _ _ fact737 («conditional_rule.open-extension-sober» (X := (sp39)))
private theorem fact835 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic40 _ _ fact738 («conditional_rule.open-extension-alexandrov» (X := (sp39)))
private theorem fact836 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic40 _ _ fact739 («conditional_rule.open-extension-scott» (X := (sp39)))
private theorem fact837 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic40 _ _ fact740 («conditional_rule.open-extension-b-space» (X := (sp39)))
private theorem fact838 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic40 _ _ fact741 («conditional_rule.open-extension-c-space» (X := (sp39)))
private theorem fact839 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic37 _ _ fact742 («conditional_rule.open-extension-core-compact» (X := (sp39)))
private theorem fact840 : CompactSpace (sp16) :=
  propLogic42 _ («conditional_rule.open-extension-compact» (X := (sp39)))
private theorem fact841 : LocallyCompactSpace (sp16) :=
  propLogic37 _ _ fact744 («conditional_rule.open-extension-locally-compact» (X := (sp39)))
private theorem fact842 : PrespectralSpace (sp16) :=
  propLogic37 _ _ fact745 («conditional_rule.open-extension-compact-open-basis» (X := (sp39)))
private theorem fact843 : TopologyByExample.CoherentSpace (sp16) :=
  propLogic37 _ _ fact746 («conditional_rule.open-extension-coherent» (X := (sp39)))
private theorem fact844 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic40 _ _ fact747 («conditional_rule.open-extension-noetherian» (X := (sp39)))
private theorem fact845 : ¬(ZeroDimensionalSpace (sp16)) :=
  have h2033 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h2033
  have _h2032 : Nonempty (sp39) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp39)))
private theorem fact846 : ¬(Finite (sp16)) :=
  propLogic40 _ _ fact749 («conditional_rule.open-extension-finite» (X := (sp39)))
private theorem fact847 : Countable (sp16) :=
  propLogic37 _ _ fact751 («conditional_rule.open-extension-countable» (X := (sp39)))
private theorem fact848 : FirstCountableTopology (sp16) :=
  propLogic37 _ _ fact752 («conditional_rule.open-extension-first-countable» (X := (sp39)))
private theorem fact849 : SecondCountableTopology (sp16) :=
  propLogic37 _ _ fact753 («conditional_rule.open-extension-second-countable» (X := (sp39)))
private theorem fact850 : ¬(BaireSpace (sp16)) :=
  propLogic40 _ _ fact754 («conditional_rule.open-extension-baire» (X := (sp39)))
private theorem fact851 : T0Space (sp16) :=
  propLogic37 _ _ fact755 («conditional_rule.open-extension-t0» (X := (sp39)))
private theorem fact852 : TopologyByExample.TDSpace (sp44) :=
  propLogic37 _ _ fact756 («conditional_rule.open-extension-t-d» (X := (sp63)))
private theorem fact853 : ¬(T1Space (sp44)) :=
  have h2051 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h2051
  have _h2050 : Nonempty (sp63) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-t1» (X := (sp63)))
private theorem fact854 : ¬(TopologyByExample.KCSpace (sp44)) :=
  have h2055 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h2055
  have _h2054 : Nonempty (sp63) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-kc-space» (X := (sp63)))
private theorem fact855 : ¬(T2Space (sp44)) :=
  have h2059 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h2059
  have _h2058 : Nonempty (sp63) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-t2» (X := (sp63)))
private theorem fact856 : TopologyByExample.DSpace (sp44) :=
  propLogic37 _ _ fact760 («conditional_rule.open-extension-d-space» (X := (sp63)))
private theorem fact857 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic40 _ _ fact761 («conditional_rule.open-extension-well-filtered» (X := (sp63)))
private theorem fact858 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic40 _ _ fact762 («conditional_rule.open-extension-sober» (X := (sp63)))
private theorem fact859 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic40 _ _ fact763 («conditional_rule.open-extension-alexandrov» (X := (sp63)))
private theorem fact860 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic40 _ _ fact764 («conditional_rule.open-extension-scott» (X := (sp63)))
private theorem fact861 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic40 _ _ fact765 («conditional_rule.open-extension-b-space» (X := (sp63)))
private theorem fact862 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic40 _ _ fact766 («conditional_rule.open-extension-c-space» (X := (sp63)))
private theorem fact863 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic37 _ _ fact767 («conditional_rule.open-extension-core-compact» (X := (sp63)))
private theorem fact864 : CompactSpace (sp44) :=
  propLogic42 _ («conditional_rule.open-extension-compact» (X := (sp63)))
private theorem fact865 : LocallyCompactSpace (sp44) :=
  propLogic37 _ _ fact769 («conditional_rule.open-extension-locally-compact» (X := (sp63)))
private theorem fact866 : PrespectralSpace (sp44) :=
  propLogic37 _ _ fact770 («conditional_rule.open-extension-compact-open-basis» (X := (sp63)))
private theorem fact867 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic37 _ _ fact771 («conditional_rule.open-extension-coherent» (X := (sp63)))
private theorem fact868 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic40 _ _ fact772 («conditional_rule.open-extension-noetherian» (X := (sp63)))
private theorem fact869 : ¬(ZeroDimensionalSpace (sp44)) :=
  have h2089 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h2089
  have _h2088 : Nonempty (sp63) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp63)))
private theorem fact870 : ¬(Finite (sp44)) :=
  propLogic40 _ _ fact774 («conditional_rule.open-extension-finite» (X := (sp63)))
private theorem fact871 : Countable (sp44) :=
  propLogic37 _ _ fact775 («conditional_rule.open-extension-countable» (X := (sp63)))
private theorem fact872 : FirstCountableTopology (sp44) :=
  propLogic37 _ _ fact776 («conditional_rule.open-extension-first-countable» (X := (sp63)))
private theorem fact873 : SecondCountableTopology (sp44) :=
  propLogic37 _ _ fact777 («conditional_rule.open-extension-second-countable» (X := (sp63)))
private theorem fact874 : ¬(BaireSpace (sp44)) :=
  propLogic40 _ _ fact778 («conditional_rule.open-extension-baire» (X := (sp63)))
private theorem fact875 : T0Space (sp44) :=
  propLogic37 _ _ fact779 («conditional_rule.open-extension-t0» (X := (sp63)))
private theorem fact876 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic40 _ _ fact780 («conditional_rule.open-extension-t-d» (X := (sp28)))
private theorem fact877 : ¬(T1Space (sp8)) :=
  have h2107 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h2107
  have _h2106 : Nonempty (sp28) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-t1» (X := (sp28)))
private theorem fact878 : ¬(TopologyByExample.KCSpace (sp8)) :=
  have h2111 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h2111
  have _h2110 : Nonempty (sp28) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-kc-space» (X := (sp28)))
private theorem fact879 : ¬(T2Space (sp8)) :=
  have h2115 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h2115
  have _h2114 : Nonempty (sp28) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-t2» (X := (sp28)))
private theorem fact880 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic40 _ _ fact785 («conditional_rule.open-extension-d-space» (X := (sp28)))
private theorem fact881 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic40 _ _ fact787 («conditional_rule.open-extension-well-filtered» (X := (sp28)))
private theorem fact882 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic40 _ _ fact789 («conditional_rule.open-extension-sober» (X := (sp28)))
private theorem fact883 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic40 _ _ fact790 («conditional_rule.open-extension-alexandrov» (X := (sp28)))
private theorem fact884 : TopologyByExample.ScottTopologySpace (sp8) :=
  propLogic37 _ _ fact792 («conditional_rule.open-extension-scott» (X := (sp28)))
private theorem fact885 : TopologyByExample.BSpace (sp8) :=
  propLogic37 _ _ fact794 («conditional_rule.open-extension-b-space» (X := (sp28)))
private theorem fact886 : TopologyByExample.CSpace (sp8) :=
  propLogic37 _ _ fact796 («conditional_rule.open-extension-c-space» (X := (sp28)))
private theorem fact887 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic37 _ _ fact798 («conditional_rule.open-extension-core-compact» (X := (sp28)))
private theorem fact888 : CompactSpace (sp8) :=
  propLogic42 _ («conditional_rule.open-extension-compact» (X := (sp28)))
private theorem fact889 : LocallyCompactSpace (sp8) :=
  propLogic37 _ _ fact802 («conditional_rule.open-extension-locally-compact» (X := (sp28)))
private theorem fact890 : PrespectralSpace (sp8) :=
  propLogic37 _ _ fact804 («conditional_rule.open-extension-compact-open-basis» (X := (sp28)))
private theorem fact891 : TopologyByExample.CoherentSpace (sp8) :=
  propLogic37 _ _ fact806 («conditional_rule.open-extension-coherent» (X := (sp28)))
private theorem fact892 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic40 _ _ fact808 («conditional_rule.open-extension-noetherian» (X := (sp28)))
private theorem fact893 : ¬(ZeroDimensionalSpace (sp8)) :=
  have h2145 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h2145
  have _h2144 : Nonempty (sp28) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp28)))
private theorem fact894 : ¬(Finite (sp8)) :=
  propLogic40 _ _ fact810 («conditional_rule.open-extension-finite» (X := (sp28)))
private theorem fact895 : Countable (sp8) :=
  propLogic37 _ _ fact812 («conditional_rule.open-extension-countable» (X := (sp28)))
private theorem fact896 : FirstCountableTopology (sp8) :=
  propLogic37 _ _ fact814 («conditional_rule.open-extension-first-countable» (X := (sp28)))
private theorem fact897 : SecondCountableTopology (sp8) :=
  propLogic37 _ _ fact816 («conditional_rule.open-extension-second-countable» (X := (sp28)))
private theorem fact898 : ¬(BaireSpace (sp8)) :=
  propLogic40 _ _ fact818 («conditional_rule.open-extension-baire» (X := (sp28)))
private theorem fact899 : T0Space (sp8) :=
  propLogic37 _ _ fact820 («conditional_rule.open-extension-t0» (X := (sp28)))
private theorem fact900 : TopologyByExample.TDSpace (sp34) :=
  propLogic37 _ _ fact821 («conditional_rule.open-extension-t-d» (X := (sp57)))
private theorem fact901 : ¬(T1Space (sp34)) :=
  have h2163 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h2163
  have _h2162 : Nonempty (sp57) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-t1» (X := (sp57)))
private theorem fact902 : ¬(TopologyByExample.KCSpace (sp34)) :=
  have h2167 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h2167
  have _h2166 : Nonempty (sp57) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-kc-space» (X := (sp57)))
private theorem fact903 : ¬(T2Space (sp34)) :=
  have h2171 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h2171
  have _h2170 : Nonempty (sp57) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-t2» (X := (sp57)))
private theorem fact904 : ¬(TopologyByExample.DSpace (sp34)) :=
  propLogic40 _ _ fact784 («conditional_rule.open-extension-d-space» (X := (sp57)))
private theorem fact905 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic40 _ _ fact786 («conditional_rule.open-extension-well-filtered» (X := (sp57)))
private theorem fact906 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic40 _ _ fact788 («conditional_rule.open-extension-sober» (X := (sp57)))
private theorem fact907 : AlexandrovDiscrete (sp34) :=
  propLogic37 _ _ fact825 («conditional_rule.open-extension-alexandrov» (X := (sp57)))
private theorem fact908 : TopologyByExample.ScottTopologySpace (sp34) :=
  propLogic37 _ _ fact791 («conditional_rule.open-extension-scott» (X := (sp57)))
private theorem fact909 : TopologyByExample.BSpace (sp34) :=
  propLogic37 _ _ fact793 («conditional_rule.open-extension-b-space» (X := (sp57)))
private theorem fact910 : TopologyByExample.CSpace (sp34) :=
  propLogic37 _ _ fact795 («conditional_rule.open-extension-c-space» (X := (sp57)))
private theorem fact911 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic37 _ _ fact797 («conditional_rule.open-extension-core-compact» (X := (sp57)))
private theorem fact912 : CompactSpace (sp34) :=
  propLogic42 _ («conditional_rule.open-extension-compact» (X := (sp57)))
private theorem fact913 : LocallyCompactSpace (sp34) :=
  propLogic37 _ _ fact801 («conditional_rule.open-extension-locally-compact» (X := (sp57)))
private theorem fact914 : PrespectralSpace (sp34) :=
  propLogic37 _ _ fact803 («conditional_rule.open-extension-compact-open-basis» (X := (sp57)))
private theorem fact915 : TopologyByExample.CoherentSpace (sp34) :=
  propLogic37 _ _ fact805 («conditional_rule.open-extension-coherent» (X := (sp57)))
private theorem fact916 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic40 _ _ fact807 («conditional_rule.open-extension-noetherian» (X := (sp57)))
private theorem fact917 : ¬(ZeroDimensionalSpace (sp34)) :=
  have h2201 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h2201
  have _h2200 : Nonempty (sp57) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp57)))
private theorem fact918 : ¬(Finite (sp34)) :=
  propLogic40 _ _ fact827 («conditional_rule.open-extension-finite» (X := (sp57)))
private theorem fact919 : Countable (sp34) :=
  propLogic37 _ _ fact811 («conditional_rule.open-extension-countable» (X := (sp57)))
private theorem fact920 : FirstCountableTopology (sp34) :=
  propLogic37 _ _ fact813 («conditional_rule.open-extension-first-countable» (X := (sp57)))
private theorem fact921 : SecondCountableTopology (sp34) :=
  propLogic37 _ _ fact815 («conditional_rule.open-extension-second-countable» (X := (sp57)))
private theorem fact922 : ¬(BaireSpace (sp34)) :=
  propLogic40 _ _ fact817 («conditional_rule.open-extension-baire» (X := (sp57)))
private theorem fact923 : T0Space (sp34) :=
  propLogic37 _ _ fact819 («conditional_rule.open-extension-t0» (X := (sp57)))
private theorem fact924 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic40 _ _ fact0 («conditional_rule.closed-extension-t-d» (X := (sp56)))
private theorem fact925 : ¬(T1Space (sp29)) :=
  have h2219 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h2219
  have h2220 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h2220
  have _h2218 : Nonempty (sp56) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t1» (X := (sp56)))
private theorem fact926 : ¬(TopologyByExample.KCSpace (sp29)) :=
  have h2224 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h2224
  have h2225 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h2225
  have _h2223 : Nonempty (sp56) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp56)))
private theorem fact927 : ¬(T2Space (sp29)) :=
  have h2229 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h2229
  have h2230 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h2230
  have _h2228 : Nonempty (sp56) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t2» (X := (sp56)))
private theorem fact928 : TopologyByExample.DSpace (sp29) :=
  propLogic37 _ _ fact4 («conditional_rule.closed-extension-d-space» (X := (sp56)))
private theorem fact929 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic40 _ _ fact5 («conditional_rule.closed-extension-well-filtered» (X := (sp56)))
private theorem fact930 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic40 _ _ fact6 («conditional_rule.closed-extension-sober» (X := (sp56)))
private theorem fact931 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic62 _ _ fact7 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp56)))
private theorem fact932 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic63 _ _ _ fact8 («conditional_rule.closed-extension-scott» (X := (sp56)))
private theorem fact933 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic40 _ _ fact9 («conditional_rule.closed-extension-b-space» (X := (sp56)))
private theorem fact934 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic40 _ _ fact10 («conditional_rule.closed-extension-c-space» (X := (sp56)))
private theorem fact935 : ¬(TopologyByExample.CoreCompactSpace (sp29)) :=
  propLogic40 _ _ fact11 («conditional_rule.closed-extension-core-compact» (X := (sp56)))
private theorem fact936 : ¬(CompactSpace (sp29)) :=
  propLogic40 _ _ fact12 («conditional_rule.closed-extension-compact» (X := (sp56)))
private theorem fact937 : ¬(LocallyCompactSpace (sp29)) :=
  propLogic40 _ _ fact13 («conditional_rule.closed-extension-locally-compact» (X := (sp56)))
private theorem fact938 : ¬(PrespectralSpace (sp29)) :=
  propLogic40 _ _ fact14 («conditional_rule.closed-extension-compact-open-basis» (X := (sp56)))
private theorem fact939 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic40 _ _ fact15 («conditional_rule.closed-extension-coherent» (X := (sp56)))
private theorem fact940 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic40 _ _ fact16 («conditional_rule.closed-extension-noetherian» (X := (sp56)))
private theorem fact941 : ¬(ZeroDimensionalSpace (sp29)) :=
  have h2260 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h2260
  have h2261 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h2261
  have _h2259 : Nonempty (sp56) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp56)))
private theorem fact942 : ¬(Finite (sp29)) :=
  propLogic40 _ _ fact18 («conditional_rule.closed-extension-finite» (X := (sp56)))
private theorem fact943 : ¬(Countable (sp29)) :=
  propLogic40 _ _ fact19 («conditional_rule.closed-extension-countable» (X := (sp56)))
private theorem fact944 : ¬(FirstCountableTopology (sp29)) :=
  propLogic40 _ _ fact20 («conditional_rule.closed-extension-first-countable» (X := (sp56)))
private theorem fact945 : ¬(SecondCountableTopology (sp29)) :=
  propLogic40 _ _ fact21 («conditional_rule.closed-extension-second-countable» (X := (sp56)))
private theorem fact946 : BaireSpace (sp29) :=
  propLogic42 _ («conditional_rule.closed-extension-baire» (X := (sp56)))
private theorem fact947 : T0Space (sp29) :=
  propLogic37 _ _ fact23 («conditional_rule.closed-extension-t0» (X := (sp56)))
private theorem fact948 : TopologyByExample.TDSpace (sp5) :=
  propLogic37 _ _ fact91 («conditional_rule.closed-extension-t-d» (X := (sp23)))
private theorem fact949 : ¬(T1Space (sp5)) :=
  have h2279 : Nonempty (sp65) := inferInstance
  let : Nonempty (sp65) := h2279
  have _h2278 : Nonempty (sp23) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t1» (X := (sp23)))
private theorem fact950 : ¬(TopologyByExample.KCSpace (sp5)) :=
  have h2283 : Nonempty (sp65) := inferInstance
  let : Nonempty (sp65) := h2283
  have _h2282 : Nonempty (sp23) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp23)))
private theorem fact951 : ¬(T2Space (sp5)) :=
  have h2287 : Nonempty (sp65) := inferInstance
  let : Nonempty (sp65) := h2287
  have _h2286 : Nonempty (sp23) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t2» (X := (sp23)))
private theorem fact952 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic40 _ _ fact99 («conditional_rule.closed-extension-d-space» (X := (sp23)))
private theorem fact953 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic40 _ _ fact101 («conditional_rule.closed-extension-well-filtered» (X := (sp23)))
private theorem fact954 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic40 _ _ fact103 («conditional_rule.closed-extension-sober» (X := (sp23)))
private theorem fact955 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic62 _ _ fact106 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp23)))
private theorem fact956 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic63 _ _ _ fact108 («conditional_rule.closed-extension-scott» (X := (sp23)))
private theorem fact957 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic40 _ _ fact113 («conditional_rule.closed-extension-b-space» (X := (sp23)))
private theorem fact958 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic40 _ _ fact115 («conditional_rule.closed-extension-c-space» (X := (sp23)))
private theorem fact959 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic37 _ _ fact122 («conditional_rule.closed-extension-core-compact» (X := (sp23)))
private theorem fact960 : ¬(CompactSpace (sp5)) :=
  propLogic40 _ _ fact124 («conditional_rule.closed-extension-compact» (X := (sp23)))
private theorem fact961 : LocallyCompactSpace (sp5) :=
  propLogic37 _ _ fact126 («conditional_rule.closed-extension-locally-compact» (X := (sp23)))
private theorem fact962 : ¬(PrespectralSpace (sp5)) :=
  propLogic40 _ _ fact127 («conditional_rule.closed-extension-compact-open-basis» (X := (sp23)))
private theorem fact963 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic40 _ _ fact129 («conditional_rule.closed-extension-coherent» (X := (sp23)))
private theorem fact964 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic40 _ _ fact132 («conditional_rule.closed-extension-noetherian» (X := (sp23)))
private theorem fact965 : ¬(ZeroDimensionalSpace (sp5)) :=
  have h2317 : Nonempty (sp65) := inferInstance
  let : Nonempty (sp65) := h2317
  have _h2316 : Nonempty (sp23) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp23)))
private theorem fact966 : ¬(Finite (sp5)) :=
  propLogic40 _ _ fact134 («conditional_rule.closed-extension-finite» (X := (sp23)))
private theorem fact967 : ¬(Countable (sp5)) :=
  propLogic40 _ _ fact136 («conditional_rule.closed-extension-countable» (X := (sp23)))
private theorem fact968 : ¬(FirstCountableTopology (sp5)) :=
  propLogic40 _ _ fact138 («conditional_rule.closed-extension-first-countable» (X := (sp23)))
private theorem fact969 : ¬(SecondCountableTopology (sp5)) :=
  propLogic40 _ _ fact140 («conditional_rule.closed-extension-second-countable» (X := (sp23)))
private theorem fact970 : BaireSpace (sp5) :=
  propLogic42 _ («conditional_rule.closed-extension-baire» (X := (sp23)))
private theorem fact971 : T0Space (sp5) :=
  propLogic37 _ _ fact145 («conditional_rule.closed-extension-t0» (X := (sp23)))
private theorem fact972 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic40 _ _ fact146 («conditional_rule.closed-extension-t-d» (X := (sp19)))
private theorem fact973 : ¬(T1Space (sp3)) :=
  have h2335 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  let : Nonempty TopologyByExample.SpecRealSpace := h2335
  have _h2334 : Nonempty (sp19) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t1» (X := (sp19)))
private theorem fact974 : ¬(TopologyByExample.KCSpace (sp3)) :=
  have h2339 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  let : Nonempty TopologyByExample.SpecRealSpace := h2339
  have _h2338 : Nonempty (sp19) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp19)))
private theorem fact975 : ¬(T2Space (sp3)) :=
  have h2343 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  let : Nonempty TopologyByExample.SpecRealSpace := h2343
  have _h2342 : Nonempty (sp19) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t2» (X := (sp19)))
private theorem fact976 : TopologyByExample.DSpace (sp3) :=
  propLogic37 _ _ fact153 («conditional_rule.closed-extension-d-space» (X := (sp19)))
private theorem fact977 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic40 _ _ fact155 («conditional_rule.closed-extension-well-filtered» (X := (sp19)))
private theorem fact978 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic40 _ _ fact157 («conditional_rule.closed-extension-sober» (X := (sp19)))
private theorem fact979 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic62 _ _ fact159 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp19)))
private theorem fact980 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic63 _ _ _ fact161 («conditional_rule.closed-extension-scott» (X := (sp19)))
private theorem fact981 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic40 _ _ fact163 («conditional_rule.closed-extension-b-space» (X := (sp19)))
private theorem fact982 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic40 _ _ fact165 («conditional_rule.closed-extension-c-space» (X := (sp19)))
private theorem fact983 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic37 _ _ fact167 («conditional_rule.closed-extension-core-compact» (X := (sp19)))
private theorem fact984 : ¬(CompactSpace (sp3)) :=
  propLogic40 _ _ fact169 («conditional_rule.closed-extension-compact» (X := (sp19)))
private theorem fact985 : LocallyCompactSpace (sp3) :=
  propLogic37 _ _ fact171 («conditional_rule.closed-extension-locally-compact» (X := (sp19)))
private theorem fact986 : ¬(PrespectralSpace (sp3)) :=
  propLogic40 _ _ fact173 («conditional_rule.closed-extension-compact-open-basis» (X := (sp19)))
private theorem fact987 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic40 _ _ fact175 («conditional_rule.closed-extension-coherent» (X := (sp19)))
private theorem fact988 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic40 _ _ fact177 («conditional_rule.closed-extension-noetherian» (X := (sp19)))
private theorem fact989 : ¬(ZeroDimensionalSpace (sp3)) :=
  have h2373 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  let : Nonempty TopologyByExample.SpecRealSpace := h2373
  have _h2372 : Nonempty (sp19) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp19)))
private theorem fact990 : ¬(Finite (sp3)) :=
  propLogic40 _ _ fact181 («conditional_rule.closed-extension-finite» (X := (sp19)))
private theorem fact991 : ¬(Countable (sp3)) :=
  propLogic40 _ _ fact183 («conditional_rule.closed-extension-countable» (X := (sp19)))
private theorem fact992 : ¬(FirstCountableTopology (sp3)) :=
  propLogic40 _ _ fact185 («conditional_rule.closed-extension-first-countable» (X := (sp19)))
private theorem fact993 : ¬(SecondCountableTopology (sp3)) :=
  propLogic40 _ _ fact187 («conditional_rule.closed-extension-second-countable» (X := (sp19)))
private theorem fact994 : BaireSpace (sp3) :=
  propLogic42 _ («conditional_rule.closed-extension-baire» (X := (sp19)))
private theorem fact995 : T0Space (sp3) :=
  propLogic37 _ _ fact191 («conditional_rule.closed-extension-t0» (X := (sp19)))
private theorem fact996 : ¬(TopologyByExample.TDSpace (sp51)) :=
  have h2389 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h2389
  have h2390 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h2389
    exact (inferInstance))
  let : Nonempty Bool := h2390
  have _h2388 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h2389
    let h_nonempty := h2390
    exact (inferInstance))
  have _h2391 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic51 _ _ _ Shared01.fact292 («conditional_rule.product-t-d» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact997 : ¬(T1Space (sp51)) :=
  have h2395 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h2395
  have h2396 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h2395
    exact (inferInstance))
  let : Nonempty Bool := h2396
  have _h2394 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h2395
    let h_nonempty := h2396
    exact (inferInstance))
  have _h2397 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic51 _ _ _ Shared01.fact293 («conditional_rule.product-t1» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact998 : ¬(TopologyByExample.KCSpace (sp51)) :=
  have h2401 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h2401
  have h2402 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h2401
    exact (inferInstance))
  let : Nonempty Bool := h2402
  have _h2400 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h2401
    let h_nonempty := h2402
    exact (inferInstance))
  have _h2403 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic53 _ _ _ Shared00.fact118 («conditional_rule.product-kc-space-factors» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact999 : ¬(T2Space (sp51)) :=
  have h2407 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h2407
  have h2408 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h2407
    exact (inferInstance))
  let : Nonempty Bool := h2408
  have _h2406 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h2407
    let h_nonempty := h2408
    exact (inferInstance))
  have _h2409 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic49 _ _ _ Shared00.fact122 («conditional_rule.product-t2» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1000 : TopologyByExample.DSpace (sp51) :=
  propLogic1 _ _ _ Shared00.fact115 Shared01.fact287 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1001 : TopologyByExample.SoberSpace (sp51) :=
  propLogic1 _ _ _ Shared00.fact120 Shared01.fact285 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1002 : TopologyByExample.WellFilteredSpace (sp51) :=
  propLogic0 _ _ fact1001 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp51)))
private theorem fact1003 : ¬(AlexandrovDiscrete (sp51)) :=
  have h2419 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h2419
  have h2420 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h2419
    exact (inferInstance))
  let : Nonempty Bool := h2420
  have _h2418 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h2419
    let h_nonempty := h2420
    exact (inferInstance))
  have _h2421 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic49 _ _ _ Shared00.fact99 («conditional_rule.product-alexandrov» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1004 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  have h2425 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h2425
  have h2426 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h2425
    exact (inferInstance))
  let : Nonempty Bool := h2426
  have _h2424 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h2425
    let h_nonempty := h2426
    exact (inferInstance))
  have _h2427 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic48 _ _ _ _ _ Shared00.fact119 («conditional_rule.product-scott-transfers» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1005 : ¬(TopologyByExample.BSpace (sp51)) :=
  have h2431 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h2431
  have h2432 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h2431
    exact (inferInstance))
  let : Nonempty Bool := h2432
  have _h2430 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h2431
    let h_nonempty := h2432
    exact (inferInstance))
  have _h2433 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic49 _ _ _ Shared00.fact98 («conditional_rule.product-b-space» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1006 : ¬(TopologyByExample.CSpace (sp51)) :=
  have h2437 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h2437
  have h2438 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h2437
    exact (inferInstance))
  let : Nonempty Bool := h2438
  have _h2436 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h2437
    let h_nonempty := h2438
    exact (inferInstance))
  have _h2439 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic49 _ _ _ Shared00.fact104 («conditional_rule.product-c-space» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1007 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic1 _ _ _ Shared00.fact112 Shared01.fact282 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1008 : ¬(CompactSpace (sp51)) :=
  have h2445 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h2445
  have h2446 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h2445
    exact (inferInstance))
  let : Nonempty Bool := h2446
  have _h2444 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h2445
    let h_nonempty := h2446
    exact (inferInstance))
  have _h2447 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic49 _ _ _ Shared00.fact108 («conditional_rule.product-compact» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1009 : LocallyCompactSpace (sp51) :=
  propLogic1 _ _ _ Shared00.fact111 Shared01.fact281 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1010 : ¬(PrespectralSpace (sp51)) :=
  have h2453 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h2453
  have h2454 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h2453
    exact (inferInstance))
  let : Nonempty Bool := h2454
  have _h2452 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h2453
    let h_nonempty := h2454
    exact (inferInstance))
  have _h2455 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic49 _ _ _ Shared00.fact97 («conditional_rule.product-compact-open-basis» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1011 : ¬(TopologyByExample.CoherentSpace (sp51)) :=
  have h2459 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h2459
  have h2460 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h2459
    exact (inferInstance))
  let : Nonempty Bool := h2460
  have _h2458 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h2459
    let h_nonempty := h2460
    exact (inferInstance))
  have _h2461 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic61 _ _ _ _ _ Shared00.fact105 («conditional_rule.product-coherent-transfers» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1012 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  have h2465 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h2465
  have h2466 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h2465
    exact (inferInstance))
  let : Nonempty Bool := h2466
  have _h2464 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h2465
    let h_nonempty := h2466
    exact (inferInstance))
  have _h2467 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic49 _ _ _ Shared00.fact116 («conditional_rule.product-noetherian» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1013 : ¬(ZeroDimensionalSpace (sp51)) :=
  have h2471 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h2471
  have h2472 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h2471
    exact (inferInstance))
  let : Nonempty Bool := h2472
  have _h2470 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h2471
    let h_nonempty := h2472
    exact (inferInstance))
  have _h2473 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic49 _ _ _ Shared00.fact123 («conditional_rule.product-zero-dimensional» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1014 : ¬(Finite (sp51)) :=
  have h2477 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h2477
  have h2478 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h2477
    exact (inferInstance))
  let : Nonempty Bool := h2478
  have _h2476 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h2477
    let h_nonempty := h2478
    exact (inferInstance))
  have _h2479 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic49 _ _ _ Shared00.fact117 («conditional_rule.product-finite» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1015 : ¬(Countable (sp51)) :=
  have h2483 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h2483
  have h2484 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h2483
    exact (inferInstance))
  let : Nonempty Bool := h2484
  have _h2482 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h2483
    let h_nonempty := h2484
    exact (inferInstance))
  have _h2485 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic49 _ _ _ Shared00.fact114 («conditional_rule.product-countable» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1016 : ¬(FirstCountableTopology (sp51)) :=
  have h2489 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h2489
  have h2490 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h2489
    exact (inferInstance))
  let : Nonempty Bool := h2490
  have _h2488 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h2489
    let h_nonempty := h2490
    exact (inferInstance))
  propLogic45 _ _ Shared01.fact272 («conditional_rule.product-first-countable-second-factor» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1017 : ¬(SecondCountableTopology (sp51)) :=
  have h2494 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h2494
  have h2495 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h2494
    exact (inferInstance))
  let : Nonempty Bool := h2495
  have _h2493 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h2494
    let h_nonempty := h2495
    exact (inferInstance))
  propLogic45 _ _ Shared01.fact291 («conditional_rule.product-second-countable-second-factor» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1018 : BaireSpace (sp51) :=
  have h2499 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h2499
  have h2500 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h2499
    exact (inferInstance))
  let : Nonempty Bool := h2500
  have _h2498 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h2499
    let h_nonempty := h2500
    exact (inferInstance))
  have _h2501 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic64 _ _ _ _ _ _ _ Shared00.fact101 Shared01.fact281 Shared01.fact286 («conditional_rule.product-baire-transfers» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1019 : T0Space (sp51) :=
  propLogic1 _ _ _ Shared00.fact121 Shared01.fact284 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1020 : TopologyByExample.TDSpace (sp54) :=
  propLogic37 _ _ fact89 («conditional_rule.open-extension-t-d» (X := (sp65)))
private theorem fact1021 : ¬(T1Space (sp54)) :=
  have _h2508 : Nonempty (sp65) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-t1» (X := (sp65)))
private theorem fact1022 : ¬(TopologyByExample.KCSpace (sp54)) :=
  have _h2511 : Nonempty (sp65) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-kc-space» (X := (sp65)))
private theorem fact1023 : ¬(T2Space (sp54)) :=
  have _h2514 : Nonempty (sp65) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-t2» (X := (sp65)))
private theorem fact1024 : TopologyByExample.DSpace (sp65) :=
  propLogic4 _ _ fact88 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp65)))
private theorem fact1025 : TopologyByExample.DSpace (sp54) :=
  propLogic37 _ _ fact1024 («conditional_rule.open-extension-d-space» (X := (sp65)))
private theorem fact1026 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic85 _ _ _ _ _ _ _ _ _ _ Shared01.fact267 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact1027 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic37 _ _ fact1026 («conditional_rule.open-extension-well-filtered» (X := (sp65)))
private theorem fact1028 : TopologyByExample.SoberSpace (sp65) :=
  propLogic86 _ _ _ _ _ _ _ _ _ _ Shared01.fact267 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact1029 : TopologyByExample.SoberSpace (sp54) :=
  propLogic37 _ _ fact1028 («conditional_rule.open-extension-sober» (X := (sp65)))
private theorem fact1030 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic40 _ _ fact105 («conditional_rule.open-extension-alexandrov» (X := (sp65)))
private theorem fact1031 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic40 _ _ fact107 («conditional_rule.open-extension-scott» (X := (sp65)))
private theorem fact1032 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic40 _ _ fact112 («conditional_rule.open-extension-b-space» (X := (sp65)))
private theorem fact1033 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic40 _ _ fact114 («conditional_rule.open-extension-c-space» (X := (sp65)))
private theorem fact1034 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic37 _ _ fact120 («conditional_rule.open-extension-core-compact» (X := (sp65)))
private theorem fact1035 : CompactSpace (sp54) :=
  propLogic42 _ («conditional_rule.open-extension-compact» (X := (sp65)))
private theorem fact1036 : LocallyCompactSpace (sp54) :=
  propLogic37 _ _ fact119 («conditional_rule.open-extension-locally-compact» (X := (sp65)))
private theorem fact1037 : ¬(PrespectralSpace (sp54)) :=
  propLogic40 _ _ fact111 («conditional_rule.open-extension-compact-open-basis» (X := (sp65)))
private theorem fact1038 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic81 _ _ _ _ _ _ _ _ _ _ Shared01.fact267 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact1039 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic37 _ _ fact1038 («conditional_rule.open-extension-coherent» (X := (sp65)))
private theorem fact1040 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic40 _ _ fact131 («conditional_rule.open-extension-noetherian» (X := (sp65)))
private theorem fact1041 : ¬(ZeroDimensionalSpace (sp54)) :=
  have _h2551 : Nonempty (sp65) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp65)))
private theorem fact1042 : ¬(Finite (sp54)) :=
  propLogic40 _ _ fact130 («conditional_rule.open-extension-finite» (X := (sp65)))
private theorem fact1043 : ¬(Countable (sp54)) :=
  propLogic40 _ _ fact135 («conditional_rule.open-extension-countable» (X := (sp65)))
private theorem fact1044 : ¬(FirstCountableTopology (sp54)) :=
  propLogic40 _ _ fact137 («conditional_rule.open-extension-first-countable» (X := (sp65)))
private theorem fact1045 : ¬(SecondCountableTopology (sp54)) :=
  propLogic40 _ _ fact139 («conditional_rule.open-extension-second-countable» (X := (sp65)))
private theorem fact1046 : CountablyCompactSpace (sp65) :=
  propLogic0 _ _ fact117 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (sp65)))
private theorem fact1047 : BaireSpace (sp65) :=
  propLogic1 _ _ _ fact1046 fact116 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (sp65)))
private theorem fact1048 : BaireSpace (sp54) :=
  propLogic37 _ _ fact1047 («conditional_rule.open-extension-baire» (X := (sp65)))
private theorem fact1049 : T0Space (sp54) :=
  propLogic37 _ _ fact143 («conditional_rule.open-extension-t0» (X := (sp65)))
private theorem fact1050 : T2Space (sp65) :=
  propLogic89 _ _ _ Shared01.fact267 Shared01.fact270 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OpenLongRay)))
private theorem fact1051 : TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic26 _ _ _ Shared02.fact200 Shared01.fact61 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1052 : TopologyByExample.TDSpace (sp25) :=
  propLogic54 _ _ _ fact435 fact1051 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1053 : ¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2577 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := inferInstance
  have _h2578 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic43 _ _ _ Shared02.fact201 («conditional_rule.product-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1054 : ¬(T1Space (sp25)) :=
  propLogic41 _ _ _ fact1053 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1055 : ¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2583 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := inferInstance
  have _h2584 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic47 _ _ _ Shared01.fact58 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1056 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic41 _ _ _ fact1055 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1057 : ¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2589 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := inferInstance
  have _h2590 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic41 _ _ _ Shared01.fact63 («conditional_rule.product-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1058 : ¬(T2Space (sp25)) :=
  propLogic41 _ _ _ fact1057 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1059 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2595 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := inferInstance
  have _h2596 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic43 _ _ _ Shared02.fact191 («conditional_rule.product-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1060 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic41 _ _ _ fact1059 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1061 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2601 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := inferInstance
  have _h2602 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic70 _ _ _ _ _ Shared02.fact198 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1062 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic41 _ _ _ fact1061 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1063 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2607 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := inferInstance
  have _h2608 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic43 _ _ _ Shared02.fact199 («conditional_rule.product-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1064 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic41 _ _ _ fact1063 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1065 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic43 _ _ _ fact445 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1066 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic43 _ _ _ fact447 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1067 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic43 _ _ _ fact453 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1068 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic43 _ _ _ fact452 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1069 : ¬(TopologyByExample.CoreCompactSpace (sp25)) :=
  propLogic43 _ _ _ fact457 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1070 : ¬(CompactSpace (sp25)) :=
  propLogic43 _ _ _ fact461 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1071 : ¬(LocallyCompactSpace (sp25)) :=
  propLogic43 _ _ _ fact451 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1072 : ¬(PrespectralSpace (sp25)) :=
  propLogic43 _ _ _ fact464 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1073 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2629 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := inferInstance
  have _h2630 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic73 _ _ _ _ _ Shared01.fact50 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1074 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic41 _ _ _ fact1073 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1075 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic43 _ _ _ fact469 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1076 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic43 _ _ _ fact472 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1077 : ¬(Finite (sp25)) :=
  propLogic43 _ _ _ fact476 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1078 : ¬(Countable (sp25)) :=
  propLogic43 _ _ _ fact479 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1079 : FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic26 _ _ _ Shared02.fact193 Shared01.fact57 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1080 : FirstCountableTopology (sp25) :=
  propLogic54 _ _ _ fact482 fact1079 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1081 : SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic26 _ _ _ Shared02.fact196 Shared01.fact56 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1082 : SecondCountableTopology (sp25) :=
  propLogic54 _ _ _ fact481 fact1081 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1083 : BaireSpace TopologyByExample.KTopology := TopologyByExample.KTopology.baireSpace
private theorem fact1084 : BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  have _h2651 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := inferInstance
  have _h2652 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic65 _ _ _ _ _ _ _ Shared02.fact182 Shared01.fact46 Shared01.fact48 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1085 : BaireSpace (sp25) :=
  propLogic54 _ _ _ fact1083 fact1084 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1086 : T0Space ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic26 _ _ _ Shared02.fact197 Shared01.fact62 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1087 : T0Space (sp25) :=
  propLogic54 _ _ _ fact486 fact1086 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1088 : ¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h2661 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h2662 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic41 _ _ _ Shared01.fact193 («conditional_rule.product-t-d» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1089 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic41 _ _ _ fact1088 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1090 : ¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h2667 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h2668 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic41 _ _ _ Shared01.fact213 («conditional_rule.product-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1091 : ¬(T1Space (sp35)) :=
  propLogic41 _ _ _ fact1090 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1092 : ¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h2673 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h2674 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic47 _ _ _ Shared01.fact211 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1093 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic41 _ _ _ fact1092 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1094 : ¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h2679 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h2680 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic41 _ _ _ Shared01.fact214 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1095 : ¬(T2Space (sp35)) :=
  propLogic41 _ _ _ fact1094 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1096 : TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic26 _ _ _ Shared02.fact251 Shared01.fact198 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1097 : TopologyByExample.DSpace (sp35) :=
  propLogic54 _ _ _ fact492 fact1096 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1098 : TopologyByExample.WellFilteredSpace TopologyByExample.KTopology :=
  propLogic0 _ _ fact466 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.KTopology)))
private theorem fact1099 : TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic26 _ _ _ Shared02.fact257 Shared01.fact199 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1100 : TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic0 _ _ fact1099 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1101 : TopologyByExample.WellFilteredSpace (sp35) :=
  propLogic54 _ _ _ fact1098 fact1100 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1102 : TopologyByExample.SoberSpace (sp35) :=
  propLogic54 _ _ _ fact456 fact1099 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1103 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic43 _ _ _ fact445 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1104 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic43 _ _ _ fact447 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1105 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic43 _ _ _ fact453 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1106 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic43 _ _ _ fact452 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1107 : ¬(TopologyByExample.CoreCompactSpace (sp35)) :=
  propLogic43 _ _ _ fact457 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1108 : ¬(CompactSpace (sp35)) :=
  propLogic43 _ _ _ fact461 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1109 : ¬(LocallyCompactSpace (sp35)) :=
  propLogic43 _ _ _ fact451 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1110 : ¬(PrespectralSpace (sp35)) :=
  propLogic43 _ _ _ fact464 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1111 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h2715 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h2716 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic44 _ _ _ _ _ Shared02.fact243 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1112 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic41 _ _ _ fact1111 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1113 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic43 _ _ _ fact469 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1114 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic43 _ _ _ fact472 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1115 : ¬(Finite (sp35)) :=
  propLogic43 _ _ _ fact476 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1116 : ¬(Countable (sp35)) :=
  propLogic43 _ _ _ fact479 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1117 : FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic26 _ _ _ Shared02.fact253 Shared01.fact210 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1118 : FirstCountableTopology (sp35) :=
  propLogic54 _ _ _ fact482 fact1117 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1119 : SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic26 _ _ _ Shared02.fact252 Shared01.fact209 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1120 : SecondCountableTopology (sp35) :=
  propLogic54 _ _ _ fact481 fact1119 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1121 : BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  have _h2737 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h2738 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic65 _ _ _ _ _ _ _ Shared02.fact239 Shared01.fact197 Shared01.fact200 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1122 : BaireSpace (sp35) :=
  propLogic54 _ _ _ fact1083 fact1121 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1123 : T0Space ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic26 _ _ _ Shared02.fact258 Shared01.fact192 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1124 : T0Space (sp35) :=
  propLogic54 _ _ _ fact486 fact1123 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1125 : TopologyByExample.TDSpace (sp7) :=
  propLogic37 _ _ fact1052 («conditional_rule.open-extension-t-d» (X := (sp25)))
private theorem fact1126 : ¬(T1Space (sp7)) :=
  have h2750 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := inferInstance
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h2750
  have h2751 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2751
  have h2749 : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := inferInstance
  let : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := h2749
  have _h2748 : Nonempty (sp25) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-t1» (X := (sp25)))
private theorem fact1127 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have h2756 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := inferInstance
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h2756
  have h2757 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2757
  have h2755 : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := inferInstance
  let : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := h2755
  have _h2754 : Nonempty (sp25) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-kc-space» (X := (sp25)))
private theorem fact1128 : ¬(T2Space (sp7)) :=
  have h2762 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := inferInstance
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h2762
  have h2763 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2763
  have h2761 : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := inferInstance
  let : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := h2761
  have _h2760 : Nonempty (sp25) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-t2» (X := (sp25)))
private theorem fact1129 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic40 _ _ fact1060 («conditional_rule.open-extension-d-space» (X := (sp25)))
private theorem fact1130 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic40 _ _ fact1062 («conditional_rule.open-extension-well-filtered» (X := (sp25)))
private theorem fact1131 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic40 _ _ fact1064 («conditional_rule.open-extension-sober» (X := (sp25)))
private theorem fact1132 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic40 _ _ fact1065 («conditional_rule.open-extension-alexandrov» (X := (sp25)))
private theorem fact1133 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic40 _ _ fact1066 («conditional_rule.open-extension-scott» (X := (sp25)))
private theorem fact1134 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic40 _ _ fact1067 («conditional_rule.open-extension-b-space» (X := (sp25)))
private theorem fact1135 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic40 _ _ fact1068 («conditional_rule.open-extension-c-space» (X := (sp25)))
private theorem fact1136 : ¬(TopologyByExample.CoreCompactSpace (sp7)) :=
  propLogic40 _ _ fact1069 («conditional_rule.open-extension-core-compact» (X := (sp25)))
private theorem fact1137 : CompactSpace (sp7) :=
  propLogic42 _ («conditional_rule.open-extension-compact» (X := (sp25)))
private theorem fact1138 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic40 _ _ fact1071 («conditional_rule.open-extension-locally-compact» (X := (sp25)))
private theorem fact1139 : ¬(PrespectralSpace (sp7)) :=
  propLogic40 _ _ fact1072 («conditional_rule.open-extension-compact-open-basis» (X := (sp25)))
private theorem fact1140 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic40 _ _ fact1074 («conditional_rule.open-extension-coherent» (X := (sp25)))
private theorem fact1141 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic40 _ _ fact1075 («conditional_rule.open-extension-noetherian» (X := (sp25)))
private theorem fact1142 : ¬(ZeroDimensionalSpace (sp7)) :=
  have h2794 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := inferInstance
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h2794
  have h2795 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2795
  have h2793 : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := inferInstance
  let : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := h2793
  have _h2792 : Nonempty (sp25) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp25)))
private theorem fact1143 : ¬(Finite (sp7)) :=
  propLogic40 _ _ fact1077 («conditional_rule.open-extension-finite» (X := (sp25)))
private theorem fact1144 : ¬(Countable (sp7)) :=
  propLogic40 _ _ fact1078 («conditional_rule.open-extension-countable» (X := (sp25)))
private theorem fact1145 : FirstCountableTopology (sp7) :=
  propLogic37 _ _ fact1080 («conditional_rule.open-extension-first-countable» (X := (sp25)))
private theorem fact1146 : SecondCountableTopology (sp7) :=
  propLogic37 _ _ fact1082 («conditional_rule.open-extension-second-countable» (X := (sp25)))
private theorem fact1147 : BaireSpace (sp7) :=
  propLogic37 _ _ fact1085 («conditional_rule.open-extension-baire» (X := (sp25)))
private theorem fact1148 : T0Space (sp7) :=
  propLogic37 _ _ fact1087 («conditional_rule.open-extension-t0» (X := (sp25)))
private theorem fact1149 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic40 _ _ fact1089 («conditional_rule.open-extension-t-d» (X := (sp35)))
private theorem fact1150 : ¬(T1Space (sp13)) :=
  have h2814 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h2814
  have h2815 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h2815
  have h2813 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  let : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := h2813
  have _h2812 : Nonempty (sp35) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-t1» (X := (sp35)))
private theorem fact1151 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have h2820 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h2820
  have h2821 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h2821
  have h2819 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  let : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := h2819
  have _h2818 : Nonempty (sp35) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-kc-space» (X := (sp35)))
private theorem fact1152 : ¬(T2Space (sp13)) :=
  have h2826 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h2826
  have h2827 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h2827
  have h2825 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  let : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := h2825
  have _h2824 : Nonempty (sp35) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-t2» (X := (sp35)))
private theorem fact1153 : TopologyByExample.DSpace (sp13) :=
  propLogic37 _ _ fact1097 («conditional_rule.open-extension-d-space» (X := (sp35)))
private theorem fact1154 : TopologyByExample.WellFilteredSpace (sp13) :=
  propLogic37 _ _ fact1101 («conditional_rule.open-extension-well-filtered» (X := (sp35)))
private theorem fact1155 : TopologyByExample.SoberSpace (sp13) :=
  propLogic37 _ _ fact1102 («conditional_rule.open-extension-sober» (X := (sp35)))
private theorem fact1156 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic40 _ _ fact1103 («conditional_rule.open-extension-alexandrov» (X := (sp35)))
private theorem fact1157 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic40 _ _ fact1104 («conditional_rule.open-extension-scott» (X := (sp35)))
private theorem fact1158 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic40 _ _ fact1105 («conditional_rule.open-extension-b-space» (X := (sp35)))
private theorem fact1159 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic40 _ _ fact1106 («conditional_rule.open-extension-c-space» (X := (sp35)))
private theorem fact1160 : ¬(TopologyByExample.CoreCompactSpace (sp13)) :=
  propLogic40 _ _ fact1107 («conditional_rule.open-extension-core-compact» (X := (sp35)))
private theorem fact1161 : CompactSpace (sp13) :=
  propLogic42 _ («conditional_rule.open-extension-compact» (X := (sp35)))
private theorem fact1162 : ¬(LocallyCompactSpace (sp13)) :=
  propLogic40 _ _ fact1109 («conditional_rule.open-extension-locally-compact» (X := (sp35)))
private theorem fact1163 : ¬(PrespectralSpace (sp13)) :=
  propLogic40 _ _ fact1110 («conditional_rule.open-extension-compact-open-basis» (X := (sp35)))
private theorem fact1164 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic40 _ _ fact1112 («conditional_rule.open-extension-coherent» (X := (sp35)))
private theorem fact1165 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic40 _ _ fact1113 («conditional_rule.open-extension-noetherian» (X := (sp35)))
private theorem fact1166 : ¬(ZeroDimensionalSpace (sp13)) :=
  have h2858 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h2858
  have h2859 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h2859
  have h2857 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  let : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := h2857
  have _h2856 : Nonempty (sp35) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp35)))
private theorem fact1167 : ¬(Finite (sp13)) :=
  propLogic40 _ _ fact1115 («conditional_rule.open-extension-finite» (X := (sp35)))
private theorem fact1168 : ¬(Countable (sp13)) :=
  propLogic40 _ _ fact1116 («conditional_rule.open-extension-countable» (X := (sp35)))
private theorem fact1169 : FirstCountableTopology (sp13) :=
  propLogic37 _ _ fact1118 («conditional_rule.open-extension-first-countable» (X := (sp35)))
private theorem fact1170 : SecondCountableTopology (sp13) :=
  propLogic37 _ _ fact1120 («conditional_rule.open-extension-second-countable» (X := (sp35)))
private theorem fact1171 : BaireSpace (sp13) :=
  propLogic37 _ _ fact1122 («conditional_rule.open-extension-baire» (X := (sp35)))
private theorem fact1172 : T0Space (sp13) :=
  propLogic37 _ _ fact1124 («conditional_rule.open-extension-t0» (X := (sp35)))
private theorem fact1173 : TopologyByExample.TDSpace (sp27) :=
  propLogic37 _ _ fact90 («conditional_rule.closed-extension-t-d» (X := (sp50)))
private theorem fact1174 : ¬(T1Space (sp27)) :=
  have h2878 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h2878
  have h2879 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h2878
    exact (inferInstance))
  let : Nonempty Bool := h2879
  have h2877 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h2878
    let h_nonempty := h2879
    exact (inferInstance))
  let : Nonempty (sp66) := h2877
  have h2880 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  let : Nonempty TopologyByExample.NatUpperSpace := h2880
  have _h2876 : Nonempty (sp50) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t1» (X := (sp50)))
private theorem fact1175 : ¬(TopologyByExample.KCSpace (sp27)) :=
  have h2885 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h2885
  have h2886 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h2885
    exact (inferInstance))
  let : Nonempty Bool := h2886
  have h2884 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h2885
    let h_nonempty := h2886
    exact (inferInstance))
  let : Nonempty (sp66) := h2884
  have h2887 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  let : Nonempty TopologyByExample.NatUpperSpace := h2887
  have _h2883 : Nonempty (sp50) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp50)))
private theorem fact1176 : ¬(T2Space (sp27)) :=
  have h2892 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h2892
  have h2893 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h2892
    exact (inferInstance))
  let : Nonempty Bool := h2893
  have h2891 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h2892
    let h_nonempty := h2893
    exact (inferInstance))
  let : Nonempty (sp66) := h2891
  have h2894 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  let : Nonempty TopologyByExample.NatUpperSpace := h2894
  have _h2890 : Nonempty (sp50) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t2» (X := (sp50)))
private theorem fact1177 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic40 _ _ fact98 («conditional_rule.closed-extension-d-space» (X := (sp50)))
private theorem fact1178 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic40 _ _ fact100 («conditional_rule.closed-extension-well-filtered» (X := (sp50)))
private theorem fact1179 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic40 _ _ fact102 («conditional_rule.closed-extension-sober» (X := (sp50)))
private theorem fact1180 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic62 _ _ fact235 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp50)))
private theorem fact1181 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic63 _ _ _ fact236 («conditional_rule.closed-extension-scott» (X := (sp50)))
private theorem fact1182 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic40 _ _ fact237 («conditional_rule.closed-extension-b-space» (X := (sp50)))
private theorem fact1183 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic40 _ _ fact238 («conditional_rule.closed-extension-c-space» (X := (sp50)))
private theorem fact1184 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic37 _ _ fact121 («conditional_rule.closed-extension-core-compact» (X := (sp50)))
private theorem fact1185 : ¬(CompactSpace (sp27)) :=
  propLogic40 _ _ fact123 («conditional_rule.closed-extension-compact» (X := (sp50)))
private theorem fact1186 : LocallyCompactSpace (sp27) :=
  propLogic37 _ _ fact125 («conditional_rule.closed-extension-locally-compact» (X := (sp50)))
private theorem fact1187 : ¬(PrespectralSpace (sp27)) :=
  propLogic40 _ _ fact239 («conditional_rule.closed-extension-compact-open-basis» (X := (sp50)))
private theorem fact1188 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic40 _ _ fact128 («conditional_rule.closed-extension-coherent» (X := (sp50)))
private theorem fact1189 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic40 _ _ fact240 («conditional_rule.closed-extension-noetherian» (X := (sp50)))
private theorem fact1190 : ¬(ZeroDimensionalSpace (sp27)) :=
  have h2925 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h2925
  have h2926 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h2925
    exact (inferInstance))
  let : Nonempty Bool := h2926
  have h2924 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h2925
    let h_nonempty := h2926
    exact (inferInstance))
  let : Nonempty (sp66) := h2924
  have h2927 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  let : Nonempty TopologyByExample.NatUpperSpace := h2927
  have _h2923 : Nonempty (sp50) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp50)))
private theorem fact1191 : ¬(Finite (sp27)) :=
  propLogic40 _ _ fact242 («conditional_rule.closed-extension-finite» (X := (sp50)))
private theorem fact1192 : ¬(Countable (sp27)) :=
  propLogic40 _ _ fact243 («conditional_rule.closed-extension-countable» (X := (sp50)))
private theorem fact1193 : FirstCountableTopology (sp27) :=
  propLogic37 _ _ fact245 («conditional_rule.closed-extension-first-countable» (X := (sp50)))
private theorem fact1194 : SecondCountableTopology (sp27) :=
  propLogic37 _ _ fact247 («conditional_rule.closed-extension-second-countable» (X := (sp50)))
private theorem fact1195 : BaireSpace (sp27) :=
  propLogic42 _ («conditional_rule.closed-extension-baire» (X := (sp50)))
private theorem fact1196 : T0Space (sp27) :=
  propLogic37 _ _ fact144 («conditional_rule.closed-extension-t0» (X := (sp50)))
private theorem fact1197 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic40 _ _ fact249 («conditional_rule.closed-extension-t-d» (X := (sp32)))
private theorem fact1198 : ¬(T1Space (sp10)) :=
  have h2946 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h2946
  have h2947 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h2946
    exact (inferInstance))
  let : Nonempty Bool := h2947
  have h2945 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h2946
    let h_nonempty := h2947
    exact (inferInstance))
  let : Nonempty (sp66) := h2945
  have _h2944 : Nonempty (sp32) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t1» (X := (sp32)))
private theorem fact1199 : ¬(TopologyByExample.KCSpace (sp10)) :=
  have h2952 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h2952
  have h2953 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h2952
    exact (inferInstance))
  let : Nonempty Bool := h2953
  have h2951 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h2952
    let h_nonempty := h2953
    exact (inferInstance))
  let : Nonempty (sp66) := h2951
  have _h2950 : Nonempty (sp32) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp32)))
private theorem fact1200 : ¬(T2Space (sp10)) :=
  have h2958 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h2958
  have h2959 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h2958
    exact (inferInstance))
  let : Nonempty Bool := h2959
  have h2957 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h2958
    let h_nonempty := h2959
    exact (inferInstance))
  let : Nonempty (sp66) := h2957
  have _h2956 : Nonempty (sp32) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t2» (X := (sp32)))
private theorem fact1201 : TopologyByExample.DSpace (sp10) :=
  propLogic37 _ _ fact255 («conditional_rule.closed-extension-d-space» (X := (sp32)))
private theorem fact1202 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic40 _ _ fact257 («conditional_rule.closed-extension-well-filtered» (X := (sp32)))
private theorem fact1203 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic40 _ _ fact259 («conditional_rule.closed-extension-sober» (X := (sp32)))
private theorem fact1204 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic62 _ _ fact260 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp32)))
private theorem fact1205 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic63 _ _ _ fact261 («conditional_rule.closed-extension-scott» (X := (sp32)))
private theorem fact1206 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic40 _ _ fact262 («conditional_rule.closed-extension-b-space» (X := (sp32)))
private theorem fact1207 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic40 _ _ fact263 («conditional_rule.closed-extension-c-space» (X := (sp32)))
private theorem fact1208 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic37 _ _ fact265 («conditional_rule.closed-extension-core-compact» (X := (sp32)))
private theorem fact1209 : ¬(CompactSpace (sp10)) :=
  propLogic40 _ _ fact266 («conditional_rule.closed-extension-compact» (X := (sp32)))
private theorem fact1210 : LocallyCompactSpace (sp10) :=
  propLogic37 _ _ fact268 («conditional_rule.closed-extension-locally-compact» (X := (sp32)))
private theorem fact1211 : ¬(PrespectralSpace (sp10)) :=
  propLogic40 _ _ fact269 («conditional_rule.closed-extension-compact-open-basis» (X := (sp32)))
private theorem fact1212 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic40 _ _ fact270 («conditional_rule.closed-extension-coherent» (X := (sp32)))
private theorem fact1213 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic40 _ _ fact271 («conditional_rule.closed-extension-noetherian» (X := (sp32)))
private theorem fact1214 : ¬(ZeroDimensionalSpace (sp10)) :=
  have h2990 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h2990
  have h2991 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h2990
    exact (inferInstance))
  let : Nonempty Bool := h2991
  have h2989 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h2990
    let h_nonempty := h2991
    exact (inferInstance))
  let : Nonempty (sp66) := h2989
  have _h2988 : Nonempty (sp32) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp32)))
private theorem fact1215 : ¬(Finite (sp10)) :=
  propLogic40 _ _ fact273 («conditional_rule.closed-extension-finite» (X := (sp32)))
private theorem fact1216 : ¬(Countable (sp10)) :=
  propLogic40 _ _ fact274 («conditional_rule.closed-extension-countable» (X := (sp32)))
private theorem fact1217 : FirstCountableTopology (sp10) :=
  propLogic37 _ _ fact276 («conditional_rule.closed-extension-first-countable» (X := (sp32)))
private theorem fact1218 : SecondCountableTopology (sp10) :=
  propLogic37 _ _ fact278 («conditional_rule.closed-extension-second-countable» (X := (sp32)))
private theorem fact1219 : BaireSpace (sp10) :=
  propLogic42 _ («conditional_rule.closed-extension-baire» (X := (sp32)))
private theorem fact1220 : T0Space (sp10) :=
  propLogic37 _ _ fact282 («conditional_rule.closed-extension-t0» (X := (sp32)))
private theorem fact1221 : ¬(TopologyByExample.TDSpace (sp48)) :=
  have h3007 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h3007
  have h3008 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h3007
    exact (inferInstance))
  let : Nonempty Bool := h3008
  have _h3006 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h3007
    let h_nonempty := h3008
    exact (inferInstance))
  have _h3009 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic51 _ _ _ Shared01.fact193 («conditional_rule.product-t-d» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1222 : ¬(T1Space (sp48)) :=
  have h3013 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h3013
  have h3014 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h3013
    exact (inferInstance))
  let : Nonempty Bool := h3014
  have _h3012 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h3013
    let h_nonempty := h3014
    exact (inferInstance))
  have _h3015 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic51 _ _ _ Shared01.fact213 («conditional_rule.product-t1» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1223 : ¬(TopologyByExample.KCSpace (sp48)) :=
  have h3019 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h3019
  have h3020 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h3019
    exact (inferInstance))
  let : Nonempty Bool := h3020
  have _h3018 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h3019
    let h_nonempty := h3020
    exact (inferInstance))
  have _h3021 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic53 _ _ _ Shared00.fact118 («conditional_rule.product-kc-space-factors» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1224 : ¬(T2Space (sp48)) :=
  have h3025 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h3025
  have h3026 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h3025
    exact (inferInstance))
  let : Nonempty Bool := h3026
  have _h3024 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h3025
    let h_nonempty := h3026
    exact (inferInstance))
  have _h3027 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic49 _ _ _ Shared00.fact122 («conditional_rule.product-t2» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1225 : TopologyByExample.DSpace (sp48) :=
  propLogic1 _ _ _ Shared00.fact115 Shared01.fact198 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1226 : TopologyByExample.SoberSpace (sp48) :=
  propLogic1 _ _ _ Shared00.fact120 Shared01.fact199 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1227 : TopologyByExample.WellFilteredSpace (sp48) :=
  propLogic0 _ _ fact1226 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp48)))
private theorem fact1228 : ¬(AlexandrovDiscrete (sp48)) :=
  have h3037 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h3037
  have h3038 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h3037
    exact (inferInstance))
  let : Nonempty Bool := h3038
  have _h3036 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h3037
    let h_nonempty := h3038
    exact (inferInstance))
  have _h3039 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic49 _ _ _ Shared00.fact99 («conditional_rule.product-alexandrov» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1229 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  have h3043 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h3043
  have h3044 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h3043
    exact (inferInstance))
  let : Nonempty Bool := h3044
  have _h3042 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h3043
    let h_nonempty := h3044
    exact (inferInstance))
  have _h3045 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic48 _ _ _ _ _ Shared00.fact119 («conditional_rule.product-scott-transfers» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1230 : ¬(TopologyByExample.BSpace (sp48)) :=
  have h3049 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h3049
  have h3050 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h3049
    exact (inferInstance))
  let : Nonempty Bool := h3050
  have _h3048 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h3049
    let h_nonempty := h3050
    exact (inferInstance))
  have _h3051 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic49 _ _ _ Shared00.fact98 («conditional_rule.product-b-space» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1231 : ¬(TopologyByExample.CSpace (sp48)) :=
  have h3055 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h3055
  have h3056 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h3055
    exact (inferInstance))
  let : Nonempty Bool := h3056
  have _h3054 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h3055
    let h_nonempty := h3056
    exact (inferInstance))
  have _h3057 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic49 _ _ _ Shared00.fact104 («conditional_rule.product-c-space» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1232 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic1 _ _ _ Shared00.fact112 Shared01.fact206 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1233 : ¬(CompactSpace (sp48)) :=
  have h3063 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h3063
  have h3064 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h3063
    exact (inferInstance))
  let : Nonempty Bool := h3064
  have _h3062 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h3063
    let h_nonempty := h3064
    exact (inferInstance))
  have _h3065 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic49 _ _ _ Shared00.fact108 («conditional_rule.product-compact» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1234 : LocallyCompactSpace (sp48) :=
  propLogic1 _ _ _ Shared00.fact111 Shared01.fact197 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1235 : ¬(PrespectralSpace (sp48)) :=
  have h3071 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h3071
  have h3072 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h3071
    exact (inferInstance))
  let : Nonempty Bool := h3072
  have _h3070 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h3071
    let h_nonempty := h3072
    exact (inferInstance))
  have _h3073 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic49 _ _ _ Shared00.fact97 («conditional_rule.product-compact-open-basis» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1236 : ¬(TopologyByExample.CoherentSpace (sp48)) :=
  have h3077 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h3077
  have h3078 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h3077
    exact (inferInstance))
  let : Nonempty Bool := h3078
  have _h3076 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h3077
    let h_nonempty := h3078
    exact (inferInstance))
  have _h3079 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic61 _ _ _ _ _ Shared00.fact105 («conditional_rule.product-coherent-transfers» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1237 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  have h3083 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h3083
  have h3084 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h3083
    exact (inferInstance))
  let : Nonempty Bool := h3084
  have _h3082 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h3083
    let h_nonempty := h3084
    exact (inferInstance))
  have _h3085 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic49 _ _ _ Shared00.fact116 («conditional_rule.product-noetherian» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1238 : ¬(ZeroDimensionalSpace (sp48)) :=
  have h3089 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h3089
  have h3090 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h3089
    exact (inferInstance))
  let : Nonempty Bool := h3090
  have _h3088 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h3089
    let h_nonempty := h3090
    exact (inferInstance))
  have _h3091 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic49 _ _ _ Shared00.fact123 («conditional_rule.product-zero-dimensional» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1239 : ¬(Finite (sp48)) :=
  have h3095 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h3095
  have h3096 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h3095
    exact (inferInstance))
  let : Nonempty Bool := h3096
  have _h3094 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h3095
    let h_nonempty := h3096
    exact (inferInstance))
  have _h3097 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic49 _ _ _ Shared00.fact117 («conditional_rule.product-finite» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1240 : ¬(Countable (sp48)) :=
  have h3101 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h3101
  have h3102 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h3101
    exact (inferInstance))
  let : Nonempty Bool := h3102
  have _h3100 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h3101
    let h_nonempty := h3102
    exact (inferInstance))
  have _h3103 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic49 _ _ _ Shared00.fact114 («conditional_rule.product-countable» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1241 : FirstCountableTopology (sp48) :=
  propLogic1 _ _ _ fact244 Shared01.fact210 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1242 : SecondCountableTopology (sp48) :=
  propLogic1 _ _ _ fact246 Shared01.fact209 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1243 : BaireSpace (sp48) :=
  have h3111 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h3111
  have h3112 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h3111
    exact (inferInstance))
  let : Nonempty Bool := h3112
  have _h3110 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h3111
    let h_nonempty := h3112
    exact (inferInstance))
  have _h3113 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic64 _ _ _ _ _ _ _ Shared00.fact101 Shared01.fact197 Shared01.fact200 («conditional_rule.product-baire-transfers» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1244 : T0Space (sp48) :=
  propLogic1 _ _ _ Shared00.fact121 Shared01.fact192 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1245 : TopologyByExample.TDSpace (sp52) :=
  propLogic67 _ _ Shared00.fact103 («conditional_rule.closed-extension-t-d» (X := (sp66)))
private theorem fact1246 : ¬(T1Space (sp52)) :=
  have h3121 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h3121
  have h3122 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h3121
    exact (inferInstance))
  let : Nonempty Bool := h3122
  have _h3120 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h3121
    let h_nonempty := h3122
    exact (inferInstance))
  propLogic38 _ («conditional_rule.closed-extension-not-t1» (X := (sp66)))
private theorem fact1247 : ¬(TopologyByExample.KCSpace (sp52)) :=
  have h3126 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h3126
  have h3127 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h3126
    exact (inferInstance))
  let : Nonempty Bool := h3127
  have _h3125 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h3126
    let h_nonempty := h3127
    exact (inferInstance))
  propLogic38 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp66)))
private theorem fact1248 : ¬(T2Space (sp52)) :=
  have h3131 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h3131
  have h3132 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h3131
    exact (inferInstance))
  let : Nonempty Bool := h3132
  have _h3130 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h3131
    let h_nonempty := h3132
    exact (inferInstance))
  propLogic38 _ («conditional_rule.closed-extension-not-t2» (X := (sp66)))
private theorem fact1249 : TopologyByExample.DSpace (sp52) :=
  propLogic67 _ _ Shared00.fact115 («conditional_rule.closed-extension-d-space» (X := (sp66)))
private theorem fact1250 : TopologyByExample.WellFilteredSpace (sp52) :=
  propLogic67 _ _ fact36 («conditional_rule.closed-extension-well-filtered» (X := (sp66)))
private theorem fact1251 : TopologyByExample.SoberSpace (sp52) :=
  propLogic67 _ _ Shared00.fact120 («conditional_rule.closed-extension-sober» (X := (sp66)))
private theorem fact1252 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic45 _ _ Shared00.fact99 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp66)))
private theorem fact1253 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic68 _ _ _ Shared00.fact119 («conditional_rule.closed-extension-scott» (X := (sp66)))
private theorem fact1254 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic66 _ _ Shared00.fact98 («conditional_rule.closed-extension-b-space» (X := (sp66)))
private theorem fact1255 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic66 _ _ Shared00.fact104 («conditional_rule.closed-extension-c-space» (X := (sp66)))
private theorem fact1256 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic67 _ _ Shared00.fact112 («conditional_rule.closed-extension-core-compact» (X := (sp66)))
private theorem fact1257 : ¬(CompactSpace (sp52)) :=
  propLogic66 _ _ Shared00.fact108 («conditional_rule.closed-extension-compact» (X := (sp66)))
private theorem fact1258 : LocallyCompactSpace (sp52) :=
  propLogic67 _ _ Shared00.fact111 («conditional_rule.closed-extension-locally-compact» (X := (sp66)))
private theorem fact1259 : ¬(PrespectralSpace (sp52)) :=
  propLogic66 _ _ Shared00.fact97 («conditional_rule.closed-extension-compact-open-basis» (X := (sp66)))
private theorem fact1260 : ¬(TopologyByExample.CoherentSpace (sp52)) :=
  propLogic66 _ _ Shared00.fact105 («conditional_rule.closed-extension-coherent» (X := (sp66)))
private theorem fact1261 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic66 _ _ Shared00.fact116 («conditional_rule.closed-extension-noetherian» (X := (sp66)))
private theorem fact1262 : ¬(ZeroDimensionalSpace (sp52)) :=
  have h3162 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h3162
  have h3163 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h3162
    exact (inferInstance))
  let : Nonempty Bool := h3163
  have _h3161 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h3162
    let h_nonempty := h3163
    exact (inferInstance))
  propLogic38 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact1263 : ¬(Finite (sp52)) :=
  propLogic66 _ _ Shared00.fact117 («conditional_rule.closed-extension-finite» (X := (sp66)))
private theorem fact1264 : ¬(Countable (sp52)) :=
  propLogic66 _ _ Shared00.fact114 («conditional_rule.closed-extension-countable» (X := (sp66)))
private theorem fact1265 : FirstCountableTopology (sp52) :=
  propLogic67 _ _ fact244 («conditional_rule.closed-extension-first-countable» (X := (sp66)))
private theorem fact1266 : SecondCountableTopology (sp52) :=
  propLogic67 _ _ fact246 («conditional_rule.closed-extension-second-countable» (X := (sp66)))
private theorem fact1267 : BaireSpace (sp52) :=
  propLogic42 _ («conditional_rule.closed-extension-baire» (X := (sp66)))
private theorem fact1268 : T0Space (sp52) :=
  propLogic67 _ _ Shared00.fact121 («conditional_rule.closed-extension-t0» (X := (sp66)))
private theorem fact1269 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic40 _ _ fact348 («conditional_rule.closed-extension-t-d» (X := (sp9)))
private theorem fact1270 : ¬(T1Space (sp0)) :=
  have h3183 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3183
  have h3182 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3183
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h3182
  have h3184 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3184
  have h3181 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h3181
  have _h3180 : Nonempty (sp9) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t1» (X := (sp9)))
private theorem fact1271 : ¬(TopologyByExample.KCSpace (sp0)) :=
  have h3190 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3190
  have h3189 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3190
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h3189
  have h3191 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3191
  have h3188 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h3188
  have _h3187 : Nonempty (sp9) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp9)))
private theorem fact1272 : ¬(T2Space (sp0)) :=
  have h3197 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3197
  have h3196 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3197
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h3196
  have h3198 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3198
  have h3195 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h3195
  have _h3194 : Nonempty (sp9) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t2» (X := (sp9)))
private theorem fact1273 : TopologyByExample.DSpace (sp0) :=
  propLogic37 _ _ fact355 («conditional_rule.closed-extension-d-space» (X := (sp9)))
private theorem fact1274 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic40 _ _ fact356 («conditional_rule.closed-extension-well-filtered» (X := (sp9)))
private theorem fact1275 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic40 _ _ fact357 («conditional_rule.closed-extension-sober» (X := (sp9)))
private theorem fact1276 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic62 _ _ fact359 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp9)))
private theorem fact1277 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic63 _ _ _ fact361 («conditional_rule.closed-extension-scott» (X := (sp9)))
private theorem fact1278 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic40 _ _ fact363 («conditional_rule.closed-extension-b-space» (X := (sp9)))
private theorem fact1279 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic40 _ _ fact365 («conditional_rule.closed-extension-c-space» (X := (sp9)))
private theorem fact1280 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic37 _ _ fact367 («conditional_rule.closed-extension-core-compact» (X := (sp9)))
private theorem fact1281 : ¬(CompactSpace (sp0)) :=
  propLogic40 _ _ fact369 («conditional_rule.closed-extension-compact» (X := (sp9)))
private theorem fact1282 : LocallyCompactSpace (sp0) :=
  propLogic37 _ _ fact371 («conditional_rule.closed-extension-locally-compact» (X := (sp9)))
private theorem fact1283 : PrespectralSpace (sp0) :=
  propLogic37 _ _ fact374 («conditional_rule.closed-extension-compact-open-basis» (X := (sp9)))
private theorem fact1284 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic40 _ _ fact376 («conditional_rule.closed-extension-coherent» (X := (sp9)))
private theorem fact1285 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic40 _ _ fact378 («conditional_rule.closed-extension-noetherian» (X := (sp9)))
private theorem fact1286 : ¬(ZeroDimensionalSpace (sp0)) :=
  have h3230 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3230
  have h3229 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3230
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h3229
  have h3231 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3231
  have h3228 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h3228
  have _h3227 : Nonempty (sp9) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp9)))
private theorem fact1287 : ¬(Finite (sp0)) :=
  propLogic40 _ _ fact382 («conditional_rule.closed-extension-finite» (X := (sp9)))
private theorem fact1288 : ¬(Countable (sp0)) :=
  propLogic40 _ _ fact384 («conditional_rule.closed-extension-countable» (X := (sp9)))
private theorem fact1289 : FirstCountableTopology (sp0) :=
  propLogic37 _ _ fact386 («conditional_rule.closed-extension-first-countable» (X := (sp9)))
private theorem fact1290 : SecondCountableTopology (sp0) :=
  propLogic37 _ _ fact388 («conditional_rule.closed-extension-second-countable» (X := (sp9)))
private theorem fact1291 : BaireSpace (sp0) :=
  propLogic42 _ («conditional_rule.closed-extension-baire» (X := (sp9)))
private theorem fact1292 : T0Space (sp0) :=
  propLogic37 _ _ fact391 («conditional_rule.closed-extension-t0» (X := (sp9)))
private theorem fact1293 : TopologyByExample.TDSpace (sp12) :=
  propLogic37 _ _ fact393 («conditional_rule.closed-extension-t-d» (X := (sp36)))
private theorem fact1294 : ¬(T1Space (sp12)) :=
  have h3249 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h3249
  have _h3248 : Nonempty (sp36) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t1» (X := (sp36)))
private theorem fact1295 : ¬(TopologyByExample.KCSpace (sp12)) :=
  have h3253 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h3253
  have _h3252 : Nonempty (sp36) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp36)))
private theorem fact1296 : ¬(T2Space (sp12)) :=
  have h3257 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h3257
  have _h3256 : Nonempty (sp36) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t2» (X := (sp36)))
private theorem fact1297 : TopologyByExample.DSpace (sp12) :=
  propLogic37 _ _ fact398 («conditional_rule.closed-extension-d-space» (X := (sp36)))
private theorem fact1298 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic40 _ _ fact400 («conditional_rule.closed-extension-well-filtered» (X := (sp36)))
private theorem fact1299 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic40 _ _ fact402 («conditional_rule.closed-extension-sober» (X := (sp36)))
private theorem fact1300 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic62 _ _ fact404 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp36)))
private theorem fact1301 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic63 _ _ _ fact406 («conditional_rule.closed-extension-scott» (X := (sp36)))
private theorem fact1302 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic40 _ _ fact408 («conditional_rule.closed-extension-b-space» (X := (sp36)))
private theorem fact1303 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic40 _ _ fact410 («conditional_rule.closed-extension-c-space» (X := (sp36)))
private theorem fact1304 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic37 _ _ fact412 («conditional_rule.closed-extension-core-compact» (X := (sp36)))
private theorem fact1305 : ¬(CompactSpace (sp12)) :=
  propLogic40 _ _ fact413 («conditional_rule.closed-extension-compact» (X := (sp36)))
private theorem fact1306 : LocallyCompactSpace (sp12) :=
  propLogic37 _ _ fact415 («conditional_rule.closed-extension-locally-compact» (X := (sp36)))
private theorem fact1307 : PrespectralSpace (sp12) :=
  propLogic37 _ _ fact417 («conditional_rule.closed-extension-compact-open-basis» (X := (sp36)))
private theorem fact1308 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic40 _ _ fact419 («conditional_rule.closed-extension-coherent» (X := (sp36)))
private theorem fact1309 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic40 _ _ fact420 («conditional_rule.closed-extension-noetherian» (X := (sp36)))
private theorem fact1310 : ¬(ZeroDimensionalSpace (sp12)) :=
  have h3287 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h3287
  have _h3286 : Nonempty (sp36) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp36)))
private theorem fact1311 : ¬(Finite (sp12)) :=
  propLogic40 _ _ fact422 («conditional_rule.closed-extension-finite» (X := (sp36)))
private theorem fact1312 : ¬(Countable (sp12)) :=
  propLogic40 _ _ fact424 («conditional_rule.closed-extension-countable» (X := (sp36)))
private theorem fact1313 : FirstCountableTopology (sp12) :=
  propLogic37 _ _ fact426 («conditional_rule.closed-extension-first-countable» (X := (sp36)))
private theorem fact1314 : SecondCountableTopology (sp12) :=
  propLogic37 _ _ fact428 («conditional_rule.closed-extension-second-countable» (X := (sp36)))
private theorem fact1315 : BaireSpace (sp12) :=
  propLogic42 _ («conditional_rule.closed-extension-baire» (X := (sp36)))
private theorem fact1316 : T0Space (sp12) :=
  propLogic37 _ _ fact432 («conditional_rule.closed-extension-t0» (X := (sp36)))
private theorem fact1317 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic57 _ _ _ Shared01.fact193 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1318 : ¬(T1Space (sp24)) :=
  propLogic57 _ _ _ Shared01.fact213 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1319 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic57 _ _ _ Shared01.fact211 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1320 : ¬(T2Space (sp24)) :=
  propLogic57 _ _ _ Shared01.fact214 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1321 : TopologyByExample.DSpace (sp24) :=
  propLogic55 _ _ _ Shared01.fact198 fact354 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1322 : TopologyByExample.SoberSpace (sp49) :=
  propLogic26 _ _ _ Shared03.fact113 Shared01.fact47 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1323 : TopologyByExample.WellFilteredSpace (sp49) :=
  propLogic0 _ _ fact1322 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp49)))
private theorem fact1324 : TopologyByExample.WellFilteredSpace (sp24) :=
  propLogic55 _ _ _ Shared01.fact200 fact1323 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1325 : TopologyByExample.SoberSpace (sp24) :=
  propLogic55 _ _ _ Shared01.fact199 fact1322 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1326 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic57 _ _ _ Shared01.fact194 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1327 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  have _h3323 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  have _h3324 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic39 _ _ _ _ _ Shared01.fact60 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1328 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic56 _ _ _ fact1327 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1329 : ¬(TopologyByExample.BSpace (sp49)) :=
  have _h3329 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  have _h3330 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic41 _ _ _ Shared01.fact44 («conditional_rule.product-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1330 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic56 _ _ _ fact1329 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1331 : ¬(TopologyByExample.CSpace (sp49)) :=
  have _h3335 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  have _h3336 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic41 _ _ _ Shared01.fact43 («conditional_rule.product-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1332 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic56 _ _ _ fact1331 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1333 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic55 _ _ _ Shared01.fact206 fact366 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1334 : ¬(CompactSpace (sp24)) :=
  propLogic56 _ _ _ fact368 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1335 : LocallyCompactSpace (sp24) :=
  propLogic55 _ _ _ Shared01.fact197 fact370 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1336 : PrespectralSpace (sp24) :=
  propLogic55 _ _ _ Shared01.fact205 fact373 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1337 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic56 _ _ _ fact375 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1338 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic56 _ _ _ fact377 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1339 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic57 _ _ _ Shared01.fact216 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1340 : ¬(Finite (sp24)) :=
  propLogic57 _ _ _ Shared01.fact208 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1341 : ¬(Countable (sp24)) :=
  propLogic56 _ _ _ fact383 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1342 : FirstCountableTopology (sp24) :=
  propLogic55 _ _ _ Shared01.fact210 fact385 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1343 : SecondCountableTopology (sp24) :=
  propLogic55 _ _ _ Shared01.fact209 fact387 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1344 : BaireSpace (sp49) :=
  have _h3363 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  have _h3364 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic65 _ _ _ _ _ _ _ Shared03.fact88 Shared01.fact46 Shared01.fact48 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1345 : BaireSpace (sp24) :=
  propLogic55 _ _ _ Shared01.fact201 fact1344 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1346 : T0Space (sp24) :=
  propLogic55 _ _ _ Shared01.fact192 fact390 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1347 : TopologyByExample.TDSpace (sp49) :=
  propLogic26 _ _ _ Shared03.fact116 Shared01.fact61 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1348 : ¬(T1Space (sp49)) :=
  have _h3372 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  have _h3373 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic43 _ _ _ Shared03.fact118 («conditional_rule.product-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1349 : ¬(TopologyByExample.KCSpace (sp49)) :=
  have _h3376 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  have _h3377 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic47 _ _ _ Shared01.fact58 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1350 : ¬(T2Space (sp49)) :=
  have _h3380 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  have _h3381 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic41 _ _ _ Shared01.fact63 («conditional_rule.product-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1351 : ¬(AlexandrovDiscrete (sp49)) :=
  have _h3384 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  have _h3385 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic41 _ _ _ Shared01.fact42 («conditional_rule.product-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1352 : ¬(ZeroDimensionalSpace (sp49)) :=
  have _h3388 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  have _h3389 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic41 _ _ _ Shared01.fact40 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1353 : ¬(Finite (sp49)) :=
  have _h3392 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  have _h3393 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic41 _ _ _ Shared01.fact55 («conditional_rule.product-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1354 : TopologyByExample.TDSpace (sp55) :=
  propLogic58 _ _ _ fact435 Shared02.fact200 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1355 : ¬(T1Space (sp55)) :=
  propLogic51 _ _ _ Shared02.fact201 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1356 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic51 _ _ _ Shared02.fact194 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1357 : ¬(T2Space (sp55)) :=
  propLogic51 _ _ _ Shared02.fact202 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1358 : ¬(TopologyByExample.DSpace (sp55)) :=
  propLogic51 _ _ _ Shared02.fact191 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1359 : ¬(TopologyByExample.WellFilteredSpace (sp55)) :=
  propLogic51 _ _ _ Shared02.fact198 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1360 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic51 _ _ _ Shared02.fact199 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1361 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic49 _ _ _ fact445 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1362 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic49 _ _ _ fact447 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1363 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic49 _ _ _ fact453 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1364 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic49 _ _ _ fact452 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1365 : ¬(TopologyByExample.CoreCompactSpace (sp55)) :=
  propLogic49 _ _ _ fact457 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1366 : ¬(CompactSpace (sp55)) :=
  propLogic49 _ _ _ fact461 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1367 : ¬(LocallyCompactSpace (sp55)) :=
  propLogic49 _ _ _ fact451 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1368 : ¬(PrespectralSpace (sp55)) :=
  propLogic49 _ _ _ fact464 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1369 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic58 _ _ _ fact467 Shared02.fact185 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1370 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic49 _ _ _ fact469 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1371 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic49 _ _ _ fact472 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1372 : ¬(Finite (sp55)) :=
  propLogic49 _ _ _ fact476 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1373 : ¬(Countable (sp55)) :=
  propLogic49 _ _ _ fact479 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1374 : FirstCountableTopology (sp55) :=
  propLogic58 _ _ _ fact482 Shared02.fact193 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1375 : SecondCountableTopology (sp55) :=
  propLogic58 _ _ _ fact481 Shared02.fact196 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1376 : BaireSpace (sp55) :=
  propLogic58 _ _ _ fact1083 Shared02.fact182 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1377 : T0Space (sp55) :=
  propLogic58 _ _ _ fact486 Shared02.fact197 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1378 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic40 _ _ fact488 («conditional_rule.closed-extension-t-d» (X := (sp41)))
private theorem fact1379 : ¬(T1Space (sp18)) :=
  have h3449 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3449
  have h3448 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3449
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h3448
  have h3450 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3450
  have h3447 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h3447
  have _h3446 : Nonempty (sp41) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t1» (X := (sp41)))
private theorem fact1380 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have h3456 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3456
  have h3455 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3456
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h3455
  have h3457 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3457
  have h3454 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h3454
  have _h3453 : Nonempty (sp41) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp41)))
private theorem fact1381 : ¬(T2Space (sp18)) :=
  have h3463 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3463
  have h3462 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3463
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h3462
  have h3464 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3464
  have h3461 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h3461
  have _h3460 : Nonempty (sp41) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t2» (X := (sp41)))
private theorem fact1382 : TopologyByExample.DSpace (sp18) :=
  propLogic37 _ _ fact493 («conditional_rule.closed-extension-d-space» (X := (sp41)))
private theorem fact1383 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic40 _ _ fact494 («conditional_rule.closed-extension-well-filtered» (X := (sp41)))
private theorem fact1384 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic40 _ _ fact495 («conditional_rule.closed-extension-sober» (X := (sp41)))
private theorem fact1385 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic62 _ _ fact496 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp41)))
private theorem fact1386 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic63 _ _ _ fact497 («conditional_rule.closed-extension-scott» (X := (sp41)))
private theorem fact1387 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic40 _ _ fact498 («conditional_rule.closed-extension-b-space» (X := (sp41)))
private theorem fact1388 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic40 _ _ fact499 («conditional_rule.closed-extension-c-space» (X := (sp41)))
private theorem fact1389 : ¬(TopologyByExample.CoreCompactSpace (sp18)) :=
  propLogic40 _ _ fact500 («conditional_rule.closed-extension-core-compact» (X := (sp41)))
private theorem fact1390 : ¬(CompactSpace (sp18)) :=
  propLogic40 _ _ fact501 («conditional_rule.closed-extension-compact» (X := (sp41)))
private theorem fact1391 : ¬(LocallyCompactSpace (sp18)) :=
  propLogic40 _ _ fact502 («conditional_rule.closed-extension-locally-compact» (X := (sp41)))
private theorem fact1392 : ¬(PrespectralSpace (sp18)) :=
  propLogic40 _ _ fact503 («conditional_rule.closed-extension-compact-open-basis» (X := (sp41)))
private theorem fact1393 : TopologyByExample.CoherentSpace (sp18) :=
  propLogic37 _ _ fact506 («conditional_rule.closed-extension-coherent» (X := (sp41)))
private theorem fact1394 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic40 _ _ fact507 («conditional_rule.closed-extension-noetherian» (X := (sp41)))
private theorem fact1395 : ¬(ZeroDimensionalSpace (sp18)) :=
  have h3496 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3496
  have h3495 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3496
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h3495
  have h3497 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3497
  have h3494 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h3494
  have _h3493 : Nonempty (sp41) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp41)))
private theorem fact1396 : ¬(Finite (sp18)) :=
  propLogic40 _ _ fact509 («conditional_rule.closed-extension-finite» (X := (sp41)))
private theorem fact1397 : ¬(Countable (sp18)) :=
  propLogic40 _ _ fact510 («conditional_rule.closed-extension-countable» (X := (sp41)))
private theorem fact1398 : FirstCountableTopology (sp18) :=
  propLogic37 _ _ fact511 («conditional_rule.closed-extension-first-countable» (X := (sp41)))
private theorem fact1399 : SecondCountableTopology (sp18) :=
  propLogic37 _ _ fact512 («conditional_rule.closed-extension-second-countable» (X := (sp41)))
private theorem fact1400 : BaireSpace (sp18) :=
  propLogic42 _ («conditional_rule.closed-extension-baire» (X := (sp41)))
private theorem fact1401 : T0Space (sp18) :=
  propLogic37 _ _ fact514 («conditional_rule.closed-extension-t0» (X := (sp41)))
private theorem fact1402 : TopologyByExample.TDSpace (sp45) :=
  propLogic37 _ _ fact551 («conditional_rule.closed-extension-t-d» (X := (sp64)))
private theorem fact1403 : ¬(T1Space (sp45)) :=
  have h3516 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3516
  have h3515 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3516
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h3515
  have _h3514 : Nonempty (sp64) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t1» (X := (sp64)))
private theorem fact1404 : ¬(TopologyByExample.KCSpace (sp45)) :=
  have h3521 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3521
  have h3520 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3521
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h3520
  have _h3519 : Nonempty (sp64) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp64)))
private theorem fact1405 : ¬(T2Space (sp45)) :=
  have h3526 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3526
  have h3525 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3526
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h3525
  have _h3524 : Nonempty (sp64) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t2» (X := (sp64)))
private theorem fact1406 : TopologyByExample.DSpace (sp45) :=
  propLogic37 _ _ fact555 («conditional_rule.closed-extension-d-space» (X := (sp64)))
private theorem fact1407 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic40 _ _ fact556 («conditional_rule.closed-extension-well-filtered» (X := (sp64)))
private theorem fact1408 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic40 _ _ fact557 («conditional_rule.closed-extension-sober» (X := (sp64)))
private theorem fact1409 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic62 _ _ fact558 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp64)))
private theorem fact1410 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic63 _ _ _ fact559 («conditional_rule.closed-extension-scott» (X := (sp64)))
private theorem fact1411 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic40 _ _ fact560 («conditional_rule.closed-extension-b-space» (X := (sp64)))
private theorem fact1412 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic40 _ _ fact561 («conditional_rule.closed-extension-c-space» (X := (sp64)))
private theorem fact1413 : ¬(TopologyByExample.CoreCompactSpace (sp45)) :=
  propLogic40 _ _ fact562 («conditional_rule.closed-extension-core-compact» (X := (sp64)))
private theorem fact1414 : ¬(CompactSpace (sp45)) :=
  propLogic40 _ _ fact563 («conditional_rule.closed-extension-compact» (X := (sp64)))
private theorem fact1415 : ¬(LocallyCompactSpace (sp45)) :=
  propLogic40 _ _ fact564 («conditional_rule.closed-extension-locally-compact» (X := (sp64)))
private theorem fact1416 : ¬(PrespectralSpace (sp45)) :=
  propLogic40 _ _ fact565 («conditional_rule.closed-extension-compact-open-basis» (X := (sp64)))
private theorem fact1417 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic37 _ _ fact566 («conditional_rule.closed-extension-coherent» (X := (sp64)))
private theorem fact1418 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic40 _ _ fact567 («conditional_rule.closed-extension-noetherian» (X := (sp64)))
private theorem fact1419 : ¬(ZeroDimensionalSpace (sp45)) :=
  have h3557 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3557
  have h3556 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3557
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h3556
  have _h3555 : Nonempty (sp64) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp64)))
private theorem fact1420 : ¬(Finite (sp45)) :=
  propLogic40 _ _ fact569 («conditional_rule.closed-extension-finite» (X := (sp64)))
private theorem fact1421 : ¬(Countable (sp45)) :=
  propLogic40 _ _ fact570 («conditional_rule.closed-extension-countable» (X := (sp64)))
private theorem fact1422 : FirstCountableTopology (sp45) :=
  propLogic37 _ _ fact571 («conditional_rule.closed-extension-first-countable» (X := (sp64)))
private theorem fact1423 : SecondCountableTopology (sp45) :=
  propLogic37 _ _ fact572 («conditional_rule.closed-extension-second-countable» (X := (sp64)))
private theorem fact1424 : BaireSpace (sp45) :=
  propLogic42 _ («conditional_rule.closed-extension-baire» (X := (sp64)))
private theorem fact1425 : T0Space (sp45) :=
  propLogic37 _ _ fact574 («conditional_rule.closed-extension-t0» (X := (sp64)))
private theorem fact1426 : ¬(TopologyByExample.TDSpace (sp58)) :=
  propLogic51 _ _ _ Shared01.fact193 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1427 : ¬(T1Space (sp58)) :=
  propLogic51 _ _ _ Shared01.fact213 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1428 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic51 _ _ _ Shared01.fact211 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1429 : ¬(T2Space (sp58)) :=
  propLogic51 _ _ _ Shared01.fact214 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1430 : TopologyByExample.DSpace (sp58) :=
  propLogic58 _ _ _ fact492 Shared01.fact198 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1431 : TopologyByExample.WellFilteredSpace (sp58) :=
  propLogic58 _ _ _ fact1098 Shared01.fact200 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1432 : TopologyByExample.SoberSpace (sp58) :=
  propLogic58 _ _ _ fact456 Shared01.fact199 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1433 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic49 _ _ _ fact445 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1434 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic49 _ _ _ fact447 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1435 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic49 _ _ _ fact453 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1436 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic49 _ _ _ fact452 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1437 : ¬(TopologyByExample.CoreCompactSpace (sp58)) :=
  propLogic49 _ _ _ fact457 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1438 : ¬(CompactSpace (sp58)) :=
  propLogic49 _ _ _ fact461 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1439 : ¬(LocallyCompactSpace (sp58)) :=
  propLogic49 _ _ _ fact451 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1440 : ¬(PrespectralSpace (sp58)) :=
  propLogic49 _ _ _ fact464 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1441 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic58 _ _ _ fact467 Shared01.fact203 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1442 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic49 _ _ _ fact469 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1443 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic49 _ _ _ fact472 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1444 : ¬(Finite (sp58)) :=
  propLogic49 _ _ _ fact476 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1445 : ¬(Countable (sp58)) :=
  propLogic49 _ _ _ fact479 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1446 : FirstCountableTopology (sp58) :=
  propLogic58 _ _ _ fact482 Shared01.fact210 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1447 : SecondCountableTopology (sp58) :=
  propLogic58 _ _ _ fact481 Shared01.fact209 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1448 : BaireSpace (sp58) :=
  propLogic58 _ _ _ fact1083 Shared01.fact201 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1449 : T0Space (sp58) :=
  propLogic58 _ _ _ fact486 Shared01.fact192 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1450 : TopologyByExample.TDSpace (sp31) :=
  propLogic37 _ _ fact1354 («conditional_rule.open-extension-t-d» (X := (sp55)))
private theorem fact1451 : ¬(T1Space (sp31)) :=
  have h3623 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := inferInstance
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h3623
  have _h3622 : Nonempty (sp55) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-t1» (X := (sp55)))
private theorem fact1452 : ¬(TopologyByExample.KCSpace (sp31)) :=
  have h3627 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := inferInstance
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h3627
  have _h3626 : Nonempty (sp55) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-kc-space» (X := (sp55)))
private theorem fact1453 : ¬(T2Space (sp31)) :=
  have h3631 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := inferInstance
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h3631
  have _h3630 : Nonempty (sp55) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-t2» (X := (sp55)))
private theorem fact1454 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic40 _ _ fact1358 («conditional_rule.open-extension-d-space» (X := (sp55)))
private theorem fact1455 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic40 _ _ fact1359 («conditional_rule.open-extension-well-filtered» (X := (sp55)))
private theorem fact1456 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic40 _ _ fact1360 («conditional_rule.open-extension-sober» (X := (sp55)))
private theorem fact1457 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic40 _ _ fact1361 («conditional_rule.open-extension-alexandrov» (X := (sp55)))
private theorem fact1458 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic40 _ _ fact1362 («conditional_rule.open-extension-scott» (X := (sp55)))
private theorem fact1459 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic40 _ _ fact1363 («conditional_rule.open-extension-b-space» (X := (sp55)))
private theorem fact1460 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic40 _ _ fact1364 («conditional_rule.open-extension-c-space» (X := (sp55)))
private theorem fact1461 : ¬(TopologyByExample.CoreCompactSpace (sp31)) :=
  propLogic40 _ _ fact1365 («conditional_rule.open-extension-core-compact» (X := (sp55)))
private theorem fact1462 : CompactSpace (sp31) :=
  propLogic42 _ («conditional_rule.open-extension-compact» (X := (sp55)))
private theorem fact1463 : ¬(LocallyCompactSpace (sp31)) :=
  propLogic40 _ _ fact1367 («conditional_rule.open-extension-locally-compact» (X := (sp55)))
private theorem fact1464 : ¬(PrespectralSpace (sp31)) :=
  propLogic40 _ _ fact1368 («conditional_rule.open-extension-compact-open-basis» (X := (sp55)))
private theorem fact1465 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic37 _ _ fact1369 («conditional_rule.open-extension-coherent» (X := (sp55)))
private theorem fact1466 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic40 _ _ fact1370 («conditional_rule.open-extension-noetherian» (X := (sp55)))
private theorem fact1467 : ¬(ZeroDimensionalSpace (sp31)) :=
  have h3661 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := inferInstance
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h3661
  have _h3660 : Nonempty (sp55) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp55)))
private theorem fact1468 : ¬(Finite (sp31)) :=
  propLogic40 _ _ fact1372 («conditional_rule.open-extension-finite» (X := (sp55)))
private theorem fact1469 : ¬(Countable (sp31)) :=
  propLogic40 _ _ fact1373 («conditional_rule.open-extension-countable» (X := (sp55)))
private theorem fact1470 : FirstCountableTopology (sp31) :=
  propLogic37 _ _ fact1374 («conditional_rule.open-extension-first-countable» (X := (sp55)))
private theorem fact1471 : SecondCountableTopology (sp31) :=
  propLogic37 _ _ fact1375 («conditional_rule.open-extension-second-countable» (X := (sp55)))
private theorem fact1472 : BaireSpace (sp31) :=
  propLogic37 _ _ fact1376 («conditional_rule.open-extension-baire» (X := (sp55)))
private theorem fact1473 : T0Space (sp31) :=
  propLogic37 _ _ fact1377 («conditional_rule.open-extension-t0» (X := (sp55)))
private theorem fact1474 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic66 _ _ fact599 («conditional_rule.closed-extension-t-d» (X := (sp20)))
private theorem fact1475 : ¬(T1Space (sp4)) :=
  propLogic2 _ _ fact1474 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp4)))
private theorem fact1476 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic66 _ _ fact604 («conditional_rule.closed-extension-well-filtered» (X := (sp20)))
private theorem fact1477 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic5 _ _ fact1476 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp4)))
private theorem fact1478 : TopologyByExample.PathPreconnectedSpace (sp4) :=
  propLogic42 _ («conditional_rule.closed-extension-path-connected» (X := (sp20)))
private theorem fact1479 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp20)) :=
  have h3691 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3691
  have h3690 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3691
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h3690
  have h3692 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3692
  have h3689 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h3689
  have _h3688 : Nonempty (sp41) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp41)))
private theorem fact1480 : ¬(TopologyByExample.ArcConnectedSpace (sp4)) :=
  propLogic45 _ _ fact1479 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp20)))
private theorem fact1481 : ¬(T2Space (sp4)) :=
  propLogic14 _ _ _ fact1478 fact1480 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp4)))
private theorem fact1482 : TopologyByExample.DSpace (sp4) :=
  propLogic67 _ _ fact603 («conditional_rule.closed-extension-d-space» (X := (sp20)))
private theorem fact1483 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic66 _ _ fact605 («conditional_rule.closed-extension-sober» (X := (sp20)))
private theorem fact1484 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic45 _ _ fact606 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp20)))
private theorem fact1485 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic68 _ _ _ fact607 («conditional_rule.closed-extension-scott» (X := (sp20)))
private theorem fact1486 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic66 _ _ fact608 («conditional_rule.closed-extension-b-space» (X := (sp20)))
private theorem fact1487 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic66 _ _ fact609 («conditional_rule.closed-extension-c-space» (X := (sp20)))
private theorem fact1488 : ¬(TopologyByExample.CoreCompactSpace (sp4)) :=
  propLogic66 _ _ fact610 («conditional_rule.closed-extension-core-compact» (X := (sp20)))
private theorem fact1489 : CompactSpace (sp4) :=
  propLogic67 _ _ fact611 («conditional_rule.closed-extension-compact» (X := (sp20)))
private theorem fact1490 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic66 _ _ fact612 («conditional_rule.closed-extension-locally-compact» (X := (sp20)))
private theorem fact1491 : ¬(PrespectralSpace (sp4)) :=
  propLogic66 _ _ fact613 («conditional_rule.closed-extension-compact-open-basis» (X := (sp20)))
private theorem fact1492 : TopologyByExample.CoherentSpace (sp4) :=
  propLogic67 _ _ fact614 («conditional_rule.closed-extension-coherent» (X := (sp20)))
private theorem fact1493 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic66 _ _ fact615 («conditional_rule.closed-extension-noetherian» (X := (sp20)))
private theorem fact1494 : LocallyPathConnectedSpace (sp4) :=
  propLogic42 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp20)))
private theorem fact1495 : LocallyConnectedSpace (sp4) :=
  propLogic4 _ _ fact1494 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp4)))
private theorem fact1496 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic8 _ _ _ fact1495 fact1484 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (sp4)))
private theorem fact1497 : ¬(Finite (sp4)) :=
  propLogic66 _ _ fact617 («conditional_rule.closed-extension-finite» (X := (sp20)))
private theorem fact1498 : ¬(Countable (sp4)) :=
  propLogic66 _ _ fact618 («conditional_rule.closed-extension-countable» (X := (sp20)))
private theorem fact1499 : FirstCountableTopology (sp4) :=
  propLogic67 _ _ fact619 («conditional_rule.closed-extension-first-countable» (X := (sp20)))
private theorem fact1500 : SecondCountableTopology (sp4) :=
  propLogic67 _ _ fact620 («conditional_rule.closed-extension-second-countable» (X := (sp20)))
private theorem fact1501 : BaireSpace (sp4) :=
  propLogic42 _ («conditional_rule.closed-extension-baire» (X := (sp20)))
private theorem fact1502 : T0Space (sp4) :=
  propLogic67 _ _ fact622 («conditional_rule.closed-extension-t0» (X := (sp20)))
private theorem fact1503 : TopologyByExample.TDSpace (sp22) :=
  propLogic67 _ _ fact623 («conditional_rule.closed-extension-t-d» (X := (sp47)))
private theorem fact1504 : TopologyByExample.PathPreconnectedSpace (sp22) :=
  propLogic42 _ («conditional_rule.closed-extension-path-connected» (X := (sp47)))
private theorem fact1505 : PreconnectedSpace (sp22) :=
  propLogic4 _ _ fact1504 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp22)))
private theorem fact1506 : TopologyByExample.HasIsolatedPoint (sp22) :=
  propLogic42 _ («conditional_rule.closed-extension-isolated-point» (X := (sp47)))
private theorem fact1507 : PreconnectedSpace (sp47) :=
  propLogic42 _ («conditional_rule.open-extension-connected» (X := (sp64)))
private theorem fact1508 : ¬(TotallyDisconnectedSpace (sp64)) :=
  propLogic41 _ _ _ Shared01.fact99 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact1509 : ¬(TopologyByExample.HasDispersionPoint (sp47)) :=
  propLogic101 _ _ fact1508 («conditional_rule.open-extension-dispersion-point» (X := (sp64)))
private theorem fact1510 : ¬(CompletelyNormalSpace (sp64)) :=
  propLogic41 _ _ _ Shared01.fact87 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact1511 : ¬(CompletelyNormalSpace (sp47)) :=
  propLogic40 _ _ fact1510 («conditional_rule.open-extension-completely-normal» (X := (sp64)))
private theorem fact1512 : ¬(TopologyByExample.BiconnectedSpace (sp47)) :=
  propLogic103 _ _ _ _ fact624 fact1509 fact1511 (fun h1 _ h3 ↦ «conditional_rule.not-t1-biconnected-not-dispersion-implies-completely-normal» (X := (sp47)) (h1 := h1) (h3 := h3))
private theorem fact1513 : ¬(TopologyByExample.BiconnectedSpace (sp22)) :=
  propLogic104 _ _ _ fact1507 fact1512 («conditional_rule.closed-extension-biconnected-reflection» (X := (sp47)))
private theorem fact1514 : ¬(Subsingleton (sp22)) :=
  propLogic2 _ _ fact1513 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (sp22)))
private theorem fact1515 : ¬(T1Space (sp22)) :=
  propLogic24 _ _ _ _ fact1505 fact1506 fact1514 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp22)))
private theorem fact1516 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic66 _ _ fact628 («conditional_rule.closed-extension-well-filtered» (X := (sp47)))
private theorem fact1517 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic5 _ _ fact1516 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp22)))
private theorem fact1518 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp47)) :=
  have h3773 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3773
  have h3772 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3773
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h3772
  have _h3771 : Nonempty (sp64) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp64)))
private theorem fact1519 : ¬(TopologyByExample.ArcConnectedSpace (sp22)) :=
  propLogic45 _ _ fact1518 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp47)))
private theorem fact1520 : ¬(T2Space (sp22)) :=
  propLogic14 _ _ _ fact1504 fact1519 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp22)))
private theorem fact1521 : TopologyByExample.DSpace (sp22) :=
  propLogic67 _ _ fact627 («conditional_rule.closed-extension-d-space» (X := (sp47)))
private theorem fact1522 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic66 _ _ fact629 («conditional_rule.closed-extension-sober» (X := (sp47)))
private theorem fact1523 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic45 _ _ fact630 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp47)))
private theorem fact1524 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic68 _ _ _ fact631 («conditional_rule.closed-extension-scott» (X := (sp47)))
private theorem fact1525 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic66 _ _ fact632 («conditional_rule.closed-extension-b-space» (X := (sp47)))
private theorem fact1526 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic66 _ _ fact633 («conditional_rule.closed-extension-c-space» (X := (sp47)))
private theorem fact1527 : ¬(TopologyByExample.CoreCompactSpace (sp22)) :=
  propLogic66 _ _ fact634 («conditional_rule.closed-extension-core-compact» (X := (sp47)))
private theorem fact1528 : CompactSpace (sp22) :=
  propLogic67 _ _ fact635 («conditional_rule.closed-extension-compact» (X := (sp47)))
private theorem fact1529 : ¬(LocallyCompactSpace (sp22)) :=
  propLogic66 _ _ fact636 («conditional_rule.closed-extension-locally-compact» (X := (sp47)))
private theorem fact1530 : ¬(PrespectralSpace (sp22)) :=
  propLogic66 _ _ fact637 («conditional_rule.closed-extension-compact-open-basis» (X := (sp47)))
private theorem fact1531 : TopologyByExample.CoherentSpace (sp22) :=
  propLogic67 _ _ fact638 («conditional_rule.closed-extension-coherent» (X := (sp47)))
private theorem fact1532 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic66 _ _ fact639 («conditional_rule.closed-extension-noetherian» (X := (sp47)))
private theorem fact1533 : LocallyPathConnectedSpace (sp22) :=
  propLogic42 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp47)))
private theorem fact1534 : LocallyConnectedSpace (sp22) :=
  propLogic4 _ _ fact1533 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp22)))
private theorem fact1535 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic8 _ _ _ fact1534 fact1523 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (sp22)))
private theorem fact1536 : ¬(Finite (sp22)) :=
  propLogic66 _ _ fact641 («conditional_rule.closed-extension-finite» (X := (sp47)))
private theorem fact1537 : ¬(Countable (sp22)) :=
  propLogic66 _ _ fact642 («conditional_rule.closed-extension-countable» (X := (sp47)))
private theorem fact1538 : FirstCountableTopology (sp22) :=
  propLogic67 _ _ fact643 («conditional_rule.closed-extension-first-countable» (X := (sp47)))
private theorem fact1539 : SecondCountableTopology (sp22) :=
  propLogic67 _ _ fact644 («conditional_rule.closed-extension-second-countable» (X := (sp47)))
private theorem fact1540 : BaireSpace (sp22) :=
  propLogic42 _ («conditional_rule.closed-extension-baire» (X := (sp47)))
private theorem fact1541 : T0Space (sp22) :=
  propLogic67 _ _ fact646 («conditional_rule.closed-extension-t0» (X := (sp47)))
private theorem fact1542 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic40 _ _ fact1426 («conditional_rule.open-extension-t-d» (X := (sp58)))
private theorem fact1543 : ¬(T1Space (sp37)) :=
  have h3823 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3823
  have _h3822 : Nonempty (sp58) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-t1» (X := (sp58)))
private theorem fact1544 : ¬(TopologyByExample.KCSpace (sp37)) :=
  have h3827 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3827
  have _h3826 : Nonempty (sp58) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-kc-space» (X := (sp58)))
private theorem fact1545 : ¬(T2Space (sp37)) :=
  have h3831 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3831
  have _h3830 : Nonempty (sp58) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-t2» (X := (sp58)))
private theorem fact1546 : TopologyByExample.DSpace (sp37) :=
  propLogic37 _ _ fact1430 («conditional_rule.open-extension-d-space» (X := (sp58)))
private theorem fact1547 : TopologyByExample.WellFilteredSpace (sp37) :=
  propLogic37 _ _ fact1431 («conditional_rule.open-extension-well-filtered» (X := (sp58)))
private theorem fact1548 : TopologyByExample.SoberSpace (sp37) :=
  propLogic37 _ _ fact1432 («conditional_rule.open-extension-sober» (X := (sp58)))
private theorem fact1549 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic40 _ _ fact1433 («conditional_rule.open-extension-alexandrov» (X := (sp58)))
private theorem fact1550 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic40 _ _ fact1434 («conditional_rule.open-extension-scott» (X := (sp58)))
private theorem fact1551 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic40 _ _ fact1435 («conditional_rule.open-extension-b-space» (X := (sp58)))
private theorem fact1552 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic40 _ _ fact1436 («conditional_rule.open-extension-c-space» (X := (sp58)))
private theorem fact1553 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic40 _ _ fact1437 («conditional_rule.open-extension-core-compact» (X := (sp58)))
private theorem fact1554 : CompactSpace (sp37) :=
  propLogic42 _ («conditional_rule.open-extension-compact» (X := (sp58)))
private theorem fact1555 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic40 _ _ fact1439 («conditional_rule.open-extension-locally-compact» (X := (sp58)))
private theorem fact1556 : ¬(PrespectralSpace (sp37)) :=
  propLogic40 _ _ fact1440 («conditional_rule.open-extension-compact-open-basis» (X := (sp58)))
private theorem fact1557 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic37 _ _ fact1441 («conditional_rule.open-extension-coherent» (X := (sp58)))
private theorem fact1558 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic40 _ _ fact1442 («conditional_rule.open-extension-noetherian» (X := (sp58)))
private theorem fact1559 : ¬(ZeroDimensionalSpace (sp37)) :=
  have h3861 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3861
  have _h3860 : Nonempty (sp58) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp58)))
private theorem fact1560 : ¬(Finite (sp37)) :=
  propLogic40 _ _ fact1444 («conditional_rule.open-extension-finite» (X := (sp58)))
private theorem fact1561 : ¬(Countable (sp37)) :=
  propLogic40 _ _ fact1445 («conditional_rule.open-extension-countable» (X := (sp58)))
private theorem fact1562 : FirstCountableTopology (sp37) :=
  propLogic37 _ _ fact1446 («conditional_rule.open-extension-first-countable» (X := (sp58)))
private theorem fact1563 : SecondCountableTopology (sp37) :=
  propLogic37 _ _ fact1447 («conditional_rule.open-extension-second-countable» (X := (sp58)))
private theorem fact1564 : BaireSpace (sp37) :=
  propLogic37 _ _ fact1448 («conditional_rule.open-extension-baire» (X := (sp58)))
private theorem fact1565 : T0Space (sp37) :=
  propLogic37 _ _ fact1449 («conditional_rule.open-extension-t0» (X := (sp58)))
private theorem fact1566 : TopologyByExample.TDSpace (sp62) :=
  propLogic37 _ _ fact435 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.KTopology)))
private theorem fact1567 : TopologyByExample.UltraconnectedSpace (sp62) :=
  propLogic42 _ («conditional_rule.open-extension-ultraconnected» (X := (TopologyByExample.KTopology)))
private theorem fact1568 : ¬(LocallyPathConnectedSpace (sp62)) :=
  propLogic40 _ _ fact444 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.KTopology)))
private theorem fact1569 : ¬(IndiscreteTopology (sp62)) :=
  propLogic5 _ _ fact1568 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (sp62)))
private theorem fact1570 : ¬(R0Space (sp62)) :=
  propLogic11 _ _ _ fact1567 fact1569 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (sp62)))
private theorem fact1571 : ¬(T1Space (sp62)) :=
  propLogic2 _ _ fact1570 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (sp62)))
private theorem fact1572 : FirstCountableTopology (sp62) :=
  propLogic37 _ _ fact482 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.KTopology)))
private theorem fact1573 : WeaklyLocallyCompactSpace (sp62) :=
  propLogic42 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.KTopology)))
private theorem fact1574 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_semiregularSpace
private theorem fact1575 : ¬(TopologyByExample.SemiregularSpace (sp62)) :=
  propLogic62 _ _ fact1574 («conditional_rule.open-extension-semiregular-subspace» (X := (TopologyByExample.KTopology)))
private theorem fact1576 : ¬(RegularSpace (sp62)) :=
  propLogic5 _ _ fact1575 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (sp62)))
private theorem fact1577 : ¬(T2Space (sp62)) :=
  propLogic30 _ _ _ fact1573 fact1576 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (sp62)))
private theorem fact1578 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp62)) :=
  propLogic17 _ _ _ fact1572 fact1577 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (sp62)))
private theorem fact1579 : ¬(TopologyByExample.KCSpace (sp62)) :=
  propLogic5 _ _ fact1578 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp62)))
private theorem fact1580 : TopologyByExample.DSpace (sp62) :=
  propLogic37 _ _ fact492 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.KTopology)))
private theorem fact1581 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic37 _ _ fact1098 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.KTopology)))
private theorem fact1582 : TopologyByExample.SoberSpace (sp62) :=
  propLogic37 _ _ fact456 («conditional_rule.open-extension-sober» (X := (TopologyByExample.KTopology)))
private theorem fact1583 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic40 _ _ fact445 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.KTopology)))
private theorem fact1584 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic40 _ _ fact447 («conditional_rule.open-extension-scott» (X := (TopologyByExample.KTopology)))
private theorem fact1585 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic40 _ _ fact453 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.KTopology)))
private theorem fact1586 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic40 _ _ fact452 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.KTopology)))
private theorem fact1587 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  propLogic40 _ _ fact457 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.KTopology)))
private theorem fact1588 : CompactSpace (sp62) :=
  propLogic42 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.KTopology)))
private theorem fact1589 : ¬(LocallyCompactSpace (sp62)) :=
  propLogic40 _ _ fact451 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.KTopology)))
private theorem fact1590 : ¬(PrespectralSpace (sp62)) :=
  propLogic40 _ _ fact464 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.KTopology)))
private theorem fact1591 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic37 _ _ fact467 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.KTopology)))
private theorem fact1592 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic40 _ _ fact469 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.KTopology)))
private theorem fact1593 : PreconnectedSpace (sp62) :=
  propLogic42 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.KTopology)))
private theorem fact1594 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic17 _ _ _ fact1593 fact1569 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp62)))
private theorem fact1595 : ¬(Finite (sp62)) :=
  propLogic40 _ _ fact476 («conditional_rule.open-extension-finite» (X := (TopologyByExample.KTopology)))
private theorem fact1596 : ¬(Countable (sp62)) :=
  propLogic40 _ _ fact479 («conditional_rule.open-extension-countable» (X := (TopologyByExample.KTopology)))
private theorem fact1597 : SecondCountableTopology (sp62) :=
  propLogic37 _ _ fact481 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.KTopology)))
private theorem fact1598 : BaireSpace (sp62) :=
  propLogic37 _ _ fact1083 («conditional_rule.open-extension-baire» (X := (TopologyByExample.KTopology)))
private theorem fact1599 : T0Space (sp62) :=
  propLogic37 _ _ fact486 («conditional_rule.open-extension-t0» (X := (TopologyByExample.KTopology)))
private theorem fact1600 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic40 _ _ fact665 («conditional_rule.closed-extension-t-d» (X := (sp14)))
private theorem fact1601 : ¬(T1Space (sp1)) :=
  have h3945 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3945
  have _h3944 : Nonempty (sp14) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t1» (X := (sp14)))
private theorem fact1602 : ¬(TopologyByExample.KCSpace (sp1)) :=
  have h3949 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3949
  have _h3948 : Nonempty (sp14) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp14)))
private theorem fact1603 : ¬(T2Space (sp1)) :=
  have h3953 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3953
  have _h3952 : Nonempty (sp14) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t2» (X := (sp14)))
private theorem fact1604 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic40 _ _ fact671 («conditional_rule.closed-extension-d-space» (X := (sp14)))
private theorem fact1605 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic40 _ _ fact674 («conditional_rule.closed-extension-well-filtered» (X := (sp14)))
private theorem fact1606 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic40 _ _ fact677 («conditional_rule.closed-extension-sober» (X := (sp14)))
private theorem fact1607 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic62 _ _ fact678 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp14)))
private theorem fact1608 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic63 _ _ _ fact681 («conditional_rule.closed-extension-scott» (X := (sp14)))
private theorem fact1609 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic40 _ _ fact684 («conditional_rule.closed-extension-b-space» (X := (sp14)))
private theorem fact1610 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic40 _ _ fact687 («conditional_rule.closed-extension-c-space» (X := (sp14)))
private theorem fact1611 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic37 _ _ fact690 («conditional_rule.closed-extension-core-compact» (X := (sp14)))
private theorem fact1612 : ¬(CompactSpace (sp1)) :=
  propLogic40 _ _ fact692 («conditional_rule.closed-extension-compact» (X := (sp14)))
private theorem fact1613 : LocallyCompactSpace (sp1) :=
  propLogic37 _ _ fact695 («conditional_rule.closed-extension-locally-compact» (X := (sp14)))
private theorem fact1614 : PrespectralSpace (sp1) :=
  propLogic37 _ _ fact698 («conditional_rule.closed-extension-compact-open-basis» (X := (sp14)))
private theorem fact1615 : TopologyByExample.CoherentSpace (sp1) :=
  propLogic37 _ _ fact702 («conditional_rule.closed-extension-coherent» (X := (sp14)))
private theorem fact1616 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic40 _ _ fact704 («conditional_rule.closed-extension-noetherian» (X := (sp14)))
private theorem fact1617 : ¬(ZeroDimensionalSpace (sp1)) :=
  have h3983 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3983
  have _h3982 : Nonempty (sp14) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp14)))
private theorem fact1618 : ¬(Finite (sp1)) :=
  propLogic40 _ _ fact706 («conditional_rule.closed-extension-finite» (X := (sp14)))
private theorem fact1619 : Countable (sp1) :=
  propLogic37 _ _ fact709 («conditional_rule.closed-extension-countable» (X := (sp14)))
private theorem fact1620 : FirstCountableTopology (sp1) :=
  propLogic37 _ _ fact712 («conditional_rule.closed-extension-first-countable» (X := (sp14)))
private theorem fact1621 : SecondCountableTopology (sp1) :=
  propLogic37 _ _ fact715 («conditional_rule.closed-extension-second-countable» (X := (sp14)))
private theorem fact1622 : BaireSpace (sp1) :=
  propLogic42 _ («conditional_rule.closed-extension-baire» (X := (sp14)))
private theorem fact1623 : T0Space (sp1) :=
  propLogic37 _ _ fact721 («conditional_rule.closed-extension-t0» (X := (sp14)))
private theorem fact1624 : TopologyByExample.TDSpace (sp17) :=
  propLogic37 _ _ fact723 («conditional_rule.closed-extension-t-d» (X := (sp40)))
private theorem fact1625 : ¬(T1Space (sp17)) :=
  have h4001 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h4001
  have _h4000 : Nonempty (sp40) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t1» (X := (sp40)))
private theorem fact1626 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have h4005 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h4005
  have _h4004 : Nonempty (sp40) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp40)))
private theorem fact1627 : ¬(T2Space (sp17)) :=
  have h4009 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h4009
  have _h4008 : Nonempty (sp40) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t2» (X := (sp40)))
private theorem fact1628 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic40 _ _ fact670 («conditional_rule.closed-extension-d-space» (X := (sp40)))
private theorem fact1629 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic40 _ _ fact673 («conditional_rule.closed-extension-well-filtered» (X := (sp40)))
private theorem fact1630 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic40 _ _ fact676 («conditional_rule.closed-extension-sober» (X := (sp40)))
private theorem fact1631 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic62 _ _ fact728 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp40)))
private theorem fact1632 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic63 _ _ _ fact680 («conditional_rule.closed-extension-scott» (X := (sp40)))
private theorem fact1633 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic40 _ _ fact683 («conditional_rule.closed-extension-b-space» (X := (sp40)))
private theorem fact1634 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic40 _ _ fact686 («conditional_rule.closed-extension-c-space» (X := (sp40)))
private theorem fact1635 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic37 _ _ fact689 («conditional_rule.closed-extension-core-compact» (X := (sp40)))
private theorem fact1636 : ¬(CompactSpace (sp17)) :=
  propLogic40 _ _ fact691 («conditional_rule.closed-extension-compact» (X := (sp40)))
private theorem fact1637 : LocallyCompactSpace (sp17) :=
  propLogic37 _ _ fact694 («conditional_rule.closed-extension-locally-compact» (X := (sp40)))
private theorem fact1638 : PrespectralSpace (sp17) :=
  propLogic37 _ _ fact697 («conditional_rule.closed-extension-compact-open-basis» (X := (sp40)))
private theorem fact1639 : TopologyByExample.CoherentSpace (sp17) :=
  propLogic37 _ _ fact701 («conditional_rule.closed-extension-coherent» (X := (sp40)))
private theorem fact1640 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic40 _ _ fact703 («conditional_rule.closed-extension-noetherian» (X := (sp40)))
private theorem fact1641 : ¬(ZeroDimensionalSpace (sp17)) :=
  have h4039 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h4039
  have _h4038 : Nonempty (sp40) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp40)))
private theorem fact1642 : ¬(Finite (sp17)) :=
  propLogic40 _ _ fact730 («conditional_rule.closed-extension-finite» (X := (sp40)))
private theorem fact1643 : Countable (sp17) :=
  propLogic37 _ _ fact708 («conditional_rule.closed-extension-countable» (X := (sp40)))
private theorem fact1644 : FirstCountableTopology (sp17) :=
  propLogic37 _ _ fact711 («conditional_rule.closed-extension-first-countable» (X := (sp40)))
private theorem fact1645 : SecondCountableTopology (sp17) :=
  propLogic37 _ _ fact714 («conditional_rule.closed-extension-second-countable» (X := (sp40)))
private theorem fact1646 : BaireSpace (sp17) :=
  propLogic42 _ («conditional_rule.closed-extension-baire» (X := (sp40)))
private theorem fact1647 : T0Space (sp17) :=
  propLogic37 _ _ fact720 («conditional_rule.closed-extension-t0» (X := (sp40)))
private theorem fact1648 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic40 _ _ fact731 («conditional_rule.closed-extension-t-d» (X := (sp39)))
private theorem fact1649 : ¬(T1Space (sp15)) :=
  have h4057 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h4057
  have _h4056 : Nonempty (sp39) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t1» (X := (sp39)))
private theorem fact1650 : ¬(TopologyByExample.KCSpace (sp15)) :=
  have h4061 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h4061
  have _h4060 : Nonempty (sp39) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp39)))
private theorem fact1651 : ¬(T2Space (sp15)) :=
  have h4065 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h4065
  have _h4064 : Nonempty (sp39) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t2» (X := (sp39)))
private theorem fact1652 : TopologyByExample.DSpace (sp15) :=
  propLogic37 _ _ fact735 («conditional_rule.closed-extension-d-space» (X := (sp39)))
private theorem fact1653 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic40 _ _ fact736 («conditional_rule.closed-extension-well-filtered» (X := (sp39)))
private theorem fact1654 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic40 _ _ fact737 («conditional_rule.closed-extension-sober» (X := (sp39)))
private theorem fact1655 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic62 _ _ fact738 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp39)))
private theorem fact1656 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic63 _ _ _ fact739 («conditional_rule.closed-extension-scott» (X := (sp39)))
private theorem fact1657 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic40 _ _ fact740 («conditional_rule.closed-extension-b-space» (X := (sp39)))
private theorem fact1658 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic40 _ _ fact741 («conditional_rule.closed-extension-c-space» (X := (sp39)))
private theorem fact1659 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic37 _ _ fact742 («conditional_rule.closed-extension-core-compact» (X := (sp39)))
private theorem fact1660 : ¬(CompactSpace (sp15)) :=
  propLogic40 _ _ fact743 («conditional_rule.closed-extension-compact» (X := (sp39)))
private theorem fact1661 : LocallyCompactSpace (sp15) :=
  propLogic37 _ _ fact744 («conditional_rule.closed-extension-locally-compact» (X := (sp39)))
private theorem fact1662 : PrespectralSpace (sp15) :=
  propLogic37 _ _ fact745 («conditional_rule.closed-extension-compact-open-basis» (X := (sp39)))
private theorem fact1663 : TopologyByExample.CoherentSpace (sp15) :=
  propLogic37 _ _ fact746 («conditional_rule.closed-extension-coherent» (X := (sp39)))
private theorem fact1664 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic40 _ _ fact747 («conditional_rule.closed-extension-noetherian» (X := (sp39)))
private theorem fact1665 : ¬(ZeroDimensionalSpace (sp15)) :=
  have h4095 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h4095
  have _h4094 : Nonempty (sp39) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp39)))
private theorem fact1666 : ¬(Finite (sp15)) :=
  propLogic40 _ _ fact749 («conditional_rule.closed-extension-finite» (X := (sp39)))
private theorem fact1667 : Countable (sp15) :=
  propLogic37 _ _ fact751 («conditional_rule.closed-extension-countable» (X := (sp39)))
private theorem fact1668 : FirstCountableTopology (sp15) :=
  propLogic37 _ _ fact752 («conditional_rule.closed-extension-first-countable» (X := (sp39)))
private theorem fact1669 : SecondCountableTopology (sp15) :=
  propLogic37 _ _ fact753 («conditional_rule.closed-extension-second-countable» (X := (sp39)))
private theorem fact1670 : BaireSpace (sp15) :=
  propLogic42 _ («conditional_rule.closed-extension-baire» (X := (sp39)))
private theorem fact1671 : T0Space (sp15) :=
  propLogic37 _ _ fact755 («conditional_rule.closed-extension-t0» (X := (sp39)))
private theorem fact1672 : TopologyByExample.TDSpace (sp42) :=
  propLogic37 _ _ fact756 («conditional_rule.closed-extension-t-d» (X := (sp63)))
private theorem fact1673 : ¬(T1Space (sp42)) :=
  have h4113 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h4113
  have _h4112 : Nonempty (sp63) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t1» (X := (sp63)))
private theorem fact1674 : ¬(TopologyByExample.KCSpace (sp42)) :=
  have h4117 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h4117
  have _h4116 : Nonempty (sp63) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp63)))
private theorem fact1675 : ¬(T2Space (sp42)) :=
  have h4121 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h4121
  have _h4120 : Nonempty (sp63) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t2» (X := (sp63)))
private theorem fact1676 : TopologyByExample.DSpace (sp42) :=
  propLogic37 _ _ fact760 («conditional_rule.closed-extension-d-space» (X := (sp63)))
private theorem fact1677 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic40 _ _ fact761 («conditional_rule.closed-extension-well-filtered» (X := (sp63)))
private theorem fact1678 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic40 _ _ fact762 («conditional_rule.closed-extension-sober» (X := (sp63)))
private theorem fact1679 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic62 _ _ fact763 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp63)))
private theorem fact1680 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic63 _ _ _ fact764 («conditional_rule.closed-extension-scott» (X := (sp63)))
private theorem fact1681 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic40 _ _ fact765 («conditional_rule.closed-extension-b-space» (X := (sp63)))
private theorem fact1682 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic40 _ _ fact766 («conditional_rule.closed-extension-c-space» (X := (sp63)))
private theorem fact1683 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic37 _ _ fact767 («conditional_rule.closed-extension-core-compact» (X := (sp63)))
private theorem fact1684 : ¬(CompactSpace (sp42)) :=
  propLogic40 _ _ fact768 («conditional_rule.closed-extension-compact» (X := (sp63)))
private theorem fact1685 : LocallyCompactSpace (sp42) :=
  propLogic37 _ _ fact769 («conditional_rule.closed-extension-locally-compact» (X := (sp63)))
private theorem fact1686 : PrespectralSpace (sp42) :=
  propLogic37 _ _ fact770 («conditional_rule.closed-extension-compact-open-basis» (X := (sp63)))
private theorem fact1687 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic37 _ _ fact771 («conditional_rule.closed-extension-coherent» (X := (sp63)))
private theorem fact1688 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic40 _ _ fact772 («conditional_rule.closed-extension-noetherian» (X := (sp63)))
private theorem fact1689 : ¬(ZeroDimensionalSpace (sp42)) :=
  have h4151 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h4151
  have _h4150 : Nonempty (sp63) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp63)))
private theorem fact1690 : ¬(Finite (sp42)) :=
  propLogic40 _ _ fact774 («conditional_rule.closed-extension-finite» (X := (sp63)))
private theorem fact1691 : Countable (sp42) :=
  propLogic37 _ _ fact775 («conditional_rule.closed-extension-countable» (X := (sp63)))
private theorem fact1692 : FirstCountableTopology (sp42) :=
  propLogic37 _ _ fact776 («conditional_rule.closed-extension-first-countable» (X := (sp63)))
private theorem fact1693 : SecondCountableTopology (sp42) :=
  propLogic37 _ _ fact777 («conditional_rule.closed-extension-second-countable» (X := (sp63)))
private theorem fact1694 : BaireSpace (sp42) :=
  propLogic42 _ («conditional_rule.closed-extension-baire» (X := (sp63)))
private theorem fact1695 : T0Space (sp42) :=
  propLogic37 _ _ fact779 («conditional_rule.closed-extension-t0» (X := (sp63)))
private theorem fact1696 : ¬(TopologyByExample.TDSpace (sp53)) :=
  propLogic43 _ _ _ Shared01.fact193 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1697 : ¬(T1Space (sp53)) :=
  propLogic41 _ _ _ Shared03.fact118 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1698 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic41 _ _ _ Shared03.fact106 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1699 : ¬(T2Space (sp53)) :=
  propLogic41 _ _ _ Shared03.fact119 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1700 : TopologyByExample.DSpace (sp53) :=
  propLogic54 _ _ _ Shared01.fact198 Shared03.fact100 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1701 : TopologyByExample.WellFilteredSpace (sp53) :=
  propLogic54 _ _ _ Shared01.fact200 Shared03.fact120 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1702 : TopologyByExample.SoberSpace (sp53) :=
  propLogic54 _ _ _ Shared01.fact199 Shared03.fact113 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1703 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic43 _ _ _ Shared01.fact194 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1704 : TopologyByExample.ScottTopologySpace (sp53) :=
  propLogic54 _ _ _ Shared01.fact212 Shared03.fact111 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1705 : TopologyByExample.BSpace (sp53) :=
  propLogic54 _ _ _ Shared01.fact195 Shared03.fact86 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1706 : TopologyByExample.CSpace (sp53) :=
  propLogic54 _ _ _ Shared01.fact196 Shared03.fact90 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1707 : TopologyByExample.CoreCompactSpace (sp53) :=
  propLogic54 _ _ _ Shared01.fact206 Shared03.fact98 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1708 : ¬(CompactSpace (sp53)) :=
  propLogic41 _ _ _ Shared03.fact94 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1709 : LocallyCompactSpace (sp53) :=
  propLogic54 _ _ _ Shared01.fact197 Shared03.fact97 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1710 : PrespectralSpace (sp53) :=
  propLogic54 _ _ _ Shared01.fact205 Shared03.fact95 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1711 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic54 _ _ _ Shared01.fact203 Shared03.fact91 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1712 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic41 _ _ _ Shared03.fact107 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1713 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic41 _ _ _ Shared03.fact105 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1714 : ¬(Finite (sp53)) :=
  propLogic41 _ _ _ Shared03.fact101 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1715 : Countable (sp53) :=
  propLogic54 _ _ _ Shared01.fact207 Shared03.fact99 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1716 : FirstCountableTopology (sp53) :=
  propLogic54 _ _ _ Shared01.fact210 Shared03.fact102 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1717 : SecondCountableTopology (sp53) :=
  propLogic54 _ _ _ Shared01.fact209 Shared03.fact112 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1718 : BaireSpace (sp53) :=
  propLogic54 _ _ _ Shared01.fact201 Shared03.fact88 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1719 : T0Space (sp53) :=
  propLogic54 _ _ _ Shared01.fact192 Shared03.fact115 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1720 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic66 _ _ fact828 («conditional_rule.closed-extension-t-d» (X := (sp16)))
private theorem fact1721 : ¬(T1Space (sp2)) :=
  propLogic2 _ _ fact1720 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp2)))
private theorem fact1722 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic66 _ _ fact833 («conditional_rule.closed-extension-well-filtered» (X := (sp16)))
private theorem fact1723 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic5 _ _ fact1722 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp2)))
private theorem fact1724 : TopologyByExample.PathPreconnectedSpace (sp2) :=
  propLogic42 _ («conditional_rule.closed-extension-path-connected» (X := (sp16)))
private theorem fact1725 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp16)) :=
  have h4227 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h4227
  have _h4226 : Nonempty (sp39) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp39)))
private theorem fact1726 : ¬(TopologyByExample.ArcConnectedSpace (sp2)) :=
  propLogic45 _ _ fact1725 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp16)))
private theorem fact1727 : ¬(T2Space (sp2)) :=
  propLogic14 _ _ _ fact1724 fact1726 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp2)))
private theorem fact1728 : TopologyByExample.DSpace (sp2) :=
  propLogic67 _ _ fact832 («conditional_rule.closed-extension-d-space» (X := (sp16)))
private theorem fact1729 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic66 _ _ fact834 («conditional_rule.closed-extension-sober» (X := (sp16)))
private theorem fact1730 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic45 _ _ fact835 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp16)))
private theorem fact1731 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic68 _ _ _ fact836 («conditional_rule.closed-extension-scott» (X := (sp16)))
private theorem fact1732 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic66 _ _ fact837 («conditional_rule.closed-extension-b-space» (X := (sp16)))
private theorem fact1733 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic66 _ _ fact838 («conditional_rule.closed-extension-c-space» (X := (sp16)))
private theorem fact1734 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic67 _ _ fact839 («conditional_rule.closed-extension-core-compact» (X := (sp16)))
private theorem fact1735 : CompactSpace (sp2) :=
  propLogic67 _ _ fact840 («conditional_rule.closed-extension-compact» (X := (sp16)))
private theorem fact1736 : LocallyCompactSpace (sp2) :=
  propLogic67 _ _ fact841 («conditional_rule.closed-extension-locally-compact» (X := (sp16)))
private theorem fact1737 : PrespectralSpace (sp2) :=
  propLogic67 _ _ fact842 («conditional_rule.closed-extension-compact-open-basis» (X := (sp16)))
private theorem fact1738 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic67 _ _ fact843 («conditional_rule.closed-extension-coherent» (X := (sp16)))
private theorem fact1739 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic66 _ _ fact844 («conditional_rule.closed-extension-noetherian» (X := (sp16)))
private theorem fact1740 : LocallyPathConnectedSpace (sp2) :=
  propLogic42 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp16)))
private theorem fact1741 : LocallyConnectedSpace (sp2) :=
  propLogic4 _ _ fact1740 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp2)))
private theorem fact1742 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic8 _ _ _ fact1741 fact1730 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (sp2)))
private theorem fact1743 : ¬(Finite (sp2)) :=
  propLogic66 _ _ fact846 («conditional_rule.closed-extension-finite» (X := (sp16)))
private theorem fact1744 : Countable (sp2) :=
  propLogic67 _ _ fact847 («conditional_rule.closed-extension-countable» (X := (sp16)))
private theorem fact1745 : FirstCountableTopology (sp2) :=
  propLogic67 _ _ fact848 («conditional_rule.closed-extension-first-countable» (X := (sp16)))
private theorem fact1746 : SecondCountableTopology (sp2) :=
  propLogic67 _ _ fact849 («conditional_rule.closed-extension-second-countable» (X := (sp16)))
private theorem fact1747 : BaireSpace (sp2) :=
  propLogic42 _ («conditional_rule.closed-extension-baire» (X := (sp16)))
private theorem fact1748 : T0Space (sp2) :=
  propLogic67 _ _ fact851 («conditional_rule.closed-extension-t0» (X := (sp16)))
private theorem fact1749 : TopologyByExample.TDSpace (sp21) :=
  propLogic67 _ _ fact852 («conditional_rule.closed-extension-t-d» (X := (sp44)))
private theorem fact1750 : TopologyByExample.PathPreconnectedSpace (sp21) :=
  propLogic42 _ («conditional_rule.closed-extension-path-connected» (X := (sp44)))
private theorem fact1751 : PreconnectedSpace (sp21) :=
  propLogic4 _ _ fact1750 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp21)))
private theorem fact1752 : TopologyByExample.HasIsolatedPoint (sp21) :=
  propLogic42 _ («conditional_rule.closed-extension-isolated-point» (X := (sp44)))
private theorem fact1753 : PreconnectedSpace (sp44) :=
  propLogic42 _ («conditional_rule.open-extension-connected» (X := (sp63)))
private theorem fact1754 : ¬(TotallyDisconnectedSpace (sp63)) :=
  propLogic41 _ _ _ Shared01.fact99 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact1755 : ¬(TopologyByExample.HasDispersionPoint (sp44)) :=
  propLogic101 _ _ fact1754 («conditional_rule.open-extension-dispersion-point» (X := (sp63)))
private theorem fact1756 : ¬(CompletelyNormalSpace (sp63)) :=
  propLogic41 _ _ _ Shared01.fact87 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact1757 : ¬(CompletelyNormalSpace (sp44)) :=
  propLogic40 _ _ fact1756 («conditional_rule.open-extension-completely-normal» (X := (sp63)))
private theorem fact1758 : ¬(TopologyByExample.BiconnectedSpace (sp44)) :=
  propLogic103 _ _ _ _ fact853 fact1755 fact1757 (fun h1 _ h3 ↦ «conditional_rule.not-t1-biconnected-not-dispersion-implies-completely-normal» (X := (sp44)) (h1 := h1) (h3 := h3))
private theorem fact1759 : ¬(TopologyByExample.BiconnectedSpace (sp21)) :=
  propLogic104 _ _ _ fact1753 fact1758 («conditional_rule.closed-extension-biconnected-reflection» (X := (sp44)))
private theorem fact1760 : ¬(Subsingleton (sp21)) :=
  propLogic2 _ _ fact1759 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (sp21)))
private theorem fact1761 : ¬(T1Space (sp21)) :=
  propLogic24 _ _ _ _ fact1751 fact1752 fact1760 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp21)))
private theorem fact1762 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic66 _ _ fact857 («conditional_rule.closed-extension-well-filtered» (X := (sp44)))
private theorem fact1763 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic5 _ _ fact1762 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp21)))
private theorem fact1764 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp44)) :=
  have h4307 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h4307
  have _h4306 : Nonempty (sp63) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp63)))
private theorem fact1765 : ¬(TopologyByExample.ArcConnectedSpace (sp21)) :=
  propLogic45 _ _ fact1764 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp44)))
private theorem fact1766 : ¬(T2Space (sp21)) :=
  propLogic14 _ _ _ fact1750 fact1765 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp21)))
private theorem fact1767 : TopologyByExample.DSpace (sp21) :=
  propLogic67 _ _ fact856 («conditional_rule.closed-extension-d-space» (X := (sp44)))
private theorem fact1768 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic66 _ _ fact858 («conditional_rule.closed-extension-sober» (X := (sp44)))
private theorem fact1769 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic45 _ _ fact859 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp44)))
private theorem fact1770 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic68 _ _ _ fact860 («conditional_rule.closed-extension-scott» (X := (sp44)))
private theorem fact1771 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic66 _ _ fact861 («conditional_rule.closed-extension-b-space» (X := (sp44)))
private theorem fact1772 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic66 _ _ fact862 («conditional_rule.closed-extension-c-space» (X := (sp44)))
private theorem fact1773 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic67 _ _ fact863 («conditional_rule.closed-extension-core-compact» (X := (sp44)))
private theorem fact1774 : CompactSpace (sp21) :=
  propLogic67 _ _ fact864 («conditional_rule.closed-extension-compact» (X := (sp44)))
private theorem fact1775 : LocallyCompactSpace (sp21) :=
  propLogic67 _ _ fact865 («conditional_rule.closed-extension-locally-compact» (X := (sp44)))
private theorem fact1776 : PrespectralSpace (sp21) :=
  propLogic67 _ _ fact866 («conditional_rule.closed-extension-compact-open-basis» (X := (sp44)))
private theorem fact1777 : TopologyByExample.CoherentSpace (sp21) :=
  propLogic67 _ _ fact867 («conditional_rule.closed-extension-coherent» (X := (sp44)))
private theorem fact1778 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic66 _ _ fact868 («conditional_rule.closed-extension-noetherian» (X := (sp44)))
private theorem fact1779 : LocallyPathConnectedSpace (sp21) :=
  propLogic42 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp44)))
private theorem fact1780 : LocallyConnectedSpace (sp21) :=
  propLogic4 _ _ fact1779 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp21)))
private theorem fact1781 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic8 _ _ _ fact1780 fact1769 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (sp21)))
private theorem fact1782 : ¬(Finite (sp21)) :=
  propLogic66 _ _ fact870 («conditional_rule.closed-extension-finite» (X := (sp44)))
private theorem fact1783 : Countable (sp21) :=
  propLogic67 _ _ fact871 («conditional_rule.closed-extension-countable» (X := (sp44)))
private theorem fact1784 : FirstCountableTopology (sp21) :=
  propLogic67 _ _ fact872 («conditional_rule.closed-extension-first-countable» (X := (sp44)))
private theorem fact1785 : SecondCountableTopology (sp21) :=
  propLogic67 _ _ fact873 («conditional_rule.closed-extension-second-countable» (X := (sp44)))
private theorem fact1786 : BaireSpace (sp21) :=
  propLogic42 _ («conditional_rule.closed-extension-baire» (X := (sp44)))
private theorem fact1787 : T0Space (sp21) :=
  propLogic67 _ _ fact875 («conditional_rule.closed-extension-t0» (X := (sp44)))
private theorem fact1788 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic40 _ _ fact1696 («conditional_rule.open-extension-t-d» (X := (sp53)))
private theorem fact1789 : ¬(T1Space (sp30)) :=
  have h4357 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h4357
  have _h4356 : Nonempty (sp53) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-t1» (X := (sp53)))
private theorem fact1790 : ¬(TopologyByExample.KCSpace (sp30)) :=
  have h4361 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h4361
  have _h4360 : Nonempty (sp53) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-kc-space» (X := (sp53)))
private theorem fact1791 : ¬(T2Space (sp30)) :=
  have h4365 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h4365
  have _h4364 : Nonempty (sp53) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-t2» (X := (sp53)))
private theorem fact1792 : TopologyByExample.DSpace (sp30) :=
  propLogic37 _ _ fact1700 («conditional_rule.open-extension-d-space» (X := (sp53)))
private theorem fact1793 : TopologyByExample.WellFilteredSpace (sp30) :=
  propLogic37 _ _ fact1701 («conditional_rule.open-extension-well-filtered» (X := (sp53)))
private theorem fact1794 : TopologyByExample.SoberSpace (sp30) :=
  propLogic37 _ _ fact1702 («conditional_rule.open-extension-sober» (X := (sp53)))
private theorem fact1795 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic40 _ _ fact1703 («conditional_rule.open-extension-alexandrov» (X := (sp53)))
private theorem fact1796 : TopologyByExample.ScottTopologySpace (sp30) :=
  propLogic37 _ _ fact1704 («conditional_rule.open-extension-scott» (X := (sp53)))
private theorem fact1797 : TopologyByExample.BSpace (sp30) :=
  propLogic37 _ _ fact1705 («conditional_rule.open-extension-b-space» (X := (sp53)))
private theorem fact1798 : TopologyByExample.CSpace (sp30) :=
  propLogic37 _ _ fact1706 («conditional_rule.open-extension-c-space» (X := (sp53)))
private theorem fact1799 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic37 _ _ fact1707 («conditional_rule.open-extension-core-compact» (X := (sp53)))
private theorem fact1800 : CompactSpace (sp30) :=
  propLogic42 _ («conditional_rule.open-extension-compact» (X := (sp53)))
private theorem fact1801 : LocallyCompactSpace (sp30) :=
  propLogic37 _ _ fact1709 («conditional_rule.open-extension-locally-compact» (X := (sp53)))
private theorem fact1802 : PrespectralSpace (sp30) :=
  propLogic37 _ _ fact1710 («conditional_rule.open-extension-compact-open-basis» (X := (sp53)))
private theorem fact1803 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic37 _ _ fact1711 («conditional_rule.open-extension-coherent» (X := (sp53)))
private theorem fact1804 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic40 _ _ fact1712 («conditional_rule.open-extension-noetherian» (X := (sp53)))
private theorem fact1805 : ¬(ZeroDimensionalSpace (sp30)) :=
  have h4395 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h4395
  have _h4394 : Nonempty (sp53) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp53)))
private theorem fact1806 : ¬(Finite (sp30)) :=
  propLogic40 _ _ fact1714 («conditional_rule.open-extension-finite» (X := (sp53)))
private theorem fact1807 : Countable (sp30) :=
  propLogic37 _ _ fact1715 («conditional_rule.open-extension-countable» (X := (sp53)))
private theorem fact1808 : FirstCountableTopology (sp30) :=
  propLogic37 _ _ fact1716 («conditional_rule.open-extension-first-countable» (X := (sp53)))
private theorem fact1809 : SecondCountableTopology (sp30) :=
  propLogic37 _ _ fact1717 («conditional_rule.open-extension-second-countable» (X := (sp53)))
private theorem fact1810 : BaireSpace (sp30) :=
  propLogic37 _ _ fact1718 («conditional_rule.open-extension-baire» (X := (sp53)))
private theorem fact1811 : T0Space (sp30) :=
  propLogic37 _ _ fact1719 («conditional_rule.open-extension-t0» (X := (sp53)))
private theorem fact1812 : TopologyByExample.TDSpace (sp60) :=
  propLogic37 _ _ Shared03.fact116 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1813 : ¬(T1Space (sp60)) :=
  have _h4412 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1814 : ¬(TopologyByExample.KCSpace (sp60)) :=
  have _h4415 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1815 : ¬(T2Space (sp60)) :=
  have _h4418 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1816 : TopologyByExample.DSpace (sp60) :=
  propLogic37 _ _ Shared03.fact100 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1817 : TopologyByExample.WellFilteredSpace (sp60) :=
  propLogic37 _ _ Shared03.fact120 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1818 : TopologyByExample.SoberSpace (sp60) :=
  propLogic37 _ _ Shared03.fact113 («conditional_rule.open-extension-sober» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1819 : AlexandrovDiscrete (sp60) :=
  propLogic37 _ _ Shared03.fact85 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1820 : TopologyByExample.ScottTopologySpace (sp60) :=
  propLogic37 _ _ Shared03.fact111 («conditional_rule.open-extension-scott» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1821 : TopologyByExample.BSpace (sp60) :=
  propLogic37 _ _ Shared03.fact86 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1822 : TopologyByExample.CSpace (sp60) :=
  propLogic37 _ _ Shared03.fact90 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1823 : TopologyByExample.CoreCompactSpace (sp60) :=
  propLogic37 _ _ Shared03.fact98 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1824 : CompactSpace (sp60) :=
  propLogic42 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1825 : LocallyCompactSpace (sp60) :=
  propLogic37 _ _ Shared03.fact97 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1826 : PrespectralSpace (sp60) :=
  propLogic37 _ _ Shared03.fact95 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1827 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic37 _ _ Shared03.fact91 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1828 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic40 _ _ Shared03.fact107 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1829 : ¬(ZeroDimensionalSpace (sp60)) :=
  have _h4447 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1830 : ¬(Finite (sp60)) :=
  propLogic40 _ _ Shared03.fact101 («conditional_rule.open-extension-finite» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1831 : Countable (sp60) :=
  propLogic37 _ _ Shared03.fact99 («conditional_rule.open-extension-countable» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1832 : FirstCountableTopology (sp60) :=
  propLogic37 _ _ Shared03.fact102 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1833 : SecondCountableTopology (sp60) :=
  propLogic37 _ _ Shared03.fact112 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1834 : BaireSpace (sp60) :=
  propLogic37 _ _ Shared03.fact88 («conditional_rule.open-extension-baire» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1835 : T0Space (sp60) :=
  propLogic37 _ _ Shared03.fact115 («conditional_rule.open-extension-t0» (X := (TopologyByExample.KhalimskyLine)))
-- 00001000000000000000000: product(telophase, johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness2 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises2 : Core.studyRow ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (16 : Nat).testBit i.val) :=
  Core.mk_realises 16 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_true fact4) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact14) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_false fact22)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow2 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (16 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, fact23, realises2⟩
-- 10001100000000000000000: sum(line-two-origins, open-extension(free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness6 : (TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact25, fact31, fact32, fact33, fact35, fact38, fact40, fact41, fact42, fact43, fact44, fact46, fact47, fact49, fact50, fact51, fact52, fact53, fact54, fact55, fact57, fact59, fact61⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises6 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (49 : Nat).testBit i.val) :=
  Core.mk_realises 49 (dec_true fact25) (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_true fact35) (dec_true fact38) (dec_false fact40) (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_false fact44) (dec_false fact46) (dec_false fact47) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_false fact57) (dec_false fact59) (dec_false fact61)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow6 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (49 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact63, realises6⟩
-- 00001000000010000000000: open-extension(product(telophase, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness16 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact75, fact76, fact77, fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact86⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises16 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4112 : Nat).testBit i.val) :=
  Core.mk_realises 4112 (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_true fact68) (dec_false fact69) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_true fact76) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact86)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow16 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4112 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact87, realises16⟩
-- 10000000000101000000000: sum(long-circle, product(line-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness28 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) := ⟨fact91, fact93, fact95, fact97, fact99, fact101, fact103, fact106, fact108, fact113, fact115, fact122, fact124, fact126, fact127, fact129, fact132, fact133, fact134, fact136, fact138, fact140, fact142⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises28 : Core.studyRow ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (10241 : Nat).testBit i.val) :=
  Core.mk_realises 10241 (dec_true fact91) (dec_false fact93) (dec_false fact95) (dec_false fact97) (dec_false fact99) (dec_false fact101) (dec_false fact103) (dec_false fact106) (dec_false fact108) (dec_false fact113) (dec_false fact115) (dec_true fact122) (dec_false fact124) (dec_true fact126) (dec_false fact127) (dec_false fact129) (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_false fact136) (dec_false fact138) (dec_false fact140) (dec_false fact142)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow28 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10241 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))), inferInstance, fact145, realises28⟩
-- 00001000000101000000000: sum(spec-reals, product(line-two-origins, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness29 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact146, fact147, fact149, fact151, fact153, fact155, fact157, fact159, fact161, fact163, fact165, fact167, fact169, fact171, fact173, fact175, fact177, fact179, fact181, fact183, fact185, fact187, fact189⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises29 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (10256 : Nat).testBit i.val) :=
  Core.mk_realises 10256 (dec_false fact146) (dec_false fact147) (dec_false fact149) (dec_false fact151) (dec_true fact153) (dec_false fact155) (dec_false fact157) (dec_false fact159) (dec_false fact161) (dec_false fact163) (dec_false fact165) (dec_true fact167) (dec_false fact169) (dec_true fact171) (dec_false fact173) (dec_false fact175) (dec_false fact177) (dec_false fact179) (dec_false fact181) (dec_false fact183) (dec_false fact185) (dec_false fact187) (dec_false fact189)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow29 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10256 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact191, realises29⟩
-- 11001000000101000000000: product(line-two-origins, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness31 : (TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact192, fact193, fact148, fact150, fact152, fact154, fact156, fact158, fact160, fact162, fact164, fact166, fact168, fact170, fact172, fact174, fact176, fact178, fact180, fact182, fact184, fact186, fact188⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises31 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (10259 : Nat).testBit i.val) :=
  Core.mk_realises 10259 (dec_true fact192) (dec_true fact193) (dec_false fact148) (dec_false fact150) (dec_true fact152) (dec_false fact154) (dec_false fact156) (dec_false fact158) (dec_false fact160) (dec_false fact162) (dec_false fact164) (dec_true fact166) (dec_false fact168) (dec_true fact170) (dec_false fact172) (dec_false fact174) (dec_false fact176) (dec_false fact178) (dec_false fact180) (dec_false fact182) (dec_false fact184) (dec_false fact186) (dec_false fact188)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow31 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10259 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact190, realises31⟩
-- 11111110000000010001000: sum(arens-space, kirch-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness179 : (TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (T1Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (T2Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (Countable ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) := ⟨fact197, fact198, fact200, fact201, fact203, fact205, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact217, fact218, fact223, fact224, fact226, fact227, fact228, fact232⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises179 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)) = (fun i ↦ (557183 : Nat).testBit i.val) :=
  Core.mk_realises 557183 (dec_true fact197) (dec_true fact198) (dec_true fact200) (dec_true fact201) (dec_true fact203) (dec_true fact205) (dec_true fact207) (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_true fact217) (dec_false fact218) (dec_false fact223) (dec_false fact224) (dec_true fact226) (dec_false fact227) (dec_false fact228) (dec_false fact232)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow179 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557183 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)), inferInstance, fact234, realises179⟩
-- 10000000000101000000110: product(line-two-origins, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness340 : (TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) := ⟨fact90, fact92, fact94, fact96, fact98, fact100, fact102, fact235, fact236, fact237, fact238, fact121, fact123, fact125, fact239, fact128, fact240, fact241, fact242, fact243, fact245, fact247, fact141⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises340 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3155969 : Nat).testBit i.val) :=
  Core.mk_realises 3155969 (dec_true fact90) (dec_false fact92) (dec_false fact94) (dec_false fact96) (dec_false fact98) (dec_false fact100) (dec_false fact102) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_true fact121) (dec_false fact123) (dec_true fact125) (dec_false fact239) (dec_false fact128) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_true fact245) (dec_true fact247) (dec_false fact141)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow340 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155969 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)), inferInstance, fact144, realises340⟩
-- 00001000000101000000110: sum(line-two-origins, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness341 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact249, fact251, fact252, fact253, fact255, fact257, fact259, fact260, fact261, fact262, fact263, fact265, fact266, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact276, fact278, fact280⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises341 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3155984 : Nat).testBit i.val) :=
  Core.mk_realises 3155984 (dec_false fact249) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_true fact255) (dec_false fact257) (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_true fact265) (dec_false fact266) (dec_true fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_true fact276) (dec_true fact278) (dec_false fact280)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow341 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155984 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact282, realises341⟩
-- 00000000000101100000110: sum(nat-top-scott, sum(khalimsky-line, product(cantor-two-origins, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness355 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact283, fact284, fact285, fact286, fact289, fact292, fact295, fact296, fact299, fact302, fact305, fact308, fact310, fact313, fact316, fact319, fact321, fact322, fact323, fact326, fact329, fact332, fact335⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises355 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3172352 : Nat).testBit i.val) :=
  Core.mk_realises 3172352 (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_false fact289) (dec_false fact292) (dec_false fact295) (dec_false fact296) (dec_false fact299) (dec_false fact302) (dec_false fact305) (dec_true fact308) (dec_false fact310) (dec_true fact313) (dec_true fact316) (dec_false fact319) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_false fact326) (dec_true fact329) (dec_true fact332) (dec_false fact335)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow355 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172352 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact338, realises355⟩
-- 10000000000101100000110: sum(khalimsky-line, product(cantor-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness356 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) := ⟨fact340, fact341, fact342, fact343, fact288, fact291, fact294, fact345, fact298, fact301, fact304, fact307, fact309, fact312, fact315, fact318, fact320, fact346, fact347, fact325, fact328, fact331, fact334⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises356 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3172353 : Nat).testBit i.val) :=
  Core.mk_realises 3172353 (dec_true fact340) (dec_false fact341) (dec_false fact342) (dec_false fact343) (dec_false fact288) (dec_false fact291) (dec_false fact294) (dec_false fact345) (dec_false fact298) (dec_false fact301) (dec_false fact304) (dec_true fact307) (dec_false fact309) (dec_true fact312) (dec_true fact315) (dec_false fact318) (dec_false fact320) (dec_false fact346) (dec_false fact347) (dec_false fact325) (dec_true fact328) (dec_true fact331) (dec_false fact334)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow356 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172353 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))), inferInstance, fact337, realises356⟩
-- 00001000000101100000110: sum(product(cofinite-naturals, nat-top-scott), product(khalimsky-line, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness357 : (¬(TopologyByExample.TDSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact348, fact349, fact351, fact353, fact355, fact356, fact357, fact359, fact361, fact363, fact365, fact367, fact369, fact371, fact374, fact376, fact378, fact380, fact382, fact384, fact386, fact388, fact389⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises357 : Core.studyRow (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3172368 : Nat).testBit i.val) :=
  Core.mk_realises 3172368 (dec_false fact348) (dec_false fact349) (dec_false fact351) (dec_false fact353) (dec_true fact355) (dec_false fact356) (dec_false fact357) (dec_false fact359) (dec_false fact361) (dec_false fact363) (dec_false fact365) (dec_true fact367) (dec_false fact369) (dec_true fact371) (dec_true fact374) (dec_false fact376) (dec_false fact378) (dec_false fact380) (dec_false fact382) (dec_false fact384) (dec_true fact386) (dec_true fact388) (dec_false fact389)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow357 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172368 : Nat).testBit i.val) :=
  ⟨(((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact391, realises357⟩
-- 10001000000101100000110: sum(khalimsky-line, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness358 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact393, fact394, fact395, fact396, fact398, fact400, fact402, fact404, fact406, fact408, fact410, fact412, fact413, fact415, fact417, fact419, fact420, fact421, fact422, fact424, fact426, fact428, fact430⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises358 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3172369 : Nat).testBit i.val) :=
  Core.mk_realises 3172369 (dec_true fact393) (dec_false fact394) (dec_false fact395) (dec_false fact396) (dec_true fact398) (dec_false fact400) (dec_false fact402) (dec_false fact404) (dec_false fact406) (dec_false fact408) (dec_false fact410) (dec_true fact412) (dec_false fact413) (dec_true fact415) (dec_true fact417) (dec_false fact419) (dec_false fact420) (dec_false fact421) (dec_false fact422) (dec_false fact424) (dec_true fact426) (dec_true fact428) (dec_false fact430)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow358 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172369 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact432, realises358⟩
-- 10000000000000010000110: sum(k-topology, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness372 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact436, fact437, fact438, fact439, fact440, fact441, fact442, fact446, fact448, fact454, fact455, fact458, fact462, fact463, fact465, fact468, fact470, fact473, fact477, fact480, fact483, fact484, fact485⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises372 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3178497 : Nat).testBit i.val) :=
  Core.mk_realises 3178497 (dec_true fact436) (dec_false fact437) (dec_false fact438) (dec_false fact439) (dec_false fact440) (dec_false fact441) (dec_false fact442) (dec_false fact446) (dec_false fact448) (dec_false fact454) (dec_false fact455) (dec_false fact458) (dec_false fact462) (dec_false fact463) (dec_false fact465) (dec_true fact468) (dec_false fact470) (dec_false fact473) (dec_false fact477) (dec_false fact480) (dec_true fact483) (dec_true fact484) (dec_false fact485)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow372 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178497 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact487, realises372⟩
-- 00001000000000010000110: sum(k-topology, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness373 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact488, fact489, fact490, fact491, fact493, fact494, fact495, fact496, fact497, fact498, fact499, fact500, fact501, fact502, fact503, fact506, fact507, fact508, fact509, fact510, fact511, fact512, fact513⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises373 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3178512 : Nat).testBit i.val) :=
  Core.mk_realises 3178512 (dec_false fact488) (dec_false fact489) (dec_false fact490) (dec_false fact491) (dec_true fact493) (dec_false fact494) (dec_false fact495) (dec_false fact496) (dec_false fact497) (dec_false fact498) (dec_false fact499) (dec_false fact500) (dec_false fact501) (dec_false fact502) (dec_false fact503) (dec_true fact506) (dec_false fact507) (dec_false fact508) (dec_false fact509) (dec_false fact510) (dec_true fact511) (dec_true fact512) (dec_false fact513)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow373 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178512 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact514, realises373⟩
-- 10001000000000010000110: sum(k-topology, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness374 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact516, fact518, fact520, fact522, fact524, fact526, fact528, fact529, fact530, fact531, fact532, fact533, fact534, fact535, fact536, fact538, fact539, fact540, fact541, fact542, fact544, fact546, fact548⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises374 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (3178513 : Nat).testBit i.val) :=
  Core.mk_realises 3178513 (dec_true fact516) (dec_false fact518) (dec_false fact520) (dec_false fact522) (dec_true fact524) (dec_false fact526) (dec_false fact528) (dec_false fact529) (dec_false fact530) (dec_false fact531) (dec_false fact532) (dec_false fact533) (dec_false fact534) (dec_false fact535) (dec_false fact536) (dec_true fact538) (dec_false fact539) (dec_false fact540) (dec_false fact541) (dec_false fact542) (dec_true fact544) (dec_true fact546) (dec_false fact548)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow374 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178513 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact550, realises374⟩
-- 11001000000000010000110: sum(k-topology, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness375 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) := ⟨fact551, fact552, fact553, fact554, fact555, fact556, fact557, fact558, fact559, fact560, fact561, fact562, fact563, fact564, fact565, fact566, fact567, fact568, fact569, fact570, fact571, fact572, fact573⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises375 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3178515 : Nat).testBit i.val) :=
  Core.mk_realises 3178515 (dec_true fact551) (dec_true fact552) (dec_false fact553) (dec_false fact554) (dec_true fact555) (dec_false fact556) (dec_false fact557) (dec_false fact558) (dec_false fact559) (dec_false fact560) (dec_false fact561) (dec_false fact562) (dec_false fact563) (dec_false fact564) (dec_false fact565) (dec_true fact566) (dec_false fact567) (dec_false fact568) (dec_false fact569) (dec_false fact570) (dec_true fact571) (dec_true fact572) (dec_false fact573)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow375 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178515 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)), inferInstance, fact574, realises375⟩
-- 10000000000010010000110: open-extension(sum(k-topology, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness381 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact575, fact576, fact577, fact578, fact579, fact580, fact581, fact582, fact583, fact584, fact585, fact586, fact587, fact588, fact589, fact590, fact591, fact592, fact593, fact594, fact595, fact596, fact597⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises381 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3182593 : Nat).testBit i.val) :=
  Core.mk_realises 3182593 (dec_true fact575) (dec_false fact576) (dec_false fact577) (dec_false fact578) (dec_false fact579) (dec_false fact580) (dec_false fact581) (dec_false fact582) (dec_false fact583) (dec_false fact584) (dec_false fact585) (dec_false fact586) (dec_true fact587) (dec_false fact588) (dec_false fact589) (dec_true fact590) (dec_false fact591) (dec_false fact592) (dec_false fact593) (dec_false fact594) (dec_true fact595) (dec_true fact596) (dec_false fact597)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow381 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182593 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact598, realises381⟩
-- 00001000000010010000110: open-extension(sum(k-topology, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness382 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact599, fact600, fact601, fact602, fact603, fact604, fact605, fact606, fact607, fact608, fact609, fact610, fact611, fact612, fact613, fact614, fact615, fact616, fact617, fact618, fact619, fact620, fact621⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises382 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3182608 : Nat).testBit i.val) :=
  Core.mk_realises 3182608 (dec_false fact599) (dec_false fact600) (dec_false fact601) (dec_false fact602) (dec_true fact603) (dec_false fact604) (dec_false fact605) (dec_false fact606) (dec_false fact607) (dec_false fact608) (dec_false fact609) (dec_false fact610) (dec_true fact611) (dec_false fact612) (dec_false fact613) (dec_true fact614) (dec_false fact615) (dec_false fact616) (dec_false fact617) (dec_false fact618) (dec_true fact619) (dec_true fact620) (dec_false fact621)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow382 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182608 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact622, realises382⟩
-- 10001000000010010000110: open-extension(sum(k-topology, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness383 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) := ⟨fact623, fact624, fact625, fact626, fact627, fact628, fact629, fact630, fact631, fact632, fact633, fact634, fact635, fact636, fact637, fact638, fact639, fact640, fact641, fact642, fact643, fact644, fact645⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises383 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (3182609 : Nat).testBit i.val) :=
  Core.mk_realises 3182609 (dec_true fact623) (dec_false fact624) (dec_false fact625) (dec_false fact626) (dec_true fact627) (dec_false fact628) (dec_false fact629) (dec_false fact630) (dec_false fact631) (dec_false fact632) (dec_false fact633) (dec_false fact634) (dec_true fact635) (dec_false fact636) (dec_false fact637) (dec_true fact638) (dec_false fact639) (dec_false fact640) (dec_false fact641) (dec_false fact642) (dec_true fact643) (dec_true fact644) (dec_false fact645)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow383 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182609 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))), inferInstance, fact646, realises383⟩
-- 11111110000000010001110: kirch-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness461 : (TopologyByExample.TDSpace TopologyByExample.KirchSpace) ∧ (T1Space TopologyByExample.KirchSpace) ∧ (TopologyByExample.KCSpace TopologyByExample.KirchSpace) ∧ (T2Space TopologyByExample.KirchSpace) ∧ (TopologyByExample.DSpace TopologyByExample.KirchSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.KirchSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.KirchSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.KirchSpace)) ∧ (¬(CompactSpace TopologyByExample.KirchSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.KirchSpace)) ∧ (¬(PrespectralSpace TopologyByExample.KirchSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.KirchSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.KirchSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.KirchSpace)) ∧ (¬(Finite TopologyByExample.KirchSpace)) ∧ (Countable TopologyByExample.KirchSpace) ∧ (FirstCountableTopology TopologyByExample.KirchSpace) ∧ (SecondCountableTopology TopologyByExample.KirchSpace) ∧ (¬(BaireSpace TopologyByExample.KirchSpace)) := ⟨fact196, fact195, fact199, fact194, fact202, fact204, fact206, fact650, fact651, fact655, fact654, fact656, fact659, fact653, fact660, fact216, fact661, fact222, fact663, fact225, fact657, fact664, fact231⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises461 : Core.studyRow (TopologyByExample.KirchSpace) = (fun i ↦ (3702911 : Nat).testBit i.val) :=
  Core.mk_realises 3702911 (dec_true fact196) (dec_true fact195) (dec_true fact199) (dec_true fact194) (dec_true fact202) (dec_true fact204) (dec_true fact206) (dec_false fact650) (dec_false fact651) (dec_false fact655) (dec_false fact654) (dec_false fact656) (dec_false fact659) (dec_false fact653) (dec_false fact660) (dec_true fact216) (dec_false fact661) (dec_false fact222) (dec_false fact663) (dec_true fact225) (dec_true fact657) (dec_true fact664) (dec_false fact231)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow461 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702911 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.KirchSpace), inferInstance, fact233, realises461⟩
-- 00000000000101110001110: sum(nat-top-scott, sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness468 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact665, fact666, fact667, fact668, fact671, fact674, fact677, fact678, fact681, fact684, fact687, fact690, fact692, fact695, fact698, fact702, fact704, fact705, fact706, fact709, fact712, fact715, fact718⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises468 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3729408 : Nat).testBit i.val) :=
  Core.mk_realises 3729408 (dec_false fact665) (dec_false fact666) (dec_false fact667) (dec_false fact668) (dec_false fact671) (dec_false fact674) (dec_false fact677) (dec_false fact678) (dec_false fact681) (dec_false fact684) (dec_false fact687) (dec_true fact690) (dec_false fact692) (dec_true fact695) (dec_true fact698) (dec_true fact702) (dec_false fact704) (dec_false fact705) (dec_false fact706) (dec_true fact709) (dec_true fact712) (dec_true fact715) (dec_false fact718)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow468 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729408 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact721, realises468⟩
-- 10000000000101110001110: sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness469 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact723, fact724, fact725, fact726, fact670, fact673, fact676, fact728, fact680, fact683, fact686, fact689, fact691, fact694, fact697, fact701, fact703, fact729, fact730, fact708, fact711, fact714, fact717⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises469 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3729409 : Nat).testBit i.val) :=
  Core.mk_realises 3729409 (dec_true fact723) (dec_false fact724) (dec_false fact725) (dec_false fact726) (dec_false fact670) (dec_false fact673) (dec_false fact676) (dec_false fact728) (dec_false fact680) (dec_false fact683) (dec_false fact686) (dec_true fact689) (dec_false fact691) (dec_true fact694) (dec_true fact697) (dec_true fact701) (dec_false fact703) (dec_false fact729) (dec_false fact730) (dec_true fact708) (dec_true fact711) (dec_true fact714) (dec_false fact717)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow469 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729409 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact720, realises469⟩
-- 00001000000101110001110: sum(khalimsky-line, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness470 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact731, fact732, fact733, fact734, fact735, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact746, fact747, fact748, fact749, fact751, fact752, fact753, fact754⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises470 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3729424 : Nat).testBit i.val) :=
  Core.mk_realises 3729424 (dec_false fact731) (dec_false fact732) (dec_false fact733) (dec_false fact734) (dec_true fact735) (dec_false fact736) (dec_false fact737) (dec_false fact738) (dec_false fact739) (dec_false fact740) (dec_false fact741) (dec_true fact742) (dec_false fact743) (dec_true fact744) (dec_true fact745) (dec_true fact746) (dec_false fact747) (dec_false fact748) (dec_false fact749) (dec_true fact751) (dec_true fact752) (dec_true fact753) (dec_false fact754)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow470 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729424 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact755, realises470⟩
-- 10001000000101110001110: sum(khalimsky-line, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness471 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) := ⟨fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises471 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3729425 : Nat).testBit i.val) :=
  Core.mk_realises 3729425 (dec_true fact756) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_true fact760) (dec_false fact761) (dec_false fact762) (dec_false fact763) (dec_false fact764) (dec_false fact765) (dec_false fact766) (dec_true fact767) (dec_false fact768) (dec_true fact769) (dec_true fact770) (dec_true fact771) (dec_false fact772) (dec_false fact773) (dec_false fact774) (dec_true fact775) (dec_true fact776) (dec_true fact777) (dec_false fact778)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow471 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729425 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)), inferInstance, fact779, realises471⟩
-- 00000000111101110001110: sum(nat-top-scott, sum(khalimsky-line, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness476 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact780, fact781, fact782, fact783, fact785, fact787, fact789, fact790, fact792, fact794, fact796, fact798, fact800, fact802, fact804, fact806, fact808, fact809, fact810, fact812, fact814, fact816, fact818⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises476 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3731200 : Nat).testBit i.val) :=
  Core.mk_realises 3731200 (dec_false fact780) (dec_false fact781) (dec_false fact782) (dec_false fact783) (dec_false fact785) (dec_false fact787) (dec_false fact789) (dec_false fact790) (dec_true fact792) (dec_true fact794) (dec_true fact796) (dec_true fact798) (dec_false fact800) (dec_true fact802) (dec_true fact804) (dec_true fact806) (dec_false fact808) (dec_false fact809) (dec_false fact810) (dec_true fact812) (dec_true fact814) (dec_true fact816) (dec_false fact818)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow476 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3731200 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact820, realises476⟩
-- 10000001111101110001110: sum(khalimsky-line, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness477 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact821, fact822, fact823, fact824, fact784, fact786, fact788, fact825, fact791, fact793, fact795, fact797, fact799, fact801, fact803, fact805, fact807, fact826, fact827, fact811, fact813, fact815, fact817⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises477 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3731329 : Nat).testBit i.val) :=
  Core.mk_realises 3731329 (dec_true fact821) (dec_false fact822) (dec_false fact823) (dec_false fact824) (dec_false fact784) (dec_false fact786) (dec_false fact788) (dec_true fact825) (dec_true fact791) (dec_true fact793) (dec_true fact795) (dec_true fact797) (dec_false fact799) (dec_true fact801) (dec_true fact803) (dec_true fact805) (dec_false fact807) (dec_false fact826) (dec_false fact827) (dec_true fact811) (dec_true fact813) (dec_true fact815) (dec_false fact817)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow477 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3731329 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact819, realises477⟩
-- 00001000000111110001110: open-extension(sum(khalimsky-line, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness480 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact828, fact829, fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises480 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3733520 : Nat).testBit i.val) :=
  Core.mk_realises 3733520 (dec_false fact828) (dec_false fact829) (dec_false fact830) (dec_false fact831) (dec_true fact832) (dec_false fact833) (dec_false fact834) (dec_false fact835) (dec_false fact836) (dec_false fact837) (dec_false fact838) (dec_true fact839) (dec_true fact840) (dec_true fact841) (dec_true fact842) (dec_true fact843) (dec_false fact844) (dec_false fact845) (dec_false fact846) (dec_true fact847) (dec_true fact848) (dec_true fact849) (dec_false fact850)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow480 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3733520 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact851, realises480⟩
-- 10001000000111110001110: open-extension(sum(khalimsky-line, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness481 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) := ⟨fact852, fact853, fact854, fact855, fact856, fact857, fact858, fact859, fact860, fact861, fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact870, fact871, fact872, fact873, fact874⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises481 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (3733521 : Nat).testBit i.val) :=
  Core.mk_realises 3733521 (dec_true fact852) (dec_false fact853) (dec_false fact854) (dec_false fact855) (dec_true fact856) (dec_false fact857) (dec_false fact858) (dec_false fact859) (dec_false fact860) (dec_false fact861) (dec_false fact862) (dec_true fact863) (dec_true fact864) (dec_true fact865) (dec_true fact866) (dec_true fact867) (dec_false fact868) (dec_false fact869) (dec_false fact870) (dec_true fact871) (dec_true fact872) (dec_true fact873) (dec_false fact874)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow481 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3733521 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))), inferInstance, fact875, realises481⟩
-- 00000000111111110001110: open-extension(sum(nat-top-scott, sum(khalimsky-line, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness486 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) := ⟨fact876, fact877, fact878, fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises486 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3735296 : Nat).testBit i.val) :=
  Core.mk_realises 3735296 (dec_false fact876) (dec_false fact877) (dec_false fact878) (dec_false fact879) (dec_false fact880) (dec_false fact881) (dec_false fact882) (dec_false fact883) (dec_true fact884) (dec_true fact885) (dec_true fact886) (dec_true fact887) (dec_true fact888) (dec_true fact889) (dec_true fact890) (dec_true fact891) (dec_false fact892) (dec_false fact893) (dec_false fact894) (dec_true fact895) (dec_true fact896) (dec_true fact897) (dec_false fact898)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow486 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3735296 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))), inferInstance, fact899, realises486⟩
-- 10000001111111110001110: open-extension(sum(khalimsky-line, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness487 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact900, fact901, fact902, fact903, fact904, fact905, fact906, fact907, fact908, fact909, fact910, fact911, fact912, fact913, fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact921, fact922⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises487 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3735425 : Nat).testBit i.val) :=
  Core.mk_realises 3735425 (dec_true fact900) (dec_false fact901) (dec_false fact902) (dec_false fact903) (dec_false fact904) (dec_false fact905) (dec_false fact906) (dec_true fact907) (dec_true fact908) (dec_true fact909) (dec_true fact910) (dec_true fact911) (dec_true fact912) (dec_true fact913) (dec_true fact914) (dec_true fact915) (dec_false fact916) (dec_false fact917) (dec_false fact918) (dec_true fact919) (dec_true fact920) (dec_true fact921) (dec_false fact922)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow487 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3735425 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact923, realises487⟩
-- 00001000000000000000001: closed-extension(product(telophase, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness501 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact931, fact932, fact933, fact934, fact935, fact936, fact937, fact938, fact939, fact940, fact941, fact942, fact943, fact944, fact945, fact946⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises501 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4194320 : Nat).testBit i.val) :=
  Core.mk_realises 4194320 (dec_false fact924) (dec_false fact925) (dec_false fact926) (dec_false fact927) (dec_true fact928) (dec_false fact929) (dec_false fact930) (dec_false fact931) (dec_false fact932) (dec_false fact933) (dec_false fact934) (dec_false fact935) (dec_false fact936) (dec_false fact937) (dec_false fact938) (dec_false fact939) (dec_false fact940) (dec_false fact941) (dec_false fact942) (dec_false fact943) (dec_false fact944) (dec_false fact945) (dec_true fact946)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow501 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194320 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact947, realises501⟩
-- 10000000000101000000001: closed-extension(sum(long-circle, product(line-two-origins, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness527 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) := ⟨fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955, fact956, fact957, fact958, fact959, fact960, fact961, fact962, fact963, fact964, fact965, fact966, fact967, fact968, fact969, fact970⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises527 : Core.studyRow (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4204545 : Nat).testBit i.val) :=
  Core.mk_realises 4204545 (dec_true fact948) (dec_false fact949) (dec_false fact950) (dec_false fact951) (dec_false fact952) (dec_false fact953) (dec_false fact954) (dec_false fact955) (dec_false fact956) (dec_false fact957) (dec_false fact958) (dec_true fact959) (dec_false fact960) (dec_true fact961) (dec_false fact962) (dec_false fact963) (dec_false fact964) (dec_false fact965) (dec_false fact966) (dec_false fact967) (dec_false fact968) (dec_false fact969) (dec_true fact970)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow527 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204545 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact971, realises527⟩
-- 00001000000101000000001: closed-extension(sum(spec-reals, product(line-two-origins, almost-disjoint-noetherian-nat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness528 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980, fact981, fact982, fact983, fact984, fact985, fact986, fact987, fact988, fact989, fact990, fact991, fact992, fact993, fact994⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises528 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) = (fun i ↦ (4204560 : Nat).testBit i.val) :=
  Core.mk_realises 4204560 (dec_false fact972) (dec_false fact973) (dec_false fact974) (dec_false fact975) (dec_true fact976) (dec_false fact977) (dec_false fact978) (dec_false fact979) (dec_false fact980) (dec_false fact981) (dec_false fact982) (dec_true fact983) (dec_false fact984) (dec_true fact985) (dec_false fact986) (dec_false fact987) (dec_false fact988) (dec_false fact989) (dec_false fact990) (dec_false fact991) (dec_false fact992) (dec_false fact993) (dec_true fact994)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow528 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204560 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))), inferInstance, fact995, realises528⟩
-- 00001110000101000000001: product(line-two-origins, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness531 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) := ⟨fact996, fact997, fact998, fact999, fact1000, fact1002, fact1001, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013, fact1014, fact1015, fact1016, fact1017, fact1018⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises531 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4204656 : Nat).testBit i.val) :=
  Core.mk_realises 4204656 (dec_false fact996) (dec_false fact997) (dec_false fact998) (dec_false fact999) (dec_true fact1000) (dec_true fact1002) (dec_true fact1001) (dec_false fact1003) (dec_false fact1004) (dec_false fact1005) (dec_false fact1006) (dec_true fact1007) (dec_false fact1008) (dec_true fact1009) (dec_false fact1010) (dec_false fact1011) (dec_false fact1012) (dec_false fact1013) (dec_false fact1014) (dec_false fact1015) (dec_false fact1016) (dec_false fact1017) (dec_true fact1018)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow531 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204656 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)), inferInstance, fact1019, realises531⟩
-- 10001110000111010000001: open-extension(long-circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness628 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (CompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) := ⟨fact1020, fact1021, fact1022, fact1023, fact1025, fact1027, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1048⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises628 : Core.studyRow (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) = (fun i ↦ (4241521 : Nat).testBit i.val) :=
  Core.mk_realises 4241521 (dec_true fact1020) (dec_false fact1021) (dec_false fact1022) (dec_false fact1023) (dec_true fact1025) (dec_true fact1027) (dec_true fact1029) (dec_false fact1030) (dec_false fact1031) (dec_false fact1032) (dec_false fact1033) (dec_true fact1034) (dec_true fact1035) (dec_true fact1036) (dec_false fact1037) (dec_true fact1039) (dec_false fact1040) (dec_false fact1041) (dec_false fact1042) (dec_false fact1043) (dec_false fact1044) (dec_false fact1045) (dec_true fact1048)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow628 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241521 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)), inferInstance, fact1049, realises628⟩
-- 11111110000111010000001: long-circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness629 : (TopologyByExample.TDSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (T1Space (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.KCSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (T2Space (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.DSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.WellFilteredSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.SoberSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(AlexandrovDiscrete (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.ScottTopologySpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.BSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.CSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.CoreCompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (CompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (LocallyCompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(PrespectralSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.CoherentSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(TopologicalSpace.NoetherianSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(ZeroDimensionalSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(Finite (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(Countable (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(SecondCountableTopology (OnePoint TopologyByExample.OpenLongRay))) ∧ (BaireSpace (OnePoint TopologyByExample.OpenLongRay)) := ⟨fact89, fact88, fact109, fact1050, fact1024, fact1026, fact1028, fact105, fact107, fact112, fact114, fact120, fact117, fact119, fact111, fact1038, fact131, fact110, fact130, fact135, fact137, fact139, fact1047⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises629 : Core.studyRow (OnePoint TopologyByExample.OpenLongRay) = (fun i ↦ (4241535 : Nat).testBit i.val) :=
  Core.mk_realises 4241535 (dec_true fact89) (dec_true fact88) (dec_true fact109) (dec_true fact1050) (dec_true fact1024) (dec_true fact1026) (dec_true fact1028) (dec_false fact105) (dec_false fact107) (dec_false fact112) (dec_false fact114) (dec_true fact120) (dec_true fact117) (dec_true fact119) (dec_false fact111) (dec_true fact1038) (dec_false fact131) (dec_false fact110) (dec_false fact130) (dec_false fact135) (dec_false fact137) (dec_false fact139) (dec_true fact1047)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow629 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241535 : Nat).testBit i.val) :=
  ⟨(OnePoint TopologyByExample.OpenLongRay), inferInstance, fact143, realises629⟩
-- 10000000000000000000111: sum(k-topology, product(nat-two-tops-alexandrov, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness889 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1052, fact1054, fact1056, fact1058, fact1060, fact1062, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1074, fact1075, fact1076, fact1077, fact1078, fact1080, fact1082, fact1085⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises889 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7340033 : Nat).testBit i.val) :=
  Core.mk_realises 7340033 (dec_true fact1052) (dec_false fact1054) (dec_false fact1056) (dec_false fact1058) (dec_false fact1060) (dec_false fact1062) (dec_false fact1064) (dec_false fact1065) (dec_false fact1066) (dec_false fact1067) (dec_false fact1068) (dec_false fact1069) (dec_false fact1070) (dec_false fact1071) (dec_false fact1072) (dec_false fact1074) (dec_false fact1075) (dec_false fact1076) (dec_false fact1077) (dec_false fact1078) (dec_true fact1080) (dec_true fact1082) (dec_true fact1085)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow889 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340033 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1087, realises889⟩
-- 00001110000000000000111: sum(k-topology, product(telophase, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness892 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1089, fact1091, fact1093, fact1095, fact1097, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1112, fact1113, fact1114, fact1115, fact1116, fact1118, fact1120, fact1122⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises892 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7340144 : Nat).testBit i.val) :=
  Core.mk_realises 7340144 (dec_false fact1089) (dec_false fact1091) (dec_false fact1093) (dec_false fact1095) (dec_true fact1097) (dec_true fact1101) (dec_true fact1102) (dec_false fact1103) (dec_false fact1104) (dec_false fact1105) (dec_false fact1106) (dec_false fact1107) (dec_false fact1108) (dec_false fact1109) (dec_false fact1110) (dec_false fact1112) (dec_false fact1113) (dec_false fact1114) (dec_false fact1115) (dec_false fact1116) (dec_true fact1118) (dec_true fact1120) (dec_true fact1122)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow892 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340144 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1124, realises892⟩
-- 10000000000010000000111: open-extension(sum(k-topology, product(nat-two-tops-alexandrov, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness897 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145, fact1146, fact1147⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises897 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7344129 : Nat).testBit i.val) :=
  Core.mk_realises 7344129 (dec_true fact1125) (dec_false fact1126) (dec_false fact1127) (dec_false fact1128) (dec_false fact1129) (dec_false fact1130) (dec_false fact1131) (dec_false fact1132) (dec_false fact1133) (dec_false fact1134) (dec_false fact1135) (dec_false fact1136) (dec_true fact1137) (dec_false fact1138) (dec_false fact1139) (dec_false fact1140) (dec_false fact1141) (dec_false fact1142) (dec_false fact1143) (dec_false fact1144) (dec_true fact1145) (dec_true fact1146) (dec_true fact1147)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow897 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344129 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1148, realises897⟩
-- 00001110000010000000111: open-extension(sum(k-topology, product(telophase, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness900 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169, fact1170, fact1171⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises900 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7344240 : Nat).testBit i.val) :=
  Core.mk_realises 7344240 (dec_false fact1149) (dec_false fact1150) (dec_false fact1151) (dec_false fact1152) (dec_true fact1153) (dec_true fact1154) (dec_true fact1155) (dec_false fact1156) (dec_false fact1157) (dec_false fact1158) (dec_false fact1159) (dec_false fact1160) (dec_true fact1161) (dec_false fact1162) (dec_false fact1163) (dec_false fact1164) (dec_false fact1165) (dec_false fact1166) (dec_false fact1167) (dec_false fact1168) (dec_true fact1169) (dec_true fact1170) (dec_true fact1171)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow900 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344240 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1172, realises900⟩
-- 10000000000101000000111: closed-extension(product(line-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness904 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) := ⟨fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises904 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (7350273 : Nat).testBit i.val) :=
  Core.mk_realises 7350273 (dec_true fact1173) (dec_false fact1174) (dec_false fact1175) (dec_false fact1176) (dec_false fact1177) (dec_false fact1178) (dec_false fact1179) (dec_false fact1180) (dec_false fact1181) (dec_false fact1182) (dec_false fact1183) (dec_true fact1184) (dec_false fact1185) (dec_true fact1186) (dec_false fact1187) (dec_false fact1188) (dec_false fact1189) (dec_false fact1190) (dec_false fact1191) (dec_false fact1192) (dec_true fact1193) (dec_true fact1194) (dec_true fact1195)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow904 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350273 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))), inferInstance, fact1196, realises904⟩
-- 00001000000101000000111: closed-extension(sum(line-two-origins, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness905 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises905 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7350288 : Nat).testBit i.val) :=
  Core.mk_realises 7350288 (dec_false fact1197) (dec_false fact1198) (dec_false fact1199) (dec_false fact1200) (dec_true fact1201) (dec_false fact1202) (dec_false fact1203) (dec_false fact1204) (dec_false fact1205) (dec_false fact1206) (dec_false fact1207) (dec_true fact1208) (dec_false fact1209) (dec_true fact1210) (dec_false fact1211) (dec_false fact1212) (dec_false fact1213) (dec_false fact1214) (dec_false fact1215) (dec_false fact1216) (dec_true fact1217) (dec_true fact1218) (dec_true fact1219)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow905 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350288 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1220, realises905⟩
-- 00001110000101000000111: product(line-two-origins, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness907 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) := ⟨fact1221, fact1222, fact1223, fact1224, fact1225, fact1227, fact1226, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises907 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7350384 : Nat).testBit i.val) :=
  Core.mk_realises 7350384 (dec_false fact1221) (dec_false fact1222) (dec_false fact1223) (dec_false fact1224) (dec_true fact1225) (dec_true fact1227) (dec_true fact1226) (dec_false fact1228) (dec_false fact1229) (dec_false fact1230) (dec_false fact1231) (dec_true fact1232) (dec_false fact1233) (dec_true fact1234) (dec_false fact1235) (dec_false fact1236) (dec_false fact1237) (dec_false fact1238) (dec_false fact1239) (dec_false fact1240) (dec_true fact1241) (dec_true fact1242) (dec_true fact1243)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow907 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350384 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)), inferInstance, fact1244, realises907⟩
-- 10001110000101000000111: closed-extension(line-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness908 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) := ⟨fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises908 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)) = (fun i ↦ (7350385 : Nat).testBit i.val) :=
  Core.mk_realises 7350385 (dec_true fact1245) (dec_false fact1246) (dec_false fact1247) (dec_false fact1248) (dec_true fact1249) (dec_true fact1250) (dec_true fact1251) (dec_false fact1252) (dec_false fact1253) (dec_false fact1254) (dec_false fact1255) (dec_true fact1256) (dec_false fact1257) (dec_true fact1258) (dec_false fact1259) (dec_false fact1260) (dec_false fact1261) (dec_false fact1262) (dec_false fact1263) (dec_false fact1264) (dec_true fact1265) (dec_true fact1266) (dec_true fact1267)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow908 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350385 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)), inferInstance, fact1268, realises908⟩
-- 11001110000101000000111: line-two-origins
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness909 : (TopologyByExample.TDSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (T1Space (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(T2Space (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.DSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (TopologyByExample.SoberSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(AlexandrovDiscrete (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(CompactSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (LocallyCompactSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(PrespectralSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(Finite (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(Countable (TopologyByExample.LineWithOrigins Bool))) ∧ (FirstCountableTopology (TopologyByExample.LineWithOrigins Bool)) ∧ (SecondCountableTopology (TopologyByExample.LineWithOrigins Bool)) ∧ (BaireSpace (TopologyByExample.LineWithOrigins Bool)) := ⟨Shared00.fact103, Shared00.fact102, Shared00.fact118, Shared00.fact122, Shared00.fact115, fact36, Shared00.fact120, Shared00.fact99, Shared00.fact119, Shared00.fact98, Shared00.fact104, Shared00.fact112, Shared00.fact108, Shared00.fact111, Shared00.fact97, Shared00.fact105, Shared00.fact116, Shared00.fact123, Shared00.fact117, Shared00.fact114, fact244, fact246, Shared00.fact101⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises909 : Core.studyRow (TopologyByExample.LineWithOrigins Bool) = (fun i ↦ (7350387 : Nat).testBit i.val) :=
  Core.mk_realises 7350387 (dec_true Shared00.fact103) (dec_true Shared00.fact102) (dec_false Shared00.fact118) (dec_false Shared00.fact122) (dec_true Shared00.fact115) (dec_true fact36) (dec_true Shared00.fact120) (dec_false Shared00.fact99) (dec_false Shared00.fact119) (dec_false Shared00.fact98) (dec_false Shared00.fact104) (dec_true Shared00.fact112) (dec_false Shared00.fact108) (dec_true Shared00.fact111) (dec_false Shared00.fact97) (dec_false Shared00.fact105) (dec_false Shared00.fact116) (dec_false Shared00.fact123) (dec_false Shared00.fact117) (dec_false Shared00.fact114) (dec_true fact244) (dec_true fact246) (dec_true Shared00.fact101)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow909 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350387 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.LineWithOrigins Bool), inferInstance, Shared00.fact121, realises909⟩
-- 00001000000101100000111: closed-extension(sum(product(cofinite-naturals, nat-top-scott), product(khalimsky-line, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness929 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises929 : Core.studyRow (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7366672 : Nat).testBit i.val) :=
  Core.mk_realises 7366672 (dec_false fact1269) (dec_false fact1270) (dec_false fact1271) (dec_false fact1272) (dec_true fact1273) (dec_false fact1274) (dec_false fact1275) (dec_false fact1276) (dec_false fact1277) (dec_false fact1278) (dec_false fact1279) (dec_true fact1280) (dec_false fact1281) (dec_true fact1282) (dec_true fact1283) (dec_false fact1284) (dec_false fact1285) (dec_false fact1286) (dec_false fact1287) (dec_false fact1288) (dec_true fact1289) (dec_true fact1290) (dec_true fact1291)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow929 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366672 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1292, realises929⟩
-- 10001000000101100000111: closed-extension(sum(khalimsky-line, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness930 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307, fact1308, fact1309, fact1310, fact1311, fact1312, fact1313, fact1314, fact1315⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises930 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7366673 : Nat).testBit i.val) :=
  Core.mk_realises 7366673 (dec_true fact1293) (dec_false fact1294) (dec_false fact1295) (dec_false fact1296) (dec_true fact1297) (dec_false fact1298) (dec_false fact1299) (dec_false fact1300) (dec_false fact1301) (dec_false fact1302) (dec_false fact1303) (dec_true fact1304) (dec_false fact1305) (dec_true fact1306) (dec_true fact1307) (dec_false fact1308) (dec_false fact1309) (dec_false fact1310) (dec_false fact1311) (dec_false fact1312) (dec_true fact1313) (dec_true fact1314) (dec_true fact1315)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow930 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366673 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1316, realises930⟩
-- 00001110000101100000111: sum(nat-top-scott, product(khalimsky-line, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness931 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1317, fact1318, fact1319, fact1320, fact1321, fact1324, fact1325, fact1326, fact1328, fact1330, fact1332, fact1333, fact1334, fact1335, fact1336, fact1337, fact1338, fact1339, fact1340, fact1341, fact1342, fact1343, fact1345⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises931 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7366768 : Nat).testBit i.val) :=
  Core.mk_realises 7366768 (dec_false fact1317) (dec_false fact1318) (dec_false fact1319) (dec_false fact1320) (dec_true fact1321) (dec_true fact1324) (dec_true fact1325) (dec_false fact1326) (dec_false fact1328) (dec_false fact1330) (dec_false fact1332) (dec_true fact1333) (dec_false fact1334) (dec_true fact1335) (dec_true fact1336) (dec_false fact1337) (dec_false fact1338) (dec_false fact1339) (dec_false fact1340) (dec_false fact1341) (dec_true fact1342) (dec_true fact1343) (dec_true fact1345)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow931 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366768 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1346, realises931⟩
-- 10001110000101100000111: product(khalimsky-line, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness932 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1347, fact1348, fact1349, fact1350, fact354, fact1323, fact1322, fact1351, fact1327, fact1329, fact1331, fact366, fact368, fact370, fact373, fact375, fact377, fact1352, fact1353, fact383, fact385, fact387, fact1344⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises932 : Core.studyRow ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (7366769 : Nat).testBit i.val) :=
  Core.mk_realises 7366769 (dec_true fact1347) (dec_false fact1348) (dec_false fact1349) (dec_false fact1350) (dec_true fact354) (dec_true fact1323) (dec_true fact1322) (dec_false fact1351) (dec_false fact1327) (dec_false fact1329) (dec_false fact1331) (dec_true fact366) (dec_false fact368) (dec_true fact370) (dec_true fact373) (dec_false fact375) (dec_false fact377) (dec_false fact1352) (dec_false fact1353) (dec_false fact383) (dec_true fact385) (dec_true fact387) (dec_true fact1344)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow932 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366769 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact390, realises932⟩
-- 10000000000000010000111: sum(k-topology, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness952 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1354, fact1355, fact1356, fact1357, fact1358, fact1359, fact1360, fact1361, fact1362, fact1363, fact1364, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises952 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7372801 : Nat).testBit i.val) :=
  Core.mk_realises 7372801 (dec_true fact1354) (dec_false fact1355) (dec_false fact1356) (dec_false fact1357) (dec_false fact1358) (dec_false fact1359) (dec_false fact1360) (dec_false fact1361) (dec_false fact1362) (dec_false fact1363) (dec_false fact1364) (dec_false fact1365) (dec_false fact1366) (dec_false fact1367) (dec_false fact1368) (dec_true fact1369) (dec_false fact1370) (dec_false fact1371) (dec_false fact1372) (dec_false fact1373) (dec_true fact1374) (dec_true fact1375) (dec_true fact1376)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow952 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372801 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1377, realises952⟩
-- 00001000000000010000111: closed-extension(sum(k-topology, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness953 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386, fact1387, fact1388, fact1389, fact1390, fact1391, fact1392, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises953 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7372816 : Nat).testBit i.val) :=
  Core.mk_realises 7372816 (dec_false fact1378) (dec_false fact1379) (dec_false fact1380) (dec_false fact1381) (dec_true fact1382) (dec_false fact1383) (dec_false fact1384) (dec_false fact1385) (dec_false fact1386) (dec_false fact1387) (dec_false fact1388) (dec_false fact1389) (dec_false fact1390) (dec_false fact1391) (dec_false fact1392) (dec_true fact1393) (dec_false fact1394) (dec_false fact1395) (dec_false fact1396) (dec_false fact1397) (dec_true fact1398) (dec_true fact1399) (dec_true fact1400)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow953 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372816 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1401, realises953⟩
-- 10001000000000010000111: closed-extension(sum(k-topology, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness954 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1402, fact1403, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413, fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises954 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (7372817 : Nat).testBit i.val) :=
  Core.mk_realises 7372817 (dec_true fact1402) (dec_false fact1403) (dec_false fact1404) (dec_false fact1405) (dec_true fact1406) (dec_false fact1407) (dec_false fact1408) (dec_false fact1409) (dec_false fact1410) (dec_false fact1411) (dec_false fact1412) (dec_false fact1413) (dec_false fact1414) (dec_false fact1415) (dec_false fact1416) (dec_true fact1417) (dec_false fact1418) (dec_false fact1419) (dec_false fact1420) (dec_false fact1421) (dec_true fact1422) (dec_true fact1423) (dec_true fact1424)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow954 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372817 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1425, realises954⟩
-- 00001110000000010000111: sum(k-topology, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness955 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises955 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7372912 : Nat).testBit i.val) :=
  Core.mk_realises 7372912 (dec_false fact1426) (dec_false fact1427) (dec_false fact1428) (dec_false fact1429) (dec_true fact1430) (dec_true fact1431) (dec_true fact1432) (dec_false fact1433) (dec_false fact1434) (dec_false fact1435) (dec_false fact1436) (dec_false fact1437) (dec_false fact1438) (dec_false fact1439) (dec_false fact1440) (dec_true fact1441) (dec_false fact1442) (dec_false fact1443) (dec_false fact1444) (dec_false fact1445) (dec_true fact1446) (dec_true fact1447) (dec_true fact1448)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow955 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372912 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1449, realises955⟩
-- 11111110000000010000111: k-topology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness957 : (TopologyByExample.TDSpace TopologyByExample.KTopology) ∧ (T1Space TopologyByExample.KTopology) ∧ (TopologyByExample.KCSpace TopologyByExample.KTopology) ∧ (T2Space TopologyByExample.KTopology) ∧ (TopologyByExample.DSpace TopologyByExample.KTopology) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.KTopology) ∧ (TopologyByExample.SoberSpace TopologyByExample.KTopology) ∧ (¬(AlexandrovDiscrete TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.KTopology)) ∧ (¬(CompactSpace TopologyByExample.KTopology)) ∧ (¬(LocallyCompactSpace TopologyByExample.KTopology)) ∧ (¬(PrespectralSpace TopologyByExample.KTopology)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.KTopology) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.KTopology)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.KTopology)) ∧ (¬(Finite TopologyByExample.KTopology)) ∧ (¬(Countable TopologyByExample.KTopology)) ∧ (FirstCountableTopology TopologyByExample.KTopology) ∧ (SecondCountableTopology TopologyByExample.KTopology) ∧ (BaireSpace TopologyByExample.KTopology) := ⟨fact435, fact434, fact466, fact433, fact492, fact1098, fact456, fact445, fact447, fact453, fact452, fact457, fact461, fact451, fact464, fact467, fact469, fact472, fact476, fact479, fact482, fact481, fact1083⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises957 : Core.studyRow (TopologyByExample.KTopology) = (fun i ↦ (7372927 : Nat).testBit i.val) :=
  Core.mk_realises 7372927 (dec_true fact435) (dec_true fact434) (dec_true fact466) (dec_true fact433) (dec_true fact492) (dec_true fact1098) (dec_true fact456) (dec_false fact445) (dec_false fact447) (dec_false fact453) (dec_false fact452) (dec_false fact457) (dec_false fact461) (dec_false fact451) (dec_false fact464) (dec_true fact467) (dec_false fact469) (dec_false fact472) (dec_false fact476) (dec_false fact479) (dec_true fact482) (dec_true fact481) (dec_true fact1083)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow957 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372927 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.KTopology), inferInstance, fact486, realises957⟩
-- 10000000000010010000111: open-extension(sum(k-topology, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness960 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467, fact1468, fact1469, fact1470, fact1471, fact1472⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises960 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7376897 : Nat).testBit i.val) :=
  Core.mk_realises 7376897 (dec_true fact1450) (dec_false fact1451) (dec_false fact1452) (dec_false fact1453) (dec_false fact1454) (dec_false fact1455) (dec_false fact1456) (dec_false fact1457) (dec_false fact1458) (dec_false fact1459) (dec_false fact1460) (dec_false fact1461) (dec_true fact1462) (dec_false fact1463) (dec_false fact1464) (dec_true fact1465) (dec_false fact1466) (dec_false fact1467) (dec_false fact1468) (dec_false fact1469) (dec_true fact1470) (dec_true fact1471) (dec_true fact1472)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow960 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376897 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1473, realises960⟩
-- 00001000000010010000111: closed-extension(open-extension(sum(k-topology, product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness961 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1474, fact1475, fact1477, fact1481, fact1482, fact1476, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493, fact1496, fact1497, fact1498, fact1499, fact1500, fact1501⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises961 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7376912 : Nat).testBit i.val) :=
  Core.mk_realises 7376912 (dec_false fact1474) (dec_false fact1475) (dec_false fact1477) (dec_false fact1481) (dec_true fact1482) (dec_false fact1476) (dec_false fact1483) (dec_false fact1484) (dec_false fact1485) (dec_false fact1486) (dec_false fact1487) (dec_false fact1488) (dec_true fact1489) (dec_false fact1490) (dec_false fact1491) (dec_true fact1492) (dec_false fact1493) (dec_false fact1496) (dec_false fact1497) (dec_false fact1498) (dec_true fact1499) (dec_true fact1500) (dec_true fact1501)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow961 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376912 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1502, realises961⟩
-- 10001000000010010000111: closed-extension(open-extension(sum(k-topology, cofinite-naturals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness962 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) := ⟨fact1503, fact1515, fact1517, fact1520, fact1521, fact1516, fact1522, fact1523, fact1524, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises962 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) = (fun i ↦ (7376913 : Nat).testBit i.val) :=
  Core.mk_realises 7376913 (dec_true fact1503) (dec_false fact1515) (dec_false fact1517) (dec_false fact1520) (dec_true fact1521) (dec_false fact1516) (dec_false fact1522) (dec_false fact1523) (dec_false fact1524) (dec_false fact1525) (dec_false fact1526) (dec_false fact1527) (dec_true fact1528) (dec_false fact1529) (dec_false fact1530) (dec_true fact1531) (dec_false fact1532) (dec_false fact1535) (dec_false fact1536) (dec_false fact1537) (dec_true fact1538) (dec_true fact1539) (dec_true fact1540)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow962 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376913 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))), inferInstance, fact1541, realises962⟩
-- 00001110000010010000111: open-extension(sum(k-topology, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness963 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) := ⟨fact1542, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548, fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises963 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7377008 : Nat).testBit i.val) :=
  Core.mk_realises 7377008 (dec_false fact1542) (dec_false fact1543) (dec_false fact1544) (dec_false fact1545) (dec_true fact1546) (dec_true fact1547) (dec_true fact1548) (dec_false fact1549) (dec_false fact1550) (dec_false fact1551) (dec_false fact1552) (dec_false fact1553) (dec_true fact1554) (dec_false fact1555) (dec_false fact1556) (dec_true fact1557) (dec_false fact1558) (dec_false fact1559) (dec_false fact1560) (dec_false fact1561) (dec_true fact1562) (dec_true fact1563) (dec_true fact1564)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow963 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7377008 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))), inferInstance, fact1565, realises963⟩
-- 10001110000010010000111: open-extension(k-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness964 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) := ⟨fact1566, fact1571, fact1579, fact1577, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591, fact1592, fact1594, fact1595, fact1596, fact1572, fact1597, fact1598⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises964 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.KTopology)) = (fun i ↦ (7377009 : Nat).testBit i.val) :=
  Core.mk_realises 7377009 (dec_true fact1566) (dec_false fact1571) (dec_false fact1579) (dec_false fact1577) (dec_true fact1580) (dec_true fact1581) (dec_true fact1582) (dec_false fact1583) (dec_false fact1584) (dec_false fact1585) (dec_false fact1586) (dec_false fact1587) (dec_true fact1588) (dec_false fact1589) (dec_false fact1590) (dec_true fact1591) (dec_false fact1592) (dec_false fact1594) (dec_false fact1595) (dec_false fact1596) (dec_true fact1572) (dec_true fact1597) (dec_true fact1598)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow964 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7377009 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.KTopology)), inferInstance, fact1599, realises964⟩
-- 00000000000101110001111: closed-extension(sum(nat-top-scott, sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1071 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact1600, fact1601, fact1602, fact1603, fact1604, fact1605, fact1606, fact1607, fact1608, fact1609, fact1610, fact1611, fact1612, fact1613, fact1614, fact1615, fact1616, fact1617, fact1618, fact1619, fact1620, fact1621, fact1622⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1071 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) = (fun i ↦ (7923712 : Nat).testBit i.val) :=
  Core.mk_realises 7923712 (dec_false fact1600) (dec_false fact1601) (dec_false fact1602) (dec_false fact1603) (dec_false fact1604) (dec_false fact1605) (dec_false fact1606) (dec_false fact1607) (dec_false fact1608) (dec_false fact1609) (dec_false fact1610) (dec_true fact1611) (dec_false fact1612) (dec_true fact1613) (dec_true fact1614) (dec_true fact1615) (dec_false fact1616) (dec_false fact1617) (dec_false fact1618) (dec_true fact1619) (dec_true fact1620) (dec_true fact1621) (dec_true fact1622)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1071 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))), inferInstance, fact1623, realises1071⟩
-- 10000000000101110001111: closed-extension(sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1072 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1624, fact1625, fact1626, fact1627, fact1628, fact1629, fact1630, fact1631, fact1632, fact1633, fact1634, fact1635, fact1636, fact1637, fact1638, fact1639, fact1640, fact1641, fact1642, fact1643, fact1644, fact1645, fact1646⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1072 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (7923713 : Nat).testBit i.val) :=
  Core.mk_realises 7923713 (dec_true fact1624) (dec_false fact1625) (dec_false fact1626) (dec_false fact1627) (dec_false fact1628) (dec_false fact1629) (dec_false fact1630) (dec_false fact1631) (dec_false fact1632) (dec_false fact1633) (dec_false fact1634) (dec_true fact1635) (dec_false fact1636) (dec_true fact1637) (dec_true fact1638) (dec_true fact1639) (dec_false fact1640) (dec_false fact1641) (dec_false fact1642) (dec_true fact1643) (dec_true fact1644) (dec_true fact1645) (dec_true fact1646)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1072 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923713 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1647, realises1072⟩
-- 00001000000101110001111: closed-extension(sum(khalimsky-line, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1073 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1648, fact1649, fact1650, fact1651, fact1652, fact1653, fact1654, fact1655, fact1656, fact1657, fact1658, fact1659, fact1660, fact1661, fact1662, fact1663, fact1664, fact1665, fact1666, fact1667, fact1668, fact1669, fact1670⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1073 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7923728 : Nat).testBit i.val) :=
  Core.mk_realises 7923728 (dec_false fact1648) (dec_false fact1649) (dec_false fact1650) (dec_false fact1651) (dec_true fact1652) (dec_false fact1653) (dec_false fact1654) (dec_false fact1655) (dec_false fact1656) (dec_false fact1657) (dec_false fact1658) (dec_true fact1659) (dec_false fact1660) (dec_true fact1661) (dec_true fact1662) (dec_true fact1663) (dec_false fact1664) (dec_false fact1665) (dec_false fact1666) (dec_true fact1667) (dec_true fact1668) (dec_true fact1669) (dec_true fact1670)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1073 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923728 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1671, realises1073⟩
-- 10001000000101110001111: closed-extension(sum(khalimsky-line, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1074 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1672, fact1673, fact1674, fact1675, fact1676, fact1677, fact1678, fact1679, fact1680, fact1681, fact1682, fact1683, fact1684, fact1685, fact1686, fact1687, fact1688, fact1689, fact1690, fact1691, fact1692, fact1693, fact1694⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1074 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (7923729 : Nat).testBit i.val) :=
  Core.mk_realises 7923729 (dec_true fact1672) (dec_false fact1673) (dec_false fact1674) (dec_false fact1675) (dec_true fact1676) (dec_false fact1677) (dec_false fact1678) (dec_false fact1679) (dec_false fact1680) (dec_false fact1681) (dec_false fact1682) (dec_true fact1683) (dec_false fact1684) (dec_true fact1685) (dec_true fact1686) (dec_true fact1687) (dec_false fact1688) (dec_false fact1689) (dec_false fact1690) (dec_true fact1691) (dec_true fact1692) (dec_true fact1693) (dec_true fact1694)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1074 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923729 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1695, realises1074⟩
-- 00001110111101110001111: sum(nat-top-scott, khalimsky-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1082 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) := ⟨fact1696, fact1697, fact1698, fact1699, fact1700, fact1701, fact1702, fact1703, fact1704, fact1705, fact1706, fact1707, fact1708, fact1709, fact1710, fact1711, fact1712, fact1713, fact1714, fact1715, fact1716, fact1717, fact1718⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1082 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) = (fun i ↦ (7925616 : Nat).testBit i.val) :=
  Core.mk_realises 7925616 (dec_false fact1696) (dec_false fact1697) (dec_false fact1698) (dec_false fact1699) (dec_true fact1700) (dec_true fact1701) (dec_true fact1702) (dec_false fact1703) (dec_true fact1704) (dec_true fact1705) (dec_true fact1706) (dec_true fact1707) (dec_false fact1708) (dec_true fact1709) (dec_true fact1710) (dec_true fact1711) (dec_false fact1712) (dec_false fact1713) (dec_false fact1714) (dec_true fact1715) (dec_true fact1716) (dec_true fact1717) (dec_true fact1718)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1082 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7925616 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)), inferInstance, fact1719, realises1082⟩
-- 10001111111101110001111: khalimsky-line
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1084 : (TopologyByExample.TDSpace TopologyByExample.KhalimskyLine) ∧ (¬(T1Space TopologyByExample.KhalimskyLine)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.KhalimskyLine)) ∧ (¬(T2Space TopologyByExample.KhalimskyLine)) ∧ (TopologyByExample.DSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.SoberSpace TopologyByExample.KhalimskyLine) ∧ (AlexandrovDiscrete TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.BSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.KhalimskyLine) ∧ (¬(CompactSpace TopologyByExample.KhalimskyLine)) ∧ (LocallyCompactSpace TopologyByExample.KhalimskyLine) ∧ (PrespectralSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CoherentSpace TopologyByExample.KhalimskyLine) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.KhalimskyLine)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.KhalimskyLine)) ∧ (¬(Finite TopologyByExample.KhalimskyLine)) ∧ (Countable TopologyByExample.KhalimskyLine) ∧ (FirstCountableTopology TopologyByExample.KhalimskyLine) ∧ (SecondCountableTopology TopologyByExample.KhalimskyLine) ∧ (BaireSpace TopologyByExample.KhalimskyLine) := ⟨Shared03.fact116, Shared03.fact118, Shared03.fact106, Shared03.fact119, Shared03.fact100, Shared03.fact120, Shared03.fact113, Shared03.fact85, Shared03.fact111, Shared03.fact86, Shared03.fact90, Shared03.fact98, Shared03.fact94, Shared03.fact97, Shared03.fact95, Shared03.fact91, Shared03.fact107, Shared03.fact105, Shared03.fact101, Shared03.fact99, Shared03.fact102, Shared03.fact112, Shared03.fact88⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1084 : Core.studyRow (TopologyByExample.KhalimskyLine) = (fun i ↦ (7925745 : Nat).testBit i.val) :=
  Core.mk_realises 7925745 (dec_true Shared03.fact116) (dec_false Shared03.fact118) (dec_false Shared03.fact106) (dec_false Shared03.fact119) (dec_true Shared03.fact100) (dec_true Shared03.fact120) (dec_true Shared03.fact113) (dec_true Shared03.fact85) (dec_true Shared03.fact111) (dec_true Shared03.fact86) (dec_true Shared03.fact90) (dec_true Shared03.fact98) (dec_false Shared03.fact94) (dec_true Shared03.fact97) (dec_true Shared03.fact95) (dec_true Shared03.fact91) (dec_false Shared03.fact107) (dec_false Shared03.fact105) (dec_false Shared03.fact101) (dec_true Shared03.fact99) (dec_true Shared03.fact102) (dec_true Shared03.fact112) (dec_true Shared03.fact88)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1084 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7925745 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.KhalimskyLine), inferInstance, Shared03.fact115, realises1084⟩
-- 00001000000111110001111: closed-extension(open-extension(sum(khalimsky-line, product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1087 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1720, fact1721, fact1723, fact1727, fact1728, fact1722, fact1729, fact1730, fact1731, fact1732, fact1733, fact1734, fact1735, fact1736, fact1737, fact1738, fact1739, fact1742, fact1743, fact1744, fact1745, fact1746, fact1747⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1087 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7927824 : Nat).testBit i.val) :=
  Core.mk_realises 7927824 (dec_false fact1720) (dec_false fact1721) (dec_false fact1723) (dec_false fact1727) (dec_true fact1728) (dec_false fact1722) (dec_false fact1729) (dec_false fact1730) (dec_false fact1731) (dec_false fact1732) (dec_false fact1733) (dec_true fact1734) (dec_true fact1735) (dec_true fact1736) (dec_true fact1737) (dec_true fact1738) (dec_false fact1739) (dec_false fact1742) (dec_false fact1743) (dec_true fact1744) (dec_true fact1745) (dec_true fact1746) (dec_true fact1747)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1087 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927824 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1748, realises1087⟩
-- 10001000000111110001111: closed-extension(open-extension(sum(khalimsky-line, cofinite-naturals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1088 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) := ⟨fact1749, fact1761, fact1763, fact1766, fact1767, fact1762, fact1768, fact1769, fact1770, fact1771, fact1772, fact1773, fact1774, fact1775, fact1776, fact1777, fact1778, fact1781, fact1782, fact1783, fact1784, fact1785, fact1786⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1088 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) = (fun i ↦ (7927825 : Nat).testBit i.val) :=
  Core.mk_realises 7927825 (dec_true fact1749) (dec_false fact1761) (dec_false fact1763) (dec_false fact1766) (dec_true fact1767) (dec_false fact1762) (dec_false fact1768) (dec_false fact1769) (dec_false fact1770) (dec_false fact1771) (dec_false fact1772) (dec_true fact1773) (dec_true fact1774) (dec_true fact1775) (dec_true fact1776) (dec_true fact1777) (dec_false fact1778) (dec_false fact1781) (dec_false fact1782) (dec_true fact1783) (dec_true fact1784) (dec_true fact1785) (dec_true fact1786)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1088 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927825 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))), inferInstance, fact1787, realises1088⟩
-- 00001110111111110001111: open-extension(sum(nat-top-scott, khalimsky-line))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1096 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) := ⟨fact1788, fact1789, fact1790, fact1791, fact1792, fact1793, fact1794, fact1795, fact1796, fact1797, fact1798, fact1799, fact1800, fact1801, fact1802, fact1803, fact1804, fact1805, fact1806, fact1807, fact1808, fact1809, fact1810⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1096 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) = (fun i ↦ (7929712 : Nat).testBit i.val) :=
  Core.mk_realises 7929712 (dec_false fact1788) (dec_false fact1789) (dec_false fact1790) (dec_false fact1791) (dec_true fact1792) (dec_true fact1793) (dec_true fact1794) (dec_false fact1795) (dec_true fact1796) (dec_true fact1797) (dec_true fact1798) (dec_true fact1799) (dec_true fact1800) (dec_true fact1801) (dec_true fact1802) (dec_true fact1803) (dec_false fact1804) (dec_false fact1805) (dec_false fact1806) (dec_true fact1807) (dec_true fact1808) (dec_true fact1809) (dec_true fact1810)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1096 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7929712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))), inferInstance, fact1811, realises1096⟩
-- 10001111111111110001111: open-extension(khalimsky-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1098 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) := ⟨fact1812, fact1813, fact1814, fact1815, fact1816, fact1817, fact1818, fact1819, fact1820, fact1821, fact1822, fact1823, fact1824, fact1825, fact1826, fact1827, fact1828, fact1829, fact1830, fact1831, fact1832, fact1833, fact1834⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1098 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)) = (fun i ↦ (7929841 : Nat).testBit i.val) :=
  Core.mk_realises 7929841 (dec_true fact1812) (dec_false fact1813) (dec_false fact1814) (dec_false fact1815) (dec_true fact1816) (dec_true fact1817) (dec_true fact1818) (dec_true fact1819) (dec_true fact1820) (dec_true fact1821) (dec_true fact1822) (dec_true fact1823) (dec_true fact1824) (dec_true fact1825) (dec_true fact1826) (dec_true fact1827) (dec_false fact1828) (dec_false fact1829) (dec_false fact1830) (dec_true fact1831) (dec_true fact1832) (dec_true fact1833) (dec_true fact1834)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1098 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7929841 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)), inferInstance, fact1835, realises1098⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
